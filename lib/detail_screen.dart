import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  static const _galleryImages = [
    'images/farm-house.jpg',
    'images/floating-market.png',
    'images/bosscha.jpg',
    'images/kawah-putih.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Wisata'),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.asset(
                      'images/farm-house.jpg',
                      fit: BoxFit.cover,
                      semanticLabel: 'Bangunan dan taman Farm House Lembang',
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Farm House Lembang',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 18,
                          color: Color(0xFF65736A),
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Lembang, Kabupaten Bandung Barat',
                          style: TextStyle(color: Color(0xFF65736A)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 16,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: _InformationItem(
                              icon: Icons.calendar_month_outlined,
                              label: 'Hari buka',
                              value: 'Setiap hari',
                            ),
                          ),
                          _InformationDivider(),
                          Expanded(
                            child: _InformationItem(
                              icon: Icons.access_time,
                              label: 'Jam operasional',
                              value: '09.00-18.00 WIB',
                            ),
                          ),
                          _InformationDivider(),
                          Expanded(
                            child: _InformationItem(
                              icon: Icons.confirmation_number_outlined,
                              label: 'Tiket masuk',
                              value: 'Rp 35.000',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    Text(
                      'Tentang tempat ini',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Farm House Lembang adalah destinasi wisata keluarga '
                      'bernuansa pedesaan Eropa di kawasan Lembang. Nikmati '
                      'arsitektur khas, taman yang asri, spot foto menarik, '
                      'serta suasana sejuk khas dataran tinggi Bandung.',
                      style: TextStyle(
                        height: 1.6,
                        color: Color(0xFF555D58),
                      ),
                    ),
                    const SizedBox(height: 26),
                    Text(
                      'Galeri wisata Bandung',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 112,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _galleryImages.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          return SizedBox(
                            width: 148,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.asset(
                                _galleryImages[index],
                                fit: BoxFit.cover,
                                semanticLabel: 'Foto wisata Bandung',
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InformationItem extends StatelessWidget {
  const _InformationItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, color: Color(0xFF65736A)),
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _InformationDivider extends StatelessWidget {
  const _InformationDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 54,
      color: const Color(0xFFE7EAE7),
    );
  }
}
