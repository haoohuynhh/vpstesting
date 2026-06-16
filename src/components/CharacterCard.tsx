import React from 'react';

interface Character {
  name: string;
  arcana: string;
  persona: string;
  image: string;
}

interface CharacterCardProps {
  character: Character;
}

const CharacterCard: React.FC<CharacterCardProps> = ({ character }) => {
  return (
    <div className="border rounded-lg shadow-lg p-4 m-2 bg-gray-800 text-white">
      <img src={character.image} alt={character.name} className="w-full h-48 object-cover rounded-t-lg" />
      <div className="p-4">
        <h3 className="text-2xl font-bold">{character.name}</h3>
        <p>Arcana: {character.arcana}</p>
        <p>Persona: {character.persona}</p>
      </div>
    </div>
  );
};

export default CharacterCard;
