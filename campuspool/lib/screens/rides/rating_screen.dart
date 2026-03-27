import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:campuspool/providers/index.dart';
import 'package:campuspool/theme/index.dart';
import 'package:campuspool/widgets/index.dart';

class RatingScreen extends StatefulWidget {
  final String rideId;
  final String ratedUserId;
  final String userName;

  const RatingScreen({
    Key? key,
    required this.rideId,
    required this.ratedUserId,
    required this.userName,
  }) : super(key: key);

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  double _rating = 5.0;
  final TextEditingController _commentController =
      TextEditingController();
  final List<String> _tags = [];
  final List<String> _availableTags = [
    'Safe',
    'Polite',
    'Clean',
    'Friendly',
    'Punctual',
  ];

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _toggleTag(String tag) {
    setState(() {
      if (_tags.contains(tag)) {
        _tags.remove(tag);
      } else {
        _tags.add(tag);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rate Rider'),
      ),
      body: Consumer<RatingProvider>(
        builder: (context, ratingProvider, _) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  // Header
                  Center(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 48,
                          backgroundColor:
                              AppTheme.primaryColor,
                          child: const Icon(
                            Icons.person,
                            size: 48,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          widget.userName,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color:
                                AppTheme.darkTextPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'How was your ride?',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme
                                .darkTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Rating bar
                  Center(
                    child: RatingBar(
                      initialRating: _rating,
                      onChanged: (rating) {
                        setState(() {
                          _rating = rating;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Tags
                  const Text(
                    'Positive aspects',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.darkTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _availableTags.map((tag) {
                      bool isSelected =
                          _tags.contains(tag);
                      return GestureDetector(
                        onTap: () =>
                            _toggleTag(tag),
                        child: Container(
                          padding: const EdgeInsets
                              .symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppTheme
                                    .primaryColor
                                : AppTheme
                                    .primaryColor
                                    .withOpacity(0.1),
                            borderRadius:
                                BorderRadius
                                    .circular(12),
                            border: Border.all(
                              color: AppTheme
                                  .primaryColor,
                              width: isSelected
                                  ? 2
                                  : 1,
                            ),
                          ),
                          child: Text(
                            tag,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  FontWeight.w600,
                              color: isSelected
                                  ? Colors.white
                                  : AppTheme
                                      .primaryColor,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 32),

                  // Comment
                  const Text(
                    'Additional Comments',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.darkTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller:
                        _commentController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText:
                          'Share your experience...',
                      prefixIcon: const Padding(
                        padding:
                            EdgeInsets.only(top:
                                12),
                        child:
                            Icon(Icons.message),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Submit button
                  PrimaryButton(
                    label: 'Submit Rating',
                    isLoading:
                        ratingProvider.isLoading,
                    onPressed: () async {
                      UserModel? user = context
                          .read<AuthProvider>()
                          .currentUser;

                      if (user == null) {
                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Please login first'),
                          ),
                        );
                        return;
                      }

                      bool success = await ratingProvider
                          .createRating(
                        rideId: widget.rideId,
                        ratedById: user.id,
                        ratedUserId:
                            widget.ratedUserId,
                        rating: _rating,
                        comment:
                            _commentController.text,
                        tags: _tags,
                      );

                      if (success) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'Rating submitted!'),
                            ),
                          );
                          Navigator.pop(context);
                        }
                      } else {
                        if (context.mounted) {
                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            SnackBar(
                              content: Text(
                                ratingProvider.error ??
                                    'Failed to submit rating',
                              ),
                            ),
                          );
                        }
                      }
                    },
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
