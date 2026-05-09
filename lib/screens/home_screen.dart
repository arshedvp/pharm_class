import 'package:flutter/material.dart';

import '../services/disease_service.dart';
import '../services/favorites_service.dart';

import '../widgets/disease_card.dart';

import 'disease_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List diseases = [];

  List filteredDiseases = [];

  List<String> favoriteDiseases = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadDiseases();
    loadFavorites();
  }

  Future<void> loadDiseases() async {

    final data =
        await DiseaseService.loadDiseases();

    setState(() {

      diseases = data;

      filteredDiseases = data;

      isLoading = false;
    });
  }

  Future<void> loadFavorites() async {

    final favorites =
        await FavoritesService.getFavorites();

    setState(() {
      favoriteDiseases = favorites;
    });
  }

  Future<void> toggleFavorite(
      String diseaseName) async {

    await FavoritesService.toggleFavorite(
      diseaseName,
    );

    loadFavorites();
  }

  void searchDisease(String query) {

    final results = diseases.where((disease) {

      final diseaseName =
          disease["disease"]
              .toString()
              .toLowerCase();

      return diseaseName.contains(
        query.toLowerCase(),
      );

    }).toList();

    setState(() {
      filteredDiseases = results;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 10),

              const Text(

                "PharmClass",

                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
              ),

              const SizedBox(height: 8),

              Text(

                "Offline pharmacology reference",

                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade700,
                ),
              ),

              const SizedBox(height: 28),

              Container(

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(24),

                  boxShadow: [

                    BoxShadow(

                      color:
                          Colors.black.withOpacity(
                            0.05,
                          ),

                      blurRadius: 20,

                      offset: const Offset(0, 6),
                    ),
                  ],
                ),

                child: TextField(

                  onChanged: searchDisease,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),

                  decoration: InputDecoration(

                    hintText: "Search diseases...",

                    hintStyle: TextStyle(
                      color: Colors.grey.shade500,
                    ),

                    prefixIcon: const Icon(
                      Icons.search_rounded,
                    ),

                    border: InputBorder.none,

                    contentPadding:
                        const EdgeInsets.symmetric(
                          vertical: 20,
                        ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              if (isLoading)

                const Expanded(

                  child: Center(
                    child:
                        CircularProgressIndicator(),
                  ),
                )

              else if (filteredDiseases.isEmpty)

                Expanded(

                  child: Center(

                    child: Column(

                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        Icon(
                          Icons.search_off_rounded,
                          size: 80,
                          color: Colors.grey.shade400,
                        ),

                        const SizedBox(height: 16),

                        Text(

                          "No diseases found",

                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                                FontWeight.w600,
                            color:
                                Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                )

              else

                Expanded(

                  child: ListView.builder(

                    physics:
                        const BouncingScrollPhysics(),

                    itemCount:
                        filteredDiseases.length,

                    itemBuilder:
                        (context, index) {

                      final disease =
                          filteredDiseases[index];

                      return DiseaseCard(

                        disease: disease,

                        isFavorite:
                            favoriteDiseases.contains(
                              disease["disease"],
                            ),

                        onFavoriteTap: () {

                          toggleFavorite(
                            disease["disease"],
                          );
                        },

                        onTap: () {

                          Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder: (_) =>
                                  DiseaseDetailScreen(
                                    diseaseData:
                                        disease,
                                  ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}