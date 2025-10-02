import 'dart:ui';

import 'package:anime_watcher/features/details/presentation/controller/details_cubit.dart';
import 'package:anime_watcher/features/details/presentation/widgets/custom_tag_chip.dart';
import 'package:anime_watcher/features/details/presentation/widgets/details_item.dart';
import 'package:anime_watcher/features/details/presentation/widgets/ellipse_painter.dart';
import 'package:anime_watcher/features/supscrition/presentation/screen/subscription_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/colors_constants.dart';
import '../../../../core/constants/images_constants.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});
  static String routeName = '/details';
  @override
  Widget build(BuildContext context) {
    final String id =
        ModalRoute.of(context)?.settings.arguments as String? ?? '1';
    context.read<DetailsCubit>().loadDetails(id);

    return Scaffold(
      backgroundColor: Color(0xff2C1E51),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<DetailsCubit, DetailsState>(
              builder: (context, state) {
                if (state.status == DetailsStatus.loading ||
                    state.status == DetailsStatus.initial) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                if (state.status == DetailsStatus.failure) {
                  return Center(
                    child: Text(
                      state.errorMessage ?? 'Failed to load',
                      style: const TextStyle(color: Colors.white),
                    ),
                  );
                }
                final details = state.details!;
                return Stack(
                  children: [
                    Positioned(
                      top: 494,
                      right: -20,
                      child: CustomPaint(
                        painter: EllipsePainter(),
                        size: Size(
                          200,
                          150,
                        ), // Size of the CustomPaint widget
                      ),
                    ),
                    Positioned(
                      top: 710,
                      left: -20,
                      child: CustomPaint(
                        painter: EllipsePainter(),
                        size: Size(
                          108,
                          118,
                        ), // Size of the CustomPaint widget
                      ),
                    ),
                    Positioned.fill(
                      child: Container(
                        color: Color(
                          0xff2C1E51,
                        ).withValues(alpha: .45),
                      ),
                    ),
                    Positioned.fill(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 50.0,
                          sigmaY: 50.0,
                        ),
                        child: Container(color: Colors.transparent),
                      ),
                    ),

                    Positioned(
                      child: Image(
                        height: 520,
                        width: double.infinity,
                        image:
                            details.backgroundImagePath.startsWith(
                              'http',
                            )
                            ? NetworkImage(
                                details.backgroundImagePath,
                              )
                            : AssetImage(details.backgroundImagePath)
                                  as ImageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // DEMON SLAYER Title Overlay
                    Positioned(
                      // bottom: 100,
                      top: 430,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          height: 145,
                          width: 193,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image:
                                  details.titleImagePath.startsWith(
                                    'http',
                                  )
                                  ? NetworkImage(
                                      details.backgroundImagePath,
                                    )
                                  : AssetImage(
                                          details.backgroundImagePath,
                                        )
                                        as ImageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                          // child: Image(
                          //   image: details.titleImagePath.startsWith('http')
                          //       ? NetworkImage(details.backgroundImagePath)
                          //       : AssetImage(details.backgroundImagePath)
                          //           as ImageProvider,
                          // ),
                        ),
                      ),
                    ),

                    // Genre Tags
                    Positioned(
                      // bottom: 40,
                      top: 595,
                      left: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          // color: Colors.black.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          // spacing: 8,
                          // runSpacing: 8,
                          mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                          children: details.tags
                              .map((t) => CustomTagChip(label: t))
                              .toList(),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 680,
                      left: 20,
                      right: 20,
                      child: Column(
                        children: [
                          Container(
                            height: 1,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Color(0xff747272),
                            ),
                          ),
                          SizedBox(height: 12),
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              DetailsItemWidget(
                                assetName:
                                    ImagesConstants.brownEyeIcon,
                                text: details.viewsText,
                                subText: '',
                              ),
                              DetailsItemWidget(
                                assetName:
                                    ImagesConstants.handClapIcon,
                                text: details.clapsText,
                                subText: '',
                              ),
                              DetailsItemWidget(
                                assetName:
                                    ImagesConstants.seasonsIcon,
                                text: details.seasonsText,
                                subText: '',
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Container(
                            height: 1,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Color(0xff747272),
                            ),
                          ),
                          SizedBox(height: 22),
                          Container(
                            padding: const EdgeInsets.fromLTRB(
                              16,
                              0,
                              16,
                              16,
                            ),
                            child: Row(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  ImagesConstants.flameIcon,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    details.description,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // Description Section

          // Action Buttons
        ],
      ),
      bottomSheet: BottomSheet(
        onClosing: () {},
        builder: (context) {
          return Container(
            // color: ColorsConstants.darkBlue,
            height: 120,
            color: Color(0xff16103C),
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 48,
                    width: 163,
                    decoration: BoxDecoration(
                      color: Color(0xff8D8998).withValues(alpha: .4),
                      borderRadius: BorderRadius.circular(35),
                      // border: Border.all(
                      //   color: ColorsConstants.primaryPurple,
                      //   width: 1,
                      // ),
                    ),
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushNamed(SubscriptionScreen.routeName);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      icon: SvgPicture.asset(
                        ImagesConstants.playButtonIcon,
                      ),
                      label: const Text(
                        'preview',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: ColorsConstants.primaryGradient,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushNamed(SubscriptionScreen.routeName);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      icon: SvgPicture.asset(
                        ImagesConstants.whiteEyeIcon,
                        width: 20,
                        height: 20,
                      ),
                      label: const Text(
                        'Watch Now',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
