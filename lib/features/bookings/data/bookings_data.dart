import 'package:homeservice/features/bookings/data/models/booking_model.dart';
import 'package:homeservice/features/home/data/home_data.dart';
import 'package:homeservice/features/home/data/models/service_model.dart';

final List<BookingModel> sampleBookings = [
  BookingModel(
    id: 'booking-kitchen',
    service: homeBestServices[0],
    dateLabel: 'Tomorrow',
    timeLabel: '10:00 AM',
    status: BookingStatus.upcoming,
  ),
  BookingModel(
    id: 'booking-ac',
    service: homeBestServices[3],
    dateLabel: '12 Dec',
    timeLabel: '2:00 PM',
    status: BookingStatus.completed,
  ),
  BookingModel(
    id: 'booking-window',
    service: homeBestServices[1],
    dateLabel: '08 Dec',
    timeLabel: '9:00 AM',
    status: BookingStatus.cancelled,
  ),
];

BookingModel bookingFromService(String id, ServiceModel service) {
  return BookingModel(
    id: id,
    service: service,
    dateLabel: 'Today',
    timeLabel: '10:00 AM',
    status: BookingStatus.upcoming,
  );
}
