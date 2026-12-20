sealed class LicenseEvent { const LicenseEvent(); }
class LoadLicense extends LicenseEvent { const LoadLicense(); }
class ValidateCurrentLicense extends LicenseEvent { const ValidateCurrentLicense(); }
