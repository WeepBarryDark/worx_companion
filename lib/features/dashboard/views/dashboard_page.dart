import 'package:flutter/material.dart';
import 'package:worx_companion/core/responsive/context_extension.dart';
import 'package:worx_companion/features/dashboard/controllers/dashboard_controller.dart';
import 'package:worx_companion/features/dashboard/widgets/site_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _searchCtrl = TextEditingController();
  final _controller  = DashboardController();
  
  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( 
        //leading: Text("here to test"),
        automaticallyImplyLeading: false,
        actions: context.isMedium
          ? [Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: SizedBox(
                    width: context.isLarge ? 360 : context.width * 0.42,
                    child: _buildSearchField(),
                  ),
                ),
            ]
          : null,
      ),
      body: Column(
        children: [
          // put search on top
          if(!context.isMedium)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child:  _buildSearchField(),
            ),
          //filter active + search  
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                FilterChip(label: const Text('Active Only'), selected: _controller.showActiveOnly, onSelected: (v) => setState(() => _controller.toggleActiveFilter(v))),
                const SizedBox(width: 8),
                if(_controller.searchQuery.isNotEmpty)
                  Chip(label: Text('Search: ${_controller.searchQuery}'), onDeleted: () {_searchCtrl.clear(); setState(() => _controller.clearSearch());},),
              ],
            ),
          ),
          //--------------------------------
          Expanded(
            child: ListView.separated(itemCount: _controller.filtered.length, separatorBuilder: (_, __) => const SizedBox(height: 4), itemBuilder:  (_, i) {final site = _controller.filtered[i]; return SiteCard(site: site, wide: context.isLarge);}),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSearchField(){
    return TextField(
      controller: _searchCtrl,
      textInputAction: TextInputAction.search,
      onChanged: (q) => setState(() => _controller.updateSearch(q)),
      onSubmitted: (q) => setState(() => _controller.updateSearch(q)),
      decoration: const InputDecoration(
        hintText: 'Search',
        prefixIcon: Icon(Icons.search),
      ),
    );
  }
}

