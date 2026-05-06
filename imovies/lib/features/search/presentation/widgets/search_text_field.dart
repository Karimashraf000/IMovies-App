import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imovies/features/search/logic/cubit/search_screen_cubit.dart';

class SearchTextField extends StatefulWidget {
  const SearchTextField({super.key});

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}


class _SearchTextFieldState extends State<SearchTextField> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  Timer? _debounce;
  bool _hasText = false; 
  
  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      final hasText = _searchController.text.isNotEmpty;
      if (hasText != _hasText) setState(() => _hasText = hasText);
    });
  }

  void onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      context.read<SearchScreenCubit>().searchMovies(query);
    });
  }

  void _clearSearch() {
    _searchController.clear();
    context.read<SearchScreenCubit>().searchMovies('');
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const accentColor = Color(0xFFE9BCB6);

    return TextField(
      controller: _searchController,
      focusNode: _focusNode,
      onChanged: onSearchChanged,
      style: const TextStyle(color: Colors.white, fontSize: 15),
      cursorColor: accentColor,
      decoration: InputDecoration(
        hintText: "Search movies...",
        hintStyle: const TextStyle(color: Color(0xFF8A8A8A), fontSize: 15),
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: Color(0xFF8A8A8A),
          size: 22,
        ),
        suffixIcon: _hasText
            ? IconButton(
                icon: const Icon(
                  Icons.cancel_rounded,
                  color: Color(0xFF8A8A8A),
                  size: 20,
                ),
                onPressed: _clearSearch,
                splashRadius: 18,
              )
            : null, 

        filled: true,
        fillColor: const Color(0xFF1C1C1E),
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: accentColor.withOpacity(0.6),
            width: 1.2,
          ),
        ),
      ),
    );
  }
}
