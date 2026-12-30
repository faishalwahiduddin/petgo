import 'package:flutter/material.dart';
import 'fleet_loading_view.dart';

/// Archetype Skeleton Presets (Zero Layout Shift) matching the 5 fleet layouts.
///
/// Replace raw [CircularProgressIndicator] full-screen loaders with the preset
/// matching the destination screen, wrapped in [FleetStateSwitcher].
class FleetHeroListSkeleton extends StatelessWidget {
  const FleetHeroListSkeleton({super.key, this.rowCount = 4});

  final int rowCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const FleetShimmerCard(height: 124, borderRadius: 22),
          const SizedBox(height: 20),
          for (var i = 0; i < rowCount; i++) ...[
            const FleetShimmerCard(height: 70, borderRadius: 16),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class FleetBentoGridSkeleton extends StatelessWidget {
  const FleetBentoGridSkeleton({super.key, this.rowCount = 2});

  final int rowCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              Expanded(child: FleetShimmerCard(height: 108, borderRadius: 18)),
              SizedBox(width: 12),
              Expanded(child: FleetShimmerCard(height: 108, borderRadius: 18)),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: FleetShimmerCard(height: 108, borderRadius: 18)),
              SizedBox(width: 12),
              Expanded(child: FleetShimmerCard(height: 108, borderRadius: 18)),
            ],
          ),
          const SizedBox(height: 20),
          for (var i = 0; i < rowCount; i++) ...[
            const FleetShimmerCard(height: 68, borderRadius: 16),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class FleetReaderSkeleton extends StatelessWidget {
  const FleetReaderSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FleetShimmerCard(height: 200, borderRadius: 22),
          SizedBox(height: 20),
          FleetShimmerCard(height: 18, borderRadius: 8),
          SizedBox(height: 10),
          FleetShimmerCard(height: 18, borderRadius: 8),
          SizedBox(height: 10),
          FleetShimmerCard(width: 220, height: 18, borderRadius: 8),
        ],
      ),
    );
  }
}

class FleetTrackerSkeleton extends StatelessWidget {
  const FleetTrackerSkeleton({super.key, this.rowCount = 4});

  final int rowCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const FleetShimmerCard(height: 44, borderRadius: 14),
          const SizedBox(height: 16),
          const FleetShimmerCard(height: 112, borderRadius: 20),
          const SizedBox(height: 20),
          for (var i = 0; i < rowCount; i++) ...[
            const FleetShimmerCard(height: 66, borderRadius: 16),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class FleetSettingsSkeleton extends StatelessWidget {
  const FleetSettingsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FleetShimmerCard(height: 132, borderRadius: 18),
          SizedBox(height: 20),
          FleetShimmerCard(height: 176, borderRadius: 18),
          SizedBox(height: 20),
          FleetShimmerCard(height: 92, borderRadius: 18),
        ],
      ),
    );
  }
}
