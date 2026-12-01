import 'package:material_ui/material_ui.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  static const _galleryImages = <_GalleryImage>[
    _GalleryImage(
      path: 'assets/images/liburan-di-farmhouse.png',
      label: 'Suasana Farm House',
    ),
    _GalleryImage(
      path: 'assets/images/farm-house.png',
      label: 'Farm House Lembang',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wisata Bandung'),
        centerTitle: true,
        backgroundColor: theme.scaffoldBackgroundColor,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _HeroImage(),
                  const SizedBox(height: 24),
                  Text(
                    'Farm House Lembang',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 18,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'Lembang, Kabupaten Bandung Barat',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _InfoItem(
                          icon: Icons.calendar_month_outlined,
                          label: 'Hari buka',
                          value: 'Setiap hari',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _InfoItem(
                          icon: Icons.access_time,
                          label: 'Jam buka',
                          value: '09.00–18.00',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _InfoItem(
                          icon: Icons.confirmation_number_outlined,
                          label: 'Tiket masuk',
                          value: 'Cek lokasi',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Tentang tempat ini',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Farm House Lembang adalah destinasi wisata keluarga '
                    'bernuansa pedesaan Eropa di kawasan sejuk Lembang. '
                    'Pengunjung dapat menikmati bangunan bergaya klasik, '
                    'berfoto, dan menghabiskan waktu bersama keluarga. '
                    'Jam operasional dan harga tiket dapat berubah; '
                    'pastikan memeriksa informasi terbaru sebelum berkunjung.',
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Galeri',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Geser untuk melihat',
                          textAlign: TextAlign.end,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 170,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _galleryImages.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final image = _galleryImages[index];
                        return _GalleryCard(image: image);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        width: double.infinity,
        height: 230,
        child: Image.asset(
          'assets/images/farm-house.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _ImagePlaceholder(
            label: 'Foto utama Farm House Lembang gagal dimuat',
            errorMessage: error.toString(),
            icon: Icons.landscape_outlined,
          ),
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minHeight: 112),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 21),
          const SizedBox(height: 10),
          Text(label, style: theme.textTheme.labelSmall),
          const SizedBox(height: 3),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _GalleryCard extends StatelessWidget {
  const _GalleryCard({required this.image});

  final _GalleryImage image;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: 230,
        child: Image.asset(
          image.path,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _ImagePlaceholder(
            label: '${image.label} gagal dimuat',
            errorMessage: error.toString(),
            icon: Icons.photo_outlined,
          ),
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({
    required this.label,
    required this.icon,
    this.errorMessage,
  });

  final String label;
  final IconData icon;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final errorMessage = this.errorMessage;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colorScheme.primaryContainer, colorScheme.tertiaryContainer],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 42, color: colorScheme.onPrimaryContainer),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge
                    ?.copyWith(color: colorScheme.onPrimaryContainer),
              ),
              if (errorMessage != null) ...[
                const SizedBox(height: 4),
                Text(
                  errorMessage,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: colorScheme.onPrimaryContainer),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GalleryImage {
  const _GalleryImage({required this.path, required this.label});

  final String path;
  final String label;
}
