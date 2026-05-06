import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imovies/features/home/data/repositories/home_repository.dart';
import 'package:imovies/features/home/data/web_services/home_api_service.dart';
import 'package:imovies/features/home/logic/cubit/home_movies_cubit.dart';
import 'package:imovies/features/home/presentation/screens/home_screen.dart';
import 'package:imovies/features/search/data/repositories/search_repository.dart';
import 'package:imovies/features/search/data/web_services/search_api_service.dart';
import 'package:imovies/features/search/logic/cubit/search_screen_cubit.dart'
    show SearchScreenCubit;
import 'package:imovies/features/search/presentation/screens/search_screen.dart';
import 'package:imovies/features/watchlist/data/watchlist_repository.dart';
import 'package:imovies/features/watchlist/logic/watchlist_cubit.dart';
import 'package:imovies/features/watchlist/presentation/screen/watchlist_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class PersistenBottomNavBar extends StatelessWidget {
  const PersistenBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      tabs: [
        PersistentTabConfig(
          screen: BlocProvider(
            create: (context) =>
                WatchlistCubit(WatchlistRepository())..loadWatchlist(),
            child: BlocProvider(
              create: (context) =>
                  HomeMoviesCubit(HomeRepository(HomeApiService())),
              child: const HomeScreen(),
            ),
          ),
          item: ItemConfig(
            icon: Icon(Icons.home),
            title: "Home",
            activeForegroundColor: Colors.white,
            inactiveForegroundColor: Theme.of(context).primaryColorLight,
            activeColorSecondary: Theme.of(context).primaryColor,
          ),
        ),
        PersistentTabConfig(
          screen: BlocProvider(
            create: (context) => SearchScreenCubit(
              searchRepository: SearchRepository(SearchApiService()),
            ),
            child: const SearchScreen(),
          ),
          item: ItemConfig(
            icon: Icon(Icons.search),
            title: "Search",
            activeForegroundColor: Colors.white,
            inactiveForegroundColor: Theme.of(context).primaryColorLight,
            activeColorSecondary: Theme.of(context).primaryColor,
          ),
        ),
        PersistentTabConfig(
          screen: BlocProvider(
            create: (context) =>
                WatchlistCubit(WatchlistRepository())..loadWatchlist(),
            child: const WatchlistScreen(),
          ),
          item: ItemConfig(
            icon: Icon(Icons.bookmark),
            title: "WatchList",
            activeForegroundColor: Colors.white,
            inactiveForegroundColor: Theme.of(context).primaryColorLight,
            activeColorSecondary: Theme.of(context).primaryColor,
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) => Style5BottomNavBar(
        navBarConfig: navBarConfig,
        navBarDecoration: NavBarDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
        ),
      ),
    );
  }
}
