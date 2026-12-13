import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/bookings/data/models/booking_model.dart';
import 'package:homeservice/features/home/logic/home_cubit.dart';
import 'package:homeservice/features/home/logic/home_state.dart';
import 'package:material_ui/material_ui.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  BookingStatus _selectedStatus = BookingStatus.upcoming;

  List<BookingModel> _filter(List<BookingModel> bookings) {
    return bookings.where((b) => b.status == _selectedStatus).toList();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final bookings = _filter(state.bookings);

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              context.sc(20),
              context.sc(21),
              context.sc(20),
              context.sc(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Bookings',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.font24TextPrimaryBold.scaled(context),
                ),
                SizedBox(height: context.sc(8)),
                Text(
                  'Your scheduled and past services',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.font14TextSecondaryRegular.scaled(
                    context,
                  ),
                ),
                SizedBox(height: context.sc(21)),
                _StatusFilter(
                  selected: _selectedStatus,
                  onSelected: (status) =>
                      setState(() => _selectedStatus = status),
                ),
                SizedBox(height: context.sc(24)),
                if (bookings.isEmpty)
                  _EmptyBookings()
                else
                  for (var i = 0; i < bookings.length; i++) ...[
                    if (i > 0) SizedBox(height: context.sc(16)),
                    _BookingCard(
                      booking: bookings[i],
                      onMessage: () => context.read<HomeCubit>().selectTab(3),
                      onCancel: () {
                        context.read<HomeCubit>().cancelBooking(bookings[i].id);
                        _showMessage('Booking cancelled.');
                      },
                    ),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatusFilter extends StatelessWidget {
  const _StatusFilter({required this.selected, required this.onSelected});

  final BookingStatus selected;
  final ValueChanged<BookingStatus> onSelected;

  static const List<(BookingStatus, String)> _options = [
    (BookingStatus.upcoming, 'Upcoming'),
    (BookingStatus.completed, 'Completed'),
    (BookingStatus.cancelled, 'Cancelled'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var index = 0; index < _options.length; index++) ...[
          if (index > 0) SizedBox(width: context.sc(8)),
          Expanded(
            child: Semantics(
              button: true,
              selected: selected == _options[index].$1,
              label: _options[index].$2,
              excludeSemantics: true,
              child: GestureDetector(
                key: ValueKey(
                  'booking_filter_${_options[index].$2.toLowerCase()}',
                ),
                onTap: () => onSelected(_options[index].$1),
                child: Container(
                  height: context.sc(36),
                  padding: EdgeInsets.symmetric(horizontal: context.sc(8)),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected == _options[index].$1
                        ? AppColors.primary
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(context.sc(18)),
                    border: Border.all(
                      color: selected == _options[index].$1
                          ? AppColors.primary
                          : AppColors.border,
                    ),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      _options[index].$2,
                      maxLines: 1,
                      style:
                          (selected == _options[index].$1
                                  ? AppTextStyle.font12TextOnPrimaryMedium
                                  : AppTextStyle.font14TextPrimaryMedium)
                              .scaled(context),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({
    required this.booking,
    required this.onMessage,
    required this.onCancel,
  });

  final BookingModel booking;
  final VoidCallback onMessage;
  final VoidCallback onCancel;

  (Color, Color, String) get _statusStyle => switch (booking.status) {
    BookingStatus.upcoming => (
      AppColors.primaryLight,
      AppColors.primaryDark,
      'Upcoming',
    ),
    BookingStatus.completed => (
      AppColors.primaryLight,
      AppColors.primaryDark,
      'Completed',
    ),
    BookingStatus.cancelled => (
      AppColors.error.withValues(alpha: 0.08),
      AppColors.error,
      'Cancelled',
    ),
  };

  @override
  Widget build(BuildContext context) {
    final service = booking.service;
    final (chipBg, chipFg, chipLabel) = _statusStyle;

    return Container(
      padding: EdgeInsets.all(context.sc(12)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.sc(16)),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(context.sc(12)),
                child: Image.asset(
                  service.imagePath,
                  width: context.sc(72),
                  height: context.sc(72),
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.medium,
                ),
              ),
              SizedBox(width: context.sc(12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.font16TextPrimarySemiBold.scaled(
                        context,
                      ),
                    ),
                    SizedBox(height: context.sc(4)),
                    Text(
                      service.providerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.font14TextSecondaryRegular.scaled(
                        context,
                      ),
                    ),
                    SizedBox(height: context.sc(4)),
                    Text(
                      '${booking.dateLabel} • ${booking.timeLabel}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.font11TextSubtleRegular.scaled(
                        context,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: context.sc(8)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.sc(8),
                  vertical: context.sc(4),
                ),
                decoration: BoxDecoration(
                  color: chipBg,
                  borderRadius: BorderRadius.circular(context.sc(8)),
                ),
                child: Text(
                  chipLabel,
                  style: AppTextStyle.font11PrimaryRegular
                      .scaled(context)
                      .copyWith(color: chipFg),
                ),
              ),
            ],
          ),
          SizedBox(height: context.sc(12)),
          Row(
            children: [
              Expanded(
                child: Text(
                  '\$${service.price}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.font16TextPrimarySemiBold.scaled(context),
                ),
              ),
              SizedBox(width: context.sc(8)),
              if (booking.status == BookingStatus.upcoming) ...[
                _ActionButton(
                  label: 'Cancel',
                  onTap: onCancel,
                  isPrimary: false,
                ),
                SizedBox(width: context.sc(8)),
                _ActionButton(
                  label: 'Message',
                  onTap: onMessage,
                  isPrimary: true,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.onTap,
    required this.isPrimary,
  });

  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: context.sc(36),
          padding: EdgeInsets.symmetric(horizontal: context.sc(16)),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isPrimary ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(context.sc(10)),
            border: Border.all(
              color: isPrimary ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            style:
                (isPrimary
                        ? AppTextStyle.font14TextPrimaryMedium
                        : AppTextStyle.font14TextPrimaryMedium)
                    .scaled(context)
                    .copyWith(
                      color: isPrimary
                          ? AppColors.textOnPrimary
                          : AppColors.textPrimary,
                    ),
          ),
        ),
      ),
    );
  }
}

class _EmptyBookings extends StatelessWidget {
  const _EmptyBookings();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.sc(48)),
      child: Column(
        children: [
          Icon(
            Icons.assignment_outlined,
            size: context.sc(48),
            color: AppColors.primary,
          ),
          SizedBox(height: context.sc(16)),
          Text(
            'No bookings here',
            textAlign: TextAlign.center,
            style: AppTextStyle.font16TextPrimarySemiBold.scaled(context),
          ),
          SizedBox(height: context.sc(8)),
          Text(
            'Bookings you make will appear here.',
            textAlign: TextAlign.center,
            style: AppTextStyle.font14TextSecondaryRegular.scaled(context),
          ),
        ],
      ),
    );
  }
}
