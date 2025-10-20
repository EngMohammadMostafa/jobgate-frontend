import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../blocs/jobs_list_bloc.dart';
import '../widgets/job_card.dart';
import '../widgets/job_filter_widget.dart';
import 'job_details_page.dart';

/// صفحة قائمة الوظائف (Jobs List Page)
class JobsListPage extends StatefulWidget {
  const JobsListPage({super.key});

  @override
  State<JobsListPage> createState() => _JobsListPageState();
}

class _JobsListPageState extends State<JobsListPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => JobFilterWidget(
        onApplyFilter: (location, employmentType) {
          context.read<JobsListBloc>().add(
                FilterJobsRequested(
                  location: location,
                  employmentType: employmentType,
                ),
              );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<JobsListBloc>()..add(const LoadJobsRequested()),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'الوظائف المتاحة',
            style: AppTextStyles.headlineMedium,
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: _showFilterBottomSheet,
              tooltip: 'تصفية',
            ),
          ],
        ),
        body: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'ابحث عن وظيفة...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            context.read<JobsListBloc>().add(
                                  const SearchJobsRequested(''),
                                );
                          },
                        )
                      : null,
                ),
                onChanged: (value) {
                  // Debounce search
                  Future.delayed(const Duration(milliseconds: 500), () {
                    if (_searchController.text == value) {
                      context.read<JobsListBloc>().add(
                            SearchJobsRequested(value),
                          );
                    }
                  });
                },
              ),
            ),

            // Jobs List
            Expanded(
              child: BlocBuilder<JobsListBloc, JobsListState>(
                builder: (context, state) {
                  if (state is JobsListLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (state is JobsListError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: AppColors.error,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.message,
                            style: AppTextStyles.bodyLarge,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<JobsListBloc>().add(
                                    const LoadJobsRequested(),
                                  );
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text('إعادة المحاولة'),
                          ),
                        ],
                      ),
                    );
                  } else if (state is JobsListLoaded) {
                    if (state.jobs.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.work_off_outlined,
                              size: 64,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'لا توجد وظائف متاحة',
                              style: AppTextStyles.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'جرب تغيير معايير البحث',
                              style: AppTextStyles.bodyMedium,
                            ),
                          ],
                        ),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        context.read<JobsListBloc>().add(
                              const RefreshJobsRequested(),
                            );
                      },
                      child: ListView.builder(
                        padding: const EdgeInsets.only(bottom: 16),
                        itemCount: state.jobs.length,
                        itemBuilder: (context, index) {
                          final job = state.jobs[index];
                          return JobCard(
                            job: job,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                '/job-details',
                                arguments: job.id,
                              );
                            },
                          );
                        },
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
