class ActivationResponseModel {
  final String licenseKey;
  final String payload;
  final String signature;
  const ActivationResponseModel(
      {required this.licenseKey,
      required this.payload,
      required this.signature});
}
