import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../../models/job_model.dart';
import '../../../../../data/network/api_endpoint.dart';

class JobCard extends StatelessWidget {
  final Job job;
  final VoidCallback onTap;
  final VoidCallback onBookmark;
  final bool isBookmarked;

  const JobCard({
    super.key,
    required this.job,
    required this.onTap,
    required this.onBookmark,
    this.isBookmarked = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //company header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //logo
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child:
                          job.jbCompanyHub != null &&
                                  job.jbCompanyHub!.isNotEmpty &&
                                  job.jbCompanyHub!.first.jbCompany?.logoUrl !=
                                      null &&
                                  job
                                      .jbCompanyHub!
                                      .first
                                      .jbCompany!
                                      .logoUrl!
                                      .isNotEmpty
                              ? CachedNetworkImage(
                                imageUrl: ApiEndpoint.getImageUrl(
                                  job.jbCompanyHub!.first.jbCompany!.logoUrl,
                                ),
                                fit: BoxFit.cover,
                                placeholder:
                                    (context, url) => Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: const Color(0xFFFF6B00),
                                      ),
                                    ),
                                errorWidget:
                                    (context, url, error) => Icon(
                                      Icons.business,
                                      color: Colors.grey[400],
                                    ),
                              )
                              : Icon(Icons.business, color: Colors.grey[400]),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job.companyName ?? 'Unknown Company',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 2),
                        if (job.companySpecialize != null &&
                            job.companySpecialize!.isNotEmpty)
                          Text(
                            job.companySpecialize!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                              height: 1.3,
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    ),
                    onPressed: onBookmark,
                    color:
                        isBookmarked
                            ? const Color(0xFFFF6B00)
                            : Colors.grey[600],
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    iconSize: 22,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              //job title
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'តំណែងការងារ',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    job.title ?? 'Untitled Job',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.3,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              //skills
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ជំនាញការងារ',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    job.skills!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[800],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              //location
              
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 15,
                    color: Color(0xFF1976D2),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      _buildLocationText(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF1976D2),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Divider(color: Colors.grey[300]),
              const SizedBox(height: 6),
              //footer applyRecordCount and posted date
              Row(
                children: [
                  Icon(Icons.people_outline, size: 15, color: Colors.grey[500]),
                  const SizedBox(width: 4),
                  Text(
                    '${job.applyRecordCount ?? 0} បេក្ខជន',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    _formatPostedDate(job.createdAt),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _buildLocationText() {
    final parts = <String>[];

    // Use province
    if (job.province != null && job.province!.isNotEmpty) {
      parts.add(job.province!);
    }

    // Use industry
    if (job.industry != null && job.industry!.isNotEmpty) {
      parts.add(job.industry!);
    }

    // Use work type name
    if (job.jbTypeWork?.name != null && job.jbTypeWork!.name!.isNotEmpty) {
      parts.add(job.jbTypeWork!.name!);
    }

    if (parts.isEmpty) {
      return 'មិនបានបញ្ជាក់';
    }

    return parts.join(' • ');
  }

  String _formatPostedDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return 'ថ្មីៗនេះ';
    }

    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays > 30) {
        final months = (difference.inDays / 30).floor();
        return 'បានចុះផ្សាយកាលពី$months ខែមុន';
      } else if (difference.inDays > 7) {
        final weeks = (difference.inDays / 7).floor();
        return 'បានចុះផ្សាយកាលពី$weeks សប្តាហ៍មុន';
      } else if (difference.inDays > 0) {
        return 'បានចុះផ្សាយកាលពី${difference.inDays} ថ្ងៃមុន';
      } else if (difference.inHours > 0) {
        return 'បានចុះផ្សាយកាលពី${difference.inHours} ម៉ោងមុន';
      } else {
        return 'ថ្មីៗនេះ';
      }
    } catch (e) {
      return dateString;
    }
  }
}
