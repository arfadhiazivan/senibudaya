import 'package:budaya/data/data_list_senibudaya.dart';
import 'package:budaya/presentation/screen/detail_konteng_page.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class KategoriPage extends StatelessWidget {
  final String kategori;
  const KategoriPage({super.key, required this.kategori});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      appBar: AppBar(
        title: Text("Tarian & Alat Musik $kategori"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        itemCount: SeniBudaya.length,
        itemBuilder: (context, index) {
          final budaya = SeniBudaya[index]['nama']!;
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailKontengPage(budaya: SeniBudaya[index]['nama']!, url: SeniBudaya[index]['url']!, desription: SeniBudaya[index]['desription']!),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                                  fontSize: 16, fontWeight: FontWeight.bold)),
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
    );
  }
}
