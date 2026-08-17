import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../repositories/recipe_repository.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/recipe_card.dart';
import '../screens/recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final RecipeRepository repository;

  const HomeScreen({
    super.key,
    required this.repository,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  final List<Recipe> _recipes = [];

  static const int _pageSize = 10;

  int _currentPage = 0;

  bool _isInitialLoading = true;
  bool _isLoadingMore = false;
  bool _hasMore = true;

  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_onScroll);

    _loadInitialRecipes();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialRecipes() async {
    setState(() {
      _isInitialLoading = true;
      _errorMessage = null;
      _currentPage = 0;
      _hasMore = true;
    });

    try {
      final recipes = await widget.repository.getRecipes(
        limit: _pageSize,
        skip: 0,
      );

      if (!mounted) return;

      setState(() {
        _recipes
          ..clear()
          ..addAll(recipes);

        _isInitialLoading = false;
        _hasMore = recipes.length == _pageSize;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isInitialLoading = false;
        _errorMessage = 'Failed to load recipes.';
      });
    }
  }

  Future<void> _loadMoreRecipes() async {
    if (_isLoadingMore || !_hasMore || _isInitialLoading) {
      return;
    }

    setState(() {
      _isLoadingMore = true;
    });

    try {
      final nextPage = _currentPage + 1;

      final recipes = await widget.repository.getRecipes(
        limit: _pageSize,
        skip: nextPage * _pageSize,
      );

      if (!mounted) return;

      setState(() {
        _recipes.addAll(recipes);
        _currentPage = nextPage;
        _isLoadingMore = false;
        _hasMore = recipes.length == _pageSize;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoadingMore = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to load more recipes.'),
        ),
      );
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 300) {
      _loadMoreRecipes();
    }
  }

  Future<void> _refreshRecipes() async {
    try {
      final recipes = await widget.repository.getRecipes(
        limit: _pageSize,
        skip: 0,
      );

      if (!mounted) return;

      setState(() {
        _recipes
          ..clear()
          ..addAll(recipes);

        _currentPage = 0;
        _hasMore = recipes.length == _pageSize;
        _errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to refresh recipes.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe App'),
        centerTitle: true,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isInitialLoading) {
      return const LoadingView();
    }

    if (_errorMessage != null && _recipes.isEmpty) {
      return ErrorView(
        message: _errorMessage!,
        onRetry: _loadInitialRecipes,
      );
    }

    if (_recipes.isEmpty) {
      return const Center(
        child: Text('No recipes found.'),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshRecipes,
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: _recipes.length + 1,
        itemBuilder: (context, index) {
          if (index == _recipes.length) {
            if (_isLoadingMore) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            if (!_hasMore) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: Text('No more recipes'),
                ),
              );
            }

            return const SizedBox.shrink();
          }

          final recipe = _recipes[index];

          return RecipeCard(
            recipe: recipe,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecipeDetailScreen(
                    repository: widget.repository,
                    recipeId: recipe.id,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}