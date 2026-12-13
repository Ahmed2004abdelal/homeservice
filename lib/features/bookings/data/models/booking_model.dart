import 'package:homeservice/features/home/data/models/service_model.dart';

enum BookingStatus { upcoming, completed, cancelled }

class BookingModel {
  const BookingModel({
    required this.id,
    required this.service,
    required this.dateLabel,
    required this.timeLabel,
    required this.status,
  });

  final String id;
  final ServiceModel service;
  final String dateLabel;
  final String timeLabel;
  final BookingStatus status;

  BookingModel copyWith({BookingStatus? status}) {
    return BookingModel(
      id: id,
      service: service,
      dateLabel: dateLabel,
      timeLabel: timeLabel,
      status: status ?? this.status,
    );
  }
}
