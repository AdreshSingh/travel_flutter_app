class Travel {
  final String title;
  final String description;
  final String imageUrl;
  final String rating;

  Travel({
    required this.description,
    required this.title,
    required this.imageUrl,
    required this.rating,
  });

  static final travelDataset = [
    Travel(
      title: "France",
      description:
          "France is the world’s most visited country, famous for its romantic capital Paris, the Eiffel Tower, the Louvre, and charming countryside regions like Provence and Normandy. It offers a mix of art, history, cuisine, and natural beauty.",
      rating: "5/5",
      imageUrl:
          "assets/images/image 6.png",
    ),
    Travel(
      title: "Japan",
      description:
          "Japan blends ancient traditions with futuristic cities. Visitors can enjoy cherry blossoms in Kyoto, Mount Fuji views, Tokyo’s vibrant nightlife, and serene temples. It’s a destination for culture, technology, and natural beauty.",
      rating: "4.5/5",
      imageUrl: "assets/images/image 7.png",
    ),
    Travel(
      title: "Italy",
      description:
          "Italy is a treasure trove of history, art, and cuisine. From Rome’s Colosseum to Venice’s canals and Tuscany’s vineyards, it offers unforgettable experiences. The Leaning Tower of Pisa and Florence’s Renaissance art are must-sees.",
      rating: "5/5",
      imageUrl:
          "assets/images/image 8.png",
    ),
    Travel(
      title: "Australia",
      description:
          "Australia is known for its natural wonders like the Great Barrier Reef and the Outback, alongside modern cities like Sydney and Melbourne. The Sydney Opera House and Harbour Bridge are iconic landmarks.",
      rating: "4/5",
      imageUrl:
          "assets/images/image 9.png",
    ),
  ];
}
