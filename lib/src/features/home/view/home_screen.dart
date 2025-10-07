// Copyright 2022 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';

import '../../../shared/classes/classes.dart';
import '../../../shared/extensions.dart';
import '../../../shared/providers/providers.dart';
import '../../../shared/views/views.dart';
import 'view.dart';
import '../../playlists/view/playlist_songs.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PlaylistsProvider playlistProvider = PlaylistsProvider();
    final List<Playlist> playlists = playlistProvider.playlists;
    final Playlist topSongs = playlistProvider.topSongs;
    final Playlist newReleases = playlistProvider.newReleases;
    final ArtistsProvider artistsProvider = ArtistsProvider();
    final List<Artist> artists = artistsProvider.artists;

    // Define the main content body
    final Widget mainBody = SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            // PADDING MODIFICADO
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Good morning',
                    style: context.displaySmall,
                  ),
                ),
                const SizedBox(width: 20),
                const BrightnessToggle(),
              ],
            ),
          ),
          const HomeHighlight(),
          LayoutBuilder(
            builder: (context, constraints) => HomeArtists(
              artists: artists,
              constraints: constraints,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                // PADDING MODIFICADO
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                child: Text(
                  'Recently played',
                  style: context.headlineSmall,
                ),
              ),
              HomeRecent(playlists: playlists),
            ],
          ),
          // For larger screens, show side-by-side lists.
          if (!Breakpoints.small.isActive(context))
            Padding(
              // PADDING MODIFICADO
              padding: const EdgeInsets.all(15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    flex: 10,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          // PADDING MODIFICADO
                          padding: const EdgeInsets.only(left: 8, bottom: 8),
                          child: Text('Top Songs Today',
                              style: context.titleLarge),
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) => PlaylistSongs(
                            playlist: topSongs,
                            constraints: constraints,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // SIZEDBOX AÑADIDO
                  const SizedBox(width: 25),
                  Flexible(
                    flex: 10,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          // PADDING MODIFICADO
                          padding: const EdgeInsets.only(left: 8, bottom: 8),
                          child:
                              Text('New Releases', style: context.titleLarge),
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) => PlaylistSongs(
                            playlist: newReleases,
                            constraints: constraints,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          // For smaller screens, stack the lists.
          if (Breakpoints.small.isActive(context)) ...[
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Top Songs Today', style: context.titleLarge),
                  const SizedBox(height: 10),
                  LayoutBuilder(
                    builder: (context, constraints) => PlaylistSongs(
                      playlist: topSongs,
                      constraints: constraints,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('New Releases', style: context.titleLarge),
                  const SizedBox(height: 10),
                  LayoutBuilder(
                    builder: (context, constraints) => PlaylistSongs(
                      playlist: newReleases,
                      constraints: constraints,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );

    // Use AdaptiveScaffold for the main layout
    return AdaptiveScaffold(
      // Standard small screen layout with bottom navigation
      smallBody: (_) => mainBody,
      body: (_) => mainBody,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.playlist_add_check),
          label: 'Playlists',
        ),
        NavigationDestination(
          icon: Icon(Icons.people),
          label: 'Artists',
        ),
      ],
    );
  }
}
