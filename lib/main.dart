import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MembershipCardApp());
}

class MembershipCardApp extends StatelessWidget {
  const MembershipCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CPU Membership Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0C1B4D),
        useMaterial3: true,
      ),
      home: const MembershipCardScreen(),
    );
  }
}

class Member {
  final String name;
  final String org;
  final String role;
  final String memberId;
  final String photoUrl;
  final String orgUrl;

  const Member({
    required this.name,
    required this.org,
    required this.role,
    required this.memberId,
    required this.photoUrl,
    required this.orgUrl,
  });
}

class MembershipCardScreen extends StatelessWidget {
  const MembershipCardScreen({super.key});

  static const member = Member(
    name: 'Johnmarc Jayme',
    org: 'Software Engineering',
    role: 'Active Member',
    memberId: '25-1949-03',
    photoUrl:
        'https://raw.githubusercontent.com/ohimeee/Jayme_Johnmarc_Lab5/main/assets/member_photo.jpg',
    orgUrl: 'https://www.facebook.com/CentralPhilippineUniversity.CPU/',
  );

  Future<void> _openOrgPage(BuildContext context) async {
    final uri = Uri.parse(member.orgUrl);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the organization page.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F1EC),
      appBar: AppBar(
        title: Text(
          'Digital Membership Card',
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF0C1B4D),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _MembershipCard(member: member),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () => _openOrgPage(context),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Visit Organization Page'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFC72C),
                  foregroundColor: const Color(0xFF0C1B4D),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MembershipCard extends StatelessWidget {
  const _MembershipCard({required this.member});

  final Member member;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0C1B4D), Color(0xFF16308C)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.school, color: Colors.white.withValues(alpha: 0.9)),
              const SizedBox(width: 8),
              Text(
                'Central Philippine University',
                style: GoogleFonts.playfairDisplay(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 84,
                  height: 84,
                  child: CachedNetworkImage(
                    imageUrl: member.photoUrl,
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -0.4),
                    imageBuilder: (context, imageProvider) => Transform.scale(
                      scale: 1.6,
                      child: Image(image: imageProvider, fit: BoxFit.cover),
                    ),
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    ),
                    errorWidget: (context, url, error) => const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      member.name,
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      member.org,
                      style: GoogleFonts.lato(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC72C),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        member.role,
                        style: GoogleFonts.lato(
                          color: const Color(0xFF0C1B4D),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white24),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'MEMBER ID',
                style: GoogleFonts.lato(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 11,
                  letterSpacing: 1,
                ),
              ),
              Text(
                member.memberId,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
