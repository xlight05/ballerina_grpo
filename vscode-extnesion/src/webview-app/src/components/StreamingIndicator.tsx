import React from 'react';
import './StreamingIndicator.css';

export const StreamingIndicator: React.FC = () => {
  return (
    <div className="streaming-indicator">
      <div className="streaming-dots">
        <span className="dot"></span>
        <span className="dot"></span>
        <span className="dot"></span>
      </div>
      <span className="streaming-text">Assistant is thinking...</span>
    </div>
  );
};