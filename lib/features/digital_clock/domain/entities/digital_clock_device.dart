class DigitalClockDevice {
  final String deviceId;
  final String productCode;
  final String clockModel;
  final String macAddress;
  final String hardwareVersion;
  final String firmwareVersion;
  final String displayType;
  final String screenSize;
  final String category;
  final String productionDate;
  final String status;
  final String? masjidId;
  final String? masjidName;
  final String? location;
  final String? distributor;
  final String? executive;
  final String? connection;

  const DigitalClockDevice({
    required this.deviceId,
    this.productCode = 'MC - B',
    required this.clockModel,
    required this.macAddress,
    required this.hardwareVersion,
    required this.firmwareVersion,
    this.displayType = 'LED Digital Display',
    this.screenSize = '32 Inch',
    this.category = 'Masjid Clock',
    required this.productionDate,
    required this.status,
    this.masjidId,
    this.masjidName,
    this.location,
    this.distributor,
    this.executive,
    this.connection,
  });
}
