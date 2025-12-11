class Breakpoints {
  static const double mobileMax = 600;
  static const double tabletMax = 1024;
  static const double laptopMax = 1366;

  static bool isMobile(double width) => width <= mobileMax;
  static bool isTablet(double width) =>
      width > mobileMax && width <= tabletMax;
  static bool isSmallLaptop(double width) =>
      width > tabletMax && width <= laptopMax;
  static bool isDesktop(double width) => width > laptopMax;
}
