import { useState } from 'react';
import ItemForm from './components/ItemForm';
import ItemList from './components/ItemList';
import './App.css';

function App() {
  const [editingItem, setEditingItem] = useState(null);
  const [refreshTrigger, setRefreshTrigger] = useState(0);

  const handleEdit = (item) => {
    setEditingItem(item);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleSave = () => {
    setEditingItem(null);
    setRefreshTrigger((prev) => prev + 1);
  };

  const handleCancel = () => {
    setEditingItem(null);
  };

  return (
    <div className="app">
      <header className="app-header">
        <h1>CRUD Application</h1>
        <p>Simple Java Spring Boot + React CRUD Boilerplate</p>
      </header>

      <main className="app-main">
        <div className="container">
          <ItemForm
            editingItem={editingItem}
            onSave={handleSave}
            onCancel={handleCancel}
          />
          <ItemList
            onEdit={handleEdit}
            refreshTrigger={refreshTrigger}
          />
        </div>
      </main>

      <footer className="app-footer">
        <p>Built with Spring Boot, MySQL, and React (Vite)</p>
      </footer>
    </div>
  );
}

export default App;
