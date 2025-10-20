import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/error/exceptions.dart';
import '../models/consultant_model.dart';
import '../models/consultation_booking_model.dart';

/// مصدر البيانات البعيد للاستشارات
abstract class ConsultationRemoteDataSource {
  /// الحصول على قائمة الاستشاريين
  Future<List<ConsultantModel>> getConsultants();

  /// الحصول على تفاصيل استشاري محدد
  Future<ConsultantModel> getConsultantDetails(String id);

  /// حجز استشارة
  Future<ConsultationBookingModel> bookConsultation({
    required String consultantId,
    required String slot,
    String? notes,
  });

  /// الحصول على حجوزات المستخدم
  Future<List<ConsultationBookingModel>> getMyBookings();

  /// إلغاء حجز
  Future<void> cancelBooking(String bookingId);
}

/// تنفيذ مصدر البيانات البعيد
class ConsultationRemoteDataSourceImpl implements ConsultationRemoteDataSource {
  // قائمة محلية لتخزين الحجوزات (مؤقتة)
  final List<ConsultationBookingModel> _bookings = [];
  int _bookingIdCounter = 1;

  @override
  Future<List<ConsultantModel>> getConsultants() async {
    try {
      // قراءة البيانات من ملف Mock JSON
      final String response =
          await rootBundle.loadString('assets/mock/consultants_mock.json');
      final List<dynamic> data = json.decode(response);

      // تحويل JSON إلى List<ConsultantModel>
      return data.map((json) => ConsultantModel.fromJson(json)).toList();

      // ====== الكود الحقيقي للـ API (معطل حالياً) ======
      // final response = await dioClient.get(ApiConstants.consultantsEndpoint);
      // final List<dynamic> data = response.data['data'];
      // return data.map((json) => ConsultantModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('فشل في تحميل الاستشاريين: ${e.toString()}');
    }
  }

  @override
  Future<ConsultantModel> getConsultantDetails(String id) async {
    try {
      // قراءة البيانات من ملف Mock JSON
      final String response =
          await rootBundle.loadString('assets/mock/consultants_mock.json');
      final List<dynamic> data = json.decode(response);

      // البحث عن الاستشاري بالـ ID
      final consultantJson = data.firstWhere(
        (json) => json['id'] == id,
        orElse: () => throw const NotFoundException('الاستشاري غير موجود'),
      );

      return ConsultantModel.fromJson(consultantJson);

      // ====== الكود الحقيقي للـ API (معطل حالياً) ======
      // final response = await dioClient.get('${ApiConstants.consultantsEndpoint}/$id');
      // return ConsultantModel.fromJson(response.data['data']);
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw ServerException('فشل في تحميل تفاصيل الاستشاري: ${e.toString()}');
    }
  }

  @override
  Future<ConsultationBookingModel> bookConsultation({
    required String consultantId,
    required String slot,
    String? notes,
  }) async {
    try {
      // محاكاة الحجز
      await Future.delayed(const Duration(seconds: 1));

      // الحصول على معلومات الاستشاري
      final consultant = await getConsultantDetails(consultantId);

      // إنشاء حجز جديد
      final booking = ConsultationBookingModel(
        id: 'B${_bookingIdCounter.toString().padLeft(3, '0')}',
        consultantId: consultantId,
        consultantName: consultant.name,
        userId: 'U001', // Mock user ID
        dateTime: slot,
        status: 'confirmed',
        price: consultant.pricePerHour,
        notes: notes,
      );

      _bookingIdCounter++;
      _bookings.add(booking);

      return booking;

      // ====== الكود الحقيقي للـ API (معطل حالياً) ======
      // final response = await dioClient.post(
      //   ApiConstants.bookConsultationEndpoint,
      //   data: {
      //     'consultantId': consultantId,
      //     'slot': slot,
      //     'notes': notes,
      //   },
      // );
      // return ConsultationBookingModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('فشل في حجز الاستشارة: ${e.toString()}');
    }
  }

  @override
  Future<List<ConsultationBookingModel>> getMyBookings() async {
    try {
      // محاكاة التحميل
      await Future.delayed(const Duration(milliseconds: 500));

      // إرجاع الحجوزات المحلية
      return List.from(_bookings);

      // ====== الكود الحقيقي للـ API (معطل حالياً) ======
      // final response = await dioClient.get(ApiConstants.myBookingsEndpoint);
      // final List<dynamic> data = response.data['data'];
      // return data.map((json) => ConsultationBookingModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('فشل في تحميل الحجوزات: ${e.toString()}');
    }
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    try {
      // محاكاة الإلغاء
      await Future.delayed(const Duration(milliseconds: 500));

      // تحديث حالة الحجز
      final index = _bookings.indexWhere((b) => b.id == bookingId);
      if (index != -1) {
        _bookings[index] = _bookings[index].copyWith(status: 'cancelled');
      }

      // ====== الكود الحقيقي للـ API (معطل حالياً) ======
      // await dioClient.delete('${ApiConstants.bookingsEndpoint}/$bookingId');
    } catch (e) {
      throw ServerException('فشل في إلغاء الحجز: ${e.toString()}');
    }
  }
}
