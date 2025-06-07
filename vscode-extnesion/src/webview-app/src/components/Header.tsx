import React from 'react';
import { useCommunication } from '../providers/CommunicationProvider';
import { useLogger } from '../providers/LoggingProvider';
import './Header.css';

interface HeaderProps {
  onClearChat?: () => void;
}

export const Header: React.FC<HeaderProps> = ({ onClearChat }) => {
  const { state, toggleCollapse } = useCommunication();
  const logger = useLogger();

  const handleToggleCollapse = async () => {
    try {
      const newCollapsed = !state.collapsed;
      logger.debug('Toggling collapse state', { newCollapsed });
      await toggleCollapse(newCollapsed);
    } catch (error) {
      logger.error('Failed to toggle collapse', error instanceof Error ? error : new Error(String(error)));
    }
  };

  const handleClearChat = () => {
    try {
      logger.debug('Clearing chat history');
      onClearChat?.();
    } catch (error) {
      logger.error('Failed to clear chat', error instanceof Error ? error : new Error(String(error)));
    }
  };

  return (
    <div className="header">
      <h3 className="header-title">CodeBoost Assistant</h3>
      <div className="header-buttons">
        <button 
          className="clear-btn" 
          onClick={handleClearChat}
          title="Clear chat history"
        >
          <span className="clear-icon">🗑️</span>
        </button>
        <button 
          className="collapse-btn" 
          onClick={handleToggleCollapse}
          title={state.collapsed ? 'Expand chat' : 'Collapse chat'}
        >
          <span className="collapse-icon">
            {state.collapsed ? '▶' : '▼'}
          </span>
        </button>
      </div>
    </div>
  );
};