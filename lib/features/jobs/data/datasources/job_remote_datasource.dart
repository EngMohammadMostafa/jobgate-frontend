import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/job_model.dart';

/// مصدر البيانات البعيد للوظائف (Job Remote Data Source)
abstract class JobRemoteDataSource {
  Future<List<JobModel>> getJobs({
    int page = 1,
    int limit = 20,
    String? search,
    String? location,
    String? employmentType,
  });

  Future<JobModel> getJobDetails(String id);

  Future<void> applyToJob({
    required String jobId,
    required String cvUrl,
    String? coverLetter,
  });

  Future<void> saveJob(String jobId);

  Future<void> unsaveJob(String jobId);

  Future<List<JobModel>> getSavedJobs();

  Future<List<JobModel>> getAppliedJobs();
}

/// تنفيذ مصدر البيانات البعيد
class JobRemoteDataSourceImpl implements JobRemoteDataSource {
  final DioClient dioClient;

  JobRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<JobModel>> getJobs({
    int page = 1,
    int limit = 20,
    String? search,
    String? location,
    String? employmentType,
  }) async {
    try {
      // TODO: استبدل هذا بالطلب الحقيقي عندما يكون API جاهزاً
      // استخدام Mock Data مؤقتاً
      final String response = await rootBundle.loadString('assets/mock/jobs_mock.json');
      final data = json.decode(response);
      
      final List<JobModel> jobs = (data['data'] as List)
          .map((job) => JobModel.fromJson(job))
          .toList();

      // تطبيق الفلاتر على Mock Data
      var filteredJobs = jobs;
      
      if (search != null && search.isNotEmpty) {
        filteredJobs = filteredJobs.where((job) =>
          job.title.toLowerCase().contains(search.toLowerCase()) ||
          job.description.toLowerCase().contains(search.toLowerCase())
        ).toList();
      }
      
      if (location != null && location.isNotEmpty) {
        filteredJobs = filteredJobs.where((job) =>
          job.location.toLowerCase().contains(location.toLowerCase())
        ).toList();
      }
      
      if (employmentType != null && employmentType.isNotEmpty) {
        filteredJobs = filteredJobs.where((job) =>
          job.employmentType?.toLowerCase() == employmentType.toLowerCase()
        ).toList();
      }

      return filteredJobs;

      /* الكود الحقيقي للـ API:
      final response = await dioClient.get(
        ApiConstants.jobs,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (search != null) 'search': search,
          if (location != null) 'location': location,
          if (employmentType != null) 'employment_type': employmentType,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> jobsData = response.data['data'];
        return jobsData.map((job) => JobModel.fromJson(job)).toList();
      } else {
        throw const ServerException('Failed to fetch jobs');
      }
      */
    } catch (e) {
      if (e is AppException) rethrow;
      throw ServerException('Failed to fetch jobs: ${e.toString()}');
    }
  }

  @override
  Future<JobModel> getJobDetails(String id) async {
    try {
      // TODO: استبدل هذا بالطلب الحقيقي
      // استخدام Mock Data مؤقتاً
      final String response = await rootBundle.loadString('assets/mock/jobs_mock.json');
      final data = json.decode(response);
      
      final jobData = (data['data'] as List).firstWhere(
        (job) => job['id'] == id,
        orElse: () => throw const NotFoundException('Job not found'),
      );

      return JobModel.fromJson(jobData);

      /* الكود الحقيقي للـ API:
      final response = await dioClient.get(
        ApiConstants.jobDetails.replaceAll(':id', id),
      );

      if (response.statusCode == 200 && response.data != null) {
        return JobModel.fromJson(response.data['data']);
      } else {
        throw const ServerException('Failed to fetch job details');
      }
      */
    } catch (e) {
      if (e is AppException) rethrow;
      throw ServerException('Failed to fetch job details: ${e.toString()}');
    }
  }

  @override
  Future<void> applyToJob({
    required String jobId,
    required String cvUrl,
    String? coverLetter,
  }) async {
    try {
      // TODO: استبدل هذا بالطلب الحقيقي
      // محاكاة نجاح العملية
      await Future.delayed(const Duration(seconds: 2));
      
      /* الكود الحقيقي للـ API:
      final response = await dioClient.post(
        ApiConstants.applyJob.replaceAll(':id', jobId),
        data: {
          'cv_url': cvUrl,
          if (coverLetter != null) 'cover_letter': coverLetter,
        },
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw const ServerException('Failed to apply to job');
      }
      */
    } catch (e) {
      if (e is AppException) rethrow;
      throw ServerException('Failed to apply to job: ${e.toString()}');
    }
  }

  @override
  Future<void> saveJob(String jobId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      
      /* الكود الحقيقي للـ API:
      final response = await dioClient.post(
        ApiConstants.savedJobs,
        data: {'job_id': jobId},
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw const ServerException('Failed to save job');
      }
      */
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Failed to save job');
    }
  }

  @override
  Future<void> unsaveJob(String jobId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      
      /* الكود الحقيقي للـ API:
      final response = await dioClient.delete(
        '${ApiConstants.savedJobs}/$jobId',
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw const ServerException('Failed to unsave job');
      }
      */
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Failed to unsave job');
    }
  }

  @override
  Future<List<JobModel>> getSavedJobs() async {
    try {
      // TODO: استبدل هذا بالطلب الحقيقي
      return [];
      
      /* الكود الحقيقي للـ API:
      final response = await dioClient.get(ApiConstants.savedJobs);

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> jobsData = response.data['data'];
        return jobsData.map((job) => JobModel.fromJson(job)).toList();
      } else {
        throw const ServerException('Failed to fetch saved jobs');
      }
      */
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Failed to fetch saved jobs');
    }
  }

  @override
  Future<List<JobModel>> getAppliedJobs() async {
    try {
      // TODO: استبدل هذا بالطلب الحقيقي
      return [];
      
      /* الكود الحقيقي للـ API:
      final response = await dioClient.get(ApiConstants.appliedJobs);

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> jobsData = response.data['data'];
        return jobsData.map((job) => JobModel.fromJson(job)).toList();
      } else {
        throw const ServerException('Failed to fetch applied jobs');
      }
      */
    } catch (e) {
      if (e is AppException) rethrow;
      throw const ServerException('Failed to fetch applied jobs');
    }
  }
}
