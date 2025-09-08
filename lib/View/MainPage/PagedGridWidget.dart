import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:photo_sphere_test_app/Model/FotoModels/FotoResult.dart';
import '../../Model/FotoModels/FotoItem.dart';
import 'package:flutter/cupertino.dart';
import '../../Model/FotoLoader.dart';
import 'package:get_it/get_it.dart';
import 'FotoItemWidget.dart';

class PagedGridWidget extends StatefulWidget {
  @override
  State<PagedGridWidget> createState() => _PagedGridWidgetState();
}

class _PagedGridWidgetState extends State<PagedGridWidget> {
  final PagingController<String, FotoItem> _pagingController = PagingController(
    firstPageKey: '',
  );

  @override
  Widget build(BuildContext context) {
    return PagedGridView(
      pagingController: _pagingController,
      builderDelegate: PagedChildBuilderDelegate<FotoItem>(
        itemBuilder:
            (context, item, index) => FotoItemWidget(item.variants),
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
    );
  }

  Future<void> _fetchPage(String nextToken) async {
    try {
      FotoResult? result = await GetIt.instance<FotoLoader>().load(nextToken);
      if (result != null) {
        if (result.continuationToken != null) {
          _pagingController.appendPage(result.items, result.continuationToken);
        } else {
          _pagingController.appendLastPage(result.items);
        }
      } else {
        _pagingController.error('Something went wrong');
      }
    } catch (error) {
      _pagingController.error = error;
    }
  }
  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((token) => _fetchPage(token));
  }
  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}
