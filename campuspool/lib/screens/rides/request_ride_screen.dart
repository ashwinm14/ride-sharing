import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:campuspool/providers/index.dart';
import 'package:campuspool/theme/index.dart';
import 'package:campuspool/widgets/index.dart';

class RequestRideScreen extends StatefulWidget {
  final String rideId;

  const RequestRideScreen({
    Key? key,
    required this.rideId,
  }) : super(key: key);

  @override
  State<RequestRideScreen> createState() => _RequestRideScreenState();
}

class _RequestRideScreenState extends State<RequestRideScreen> {
  int _selectedSeats = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Ride'),
      ),
      body: Consumer<RequestProvider>(
        builder: (context, requestProvider, _) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  const Text(
                    'How many seats do you need?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.darkTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Seat selector
                  GlassyCard(
                    child: Column(
                      children: [
                        Text(
                          '$_selectedSeats ${_selectedSeats == 1 ? 'Seat' : 'Seats'}',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            color:
                                AppTheme.darkTextPrimary,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceEvenly,
                          children: [
                            GestureDetector(
                              onTap: _selectedSeats > 1
                                  ? () => setState(() =>
                                      _selectedSeats--)
                                  : null,
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: AppTheme
                                      .primaryColor
                                      .withOpacity(0.2),
                                  borderRadius:
                                      BorderRadius
                                          .circular(12),
                                ),
                                child: const Icon(
                                  Icons.remove,
                                  color: AppTheme
                                      .primaryColor,
                                ),
                              ),
                            ),
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: AppTheme
                                    .primaryColor
                                    .withOpacity(0.1),
                                borderRadius:
                                    BorderRadius
                                        .circular(16),
                              ),
                              child: Center(
                                child: Text(
                                  _selectedSeats
                                      .toString(),
                                  style: const TextStyle(
                                    fontSize: 40,
                                    fontWeight:
                                        FontWeight.w700,
                                    color: AppTheme
                                        .primaryColor,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: _selectedSeats < 4
                                  ? () => setState(() =>
                                      _selectedSeats++)
                                  : null,
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: AppTheme
                                      .primaryColor
                                      .withOpacity(0.2),
                                  borderRadius:
                                      BorderRadius
                                          .circular(12),
                                ),
                                child: const Icon(
                                  Icons.add,
                                  color: AppTheme
                                      .primaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Safety info
                  GlassyCard(
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor
                                .withOpacity(0.2),
                            borderRadius:
                                BorderRadius.circular(
                                    12),
                          ),
                          child: const Icon(
                            Icons.verified,
                            color: AppTheme
                                .successColor,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: const [
                              Text(
                                'Verified Driver',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight:
                                      FontWeight.w600,
                                  color: AppTheme
                                      .darkTextPrimary,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'All drivers are college verified',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppTheme
                                      .darkTextSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Terms
                  Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Checkbox(value: true, onChanged: (_) {}),
                      Expanded(
                        child: Padding(
                          padding:
                              const EdgeInsets.only(
                                  top: 12),
                          child: RichText(
                            text: const TextSpan(
                              text: 'I accept the ',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme
                                    .darkTextSecondary,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Ride Terms',
                                  style: TextStyle(
                                    color: AppTheme
                                        .primaryColor,
                                    fontWeight:
                                        FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Submit button
                  PrimaryButton(
                    label: 'Send Request',
                    isLoading: requestProvider.isLoading,
                    onPressed: () async {
                      UserModel? user = context
                          .read<AuthProvider>()
                          .currentUser;
                      RideModel? ride = context
                          .read<RideProvider>()
                          .selectedRide;

                      if (user == null || ride == null) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Error loading data'),
                          ),
                        );
                        return;
                      }

                      bool success =
                          await requestProvider
                              .createRequest(
                        rideId: widget.rideId,
                        passengerId: user.id,
                        driverId: ride.driverId,
                        seatsRequested:
                            _selectedSeats,
                      );

                      if (success) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'Request sent successfully!'),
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
                                requestProvider.error ??
                                    'Failed to send request',
                              ),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
