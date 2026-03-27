import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:campuspool/providers/index.dart';
import 'package:campuspool/theme/index.dart';
import 'package:campuspool/widgets/index.dart';
import 'package:intl/intl.dart';

class CreateRideScreen extends StatefulWidget {
  const CreateRideScreen({Key? key}) : super(key: key);

  @override
  State<CreateRideScreen> createState() => _CreateRideScreenState();
}

class _CreateRideScreenState extends State<CreateRideScreen> {
  final TextEditingController _pickupController = TextEditingController();
  final TextEditingController _dropController = TextEditingController();
  final TextEditingController _seatsController = TextEditingController();
  final TextEditingController _costController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  double _pickupLat = 0.0;
  double _pickupLng = 0.0;
  double _dropLat = 0.0;
  double _dropLng = 0.0;

  @override
  void dispose() {
    _pickupController.dispose();
    _dropController.dispose();
    _seatsController.dispose();
    _costController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offer a Ride'),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section 1: Route
              const Text(
                'Route Details',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkTextPrimary,
                ),
              ),
              const SizedBox(height: 16),

              LocationField(
                label: 'Pickup Location',
                hint: 'Where are you starting from?',
                controller: _pickupController,
              ),

              const SizedBox(height: 16),

              LocationField(
                label: 'Drop Location',
                hint: 'Where are you going?',
                controller: _dropController,
              ),

              const SizedBox(height: 24),

              // Section 2: Date & Time
              const Text(
                'Departure',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkTextPrimary,
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _selectDate(context),
                      child: GlassyCard(
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Date',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme
                                        .darkTextSecondary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  DateFormat('MMM dd, yyyy')
                                      .format(_selectedDate),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight:
                                        FontWeight.w600,
                                    color: AppTheme
                                        .darkTextPrimary,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(
                              Icons.calendar_today,
                              color: AppTheme.primaryColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _selectTime(context),
                      child: GlassyCard(
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Time',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme
                                        .darkTextSecondary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _selectedTime.format(context),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight:
                                        FontWeight.w600,
                                    color: AppTheme
                                        .darkTextPrimary,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(
                              Icons.access_time,
                              color: AppTheme.primaryColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 3: Vehicle & Pricing
              const Text(
                'Vehicle & Pricing',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkTextPrimary,
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Available Seats',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color:
                                AppTheme.darkTextPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _seatsController,
                          keyboardType:
                              TextInputType.number,
                          decoration: InputDecoration(
                            hintText: '4',
                            prefixIcon: const Icon(
                                Icons.event_seat),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Cost per Seat (\$)',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color:
                                AppTheme.darkTextPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _costController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: '5.00',
                            prefixIcon: const Icon(Icons
                                .attach_money_outlined),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 4: Description
              const Text(
                'Additional Info',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkTextPrimary,
                ),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText:
                      'Add any additional details about your ride...',
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Icon(Icons.note_outlined),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Submit button
              Consumer<RideProvider>(
                builder: (context, rideProvider, _) {
                  return PrimaryButton(
                    label: 'Create Ride',
                    isLoading: rideProvider.isLoading,
                    onPressed: () async {
                      if (_pickupController.text.isEmpty ||
                          _dropController.text.isEmpty ||
                          _seatsController.text.isEmpty ||
                          _costController.text.isEmpty) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Please fill all required fields'),
                          ),
                        );
                        return;
                      }

                      UserModel? user = context
                          .read<AuthProvider>()
                          .currentUser;

                      if (user == null) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Please login first'),
                          ),
                        );
                        return;
                      }

                      final dateTime = DateTime(
                        _selectedDate.year,
                        _selectedDate.month,
                        _selectedDate.day,
                        _selectedTime.hour,
                        _selectedTime.minute,
                      );

                      bool success =
                          await rideProvider.createRide(
                        driverId: user.id,
                        pickupLocation:
                            _pickupController.text,
                        dropLocation:
                            _dropController.text,
                        pickupLat: _pickupLat,
                        pickupLng: _pickupLng,
                        dropLat: _dropLat,
                        dropLng: _dropLng,
                        departureTime: dateTime,
                        totalSeats: int.parse(
                            _seatsController.text),
                        costPerPerson: double.parse(
                            _costController.text),
                        routeDescription:
                            _descriptionController.text,
                      );

                      if (success) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'Ride created successfully!'),
                            ),
                          );
                          Navigator.pop(context);
                        }
                      } else {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            SnackBar(
                              content: Text(
                                rideProvider.error ??
                                    'Failed to create ride',
                              ),
                            ),
                          );
                        }
                      }
                    },
                  );
                },
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
