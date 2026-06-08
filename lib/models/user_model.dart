class UserModel {
  final int? id;
  final String name;
  final String email;
  final String address;
  final String password;
  final String? avatarPath;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.address,
    required this.password,
    this.avatarPath,
  });

  // ── Convert UserModel → Map (for SQLite insert/update) ──
  Map<String, dynamic> toMap() {
    return {
      'id'         : id,
      'name'       : name,
      'email'      : email,
      'address'    : address,
      'password'   : password,
      'avatar_path': avatarPath,
    };
  }

  // ── Convert Map → UserModel (for SQLite read) ──
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id         : map['id']          as int?,
      name       : map['name']        as String,
      email      : map['email']       as String,
      address    : map['address']     as String,
      password   : map['password']    as String,
      avatarPath : map['avatar_path'] as String?,
    );
  }

  // ── CopyWith (update only changed fields) ──
  UserModel copyWith({
    int?    id,
    String? name,
    String? email,
    String? address,
    String? password,
    String? avatarPath,
  }) {
    return UserModel(
      id         : id          ?? this.id,
      name       : name        ?? this.name,
      email      : email       ?? this.email,
      address    : address     ?? this.address,
      password   : password    ?? this.password,
      avatarPath : avatarPath  ?? this.avatarPath,
    );
  }

  // ── For debugging ──
  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email, '
           'address: $address, avatarPath: $avatarPath)';
  }
}