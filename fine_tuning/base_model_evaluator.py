#!/usr/bin/env python3
"""
Ballerina Base Model Evaluator
Evaluates the base Qwen2.5-Coder-7B-Instruct model on Ballerina code generation tasks
before fine-tuning to establish baseline metrics.
"""

import torch
import json
import requests
import subprocess
import tempfile
import os
import re
from collections import defaultdict
from datasets import Dataset
from typing import List, Dict, Any
import numpy as np

# Install required packages
try:
    import nltk
    from nltk.translate.bleu_score import sentence_bleu, SmoothingFunction
    nltk.download('punkt', quiet=True)
except ImportError:
    subprocess.run(["pip", "install", "nltk"], check=True)
    import nltk
    from nltk.translate.bleu_score import sentence_bleu, SmoothingFunction
    nltk.download('punkt', quiet=True)

try:
    from rouge_score import rouge_scorer
except ImportError:
    subprocess.run(["pip", "install", "rouge-score"], check=True)
    from rouge_score import rouge_scorer

try:
    from unsloth import FastLanguageModel
    from unsloth.chat_templates import get_chat_template
except ImportError:
    subprocess.run(["pip", "install", "unsloth[colab-new]"], check=True)
    from unsloth import FastLanguageModel
    from unsloth.chat_templates import get_chat_template

SYSTEM_PROMPT = """You are a pragmatic Ballerina programmer who enjoys test driven development. Given the following question, write a Ballerina function to complete the task and then write the the unit tests to validate the function.

1. Make the code simple and easy to understand.
2. Try to limit library usage to the standard library. Be careful with your types, and try to limit yourself to the basic built in types and standard library functions.
3. Before you start writing the function you can think through how to solve the problem and perform reasoning in the comments above the function.
4. Then write unit tests for the function you defined. Make sure to write at least 4 assertions to test the function. The tests should be a simple.

Strictly follow the following output format for each response: Make sure to include code inside <CODE> and <TESTS> blocks.

# Overview
Brief overview about the solution.

<CODE>
```ballerina
// Reasoning goes here
// and can be multi-line
function add(int a, int b) returns int {
    return a + b;
}
```
</CODE>

<TESTS>
```ballerina
import ballerina/test;

@test:Config { }
function testAssertEquals() {
    int addResult = add(40, 2);
    test:assertEquals(addResult, 42);

    addResult = add(0, 0);
    test:assertEquals(addResult, 0);

    addResult = add(-1, 1);
    test:assertEquals(addResult, 0);

    addResult = add(-5, -5);
    test:assertEquals(addResult, -10);
}
```
</TESTS>

"""

import difflib

import subprocess
import os
from typing import Dict, List, Optional, Tuple


class BallerinaManager:
    def __init__(self, project_path: str = "."):
        self.project_path = project_path
    
    def get_build_status(self) -> Dict[str, any]:
        try:
            result = subprocess.run(
                ["bal", "build"],
                cwd=self.project_path,
                capture_output=True,
                text=True,
                timeout=60
            )
            
            return {
                "success": result.returncode == 0,
                "return_code": result.returncode,
                "stdout": result.stdout,
                "stderr": result.stderr,
                "compilation_errors": self._extract_compilation_errors(result.stdout + result.stderr)
            }
        except subprocess.TimeoutExpired:
            return {
                "success": False,
                "return_code": -1,
                "stdout": "",
                "stderr": "Build process timed out",
                "compilation_errors": ["Build process timed out after 60 seconds"]
            }
        except FileNotFoundError:
            return {
                "success": False,
                "return_code": -1,
                "stdout": "",
                "stderr": "bal command not found",
                "compilation_errors": ["Ballerina CLI not found. Please ensure Ballerina is installed and in PATH"]
            }
        except Exception as e:
            return {
                "success": False,
                "return_code": -1,
                "stdout": "",
                "stderr": str(e),
                "compilation_errors": [f"Unexpected error: {str(e)}"]
            }
    
    def get_test_status(self) -> Dict[str, any]:
        try:
            result = subprocess.run(
                ["bal", "test"],
                cwd=self.project_path,
                capture_output=True,
                text=True,
                timeout=120
            )
            
            return {
                "success": result.returncode == 0,
                "return_code": result.returncode,
                "stdout": result.stdout,
                "stderr": result.stderr,
                "test_results": self._extract_test_results(result.stdout + result.stderr),
                "compilation_errors": self._extract_compilation_errors(result.stdout + result.stderr)
            }
        except subprocess.TimeoutExpired:
            return {
                "success": False,
                "return_code": -1,
                "stdout": "",
                "stderr": "Test process timed out",
                "test_results": {"passed": 0, "failed": 0, "total": 0},
                "compilation_errors": ["Test process timed out after 120 seconds"]
            }
        except FileNotFoundError:
            return {
                "success": False,
                "return_code": -1,
                "stdout": "",
                "stderr": "bal command not found",
                "test_results": {"passed": 0, "failed": 0, "total": 0},
                "compilation_errors": ["Ballerina CLI not found. Please ensure Ballerina is installed and in PATH"]
            }
        except Exception as e:
            return {
                "success": False,
                "return_code": -1,
                "stdout": "",
                "stderr": str(e),
                "test_results": {"passed": 0, "failed": 0, "total": 0},
                "compilation_errors": [f"Unexpected error: {str(e)}"]
            }
    
    def _extract_compilation_errors(self, output: str) -> List[str]:
        errors = []
        lines = output.split('\n')
        
        for line in lines:
            line = line.strip()
            if any(keyword in line.lower() for keyword in ['error:', 'compilation error', 'build failed']):
                errors.append(line)
            elif line.startswith('ERROR') or 'error occurred' in line.lower():
                errors.append(line)
        
        return errors
    
    def _extract_test_results(self, output: str) -> Dict[str, int]:
        results = {"passed": 0, "failed": 0, "total": 0}
        lines = output.split('\n')
        
        for line in lines:
            line = line.strip()
            
            # Look for Ballerina test output format: "X passing", "Y failing", "Z skipped"
            if 'passing' in line:
                try:
                    parts = line.split()
                    for i, part in enumerate(parts):
                        if part == 'passing' and i > 0:
                            results["passed"] = int(parts[i-1])
                            break
                except (ValueError, IndexError):
                    continue
            elif 'failing' in line:
                try:
                    parts = line.split()
                    for i, part in enumerate(parts):
                        if part == 'failing' and i > 0:
                            results["failed"] = int(parts[i-1])
                            break
                except (ValueError, IndexError):
                    continue
        
        results["total"] = results["passed"] + results["failed"]
        return results
    


from uuid import uuid4
import tempfile
from pathlib import Path

"""
Define functions for setting up and testing Ballerina projects.
"""

def create_ballerina_toml(package_name: str) -> str:
    return f"""[package]
org = "test"
name = "test_project"
version = "0.1.0"
distribution = "2201.12.7"

[build-options]
observabilityIncluded = false
"""

def create_main_bal(main_content: str) -> str:
    return f"""{main_content}"""

def create_test_bal(test_content: str) -> str:
    return f"""{test_content}"""

def setup_build_ballerina(main_content: str, test_content: str) -> dict:
    """Set up temporary Ballerina project and run build with error handling"""
    try:
        # Create temporary directory with random UUID suffix
        package_name = f"test-project-{str(uuid4())[:8]}"
        
        with tempfile.TemporaryDirectory() as temp_dir:
            project_dir = Path(temp_dir) / package_name
            project_dir.mkdir()
            tests_dir = project_dir / "tests"
            tests_dir.mkdir()

            # Write project files
            (project_dir / "Ballerina.toml").write_text(create_ballerina_toml(package_name))
            (project_dir / "main.bal").write_text(create_main_bal(main_content))
            (tests_dir / "test.bal").write_text(create_test_bal(test_content))

            # Use BallerinaManager to get build status
            ballerina_manager = BallerinaManager(str(project_dir))
            build_result = ballerina_manager.get_build_status()

            return {
                "build_passed": build_result["success"],
                "build_stderr": build_result["stderr"],
                "compilation_errors": build_result["compilation_errors"],
                "package_name": package_name
            }
    except Exception as e:
        print(f"Error setting up Ballerina project: {e}")
        return {
            "build_passed": False,
            "build_stderr": f"Project setup error: {e}",
            "compilation_errors": [f"Project setup error: {e}"],
            "package_name": "unknown"
        }

def setup_build_test_ballerina(main_content: str, test_content: str) -> dict:
    """Set up temporary Ballerina project with tests and run build and test with error handling"""
    try:
        # Create temporary directory with random UUID suffix
        package_name = f"test-project-{str(uuid4())[:8]}"
        
        with tempfile.TemporaryDirectory() as temp_dir:
            project_dir = Path(temp_dir) / package_name
            project_dir.mkdir()
            tests_dir = project_dir / "tests"
            tests_dir.mkdir()

            # Write project files
            (project_dir / "Ballerina.toml").write_text(create_ballerina_toml(package_name))
            (project_dir / "main.bal").write_text(create_main_bal(main_content))
            (tests_dir / "test.bal").write_text(create_test_bal(test_content))

            # Use BallerinaManager to get build and test status
            ballerina_manager = BallerinaManager(str(project_dir))
            
            # Get build status first
            build_result = ballerina_manager.get_build_status()
            
            # Get test status only if build succeeds
            if build_result["success"]:
                test_result = ballerina_manager.get_test_status()
            else:
                test_result = {
                    "success": False,
                    "stdout": "",
                    "stderr": "Build failed, skipping tests",
                    "test_results": {"passed": 0, "failed": 0, "total": 0},
                    "compilation_errors": []
                }

            return {
                "build_passed": build_result["success"],
                "build_stderr": build_result["stderr"],
                "build_compilation_errors": build_result["compilation_errors"],
                "test_passed": test_result["success"],
                "test_stderr": test_result["stderr"],
                "test_results": test_result["test_results"],
                "test_compilation_errors": test_result["compilation_errors"],
                "package_name": package_name
            }
    except Exception as e:
        print(f"Error setting up Ballerina project with tests: {e}")
        return {
            "build_passed": False,
            "build_stderr": f"Project setup error: {e}",
            "build_compilation_errors": [f"Project setup error: {e}"],
            "test_passed": False,
            "test_stderr": f"Project setup error: {e}",
            "test_results": {"passed": 0, "failed": 0, "total": 0},
            "test_compilation_errors": [f"Project setup error: {e}"],
            "package_name": "unknown"
        }

print("✅ Ballerina project setup functions defined!")

# Define the code block delimiters
code_start = "<CODE>"
code_end = "</CODE>"
test_start = "<TESTS>"
test_end = "</TESTS>"

def extract_ballerina_code(response: str) -> str:
    """Extract Ballerina code from response - extracts content inside ```ballerina blocks within <CODE> tags"""
    # Extract everything between <CODE> and </CODE>
    pattern = rf"{re.escape(code_start)}(.*?){re.escape(code_end)}"
    match = re.search(pattern, response, re.DOTALL)
    if match:
        content = match.group(1).strip()
        # Now extract content from ```ballerina code block
        ballerina_pattern = r"```ballerina\s*(.*?)\s*```"
        ballerina_match = re.search(ballerina_pattern, content, re.DOTALL)
        if ballerina_match:
            return ballerina_match.group(1).strip()
    
    return ""

def extract_ballerina_tests(response: str) -> str:
    """Extract Ballerina tests from response - extracts content inside ```ballerina blocks within <TESTS> tags"""
    # Extract everything between <TESTS> and </TESTS>
    pattern = rf"{re.escape(test_start)}(.*?){re.escape(test_end)}"
    match = re.search(pattern, response, re.DOTALL)
    if match:
        content = match.group(1).strip()
        # Now extract content from ```ballerina code block
        ballerina_pattern = r"```ballerina\s*(.*?)\s*```"
        ballerina_match = re.search(ballerina_pattern, content, re.DOTALL)
        if ballerina_match:
            return ballerina_match.group(1).strip()
    
    return ""

def exact_ballerina_main_code(content: str) -> str:
    """Extract main Ballerina code content"""
    return extract_ballerina_code(content)

def exact_ballerina_test_code(content: str) -> str:
    """Extract test Ballerina code content"""
    return extract_ballerina_tests(content)

class BallerinaBaseEvaluator:
    def __init__(self, model_name="unsloth/Qwen2.5-Coder-7B-Instruct", max_seq_length=2048):
        self.model_name = model_name
        self.max_seq_length = max_seq_length
        self.rouge_scorer = rouge_scorer.RougeScorer(['rouge1', 'rouge2', 'rougeL'], use_stemmer=True)
        self.smoothing_function = SmoothingFunction().method1
        self.ballerina_manager = BallerinaManager()
        
        # Load base model
        print(f"Loading base model: {model_name}")
        self.model, self.tokenizer = FastLanguageModel.from_pretrained(
            model_name=model_name,
            max_seq_length=max_seq_length,
            dtype=None,
            load_in_4bit=True,
        )
        
        # Set up chat template
        self.tokenizer = get_chat_template(
            self.tokenizer,
            chat_template="qwen-2.5",
        )
        
        # Enable inference mode
        FastLanguageModel.for_inference(self.model)
        print("Base model loaded successfully!")
        
    def preprocess_code(self, code: str) -> str:
        """Normalize code for comparison"""
        lines = [line.strip() for line in code.split('\n') if line.strip()]
        return '\n'.join(lines)
    
    def tokenize_for_bleu(self, text: str) -> List[str]:
        """Tokenize text for BLEU score calculation"""
        tokens = re.findall(r'\w+|[^\w\s]', text)
        return tokens
    
    def calculate_bleu_score(self, reference: str, candidate: str) -> float:
        """Calculate BLEU score between reference and candidate code"""
        ref_tokens = [self.tokenize_for_bleu(reference)]
        cand_tokens = self.tokenize_for_bleu(candidate)
        
        if not cand_tokens:
            return 0.0
            
        return sentence_bleu(ref_tokens, cand_tokens, smoothing_function=self.smoothing_function)
    
    def calculate_rouge_scores(self, reference: str, candidate: str) -> Dict[str, float]:
        """Calculate ROUGE scores"""
        scores = self.rouge_scorer.score(reference, candidate)
        return {
            'rouge1': scores['rouge1'].fmeasure,
            'rouge2': scores['rouge2'].fmeasure,
            'rougeL': scores['rougeL'].fmeasure
        }
    
    def calculate_exact_match(self, reference: str, candidate: str) -> bool:
        """Calculate exact match after normalization"""
        ref_normalized = self.preprocess_code(reference)
        cand_normalized = self.preprocess_code(candidate)
        return ref_normalized == cand_normalized
    
    def calculate_edit_distance(self, reference: str, candidate: str) -> float:
        """Calculate normalized edit distance"""
        ref_normalized = self.preprocess_code(reference)
        cand_normalized = self.preprocess_code(candidate)
        
        if not ref_normalized and not cand_normalized:
            return 0.0
        
        max_len = max(len(ref_normalized), len(cand_normalized))
        if max_len == 0:
            return 0.0
            
        edit_dist = len(list(difflib.unified_diff(ref_normalized.split(), cand_normalized.split())))
        return 1.0 - (edit_dist / max_len)
    
    def check_ballerina_syntax(self, code: str) -> Dict[str, Any]:
        """Check if Ballerina code compiles and extract syntax information using BallerinaManager"""
        try:
            # Use the setup_build_ballerina function to create a proper project and test compilation
            build_result = setup_build_ballerina(code, "")
            
            compilation_success = build_result["build_passed"]
            error_message = build_result["build_stderr"]
            
            # If there are compilation errors, use them as the error message
            if build_result["compilation_errors"]:
                error_message = "; ".join(build_result["compilation_errors"])
            
        except Exception as e:
            # Fallback in case of any unexpected errors
            compilation_success = False
            error_message = f"Error during compilation check: {str(e)}"
        
        return {
            'compiles': compilation_success,
            'error_message': error_message,
            'has_function': 'function' in code.lower(),
            'has_service': 'service' in code.lower(),
            'has_import': 'import' in code.lower(),
            'has_return': 'return' in code.lower()
        }
    
    def calculate_pass_at_k(self, references: List[str], candidates: List[List[str]], k: int = 1) -> float:
        """Calculate pass@k metric for compilation success"""
        if len(references) != len(candidates):
            raise ValueError("Number of references must match number of candidate lists")
        
        total_problems = len(references)
        passed_problems = 0
        
        for ref, cands in zip(references, candidates):
            # Take first k candidates
            k_candidates = cands[:k]
            
            # Check if any of the k candidates compile successfully
            any_compiles = False
            for cand in k_candidates:
                # Extract Ballerina code from LLM response
                extracted_code = exact_ballerina_main_code(cand)
                if extracted_code:  # Only check if we extracted valid code
                    syntax_check = self.check_ballerina_syntax(extracted_code)
                    if syntax_check['compiles']:
                        any_compiles = True
                        break
            
            if any_compiles:
                passed_problems += 1
        
        return passed_problems / total_problems if total_problems > 0 else 0.0
    
    def generate_predictions(self, prompts: List[str], max_new_tokens: int = 256, num_samples: int = 1) -> List[List[str]]:
        """Generate predictions for evaluation"""
        predictions = []
        
        for i, prompt in enumerate(prompts):
            print(f"Generating predictions for prompt {i+1}/{len(prompts)}")
            samples = []
            for _ in range(num_samples):
                messages = [
                    {"role": "system", "content": SYSTEM_PROMPT},
                    {"role": "user", "content": prompt}
                ]
                
                inputs = self.tokenizer.apply_chat_template(
                    messages,
                    tokenize=True,
                    add_generation_prompt=True,
                    return_tensors="pt"
                ).to("cuda")
                
                with torch.no_grad():
                    outputs = self.model.generate(
                        input_ids=inputs,
                        max_new_tokens=max_new_tokens,
                        temperature=1.0,
                        do_sample=True,
                        pad_token_id=self.tokenizer.eos_token_id
                    )
                
                generated = self.tokenizer.decode(outputs[0][inputs.shape[1]:], skip_special_tokens=True)
                samples.append(generated.strip())
            
            predictions.append(samples)
        
        return predictions
    
    def load_evaluation_dataset(self, gist_url=None, max_samples=100):
        """Load the evaluation dataset"""
        if gist_url is None:
            gist_url = "https://gist.githubusercontent.com/xlight05/860d56e432adbbcf5428aca45382c2d1/raw/ff442cbd0d3509a16940b28c4e200e554029d7de/combined.json"
        
        print(f"Loading dataset from: {gist_url}")
        response = requests.get(gist_url)
        json_data = response.text
        data = json.loads(json_data)
        
        # Create dataset and limit to max_samples
        dataset = Dataset.from_list(data)
        if len(dataset) > max_samples:
            dataset = dataset.select(range(max_samples))
        
        print(f"Dataset loaded with {len(dataset)} samples")
        return dataset
    
    def evaluate_dataset(self, eval_dataset, num_samples: int = 1, max_new_tokens: int = 256) -> Dict[str, Any]:
        """Comprehensive evaluation on a dataset"""
        
        # Extract prompts and references
        prompts = []
        references = []
        
        for item in eval_dataset:
            prompts.append(item['prompt'])
            references.append(item['answer'])
        
        print(f"Evaluating base model on {len(prompts)} examples...")
        
        # Generate predictions
        predictions = self.generate_predictions(prompts, max_new_tokens, num_samples)
        
        # Calculate metrics
        results = {
            'model_name': self.model_name,
            'evaluation_type': 'base_model',
            'num_samples': len(prompts),
            'bleu_scores': [],
            'rouge_scores': [],
            'exact_matches': [],
            'edit_distances': [],
            'compilation_results': [],
            'pass_at_1': 0.0,
            'pass_at_5': 0.0 if num_samples >= 5 else None,
            'syntax_features': defaultdict(list)
        }
        
        for i, (ref, preds) in enumerate(zip(references, predictions)):
            print(f"Evaluating sample {i+1}/{len(references)}")
            
            # Use the first prediction for most metrics, extract code from LLM response
            pred = preds[0] if preds else ""
            extracted_pred_code = exact_ballerina_main_code(pred) if pred else ""
            
            # BLEU score (compare extracted code with reference)
            bleu = self.calculate_bleu_score(ref, extracted_pred_code)
            results['bleu_scores'].append(bleu)
            
            # ROUGE scores (compare extracted code with reference)
            rouge = self.calculate_rouge_scores(ref, extracted_pred_code)
            results['rouge_scores'].append(rouge)
            
            # Exact match (compare extracted code with reference)
            exact_match = self.calculate_exact_match(ref, extracted_pred_code)
            results['exact_matches'].append(exact_match)
            
            # Edit distance (compare extracted code with reference)
            edit_dist = self.calculate_edit_distance(ref, extracted_pred_code)
            results['edit_distances'].append(edit_dist)
            
            # Syntax checking for all predictions
            compilation_results = []
            for pred in preds:
                # Extract Ballerina code from LLM response
                extracted_code = exact_ballerina_main_code(pred)
                if extracted_code:  # Only check if we extracted valid code
                    syntax_result = self.check_ballerina_syntax(extracted_code)
                else:
                    # No valid code found in response
                    syntax_result = {
                        'compiles': False,
                        'error_message': 'No valid Ballerina code found in response',
                        'has_function': False,
                        'has_service': False,
                        'has_import': False,
                        'has_return': False
                    }
                compilation_results.append(syntax_result)
                
                # Track syntax features
                for feature, value in syntax_result.items():
                    if feature != 'error_message':
                        results['syntax_features'][feature].append(value)
            
            results['compilation_results'].append(compilation_results)
        
        # Calculate pass@k metrics
        results['pass_at_1'] = self.calculate_pass_at_k(references, predictions, k=1)
        if num_samples >= 5:
            results['pass_at_5'] = self.calculate_pass_at_k(references, predictions, k=5)
        
        # Calculate aggregate statistics
        results['avg_bleu'] = np.mean(results['bleu_scores'])
        results['avg_rouge1'] = np.mean([r['rouge1'] for r in results['rouge_scores']])
        results['avg_rouge2'] = np.mean([r['rouge2'] for r in results['rouge_scores']])
        results['avg_rougeL'] = np.mean([r['rougeL'] for r in results['rouge_scores']])
        results['exact_match_rate'] = np.mean(results['exact_matches'])
        results['avg_edit_distance'] = np.mean(results['edit_distances'])
        results['compilation_success_rate'] = np.mean([cr[0]['compiles'] for cr in results['compilation_results']])
        
        # Syntax feature statistics
        for feature, values in results['syntax_features'].items():
            if isinstance(values[0], bool):
                results[f'avg_{feature}'] = np.mean(values)
        
        return results
    
    def print_evaluation_summary(self, results: Dict[str, Any]):
        """Print a summary of evaluation results"""
        print("\n" + "="*60)
        print("BASE MODEL EVALUATION RESULTS")
        print("="*60)
        print(f"Model: {results['model_name']}")
        print(f"Evaluation Type: {results['evaluation_type']}")
        print(f"Number of Samples: {results['num_samples']}")
        
        print(f"\nCode Generation Quality:")
        print(f"  BLEU Score:           {results['avg_bleu']:.4f}")
        print(f"  ROUGE-1:              {results['avg_rouge1']:.4f}")
        print(f"  ROUGE-2:              {results['avg_rouge2']:.4f}")
        print(f"  ROUGE-L:              {results['avg_rougeL']:.4f}")
        print(f"  Exact Match Rate:     {results['exact_match_rate']:.4f}")
        print(f"  Edit Distance:        {results['avg_edit_distance']:.4f}")
        
        print(f"\nCode Compilation & Syntax:")
        print(f"  Pass@1 (Compilation): {results['pass_at_1']:.4f}")
        if results['pass_at_5'] is not None:
            print(f"  Pass@5 (Compilation): {results['pass_at_5']:.4f}")
        print(f"  Compilation Success:  {results['compilation_success_rate']:.4f}")
        
        print(f"\nSyntax Features:")
        for feature in ['has_function', 'has_service', 'has_import', 'has_return']:
            if f'avg_{feature}' in results:
                print(f"  {feature.replace('_', ' ').title():15s}: {results[f'avg_{feature}']:.4f}")
        
        print("="*60)
    
    def run_sample_evaluation(self):
        """Run evaluation on sample prompts"""
        print("\n" + "="*60)
        print("SAMPLE PREDICTIONS FROM BASE MODEL")
        print("="*60)
        
        sample_prompts = [
            "Write a Ballerina function that calculates the sum of two numbers",
            "Create a Ballerina HTTP service that responds with 'Hello World'",
            "Write a Ballerina function that reads a file and returns its content",
            "Create a Ballerina function to connect to a database and fetch user data",
            "Write a Ballerina service that handles JSON requests and responses"
        ]
        
        sample_predictions = self.generate_predictions(sample_prompts, max_new_tokens=300, num_samples=1)
        
        for i, (prompt, preds) in enumerate(zip(sample_prompts, sample_predictions)):
            print(f"\n📝 Prompt {i+1}: {prompt}")
            print(f"🤖 Generated Response:\n{preds[0]}")
            
            # Extract and display the code
            extracted_code = exact_ballerina_main_code(preds[0])
            if extracted_code:
                print(f"🔍 Extracted Code:\n{extracted_code}")
                # Check syntax on extracted code
                syntax_result = self.check_ballerina_syntax(extracted_code)
                print(f"✅ Compiles: {syntax_result['compiles']}")
                if not syntax_result['compiles'] and syntax_result['error_message']:
                    print(f"❌ Error: {syntax_result['error_message']}")
            else:
                print("🔍 No valid Ballerina code found in response")
                print("❌ Error: Could not extract code from response")
            print("-" * 50)


def main():
    """Main evaluation function"""
    print("Starting Ballerina Base Model Evaluation")
    print("="*60)
    
    # Initialize evaluator
    evaluator = BallerinaBaseEvaluator()
    
    # Load evaluation dataset (limit to 50 samples for faster evaluation)
    eval_dataset = evaluator.load_evaluation_dataset(max_samples=50)
    
    # Run comprehensive evaluation
    print("\nRunning comprehensive evaluation...")
    evaluation_results = evaluator.evaluate_dataset(
        eval_dataset, 
        num_samples=5,  # Generate 5 samples per prompt for pass@5 metric
        max_new_tokens=256
    )
    
    # Print results
    evaluator.print_evaluation_summary(evaluation_results)
    
    # Save results
    output_file = 'base_model_evaluation_results.json'
    with open(output_file, 'w') as f:
        # Convert numpy types to native Python types for JSON serialization
        results_for_json = {}
        for key, value in evaluation_results.items():
            if isinstance(value, np.ndarray):
                results_for_json[key] = value.tolist()
            elif isinstance(value, (np.float64, np.float32)):
                results_for_json[key] = float(value)
            elif isinstance(value, (np.int64, np.int32)):
                results_for_json[key] = int(value)
            elif isinstance(value, defaultdict):
                results_for_json[key] = dict(value)
            else:
                results_for_json[key] = value
        
        json.dump(results_for_json, f, indent=2)
    
    print(f"\n📊 Evaluation results saved to '{output_file}'")
    
    # Run sample evaluation
    evaluator.run_sample_evaluation()
    
    print("\n🎉 Base model evaluation completed!")
    

if __name__ == "__main__":
    main()
