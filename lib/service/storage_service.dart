import 'package:get_storage/get_storage.dart';

class StorageService {
  // * write read delete

  static Future<void> writeData({
    required String key,
    required dynamic data,
  }) async {
    await GetStorage().write(key, data);
  }

  static dynamic readData({required String key}) {
    return GetStorage().read(key);
  }

  static Future<void> deleteInfo({required String key}) async {
    await GetStorage().remove(key);
  }
}
