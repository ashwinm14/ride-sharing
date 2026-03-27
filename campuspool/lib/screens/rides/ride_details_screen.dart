import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:campuspool/models/index.dart';
import 'package:campuspool/providers/index.dart';
import 'package:campuspool/theme/index.dart';
import 'package:campuspool/widgets/index.dart';
import 'package:intl/intl.dart';

class RideDetailsScreen extends StatefulWidget {
  final String rideId;

  const RideDetailsScreen({
    Key? key,
    required this.rideId,
  }) : super(key: key);

  @override
  State<RideDetailsScreen> createState() => _RideDetailsScreenState();
}

class _RideDetailsScreenState extends State<RideDetailsScreen> {
  late RideProvider _rideProvider;

  @override
  void initState() {
    super.initState();
    _rideProvider = context.read<RideProvider>();
    _rideProvider.getRideById(widget.rideId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ride Details'),
      ),
      body: Consumer2<RideProvider, AuthProvider>(
        builder: (context, rideProvider, authProvider, _) {
          if (rideProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          RideModel? ride = rideProvider.selectedRide;

          if (ride == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppTheme.errorColor,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Ride not found',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          }

          bool isDriver =
              ride.driverId == authProvider.currentUser?.id;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Driver info
                GlassyCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 32,
                            backgroundColor:
                                AppTheme.primaryColor,
                            child: const Icon(
                              Icons.person,
                              size: 32,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Driver',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme
                                        .darkTextSecondary,
                                  ),
                                ),
                                const SizedBox(
                                    height: 4),
                                const Text(
                                  'Driver Name',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight:
                                        FontWeight.w600,
                                    color: AppTheme
                                        .darkTextPrimary,
                                  ),
                                ),
                                const SizedBox(
                                    height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      size: 14,
                                      color: AppTheme
                                          .accentColor,
                                    ),
                                    const SizedBox(
                                        width: 4),
                                    const Text(
                                      '4.8',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme
                                            .darkTextSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          if (!isDriver)
                            Column(
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.phone,
                                    color: AppTheme
                                        .successColor,
                                  ),
                                  onPressed: () {},
                                ),
                                const Text(
                                  'Call',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: AppTheme
                                        .darkTextSecondary,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Route details
                const Text(
                  'Route',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkTextPrimary,
                  ),
                ),
                const SizedBox(height: 12),

                GlassyCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor
                                  .withOpacity(0.2),
                              borderRadius:
                                  BorderRadius.circular(
                                      12),
                            ),
                            child: const Icon(
                              Icons.location_on,
                              size: 14,
                              color: AppTheme
                                  .primaryColor,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                const Text(
                                  'Pickup',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme
                                        .darkTextSecondary,
                                  ),
                                ),
                                const SizedBox(
                                    height: 4),
                                Text(
                                  ride.pickupLocation,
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
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        height: 1,
                        color: AppTheme.darkSurfaceColor
                            .withOpacity(0.3),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: AppTheme.accentColor
                                  .withOpacity(0.2),
                              borderRadius:
                                  BorderRadius.circular(
                                      12),
                            ),
                            child: const Icon(
                              Icons.location_on,
                              size: 14,
                              color: AppTheme
                                  .accentColor,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                const Text(
                                  'Drop',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme
                                        .darkTextSecondary,
                                  ),
                                ),
                                const SizedBox(
                                    height: 4),
                                Text(
                                  ride.dropLocation,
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
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Departure info
                const Text(
                  'Departure',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkTextPrimary,
                  ),
                ),
                const SizedBox(height: 12),

                GlassyCard(
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            color: AppTheme.primaryColor,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            DateFormat('MMM dd')
                                .format(
                                    ride.departureTime),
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
                      Column(
                        children: [
                          const Icon(
                            Icons.access_time,
                            color: AppTheme
                                .primaryColor,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            DateFormat('HH:mm').format(
                                ride.departureTime),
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
                      Column(
                        children: [
                          const Icon(
                            Icons.event_seat,
                            color: AppTheme.primaryColor,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${ride.availableSeats}/${ride.totalSeats}',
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
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Pricing
                GlassyCard(
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Cost per person',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme
                              .darkTextSecondary,
                        ),
                      ),
                      Text(
                        '\$${ride.costPerPerson.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.successColor,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Description
                if (ride.routeDescription != null &&
                    ride.routeDescription!.isNotEmpty)
                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Additional Info',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color:
                              AppTheme.darkTextPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      GlassyCard(
                        child: Text(
                          ride.routeDescription!,
                          style: const TextStyle(
                            fontSize: 14,
                            color:
                                AppTheme.darkTextPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),

                // Action buttons
                if (!isDriver && ride.availableSeats > 0)
                  Column(
                    children: [
                      PrimaryButton(
                        label: 'Request Ride',
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            '/request-ride',
                            arguments: ride.id,
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      SecondaryButton(
                        label: 'View on Map',
                        onPressed: () {},
                      ),
                    ],
                  )
                else if (ride.availableSeats == 0)
                  GlassyCard(
                    child: Center(
                      child: Column(
                        children: [
                          const Icon(
                            Icons.event_busy,
                            size: 32,
                            color: AppTheme.errorColor,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'No seats available',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.w600,
                              color: AppTheme
                                  .errorColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
