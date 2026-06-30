class Chairs {
  final String image;
  final String rate;
  final String title;
  final String description;
  final String price;
  Chairs({
    required this.image,
    required this.rate,
    required this.title,
    required this.description,
    required this.price,
  });
}

List<Chairs> tables = [
  Chairs(
    image: 'lib/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1.png',
    rate: '4.5',
    title: 'Chair 1',
    description: 'This is a comfortable chair ',
    price: '\$100',
  ),
  Chairs(
    image: 'lib/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1.png',
    rate: '4.0',
    title: 'Chair 2',
    description: 'This is a stylish chair for your office.',
    price: '\$150',
  ),
  Chairs(
    image: 'lib/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1.png',
    rate: '4.8',
    title: 'Chair 3',
    description: 'This is a modern chair for your bedroom.',
    price: '\$200',
  ),
];
