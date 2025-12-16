import 'package:flutter/material.dart';
import '../models/farmer.dart';
import '../services/api_service.dart';

class FarmersListScreen extends StatefulWidget {
  const FarmersListScreen({Key? key}) : super(key: key);

  @override
  State<FarmersListScreen> createState() => _FarmersListScreenState();
}

class _FarmersListScreenState extends State<FarmersListScreen> {
  late Future<List<Farmer>> _future;

  @override
  void initState() {
    super.initState();
    _loadFarmers();
  }

  void _loadFarmers() {
    _future = ApiService.fetchFarmers();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Farmer>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }

        final farmers = snapshot.data ?? [];

        if (farmers.isEmpty) {
          return const Center(child: Text("No farmers registered"));
        }

        return RefreshIndicator(
          onRefresh: () async {
            setState(() {
              _loadFarmers(); // 🔁 FORCE REBUILD
            });
          },
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: farmers.length,
            itemBuilder: (context, index) {
              final f = farmers[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(f.name),
                  subtitle: Text(
                    "${f.crop} • ${f.distanceKm.toStringAsFixed(2)} KM",
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
