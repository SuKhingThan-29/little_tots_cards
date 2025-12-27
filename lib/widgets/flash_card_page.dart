import 'dart:async'; // For auto-play feature
import 'package:audioplayers/audioplayers.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../ad_helper.dart';
import '../providers/fruit_list_provider.dart';

class FruitFlashCardPage extends ConsumerStatefulWidget {
  const FruitFlashCardPage({super.key});

  @override
  ConsumerState<FruitFlashCardPage> createState() => _FruitFlashCardPageState();
}

class _FruitFlashCardPageState extends ConsumerState<FruitFlashCardPage>
    with SingleTickerProviderStateMixin {
  late AudioPlayer audioPlayer;
  Timer? autoPlayTimer;
  BannerAd? _bannerAd;
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  void logEvent() {
    analytics.logEvent(
      name: 'fruit_selected',
      parameters: {'fruit_name': 'apple'},
    );
  }

  Future<void> loadAd() async {
    await Future.delayed(
        const Duration(milliseconds: 500)); // Delay before loading
    if (!kIsWeb) {
      BannerAd(
        adUnitId: AdHelper.bannerAdUnitId,
        request: const AdRequest(),
        size: AdSize.banner,
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            if (mounted) {
              setState(() {
                _bannerAd = ad as BannerAd;
              });
            }
          },
          onAdFailedToLoad: (ad, err) {
            ad.dispose();
          },
        ),
      ).load();
    }
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() => loadAd()); // Delay execution slightly

    // ignore: deprecated_member_use
    analytics.setCurrentScreen(screenName: 'FruitFlashCardPage');
    audioPlayer = AudioPlayer();
  }

 

  @override
  void dispose() {
    audioPlayer.dispose(); // Clean up audio player
    autoPlayTimer?.cancel(); // Stop the timer when widget is destroyed
    _bannerAd?.dispose();
    super.dispose();
  }

  // Function to play the sound for the current fruit
  void _playCurrentFruitSound() {
    final currentIndex = ref.read(fruitIndexProvider);
    final fruitList = ref.read(fruitListProvider);
    final currentFruit = fruitList[currentIndex];

    audioPlayer.stop(); // Stop any previously playing sound
    audioPlayer.play(AssetSource(currentFruit.soundPath));
    analytics.setUserProperty(name: 'favorite_fruit', value: currentFruit.name);
  }

  void _stopAutoPlay() {
    audioPlayer.stop();
    autoPlayTimer?.cancel(); //
  }

  // Function to start the auto-play timer
  void _startAutoPlay() {
    autoPlayTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      Future.microtask(() {
        final currentIndex = ref.read(fruitIndexProvider);
      final fruitList = ref.read(fruitListProvider);
      // Move to the next card, or loop back to the first card
      if (currentIndex < fruitList.length - 1) {
        ref.read(fruitIndexProvider.notifier).state++;
      } else {
        ref.read(fruitIndexProvider.notifier).state =
            0; // Loop back to first card
      }
      _playCurrentFruitSound();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(fruitIndexProvider);
    final fruitList = ref.watch(fruitListProvider);
    final currentFruit = fruitList[currentIndex];
    final isPlay = ref.watch(buttonPlayProvider); // Watch the play state

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Column(
                  children: [
                    Container(
                      color: Colors.transparent,
                      child: Image.asset(
                        currentFruit.imagePath,
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height / 2 * 1.6,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      currentFruit.name,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 44,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
                Positioned(
                  left: 20,
                  top: MediaQuery.of(context).size.height / 2 - 30,
                  child: ElevatedButton(
                    onPressed: currentIndex > 0
                        ? () {
                            ref.read(buttonPlayProvider.notifier).state = true;
                            _stopAutoPlay();
                            ref.read(fruitIndexProvider.notifier).state--;
                            _playCurrentFruitSound();
                            // Play sound for previous card
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(16),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_outlined),
                  ),
                ),
                Positioned(
                  right: 20,
                  top: MediaQuery.of(context).size.height / 2 - 30,
                  child: Column(
                    children: [
                      ElevatedButton(
                        onPressed: currentIndex < fruitList.length - 1
                            ? () {
                                ref.read(buttonPlayProvider.notifier).state =
                                    true;
                                _stopAutoPlay();
                                ref.read(fruitIndexProvider.notifier).state++;
                                _playCurrentFruitSound(); // Play sound for next card
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(16),
                        ),
                        child: const Icon(Icons.arrow_forward_ios_outlined),
                      ),
                      const SizedBox(height: 50),
                      ElevatedButton(
                        onPressed: () {
                          if (isPlay) {
                            _playCurrentFruitSound(); // Play the current sound
                            _startAutoPlay();
                            ref.read(buttonPlayProvider.notifier).state = false;
                          } else {
                            _stopAutoPlay(); // Stop auto-play
                            ref.read(buttonPlayProvider.notifier).state = true;
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(16),
                        ),
                        child: Icon(
                          isPlay
                              ? Icons.slow_motion_video_sharp
                              : Icons.pause_circle,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            if (!kIsWeb && _bannerAd != null)
              SizedBox(
                width: _bannerAd!.size.width.toDouble(),
                height: _bannerAd!.size.height.toDouble(),
                child: AdWidget(ad: _bannerAd!),
              ),
          ],
        ),
      ),
    );
  }
}
