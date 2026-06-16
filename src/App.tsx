import React from 'react';
import Header from './components/Header';
import Footer from './components/Footer';
import Characters from './components/Characters';
import Synopsis from './components/Synopsis';
import Trailer from './components/Trailer';
import './App.css';

const App: React.FC = () => {
  return (
    <div className="bg-black">
      <Header />
      <main>
        <Synopsis />
        <Trailer />
        <Characters />
      </main>
      <Footer />
    </div>
  );
};

export default App;

