import React from 'react';

const Trailer: React.FC = () => {
  return (
    <section className="p-4 text-center">
      <h2 className="text-3xl font-bold mb-4">Official Trailer</h2>
      <div className="aspect-w-16 aspect-h-9">
        <iframe
          src="https://www.youtube.com/embed/SKpSpvFCZRw"
          title="YouTube video player"
          frameBorder="0"
          allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
          allowFullScreen
          className="w-full h-full"
        ></iframe>
      </div>
    </section>
  );
};

export default Trailer;
