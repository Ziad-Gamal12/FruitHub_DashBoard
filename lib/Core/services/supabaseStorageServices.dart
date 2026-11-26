import 'dart:developer';
import 'dart:io';

import 'package:fruits_hub_dashboard/Core/errors/customExciption.dart';
import 'package:fruits_hub_dashboard/Core/services/Storage_Services.dart';
import 'package:fruits_hub_dashboard/constent.dart';
import 'package:path/path.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Supabasestorageservices implements StorageServices {
  static const fruitsImagesBucketname = "fruits_images";
  static late Supabase supabase;
  static Future<void> initSupabase() async {
    supabase = await Supabase.initialize(
      url: supabaseUrl,
      publishableKey: supaBasepublishableKey,
    );
  }

  @override
  Future<String> uploadFile({required File file}) async {
    try {
      final path = basename(file.path);
      await supabase.client.storage
          .from(fruitsImagesBucketname)
          .upload(path, file);
      String url =
          getfileUrl(bucketname: fruitsImagesBucketname, filepath: path);
      return url;
    } catch (e) {
      log("exeption from supabase storage service with upload file method and the problem is ${e.toString()}");
      throw Customexciption(message: e.toString());
    }
  }

  getfileUrl({required String bucketname, required String filepath}) {
    String url =
        supabase.client.storage.from(bucketname).getPublicUrl(filepath);
    return url;
  }
}
