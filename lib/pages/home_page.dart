import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../services/api_service.dart';
import '../helpers/favorite_manager.dart';
import '../widgets/amiibo_card.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Amiibo> amiiboList = [];
  List<Amiibo> filteredList = [];
  List<Amiibo> favorites = [];
  bool isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> loadData() async {
    final data = await ApiService.fetchAmiibo();
    final fav = await FavoriteManager.loadFavorites();
    setState(() {
      amiiboList = data;
      filteredList = data;
      favorites = fav;
      isLoading = false;
    });
  }

  void search(String query) {
    setState(() {
      filteredList = amiiboList
          .where((a) => a.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  bool isFav(Amiibo a) => favorites.any((f) => f.head == a.head);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isPortrait = size.height > size.width;
    final keyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;
    final isSmallScreen = size.height < 600;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: isPortrait ? kToolbarHeight : 48,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.red[600]!, Colors.red[700]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(isPortrait ? 8 : 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.videogame_asset,
                color: Colors.white,
                size: isPortrait ? 22 : 18,
              ),
            ),
            SizedBox(width: isPortrait ? 12 : 8),
            Text(
              "Nintendo Amiibo",
              style: TextStyle(
                color: Colors.white,
                fontSize: isPortrait ? 20 : 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          if (favorites.isNotEmpty)
            Container(
              margin: EdgeInsets.only(right: isPortrait ? 16 : 12),
              padding: EdgeInsets.symmetric(
                horizontal: isPortrait ? 12 : 8,
                vertical: isPortrait ? 6 : 4,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.favorite,
                    color: Colors.white,
                    size: isPortrait ? 16 : 14,
                  ),
                  SizedBox(width: isPortrait ? 6 : 4),
                  Text(
                    "${favorites.length}",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: isPortrait ? 14 : 12,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      body: isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    color: Colors.red[600],
                    strokeWidth: 3,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Loading Amiibo...",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Search Bar
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.red[600]!, Colors.red[700]!],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  padding: EdgeInsets.fromLTRB(
                    12,
                    isPortrait ? 12 : (keyboardVisible ? 2 : 4),
                    12,
                    isPortrait ? 16 : (keyboardVisible ? 2 : 6),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: "Cari Amiibo...",
                        hintStyle: TextStyle(
                          color: Colors.grey[400],
                          fontSize: isPortrait ? 15 : 13,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.red[600],
                          size: isPortrait ? 24 : 20,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: Icon(
                                  Icons.clear,
                                  color: Colors.grey[600],
                                  size: isPortrait ? 24 : 20,
                                ),
                                onPressed: () {
                                  _searchController.clear();
                                  search('');
                                },
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: isPortrait ? 14 : (keyboardVisible ? 6 : 8),
                        ),
                      ),
                      style: TextStyle(fontSize: isPortrait ? 15 : 13),
                      onChanged: search,
                    ),
                  ),
                ),

                // Info Jumlah Data
                if ((isPortrait || !keyboardVisible) && !isSmallScreen)
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      12,
                      isPortrait ? 16 : 6,
                      12,
                      isPortrait ? 8 : 4,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isPortrait ? 12 : 8,
                              vertical: isPortrait ? 12 : 6,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.blue[400]!, Colors.blue[600]!],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blue.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.apps,
                                  color: Colors.white,
                                  size: isPortrait ? 20 : 16,
                                ),
                                SizedBox(width: isPortrait ? 8 : 6),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Total",
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: isPortrait ? 11 : 9,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "${amiiboList.length}",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: isPortrait ? 18 : 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: isPortrait ? 12 : 8),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isPortrait ? 12 : 8,
                              vertical: isPortrait ? 12 : 6,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.orange[400]!,
                                  Colors.orange[600]!,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.orange.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.visibility,
                                  color: Colors.white,
                                  size: isPortrait ? 20 : 16,
                                ),
                                SizedBox(width: isPortrait ? 8 : 6),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Ditampilkan",
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: isPortrait ? 11 : 9,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "${filteredList.length}",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: isPortrait ? 18 : 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // List Content
                Expanded(
                  child: filteredList.isEmpty
                      ? SingleChildScrollView(
                          child: Container(
                            height: isPortrait ? null : size.height * 0.5,
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(
                                    isPortrait
                                        ? 24
                                        : (keyboardVisible ? 12 : 16),
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.grey[200]!,
                                        Colors.grey[300]!,
                                      ],
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.search_off,
                                    size: isPortrait
                                        ? 48
                                        : (keyboardVisible ? 24 : 32),
                                    color: Colors.grey[500],
                                  ),
                                ),
                                SizedBox(
                                  height: isPortrait
                                      ? 20
                                      : (keyboardVisible ? 8 : 12),
                                ),
                                Text(
                                  "Amiibo tidak ditemukan",
                                  style: TextStyle(
                                    fontSize: isPortrait
                                        ? 18
                                        : (keyboardVisible ? 12 : 14),
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey[700],
                                  ),
                                ),
                                SizedBox(
                                  height: isPortrait
                                      ? 6
                                      : (keyboardVisible ? 2 : 4),
                                ),
                                Text(
                                  "Coba cari dengan kata kunci berbeda",
                                  style: TextStyle(
                                    fontSize: isPortrait
                                        ? 14
                                        : (keyboardVisible ? 10 : 12),
                                    color: Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: EdgeInsets.only(
                            left: 12,
                            right: 12,
                            top: 4,
                            bottom: keyboardVisible && !isPortrait ? 4 : 12,
                          ),
                          itemCount: filteredList.length,
                          itemBuilder: (context, i) {
                            final amiibo = filteredList[i];
                            return Padding(
                              padding: EdgeInsets.only(
                                bottom: isPortrait ? 8 : 6,
                              ),
                              child: AmiiboCard(
                                amiibo: amiibo,
                                isFavorite: isFav(amiibo),
                                onTap: () async {
                                  FocusScope.of(context).unfocus();
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          DetailPage(amiibo: amiibo),
                                    ),
                                  );
                                  loadData();
                                },
                                onFavorite: () async {
                                  await FavoriteManager.toggleFavorite(amiibo);
                                  loadData();
                                },
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
