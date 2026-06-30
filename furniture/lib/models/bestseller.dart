class Bestseller {
  final String image;
  final String rate;
  final String title;
  final String description;
  final String price;
  Bestseller({
    required this.image,
    required this.rate,
    required this.title,
    required this.description,
    required this.price,
  });
}

List<Bestseller> seller = [
  Bestseller(
    image:
        "lib/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1 (1).png",
    rate: "3.5",
    title: "chair",
    description: "This is a comfortable chair",
    price: "\$150",
  ),
  Bestseller(
    image:
        "lib/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1 (1).png",
    rate: "3.6",
    title: "chair2",
    description: "This is a comfortable chair",
    price: "\$200",
  ),
];
