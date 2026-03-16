class Wisata {
  final String nama;
  final String gambar;

  Wisata({
    required this.nama,
    required this.gambar,
  });
}

final List<Wisata> wisataList = [
  Wisata(
    nama: 'Pura Ulun',
    gambar: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4',
  ),
  Wisata(
    nama: 'Diamond Beach',
    gambar: 'https://images.unsplash.com/photo-1573790387438-4da905039392',
  ),
  Wisata(
    nama: 'Borobudur',
    gambar: 'https://images.unsplash.com/photo-1596402184320-417e7178b2cd',
  ),
  Wisata(
    nama: 'Raja Ampat',
    gambar: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
  ),
];