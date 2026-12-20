class Member {
  final int? id;
  final String fullName;
  final String nrp;
  final String nim;
  final String studyProgram;
  final String generation;
  final String phone;
  final String address;
  final String status;
  final String joinDate;
  final String notes;

  const Member({
    this.id,
    required this.fullName,
    required this.nrp,
    required this.nim,
    required this.studyProgram,
    required this.generation,
    required this.phone,
    required this.address,
    required this.status,
    required this.joinDate,
    required this.notes,
  });

  Map<String, Object?> toMap() => {
    'id': id,
    'full_name': fullName,
    'nrp': nrp,
    'nim': nim,
    'study_program': studyProgram,
    'generation': generation,
    'phone': phone,
    'address': address,
    'status': status,
    'join_date': joinDate,
    'notes': notes,
  };

  factory Member.fromMap(Map<String, Object?> map) => Member(
    id: map['id'] as int?,
    fullName: map['full_name'] as String,
    nrp: map['nrp'] as String,
    nim: map['nim'] as String,
    studyProgram: map['study_program'] as String,
    generation: map['generation'] as String,
    phone: map['phone'] as String,
    address: map['address'] as String,
    status: map['status'] as String,
    joinDate: map['join_date'] as String,
    notes: map['notes'] as String,
  );
}
