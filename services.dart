class Services {
  static double calculateDeliveryFee({required double distanceInKm, double baseFee = 20.0, double perKmFee = 5.0}) {
    if (distanceInKm <= 3.0) {
      return baseFee;
    } else {
      return baseFee + ((distanceInKm - 3.0) * perKmFee);
    }
  }
}
