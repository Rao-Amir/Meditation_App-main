import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:meditation_app/pages/songboard.dart';
import '../widgets/meditation_card.dart';
import '../utils/utils.dart';
import '../utils/assets.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late BannerAd _bannerAd;
  bool _isBannerLoaded = false;
  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;

  @override
  void initState() {
    super.initState();

    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-3940256099942544/6300978111',
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (_) {
          setState(() {
            _isBannerLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
        },
      ),
    );

    _bannerAd.load();
    _loadInterstitialAd();
    _loadRewardedAd();
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (LoadAdError error) {
          _interstitialAd = null;
        },
      ),
    );
  }

  void _loadRewardedAd() {
    RewardedAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/5224354917',
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
        },
        onAdFailedToLoad: (LoadAdError error) {
          _rewardedAd = null;
        },
      ),
    );
  }

  void _showInterstitialAd(VoidCallback onComplete) {
    if (_interstitialAd != null) {
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _loadInterstitialAd();
          onComplete();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _loadInterstitialAd();
          onComplete();
        },
      );
      _interstitialAd!.show();
    } else {
      onComplete();
    }
  }

  void _showRewardedAd(VoidCallback onComplete) {
    if (_rewardedAd != null) {
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _loadRewardedAd();
          onComplete();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _loadRewardedAd();
          onComplete();
        },
      );
      _rewardedAd!.show(onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
        // User earned the reward
      });
    } else {
      onComplete();
    }
  }

  @override
  void dispose() {
    _bannerAd.dispose();
    _interstitialAd?.dispose();
    _rewardedAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    child: const Icon(
                      Icons.arrow_back,
                      size: 30,
                      color: Colors.deepPurple,
                    ),
                    onTap: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Hey Sweetie!",
                    style: kLargeTextStyle,
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.only(top: 30, bottom: 30),
                child: Text(
                  "What's your mood today?",
                  style: kMeduimTextStyle,
                ),
              ),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 30,
                  children: [
                    MeditationCard(
                      title: kMeditateTitle,
                      description: kMeditateSubtitle,
                      image: kMeditateImageSource,
                      onPressed: () {
                        _showInterstitialAd(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SongBoard(
                                musicName: kMeditateTitle,
                                imageSource: kMeditateImageSource,
                                musicSource: kMeditateMusicSource,
                              ),
                            ),
                          );
                        });
                      },
                    ),
                    MeditationCard(
                      title: kRelaxTitle,
                      description: kRelaxSubtitle,
                      image: kRelaxImageSource,
                      onPressed: () {
                        _showRewardedAd(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SongBoard(
                                musicName: kRelaxTitle,
                                imageSource: kRelaxImageSource,
                                musicSource: kRelaxMusicSource,
                              ),
                            ),
                          );
                        });
                      },
                    ),
                    MeditationCard(
                      title: kBrainTitle,
                      description: kBrainSubtitle,
                      image: kBrainImageSource,
                      onPressed: () {
                        _showInterstitialAd(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SongBoard(
                                musicName: kBrainTitle,
                                imageSource: kBrainImageSource,
                                musicSource: kBrainMusicSource,
                              ),
                            ),
                          );
                        });
                      },
                    ),
                    MeditationCard(
                      title: kStudyTitle,
                      description: kStudySubtitle,
                      image: kStudyImageSource,
                      onPressed: () {
                        _showRewardedAd(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SongBoard(
                                musicName: kStudyTitle,
                                imageSource: kStudyImageSource,
                                musicSource: kStudyMusicSource,
                              ),
                            ),
                          );
                        });
                      },
                    ),
                    MeditationCard(
                      title: kSleepTitle,
                      description: kSleepSubtitle,
                      image: kSleepImageSource,
                      onPressed: () {
                        _showInterstitialAd(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SongBoard(
                                musicName: kSleepTitle,
                                imageSource: kSleepImageSource,
                                musicSource: kSleepMusicSource,
                              ),
                            ),
                          );
                        });
                      },
                    ),
                    MeditationCard(
                      title: kFocusTitle,
                      description: kFocusSubtitle,
                      image: kFocusImageSource,
                      onPressed: () {
                        _showRewardedAd(() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SongBoard(
                                musicName: kFocusTitle,
                                imageSource: kFocusImageSource,
                                musicSource: kFocusMusicSource,
                              ),
                            ),
                          );
                        });
                      },
                    ),
                  ],
                ),
              ),
              if (_isBannerLoaded)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Container(
                    alignment: Alignment.center,
                    width: _bannerAd.size.width.toDouble(),
                    height: _bannerAd.size.height.toDouble(),
                    child: AdWidget(ad: _bannerAd),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
