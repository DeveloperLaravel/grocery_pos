List<String> parseDevices(String input) =>
    input.trim().split(RegExp(r'[\s,،]+'));
List<String> deviceIds(Map<String, dynamic> claims) =>
    (claims['allowedDeviceFingerprints'] as List).cast<String>();
int distinctDevices(Iterable<Map<String, dynamic>> records) =>
    records.expand(deviceIds).toSet().length;
