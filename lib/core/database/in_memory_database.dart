import 'package:get/get.dart';

class InMemoryDatabase {
  static final InMemoryDatabase instance = InMemoryDatabase._internal();
  InMemoryDatabase._internal() {
    _seedData();
  }

  // MySQL Tables Simulated as reactive GetX Lists
  final users = <Map<String, dynamic>>[].obs;
  final businesses = <Map<String, dynamic>>[].obs;
  final businessMembers = <Map<String, dynamic>>[].obs;
  final parties = <Map<String, dynamic>>[].obs;
  final partySessions = <Map<String, dynamic>>[].obs;
  final amountEntries = <Map<String, dynamic>>[].obs;
  final bills = <Map<String, dynamic>>[].obs;
  final billItems = <Map<String, dynamic>>[].obs;
  final attachments = <Map<String, dynamic>>[].obs;
  final activityLogs = <Map<String, dynamic>>[].obs;
  final otpLogs = <Map<String, dynamic>>[].obs;

  void _seedData() {
    // 1. Seed Current User
    users.assignAll([
      {
        'user_id': 'USR001',
        'name': 'Alex Martin',
        'mobile_number': '9876543210',
        'profile_image': null,
        'is_active': true,
        'created_at': DateTime.now().subtract(const Duration(days: 30)),
        'updated_at': DateTime.now().subtract(const Duration(days: 30)),
      }
    ]);

    // 2. Seed Businesses
    businesses.assignAll([
      {
        'business_id': 'BIZ001',
        'business_name': 'Novexa Enterprise',
        'description': 'Wholesale',
        'is_active': true,
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(days: 20)),
        'updated_at': DateTime.now().subtract(const Duration(days: 20)),
      },
      {
        'business_id': 'BIZ002',
        'business_name': 'Shree Prabhanand Imitation',
        'description': 'Retail',
        'is_active': true,
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(days: 15)),
        'updated_at': DateTime.now().subtract(const Duration(days: 15)),
      },
    ]);

    // 3. Seed Business Members
    businessMembers.assignAll([
      {
        'business_member_id': 'MBR001',
        'business_id': 'BIZ001',
        'user_id': 'USR001',
        'mobile_number': '9876543210',
        'added_by_user_id': 'USR001',
        'is_active': true,
        'is_deleted': false,
        'created_at': DateTime.now().subtract(const Duration(days: 20)),
        'updated_at': DateTime.now().subtract(const Duration(days: 20)),
      },
      {
        'business_member_id': 'MBR002',
        'business_id': 'BIZ002',
        'user_id': 'USR001',
        'mobile_number': '9876543210',
        'added_by_user_id': 'USR001',
        'is_active': true,
        'is_deleted': false,
        'created_at': DateTime.now().subtract(const Duration(days: 15)),
        'updated_at': DateTime.now().subtract(const Duration(days: 15)),
      },
      // Additional mock partners for business display
      {
        'business_member_id': 'MBR003',
        'business_id': 'BIZ001',
        'user_id': 'USR002',
        'mobile_number': '9988776655',
        'added_by_user_id': 'USR001',
        'is_active': true,
        'is_deleted': false,
        'created_at': DateTime.now().subtract(const Duration(days: 19)),
        'updated_at': DateTime.now().subtract(const Duration(days: 19)),
      },
      {
        'business_member_id': 'MBR004',
        'business_id': 'BIZ001',
        'user_id': 'USR003',
        'mobile_number': '9888877777',
        'added_by_user_id': 'USR001',
        'is_active': true,
        'is_deleted': false,
        'created_at': DateTime.now().subtract(const Duration(days: 18)),
        'updated_at': DateTime.now().subtract(const Duration(days: 18)),
      }
    ]);

    // 4. Seed Parties (Customers & Suppliers)
    parties.assignAll([
      {
        'party_id': 'PTY001',
        'business_id': 'BIZ001',
        'party_type': 'CUSTOMER',
        'party_name': 'Kishan Akbari',
        'mobile_number': '9988776655',
        'address': 'Surat, India',
        'current_balance': 4150.0, // Calculated: +5000 (got) - 1200 (get) + 350 (got)
        'notes': 'Vip Customer',
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(days: 10)),
        'updated_at': DateTime.now().subtract(const Duration(days: 1)),
      },
      {
        'party_id': 'PTY002',
        'business_id': 'BIZ001',
        'party_type': 'CUSTOMER',
        'party_name': 'Acme Corporation',
        'mobile_number': '8877665544',
        'address': 'Mumbai, India',
        'current_balance': 14550.0, // Calculated: +15000 (got) - 450 (get)
        'notes': 'Corporate client',
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(days: 8)),
        'updated_at': DateTime.now().subtract(const Duration(days: 3)),
      },
      {
        'party_id': 'PTY003',
        'business_id': 'BIZ001',
        'party_type': 'SUPPLIER',
        'party_name': 'Rahul Traders',
        'mobile_number': '7766554433',
        'address': 'Ahmedabad, India',
        'current_balance': -2000.0,
        'notes': 'Imitation jewelry supplier',
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(days: 15)),
        'updated_at': DateTime.now().subtract(const Duration(days: 15)),
      },
      {
        'party_id': 'PTY004',
        'business_id': 'BIZ001',
        'party_type': 'CUSTOMER',
        'party_name': 'Mahadev Enterprise',
        'mobile_number': '6655443322',
        'address': 'Rajkot, India',
        'current_balance': 0.0,
        'notes': 'Retailer customer',
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(days: 5)),
        'updated_at': DateTime.now().subtract(const Duration(days: 5)),
      }
    ]);

    // 5. Seed Amount Entries (Ledger Entries)
    amountEntries.assignAll([
      {
        'entry_id': 'ENT001',
        'business_id': 'BIZ001',
        'party_id': 'PTY001',
        'session_id': null,
        'entry_type': 'YOU_GET',
        'amount': 5000.0,
        'entry_date': DateTime.now().subtract(const Duration(days: 1)),
        'notes': 'Advance Project Milestone 1',
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(days: 1)),
        'updated_at': DateTime.now().subtract(const Duration(days: 1)),
      },
      {
        'entry_id': 'ENT002',
        'business_id': 'BIZ001',
        'party_id': 'PTY001',
        'session_id': null,
        'entry_type': 'YOU_GIVE',
        'amount': 1200.0,
        'entry_date': DateTime.now(),
        'notes': 'Material supply reimbursement out',
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now(),
        'updated_at': DateTime.now(),
      },
      {
        'entry_id': 'ENT003',
        'business_id': 'BIZ001',
        'party_id': 'PTY001',
        'session_id': null,
        'entry_type': 'YOU_GET',
        'amount': 350.0,
        'entry_date': DateTime.now().subtract(const Duration(hours: 3)),
        'notes': 'Extra travel logistics fuel allowance',
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(hours: 3)),
        'updated_at': DateTime.now().subtract(const Duration(hours: 3)),
      },
      {
        'entry_id': 'ENT004',
        'business_id': 'BIZ001',
        'party_id': 'PTY002',
        'session_id': null,
        'entry_type': 'YOU_GET',
        'amount': 15000.0,
        'entry_date': DateTime.now().subtract(const Duration(days: 3)),
        'notes': 'Retainer Initialization Setup',
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(days: 3)),
        'updated_at': DateTime.now().subtract(const Duration(days: 3)),
      },
      {
        'entry_id': 'ENT005',
        'business_id': 'BIZ001',
        'party_id': 'PTY002',
        'session_id': null,
        'entry_type': 'YOU_GIVE',
        'amount': 450.0,
        'entry_date': DateTime.now().subtract(const Duration(days: 5)),
        'notes': 'Logistics handling support',
        'is_deleted': false,
        'created_by_user_id': 'USR001',
        'created_at': DateTime.now().subtract(const Duration(days: 5)),
        'updated_at': DateTime.now().subtract(const Duration(days: 5)),
      },
    ]);

    // 6. Seed Attachments
    attachments.assignAll([
      {
        'attachment_id': 'ATT001',
        'business_id': 'BIZ001',
        'party_id': 'PTY001',
        'session_id': null,
        'bill_id': null,
        'amount_entry_id': 'ENT002',
        'file_name': 'DOCUMENT.PDF',
        'file_url': 'mock_path/DOCUMENT.pdf',
        'file_type': 'PDF',
        'file_size': 1024,
        'is_deleted': false,
        'uploaded_by_user_id': 'USR001',
        'uploaded_at': DateTime.now(),
      },
      {
        'attachment_id': 'ATT002',
        'business_id': 'BIZ001',
        'party_id': 'PTY001',
        'session_id': null,
        'bill_id': null,
        'amount_entry_id': 'ENT001',
        'file_name': 'RECEIPT_IMG',
        'file_url': 'mock_path/RECEIPT_IMG.png',
        'file_type': 'IMAGE',
        'file_size': 2048,
        'is_deleted': false,
        'uploaded_by_user_id': 'USR001',
        'uploaded_at': DateTime.now().subtract(const Duration(days: 1)),
      },
      {
        'attachment_id': 'ATT003',
        'business_id': 'BIZ001',
        'party_id': 'PTY002',
        'session_id': null,
        'bill_id': null,
        'amount_entry_id': 'ENT005',
        'file_name': 'RECEIPT_IMG',
        'file_url': 'mock_path/RECEIPT_IMG.png',
        'file_type': 'IMAGE',
        'file_size': 2048,
        'is_deleted': false,
        'uploaded_by_user_id': 'USR001',
        'uploaded_at': DateTime.now().subtract(const Duration(days: 5)),
      }
    ]);
  }
}
