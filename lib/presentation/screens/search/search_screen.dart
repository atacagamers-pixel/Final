// ════════════════════════════════════════════════════════════
// search_screen.dart
// ════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_theme.dart';
import '../../../injection_container.dart';
import '../../bloc/search/search_bloc.dart';
import '../../widgets/place_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focusNode.requestFocus());
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocProvider(
      create: (_) => sl<SearchBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: BlocBuilder<SearchBloc, SearchState>(
            builder: (context, state) => TextField(
              controller: _controller,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: l10n.searchHint,
                border: InputBorder.none,
                filled: false,
                suffixIcon: state is! SearchInitial
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _controller.clear();
                          context.read<SearchBloc>().add(const ClearSearch());
                        },
                      )
                    : null,
              ),
              onChanged: (q) => context
                  .read<SearchBloc>()
                  .add(SearchQueryChanged(q)),
            ),
          ),
        ),
        body: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            if (state is SearchInitial) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🔍', style: TextStyle(fontSize: 56)),
                    const SizedBox(height: 12),
                    Text(l10n.searchHint,
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              );
            }
            if (state is SearchLoading) {
              return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary));
            }
            if (state is SearchEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('😕', style: TextStyle(fontSize: 56)),
                    const SizedBox(height: 12),
                    Text(l10n.noResults,
                        style: Theme.of(context).textTheme.headlineMedium),
                    Text('"${state.query}"',
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              );
            }
            if (state is SearchLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: state.results.length,
                itemBuilder: (_, i) =>
                    PlaceCard(place: state.results[i], isGridView: false),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}

