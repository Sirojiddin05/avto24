class NavBar {
  final int id;
  final String title;
  final String selectedIcon;
  final String unSelectedIcon;
  final String package;

  const NavBar({
    required this.package,
    required this.title,
    required this.id,
    required this.selectedIcon,
    required this.unSelectedIcon,
  });
}
