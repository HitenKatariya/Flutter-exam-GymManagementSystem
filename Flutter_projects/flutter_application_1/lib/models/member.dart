class Member {
  int? id;
  String name;
  String phone;
  String email;
  String membershipPlan;
  String feesDueDate; // ISO date string
  String paymentStatus; // Paid / Due
  String paymentHistory; // simple comma separated history
  int attendance; // number of visits

  Member({
    this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.membershipPlan,
    required this.feesDueDate,
    required this.paymentStatus,
    this.paymentHistory = '',
    this.attendance = 0,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'phone': phone,
      'email': email,
      'membershipPlan': membershipPlan,
      'feesDueDate': feesDueDate,
      'paymentStatus': paymentStatus,
      'paymentHistory': paymentHistory,
      'attendance': attendance,
    };
    if (id != null) map['id'] = id;
    return map;
  }

  factory Member.fromMap(Map<String, dynamic> map) {
    return Member(
      id: map['id'] as int?,
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      membershipPlan: map['membershipPlan'] ?? '',
      feesDueDate: map['feesDueDate'] ?? '',
      paymentStatus: map['paymentStatus'] ?? 'Due',
      paymentHistory: map['paymentHistory'] ?? '',
      attendance: map['attendance'] ?? 0,
    );
  }
}
