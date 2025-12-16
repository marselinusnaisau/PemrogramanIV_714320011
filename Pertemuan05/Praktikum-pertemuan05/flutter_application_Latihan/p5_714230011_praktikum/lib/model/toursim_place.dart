class TourismPlace {
  String name;
  String location;
  String description;
  String openDays;
  String openTime;
  String ticketPrice;
  String imageAsset;
  List<String> imageUrls;

  TourismPlace({
    required this.name,
    required this.location,
    required this.description,
    required this.openDays,
    required this.openTime,
    required this.ticketPrice,
    required this.imageAsset,
    required this.imageUrls,
  });
}

final List<TourismPlace> tourismPlaceList = [
  TourismPlace(
    name: 'Ranca Upas',
    location: 'Ciwidey',
    description: 'Area camping dan konservasi rusa di Ciwidey, Bandung.',
    openDays: 'Everyday',
    openTime: '08:00 - 17:00',
    ticketPrice: 'Rp 20.000',
    imageAsset: 'images/OIP (1).jpg',
    imageUrls: [
      'https://www.rancaupas.id/wp-content/uploads/2022/09/DSC05254-2-1024x683.jpg',
      'https://www.rancaupas.id/wp-content/uploads/2023/08/Ranca-Upas-Igloo.jpg',
      'https://awsimages.detik.net.id/community/media/visual/2020/11/11/ranca-upas_169.jpeg?w=1200',
    ],
  ),
  TourismPlace(
    name: 'Observatorium Bosscha',
    location: 'Lembang',
    description: 'Observatorium yang bersejarah untuk pengamatan bintang.',
    openDays: 'Mon - Sun',
    openTime: '09:00 - 16:00',
    ticketPrice: 'Rp 10.000',
    imageAsset: 'images/OIP (2).jpg',
    imageUrls: [
      'https://example.com/bosscha1.jpg',
      'https://example.com/bosscha2.jpg',
    ],
  ),
];
