import 'package:flutter/material.dart';

class DiseaseCard extends StatelessWidget {

  final Map disease;

  final VoidCallback onTap;

  final bool isFavorite;

  final VoidCallback onFavoriteTap;

  const DiseaseCard({
    super.key,
    required this.disease,
    required this.onTap,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.only(
        bottom: 20,
      ),

      decoration: BoxDecoration(

        borderRadius:
            BorderRadius.circular(28),

        gradient: const LinearGradient(

          colors: [

            Color(0xFF2563EB),

            Color(0xFF3B82F6),
          ],

          begin: Alignment.topLeft,

          end: Alignment.bottomRight,
        ),

        boxShadow: [

          BoxShadow(

            color:
                Colors.blue.withOpacity(0.25),

            blurRadius: 22,

            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Material(

        color: Colors.transparent,

        child: InkWell(

          borderRadius:
              BorderRadius.circular(28),

          onTap: onTap,

          child: Padding(

            padding: const EdgeInsets.all(22),

            child: Row(

              children: [

                Container(

                  padding:
                      const EdgeInsets.all(16),

                  decoration: BoxDecoration(

                    color:
                        Colors.white.withOpacity(
                          0.15,
                        ),

                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  child: const Icon(

                    Icons.medical_services_rounded,

                    color: Colors.white,

                    size: 30,
                  ),
                ),

                const SizedBox(width: 18),

                Expanded(

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Text(

                        disease["disease"],

                        style: const TextStyle(

                          color: Colors.white,

                          fontSize: 21,

                          fontWeight: FontWeight.bold,

                          letterSpacing: -0.4,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(

                        "Tap to view classifications",

                        style: TextStyle(

                          color:
                              Colors.white.withOpacity(
                                0.9,
                              ),

                          fontSize: 14,

                          fontWeight:
                              FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),

                Column(

                  children: [

                    IconButton(

                      onPressed: onFavoriteTap,

                      icon: Icon(

                        isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,

                        color: Colors.white,

                        size: 28,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Container(

                      padding:
                          const EdgeInsets.all(8),

                      decoration: BoxDecoration(

                        color:
                            Colors.white.withOpacity(
                              0.15,
                            ),

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(

                        Icons.arrow_forward_ios_rounded,

                        color: Colors.white,

                        size: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}