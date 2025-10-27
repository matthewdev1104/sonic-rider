import 'dart:async';

import 'package:sonic_rider/Core/Enums/Enums.dart';
import 'package:sonic_rider/Core/Models/Drivers.dart';
import 'package:sonic_rider/Core/Models/UserPlaces.dart';
import 'package:sonic_rider/Core/Networking/ApiProvider.dart';

class Repository {
  static Future<AuthStatus> isUserAlreadyAuthenticated() async {
    return AuthStatus.Authenticated;
  }

  static Future<int> sendOTP(String phone) async {
    return await ApiProvider.sendOtpToUser(phone);
  }

  static Future<int> verifyOtp(String text) async {
    //just returning 1
    //somehow check the otp
    return await ApiProvider.verifyOtp(text);
  }

  static void getNearbyDrivers(
      StreamController<List<Driver>> nearbyDriverStreamController) {
    nearbyDriverStreamController.sink.add(ApiProvider.getNearbyDrivers());
  }

  static void addFavPlacesToDataBase(List<UserPlaces> data) {
    //
  }
}
