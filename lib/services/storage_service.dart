import 'package:get_storage/get_storage.dart';

class StorageService {
  static final cache = GetStorage();

  // ! malumot yozish -> write
  static void malumotYozish(String key, dynamic qiymat) async {
    await cache.write(key, qiymat);
  }

  // ! malumot oqish -> read
  static dynamic malumotOqish(String key) {
    return cache.read(key);
  }

  // ! malumot ochirish -> remove
  static void malumotOchirish(String key) async {
    await cache.remove(key);
  }
}
