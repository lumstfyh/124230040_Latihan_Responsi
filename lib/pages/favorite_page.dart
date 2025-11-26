import 'package:flutter/material.dart';
import '../helpers/favorite_manager.dart';
import '../widgets/amiibo_card.dart';
import '../models/amiibo_model.dart';
import 'detail_page.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  List<Amiibo> favorites = [];

  @override
  void initState() {
    super.initState();
    loadFav();
  }

  Future<void> loadFav() async {
    favorites = await FavoriteManager.loadFavorites();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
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
                Icons.favorite,
                color: Colors.white,
                size: isPortrait ? 22 : 18,
              ),
            ),
            SizedBox(width: isPortrait ? 12 : 8),
            Text(
              "Favorit Saya",
              style: TextStyle(
                color: Colors.white,
                fontSize: isPortrait ? 20 : 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Stats Card
          Container(
            width: double.infinity,
            margin: EdgeInsets.all(isPortrait ? 16 : 8),
            padding: EdgeInsets.symmetric(
              horizontal: isPortrait ? 20 : 12,
              vertical: isPortrait ? 16 : 8,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange[400]!, Colors.orange[600]!],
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
                  Icons.favorite,
                  color: Colors.white,
                  size: isPortrait ? 24 : 18,
                ),
                SizedBox(width: isPortrait ? 12 : 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Total Favorit",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: isPortrait ? 13 : 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "${favorites.length} Amiibo",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isPortrait ? 20 : 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: favorites.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.all(isPortrait ? 24 : 16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.grey[200]!, Colors.grey[300]!],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.favorite_border,
                            size: isPortrait ? 48 : 32,
                            color: Colors.grey[500],
                          ),
                        ),
                        SizedBox(height: isPortrait ? 20 : 12),
                        Text(
                          "Belum ada favorit",
                          style: TextStyle(
                            fontSize: isPortrait ? 18 : 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                        SizedBox(height: isPortrait ? 6 : 4),
                        Text(
                          "Tambahkan Amiibo favorit anda!",
                          style: TextStyle(
                            fontSize: isPortrait ? 14 : 11,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: [
                      // Instruksi
                      if (isPortrait)
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue[200]!),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: Colors.blue[700],
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  "Klik ikon hati atau swipe ke kiri untuk menghapus",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.blue[900],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      SizedBox(height: isPortrait ? 12 : 4),

                      // List
                      Expanded(
                        child: ListView.builder(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 0,
                          ),
                          itemCount: favorites.length,
                          itemBuilder: (_, i) {
                            final a = favorites[i];
                            return Padding(
                              padding: EdgeInsets.only(
                                bottom: isPortrait ? 8 : 4,
                              ),
                              child: Dismissible(
                                key: Key(a.head),
                                direction: DismissDirection.endToStart,
                                background: Container(
                                  alignment: Alignment.centerRight,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isPortrait ? 20 : 12,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.red[400]!,
                                        Colors.red[600]!,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.delete,
                                        color: Colors.white,
                                        size: isPortrait ? 32 : 24,
                                      ),
                                      if (isPortrait) ...[
                                        const SizedBox(height: 4),
                                        const Text(
                                          "Hapus",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                onDismissed: (_) async {
                                  await FavoriteManager.toggleFavorite(a);
                                  loadFav();
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Row(
                                          children: [
                                            const Icon(
                                              Icons.check_circle,
                                              color: Colors.white,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                "${a.name} dihapus dari favorit",
                                              ),
                                            ),
                                          ],
                                        ),
                                        backgroundColor: Colors.green[600],
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: AmiiboCard(
                                  amiibo: a,
                                  isFavorite: true,
                                  onFavorite: () async {
                                    await FavoriteManager.toggleFavorite(a);
                                    loadFav();
                                    if (mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Row(
                                            children: [
                                              const Icon(
                                                Icons.check_circle,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  "${a.name} dihapus dari favorit",
                                                ),
                                              ),
                                            ],
                                          ),
                                          backgroundColor: Colors.green[600],
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          duration: const Duration(seconds: 2),
                                        ),
                                      );
                                    }
                                  },
                                  onTap: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => DetailPage(amiibo: a),
                                      ),
                                    );
                                    loadFav();
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
