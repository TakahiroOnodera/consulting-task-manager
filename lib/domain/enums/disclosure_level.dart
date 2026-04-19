enum DisclosureLevel {
  private,
  managerVisible,
  public;

  String get label {
    switch (this) {
      case DisclosureLevel.private:
        return '非公開';
      case DisclosureLevel.managerVisible:
        return '上長に公開';
      case DisclosureLevel.public:
        return 'チーム公開';
    }
  }

  String get firestoreValue {
    switch (this) {
      case DisclosureLevel.private:
        return 'private';
      case DisclosureLevel.managerVisible:
        return 'manager_visible';
      case DisclosureLevel.public:
        return 'public';
    }
  }

  static DisclosureLevel fromFirestore(String value) {
    switch (value) {
      case 'private':
        return DisclosureLevel.private;
      case 'manager_visible':
        return DisclosureLevel.managerVisible;
      case 'public':
        return DisclosureLevel.public;
      default:
        return DisclosureLevel.private;
    }
  }
}
