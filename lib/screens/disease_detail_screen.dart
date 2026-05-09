import 'package:flutter/material.dart';

class DiseaseDetailScreen extends StatelessWidget {

  final Map diseaseData;

  const DiseaseDetailScreen({
    super.key,
    required this.diseaseData,
  });

  @override
  Widget build(BuildContext context) {

    final List classes =
        diseaseData["classes"];

    return Scaffold(

      backgroundColor:
          const Color(0xFFF3F6FB),

      appBar: AppBar(

        title: Text(

          diseaseData["disease"],

          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(

        padding: const EdgeInsets.all(20),

        physics:
            const BouncingScrollPhysics(),

        children: [

          Container(

            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(

              borderRadius:
                  BorderRadius.circular(30),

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
                      Colors.blue.withOpacity(
                        0.25,
                      ),

                  blurRadius: 20,

                  offset: const Offset(0, 10),
                ),
              ],
            ),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Row(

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

                        Icons.health_and_safety_rounded,

                        color: Colors.white,

                        size: 34,
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(

                      child: Text(

                        diseaseData["disease"],

                        style: const TextStyle(

                          color: Colors.white,

                          fontSize: 28,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Text(

                  "${classes.length} Drug Classifications",

                  style: TextStyle(

                    color:
                        Colors.white.withOpacity(
                          0.95,
                        ),

                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          ...List.generate(

            classes.length,

            (index) {

              final drugClass =
                  classes[index];

              return Container(

                margin:
                    const EdgeInsets.only(
                      bottom: 20,
                    ),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(26),

                  boxShadow: [

                    BoxShadow(

                      color:
                          Colors.black.withOpacity(
                            0.05,
                          ),

                      blurRadius: 16,

                      offset:
                          const Offset(0, 6),
                    ),
                  ],
                ),

                child: ExpansionTile(

                  tilePadding:
                      const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 10,
                      ),

                  childrenPadding:
                      const EdgeInsets.only(
                        bottom: 18,
                      ),

                  shape:
                      RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                              26,
                            ),
                      ),

                  collapsedShape:
                      RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                              26,
                            ),
                      ),

                  leading: Container(

                    padding:
                        const EdgeInsets.all(12),

                    decoration: BoxDecoration(

                      color:
                          const Color(0xFFE0ECFF),

                      borderRadius:
                          BorderRadius.circular(
                            16,
                          ),
                    ),

                    child: const Icon(

                      Icons.medication_rounded,

                      color:
                          Color(0xFF2563EB),
                    ),
                  ),

                  title: Text(

                    drugClass["class_name"],

                    style: const TextStyle(

                      fontWeight:
                          FontWeight.bold,

                      fontSize: 18,
                    ),
                  ),

                  children: [

                    if (drugClass["subclasses"] != null)

                      ...List.generate(

                        drugClass["subclasses"]
                            .length,

                        (subIndex) {

                          final subclass =
                              drugClass["subclasses"][subIndex];

                          return Padding(

                            padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 8,
                                ),

                            child: Container(

                              decoration: BoxDecoration(

                                color:
                                    const Color(
                                      0xFFF6F9FF,
                                    ),

                                borderRadius:
                                    BorderRadius.circular(
                                      20,
                                    ),
                              ),

                              child: ExpansionTile(

                                tilePadding:
                                    const EdgeInsets.symmetric(
                                      horizontal: 18,
                                    ),

                                childrenPadding:
                                    const EdgeInsets.only(
                                      bottom: 10,
                                    ),

                                title: Text(

                                  subclass["subclass_name"],

                                  style: const TextStyle(
                                    fontWeight:
                                        FontWeight.w600,
                                  ),
                                ),

                                children:

                                    List.generate(

                                      subclass["drugs"]
                                          .length,

                                      (drugIndex) {

                                        return Container(

                                          margin:
                                              const EdgeInsets.symmetric(
                                                horizontal: 14,
                                                vertical: 6,
                                              ),

                                          padding:
                                              const EdgeInsets.all(
                                                14,
                                              ),

                                          decoration: BoxDecoration(

                                            color:
                                                Colors.white,

                                            borderRadius:
                                                BorderRadius.circular(
                                                  16,
                                                ),
                                          ),

                                          child: Row(

                                            children: [

                                              Container(

                                                padding:
                                                    const EdgeInsets.all(
                                                      10,
                                                    ),

                                                decoration: BoxDecoration(

                                                  color:
                                                      const Color(
                                                        0xFFE0ECFF,
                                                      ),

                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        12,
                                                      ),
                                                ),

                                                child: const Icon(

                                                  Icons.medication,

                                                  color:
                                                      Color(
                                                        0xFF2563EB,
                                                      ),
                                                ),
                                              ),

                                              const SizedBox(
                                                width: 14,
                                              ),

                                              Expanded(

                                                child: Text(

                                                  subclass["drugs"][drugIndex],

                                                  style:
                                                      const TextStyle(
                                                        fontSize:
                                                            15,
                                                        fontWeight:
                                                            FontWeight
                                                                .w500,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                              ),
                            ),
                          );
                        },
                      ),

                    if (drugClass["drugs"] != null)

                      ...List.generate(

                        drugClass["drugs"]
                            .length,

                        (drugIndex) {

                          return Container(

                            margin:
                                const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 8,
                                ),

                            padding:
                                const EdgeInsets.all(
                                  16,
                                ),

                            decoration: BoxDecoration(

                              color:
                                  const Color(
                                    0xFFF6F9FF,
                                  ),

                              borderRadius:
                                  BorderRadius.circular(
                                    18,
                                  ),
                            ),

                            child: Row(

                              children: [

                                Container(

                                  padding:
                                      const EdgeInsets.all(
                                        10,
                                      ),

                                  decoration: BoxDecoration(

                                    color:
                                        const Color(
                                          0xFFE0ECFF,
                                        ),

                                    borderRadius:
                                        BorderRadius.circular(
                                          12,
                                        ),
                                  ),

                                  child: const Icon(

                                    Icons.medication_rounded,

                                    color:
                                        Color(0xFF2563EB),
                                  ),
                                ),

                                const SizedBox(
                                  width: 14,
                                ),

                                Expanded(

                                  child: Text(

                                    drugClass["drugs"][drugIndex],

                                    style:
                                        const TextStyle(
                                          fontSize: 15,
                                          fontWeight:
                                              FontWeight
                                                  .w500,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}