import '../models/movie.dart';

class MovieRepository {
  List<Movie> getMovies() {
    return [
      const Movie(
        title: "Super Mario Bros",
        genre: "Animación",
        rating: 4.8,
        image: "assets/images/mario.jpg",
        year: 2023,
        duration: "1h 32m",
        trailerUrl: "https://www.youtube.com/watch?v=TnGl01FkMMo",
        description:
            "Mario y Luigi viajan al Reino Champiñón para salvar a la princesa Peach de las garras de Bowser en una aventura llena de color y acción.",
      ),
      const Movie(
        title: "Avatar",
        genre: "Ciencia Ficción",
        rating: 4.7,
        image: "assets/images/avatar.jpg",
        year: 2022,
        duration: "3h 12m",
        trailerUrl: "https://www.youtube.com/watch?v=5PSNL1qE6VY",
        description:
            "Un exmarine viaja al planeta Pandora para una importante misión, descubriendo un mundo fascinante que cambiará su destino para siempre.",
      ),
      const Movie(
        title: "Batman",
        genre: "Acción",
        rating: 4.6,
        image: "assets/images/batman.jpg",
        year: 2022,
        duration: "2h 56m",
        trailerUrl: "https://www.youtube.com/watch?v=mqqft2x_Aa4",
        description:
            "Batman investiga una serie de asesinatos cometidos por Enigma, adentrándose en la corrupción que envuelve a la ciudad de Gotham.",
      ),
      const Movie(
        title: "Spider-Man",
        genre: "Acción",
        rating: 4.9,
        image: "assets/images/spiderman.jpg",
        year: 2021,
        duration: "2h 28m",
        trailerUrl: "https://www.youtube.com/watch?v=JfVOs4VSpmA",
        description:
            "Peter Parker enfrenta nuevos desafíos en el multiverso, donde deberá luchar contra villanos de realidades alternativas.",
      ),
      const Movie(
        title: "Inside Out 2",
        genre: "Animación",
        rating: 4.8,
        image: "assets/images/insideout.jpg",
        year: 2024,
        duration: "1h 36m",
        trailerUrl: "https://www.youtube.com/watch?v=LEjhY15eCx0",
        description:
            "Las emociones regresan para enfrentar una nueva etapa en la vida de Riley, ahora con la llegada de sentimientos completamente nuevos.",
      ),
    ];
  }
}
