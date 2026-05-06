import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imovies/features/home/logic/cubit/home_movies_cubit.dart';
import 'package:imovies/features/home/presentation/widgets/home_tab.dart';
import 'package:imovies/features/home/presentation/widgets/up_coming_movies_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabBarController;

  @override
  void initState() {
    super.initState();
    _tabBarController = TabController(length: 2, vsync: this);
    context.read<HomeMoviesCubit>().getMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        leading: Icon(Icons.movie, color: Theme.of(context).primaryColor),
        title: Text(
          'IMOVIES',
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.w900,
            fontFamily: 'Oswald',
          ),
        ),

        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications,
              color: Theme.of(context).primaryColorLight,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          TabBar(
            dividerColor: Colors.transparent,
            indicatorColor: Theme.of(context).primaryColor,
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: Theme.of(context).primaryColorLight,
            labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            controller: _tabBarController,
            tabs: [
              Tab(text: 'Movies'),
              Tab(text: 'UpComing'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabBarController,
              children: [
                BlocBuilder<HomeMoviesCubit, HomeMoviesState>(
                  builder: (context, state) {
                    if (state is HomeMoviesLoaded) {
                      return HomeTab(
                        trendingMovies: state.trendingMovies,
                        topRatedMovies: state.topRatedMovies,
                        topRatedEgyptian: state.topRatedEgyptian,
                      );
                    } else {
                      return Center(
                        child: CircularProgressIndicator.adaptive(
                          backgroundColor: Theme.of(context).primaryColor,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Theme.of(context).primaryColorLight,
                          ),
                        ),
                      );
                    }
                  },
                ),
                BlocBuilder<HomeMoviesCubit, HomeMoviesState>(
                  builder: (context, state) {
                    if (state is HomeMoviesLoaded) {
                      return UpComingMoviesTab(
                        upcomingMovies: state.upcomingMovies,
                      );
                    } else {
                      return Center(
                        child: CircularProgressIndicator.adaptive(
                          backgroundColor: Theme.of(context).primaryColor,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Theme.of(context).primaryColorLight,
                          ),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
