import 'package:flutter/material.dart';
import '../../data/data_list_senibudaya.dart';
import 'kategori_page.dart';
import 'detail_konteng_page.dart';

class HomeDashboard extends StatelessWidget {

  const HomeDashboard({super.key, });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "BudayaKita",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),

              // Peta
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple[300],
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Center(
                    child: Image.asset("assets/image/peta.png"),
                  ),
                ),
              ),

              // Kategori
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 8,
                  children: [
                    kategoriChip(context, "Bali"),
                    kategoriChip(context, "Sulawesi"),
                    kategoriChip(context, "Maluku"),
                    kategoriChip(context, "Aceh"),
                    kategoriChip(context, "Papua"),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Konten Populer
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Konten Populer",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: SeniBudaya.length,
                itemBuilder: (context, index) {
                  final budaya = SeniBudaya[index]['nama']!;
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailKontengPage(budaya: SeniBudaya[index]['nama']!, url: SeniBudaya[index]["youtubeUrl"]!, desription: SeniBudaya[index]["description"]!),
                        ),
                      );
                    },
                    child: Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              bottomLeft: Radius.circular(16),
                            ),
                            child: Image.network(
                              SeniBudaya[index]['imageUrl']!,
                              width: 120,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(SeniBudaya[index]['nama']!,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold)),
                                  Text(SeniBudaya[index]['kategori']!),
                                  Text(SeniBudaya[index]['daerah']!),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget kategoriChip(BuildContext context, String kategori) {
    return ActionChip(
      label: Text(kategori),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => KategoriPage(kategori: kategori),
          ),
        );
      },
    );
  }
}
