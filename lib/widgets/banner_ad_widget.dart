
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? banner;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (banner == null) {
      loadAd();
    }
  }

  Future<void> loadAd() async {
    final size =
        await AdSize.getLargeAnchoredAdaptiveBannerAdSize(
      MediaQuery.sizeOf(context).width.truncate(),
    );

    if (!mounted || size == null) return;

    final ad = BannerAd(
      adUnitId: 'ca-app-pub-4619081499678754/4456202326',
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (!mounted) {
            ad.dispose();
            return;
          }

          setState(() => banner = ad as BannerAd);
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('Ad failed: $error');
          ad.dispose();
        },
      ),
    );

    ad.load();
  }

  @override
  Widget build(BuildContext context) {
    if (banner == null) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: banner!.size.width.toDouble(),
      height: banner!.size.height.toDouble(),
      child: AdWidget(ad: banner!),
    );
  }

  @override
  void dispose() {
    banner?.dispose();
    super.dispose();
  }
}
