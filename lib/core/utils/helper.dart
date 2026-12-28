import 'package:flutter/material.dart';
import 'package:raff_app/core/extensions/context_extensions.dart';

import '../../features/Items/data/models/items_model.dart';
import '../routers/routers_constants.dart';

abstract class Helper {
  ///* Helper method to get the localized category name based on the category name and context
  static String categoryNameLocalisationHelper(String categoryName, BuildContext ctx) =>
      switch (categoryName) {
        'movies' || 'Movies' => ctx.l10n.category_movies,
        'games' || 'Games' => ctx.l10n.category_games,
        'anime' || 'Anime' => ctx.l10n.category_anime,
        _ => '',
      };

  ///* Helper method to get the route for a specific category page based on the category name
  static String categoryPageRouteHelper(String categoryName) => switch (categoryName) {
    'movies' || 'Movies' => Routers.movies,
    'games' || 'Games' => Routers.games,
    'anime' || 'Anime' => Routers.anime,
    _ => '',
  };

  ///* Helper method to get the list of item statuses based on the category type and context
  static List<String> itemsStatusHelper(ItemType type, BuildContext ctx) => switch (type) {
    .movies => [
      ctx.l10n.movie_status_backlog,
      ctx.l10n.movie_status_watching,
      ctx.l10n.movie_status_watched,
      ctx.l10n.movie_status_dropped,
    ],
    .games => [
      ctx.l10n.game_status_backlog,
      ctx.l10n.game_status_playing,
      ctx.l10n.game_status_played,
      ctx.l10n.game_status_dropped,
    ],
    .anime => [
      ctx.l10n.movie_status_backlog,
      ctx.l10n.movie_status_watching,
      ctx.l10n.movie_status_watched,
      ctx.l10n.movie_status_dropped,
    ],
    _ => [],
  };

  ///* Helper method to get the localized category name based on the category type and context
  static String categoryTypeLocalisationHelper(ItemType type, BuildContext ctx) => switch (type) {
    .movies => ctx.l10n.category_movies,
    .games => ctx.l10n.category_games,
    .anime => ctx.l10n.category_anime,
    _ => '',
  };

  ///* Helper method to get the localized category name based on the category type and context
  static String categoryCountLocalisationHelper(ItemType type, BuildContext ctx, int count) =>
      switch (type) {
        .movies => ctx.l10n.movies_count(count),
        .games => ctx.l10n.games_count(count),
        _ => '',
      };
}
