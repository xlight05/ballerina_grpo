#!/usr/bin/env python3

import pandas as pd
import json

def extract_humaneval_data():
    # Read the parquet file
    df = pd.read_parquet('humaneval.parquet')
    
    # Extract prompt and tests fields for each row
    extracted_data = []
    
    for _, row in df.iterrows():
        entry = {
            'prompt': row['prompt'],
            'tests': row['tests']
        }
        extracted_data.append(entry)
    
    # Write to JSON file
    with open('humaneval_extracted.json', 'w', encoding='utf-8') as f:
        json.dump(extracted_data, f, indent=2, ensure_ascii=False)
    
    print(f"Successfully extracted {len(extracted_data)} entries to humaneval_extracted.json")

if __name__ == '__main__':
    extract_humaneval_data()