enum RoleType {
  parent,
  admin,
  partner,
}

extension RoleName on RoleType {
  String get displayName {
    switch (this) {
      case RoleType.parent:
        return "Parent / User";
      case RoleType.admin:
        return "Admin";
      case RoleType.partner:
        return "Event Partner";
    }
  }
}
