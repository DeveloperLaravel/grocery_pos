class LicensePolicyEntity {
  final int maxDevices;
  final bool offlineActivationAllowed;
  final Duration clockTolerance;

  const LicensePolicyEntity(
      {this.maxDevices = 1,
      this.offlineActivationAllowed = true,
      this.clockTolerance = const Duration(hours: 24)});
}
