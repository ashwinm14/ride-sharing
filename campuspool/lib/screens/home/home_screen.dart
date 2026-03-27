import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:campuspool/models/index.dart';
import 'package:campuspool/providers/index.dart';
import 'package:campuspool/theme/index.dart';
import 'package:campuspool/widgets/index.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // Load available rides
    Future.microtask(
      () => context.read<RideProvider>().getAvailableRides(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CampusPool'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeContent(),
          _buildRidesContent(),
          _buildProfileContent(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car_outlined),
            activeIcon: Icon(Icons.directions_car),
            label: 'Rides',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.pushNamed(context, '/create-ride');
              },
              icon: const Icon(Icons.add),
              label: const Text('Offer Ride'),
            )
          : null,
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User greeting
            Consumer<AuthProvider>(
              builder: (context, authProvider, _) {
                return GlassyCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome, ${authProvider.currentUser?.fullName ?? 'User'}!',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color:
                                      AppTheme.darkTextPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                authProvider.currentUser?.college ??
                                    'College',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme
                                      .darkTextSecondary,
                                ),
                              ),
                            ],
                          ),
                          CircleAvatar(
                            radius: 24,
                            backgroundColor:
                                AppTheme.primaryColor,
                            backgroundImage:
                                authProvider.currentUser
                                        ?.profileImage
                                        .isNotEmpty ??
                                    false
                                  ? NetworkImage(
                                      authProvider
                                          .currentUser!
                                          .profileImage)
                                  : null,
                            child: authProvider
                                    .currentUser
                                    ?.profileImage
                                    .isEmpty ??
                                true
                              ? const Icon(Icons.person,
                                  color: Colors.white)
                              : null,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            // Quick actions
            const Text(
              'What would you like to do?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkTextPrimary,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context,
                          '/create-ride');
                    },
                    child: GlassyCard(
                      margin: const EdgeInsets.only(right: 8),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor
                                  .withOpacity(0.2),
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.add_location,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Offer Ride',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color:
                                  AppTheme.darkTextPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Share your journey',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppTheme
                                  .darkTextSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() => _selectedIndex = 1);
                    },
                    child: GlassyCard(
                      margin: const EdgeInsets.only(left: 8),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: AppTheme.accentColor
                                  .withOpacity(0.2),
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.search_rounded,
                              color: AppTheme.accentColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Find Ride',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color:
                                  AppTheme.darkTextPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Search your route',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppTheme
                                  .darkTextSecondary,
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

            // Recent rides
            const Text(
              'Available Rides',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkTextPrimary,
              ),
            ),
            const SizedBox(height: 12),

            Consumer<RideProvider>(
              builder: (context, rideProvider, _) {
                if (rideProvider.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (rideProvider.availableRides.isEmpty) {
                  return GlassyCard(
                    child: Center(
                      child: Column(
                        children: [
                          const Icon(
                            Icons.directions_car_outlined,
                            size: 48,
                            color: AppTheme
                                .darkTextSecondary,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'No rides available',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.w600,
                              color: AppTheme
                                  .darkTextSecondary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          PrimaryButton(
                            label: 'Offer a Ride',
                            isFullWidth: false,
                            onPressed: () {
                              Navigator.pushNamed(
                                  context,
                                  '/create-ride');
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: rideProvider
                      .availableRides.length,
                  itemBuilder: (context, index) {
                    RideModel ride =
                        rideProvider.availableRides[index];
                    return RideCard(
                      driverName: 'Driver ${index + 1}',
                      driverRating: 4.5,
                      pickupLocation:
                          ride.pickupLocation,
                      dropLocation: ride.dropLocation,
                      time: DateFormat('HH:mm').format(
                          ride.departureTime),
                      seatsAvailable:
                          ride.availableSeats,
                      costPerPerson:
                          ride.costPerPerson,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/ride-details',
                          arguments: ride.id,
                        );
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRidesContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Find Rides',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppTheme.darkTextPrimary,
            ),
          ),
          const SizedBox(height: 24),

          // Search filters
          GlassyCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Search Rides',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.darkTextPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'From location',
                    prefixIcon:
                        const Icon(Icons.location_on_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'To location',
                    prefixIcon:
                        const Icon(Icons.location_on_outlined),
                  ),
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: 'Search Rides',
                  onPressed: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Consumer<RideProvider>(
            builder: (context, rideProvider, _) {
              if (rideProvider.availableRides.isEmpty) {
                return GlassyCard(
                  child: Center(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.directions_car_outlined,
                          size: 48,
                          color: AppTheme.darkTextSecondary,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'No rides found',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.darkTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: rideProvider.availableRides.length,
                itemBuilder: (context, index) {
                  RideModel ride =
                      rideProvider.availableRides[index];
                  return RideCard(
                    driverName: 'Driver ${index + 1}',
                    driverRating: 4.5,
                    pickupLocation: ride.pickupLocation,
                    dropLocation: ride.dropLocation,
                    time:
                        DateFormat('HH:mm')
                            .format(ride.departureTime),
                    seatsAvailable: ride.availableSeats,
                    costPerPerson: ride.costPerPerson,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/ride-details',
                        arguments: ride.id,
                      );
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProfileContent() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        UserModel? user = authProvider.currentUser;

        if (user == null) {
          return const Center(
            child: Text('Not logged in'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile card
              UserProfileCard(
                userName: user.fullName,
                college: user.college,
                rating: user.rating,
                totalRides: user.totalRides,
                badges: user.verifiedBadges,
              ),

              const SizedBox(height: 24),

              // Stats
              Row(
                children: [
                  Expanded(
                    child: GlassyCard(
                      child: Column(
                        children: [
                          const Text(
                            'Rides Offered',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme
                                  .darkTextSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            user.totalRideOffered.toString(),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color:
                                  AppTheme.darkTextPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GlassyCard(
                      child: Column(
                        children: [
                          const Text(
                            'Rides Taken',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme
                                  .darkTextSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            user.totalRideTaken.toString(),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color:
                                  AppTheme.darkTextPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Menu items
              ...[
                ('edit-profile', Icons.edit_outlined,
                    'Edit Profile'),
                ('ride-history', Icons.history,
                    'Ride History'),
                ('notifications', Icons.notifications_outlined,
                    'Notifications'),
                ('emergency', Icons.emergency_outlined,
                    'Emergency'),
                ('settings', Icons.settings_outlined,
                    'Settings'),
              ]
                  .map(
                    (item) => GlassyCard(
                      onTap: () {
                        if (item.$1 == 'logout') {
                          authProvider.logout();
                          Navigator.pushReplacementNamed(
                              context, '/login');
                        }
                      },
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                item.$2,
                                color: AppTheme
                                    .primaryColor,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                item.$3,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                      FontWeight.w500,
                                  color: AppTheme
                                      .darkTextPrimary,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: AppTheme
                                .darkTextSecondary,
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),

              const SizedBox(height: 24),

              // Logout button
              SecondaryButton(
                label: 'Logout',
                onPressed: () {
                  authProvider.logout();
                  Navigator.pushReplacementNamed(
                      context, '/login');
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
