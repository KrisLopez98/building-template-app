import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'dart:math';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Galería'),
          bottom: TabBar(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            labelColor: Theme.of(context).colorScheme.onPrimary,
            unselectedLabelColor: Theme.of(context).colorScheme.onSurface,
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0),
              color: Theme.of(context).colorScheme.primary,
            ),
            tabs: const [
              Tab(text: 'Gimnasio'),
              Tab(text: 'Jardines'),
              Tab(text: 'Eventos'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildMasonryGrid('gym'),
            _buildMasonryGrid('nature'),
            _buildMasonryGrid('event'),
          ],
        ),
      ),
    );
  }

  Widget _buildMasonryGrid(String category) {
    // Use a Random object to generate varied heights for the staggered effect.
    final random = Random();

    return MasonryGridView.count(
      padding: const EdgeInsets.all(8.0),
      crossAxisCount: 2, // Two columns, just like Pinterest
      mainAxisSpacing: 8.0,
      crossAxisSpacing: 8.0,
      itemCount: 15, // More items for a better visual effect
      itemBuilder: (context, index) {
        // Generate a random height for each image to create the staggered look
        final height = (random.nextInt(150) + 100).toDouble();

        return ClipRRect(
          borderRadius: BorderRadius.circular(12.0),
          child: Image.network(
            'https://picsum.photos/seed/$category$index/400/${height.toInt()}',
            height: height,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: height, // Ensure the placeholder has the same height
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: const Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: height, // Ensure the error placeholder has the same height
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: const Icon(Icons.error, color: Colors.red),
              );
            },
          ),
        );
      },
    );
  }
}
