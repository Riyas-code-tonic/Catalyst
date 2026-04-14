import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../community/domain/team.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../providers/matching_providers.dart';

class TeammateSearchScreen extends ConsumerWidget {
  const TeammateSearchScreen({super.key, required this.team});

  final Team team;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    // Pass team.id (String) instead of Team object
    final recommendationsAsync = ref.watch(allCandidatesProvider(team.id));

    return Scaffold(
      appBar: AppBar(
        title: Text('Find Recruits', style: theme.textTheme.titleLarge),
      ),
      body: recommendationsAsync.when(
        loading: () => const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              const Text('Analyzing skill gaps & synergy...'),
            ],
          ),
        ),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (recommendations) {
          if (recommendations.isEmpty) {
            return Center(
              child: Text(
                'No candidates found.',
                style: TextStyle(color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: recommendations.length,
            itemBuilder: (ctx, index) {
              final rec = recommendations[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                color: isDark ? AppColors.darkCard : Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundImage: rec.candidate.photoUrl != null
                                ? NetworkImage(rec.candidate.photoUrl!)
                                : null,
                            child: rec.candidate.photoUrl == null
                                ? const Icon(Icons.person)
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  rec.candidate.displayName ?? rec.candidate.email,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                Text(
                                  '${rec.percentLabel} Match',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: rec.score >= 0.7 ? Colors.green : Colors.orange,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: AppGradients.accent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.person_search_rounded, color: Colors.white, size: 20),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProfileScreen(
                                      userId: rec.candidate.uid,
                                      teamForSynergy: team,
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkBg : AppColors.lightBg,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          rec.explanation,
                          style: theme.textTheme.bodySmall,
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
