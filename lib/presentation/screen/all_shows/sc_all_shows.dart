import 'package:bookitnow/model/entity/entity_enum.dart';
import 'package:bookitnow/model/repo/repo.dart';
import 'package:bookitnow/presentation/screen/all_shows/barrel_all_shows.dart';
import 'package:bookitnow/presentation/screen/all_shows/bloc/bloc.dart';
import 'package:bookitnow/utils/my_const/FONT_CONST.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllShowsScreen extends StatefulWidget {
  const AllShowsScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AllShowsScreenState createState() => _AllShowsScreenState();
}

class _AllShowsScreenState extends State<AllShowsScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocProvider<AllShowsBloc>(
          create: (context) => AllShowsBloc(
            showRepository: RepositoryProvider.of<ShowRepository>(context),
          )..add(OpenScreen()),
          child: Column(
            children: <Widget>[
              WidgetAllShowsToolbar(),
              Expanded(child: _buildContent()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return BlocConsumer<AllShowsBloc, AllShowsState>(
      listenWhen: (previous, current) => current is OpenSortOption,
      listener: (context, state) {
        if (state is OpenSortOption) {
          _openSortByOptions(context, state.showSortBy);
        }
      },
      buildWhen: (previous, current) =>
          current is! UpdateToolbarState && current is! OpenSortOption,
      builder: (context, state) {
        if (state is DisplayListShows) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.msg != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(state.msg!, style: FONT_CONST.REGULAR_GRAY4_14),
              ),
            );
          }

          if (state.meta != null) {
            return WidgetShowGallery(meta: state.meta!);
          }

          return const SizedBox.shrink();
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Future<void> _openSortByOptions(
      BuildContext context, SHOW_SORT_BY showSortBy) async {
    final selectedSort = await showDialog<SHOW_SORT_BY>(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Sort by'),
          children: <Widget>[
            SimpleDialogOption(
              child: RadioGroup<SHOW_SORT_BY>(
  groupValue: showSortBy,
  onChanged: (SHOW_SORT_BY? value) {
    if (value != null) {
      setState(() {
        showSortBy = value;
      });
    }
  },
  child: Column(
    children: <Widget>[
      RadioListTile<SHOW_SORT_BY>(
        title: Text('Rating', style: FONT_CONST.REGULAR_BLACK2_14),
        value: SHOW_SORT_BY.RATING,
      ),
      RadioListTile<SHOW_SORT_BY>(
        title: Text('Name', style: FONT_CONST.REGULAR_BLACK2_14),
        value: SHOW_SORT_BY.NAME,
      ),
    ],
  ),
),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context, null);
              },
              child: Text('Cancel', style: FONT_CONST.REGULAR_BLACK2_14.copyWith(color: Colors.red),
            ),
        ),],
        );
            
      },
    );

    if (selectedSort != null) {
      // ignore: use_build_context_synchronously
      BlocProvider.of<AllShowsBloc>(context).add(SortByChanged(selectedSort));
    }
  }
}
