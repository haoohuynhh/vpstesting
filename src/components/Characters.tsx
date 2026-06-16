import React from 'react';
import CharacterCard from './CharacterCard';
import characters from '../data/characters.json';

const Characters: React.FC = () => {
  return (
    <section className="p-4">
      <h2 className="text-3xl font-bold text-center mb-4">Phantom Thieves of Hearts</h2>
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
        {characters.map((character) => (
          <CharacterCard key={character.name} character={character} />
        ))}
      </div>
    </section>
  );
};

export default Characters;
