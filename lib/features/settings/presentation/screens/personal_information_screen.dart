import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/presentation/providers/user_provider.dart';

class PersonalInformationScreen extends ConsumerWidget {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Personal Information')),
      body: user == null
          ? const Center(child: Text('User data not available.'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('Name', user.name),
                  _buildInfoRow('Student ID', user.studentId),
                  _buildInfoRow('Email', user.email),
                  _buildInfoRow('BUCC Department', user.buccDepartment),
                  _buildInfoRow('BUCC Designation', user.buccDesignation),
                  if (user.personalEmail != null)
                    _buildInfoRow('Personal Email', user.personalEmail!),
                  if (user.contactNumber != null)
                    _buildInfoRow('Contact Number', user.contactNumber!),
                  if (user.joinedBracu != null)
                    _buildInfoRow('Joined BRACU', user.joinedBracu!),
                  if (user.bracuDepartment != null)
                    _buildInfoRow('BRACU Department', user.bracuDepartment!),
                  if (user.rfid != null) _buildInfoRow('RFID', user.rfid!),
                  if (user.birthDate != null)
                    _buildInfoRow(
                      'Birth Date',
                      user.birthDate!.toLocal().toString().split(' ')[0],
                    ),
                  if (user.bloodGroup != null)
                    _buildInfoRow('Blood Group', user.bloodGroup!),
                  if (user.gender != null)
                    _buildInfoRow('Gender', user.gender!),
                  if (user.emergencyContact != null)
                    _buildInfoRow('Emergency Contact', user.emergencyContact!),
                  if (user.joinedBucc != null)
                    _buildInfoRow('Joined BUCC', user.joinedBucc!),
                  if (user.lastPromotion != null)
                    _buildInfoRow('Last Promotion', user.lastPromotion!),
                  if (user.memberStatus != null)
                    _buildInfoRow('Member Status', user.memberStatus!),
                  if (user.memberSkills != null &&
                      user.memberSkills!.isNotEmpty)
                    _buildInfoRow(
                      'Member Skills',
                      user.memberSkills!.join(', '),
                    ),
                  if (user.memberSocials != null &&
                      user.memberSocials!.isNotEmpty)
                    _buildSocials(user.memberSocials!),
                ],
              ),
            ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$title:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildSocials(List<dynamic> socials) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Socials:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8.0),
          ...socials
              .map((social) => Text('${social.platform}: ${social.url}'))
              .toList(),
        ],
      ),
    );
  }
}
