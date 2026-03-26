import 'package:flutter/material.dart';
import 'package:music_app/data/repositories/artists/artist_repository.dart';
import 'package:music_app/data/repositories/songs/song_repository.dart';
import 'package:music_app/ui/screens/library/view_model/library_view_model.dart';
import 'package:music_app/ui/screens/library/widgets/library_content.dart';
import 'package:music_app/ui/states/player_state.dart';
import 'package:provider/provider.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LibraryViewModel(
        playerState: context.read<PlayerState>(),
        songRepository: context.read<SongRepository>(),
        artistRepository: context.read<ArtistRepository>()
      ),
      child: LibraryContent(),
    );
  }
}
