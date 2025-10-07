// Copyright 2022 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';

import '../../../shared/classes/classes.dart';
import '../../../shared/extensions.dart';

class HomeArtists extends StatelessWidget {
  const HomeArtists({
    super.key,
    required this.artists,
    required this.constraints,
  });

  final List<Artist> artists;
  final BoxConstraints constraints;

  @override
  Widget build(BuildContext context) {
    // The artists list is constrained to a max height of 220.
    // The list items are constrained to a max width of 150.
    final double listHeight = constraints.maxHeight < 220
        ? constraints.maxHeight
        : 220;
    final double itemWidth = constraints.maxWidth < 150
        ? constraints.maxWidth
        : 150;

    return SizedBox(
      height: listHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: artists.length,
        itemBuilder: (BuildContext context, int index) {
          final Artist artist = artists[index];
          return Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(
              width: itemWidth,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: itemWidth / 2.5,
                    backgroundImage: AssetImage(
                      artist.image.image,
                    ), // ¡¡CÓDIGO FINAL Y CORRECTO!!
                  ),
                  const SizedBox(height: 10),
                  Text(
                    artist.name,
                    style: context.labelLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
