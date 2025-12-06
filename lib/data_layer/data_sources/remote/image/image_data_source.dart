import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:minhaloja/infra/infra.dart';

class ImageDataSource {
  final FirebaseStorage _firebase;

  ImageDataSource({
    required FirebaseStorage firebase,
  }) : _firebase = firebase;

  Future<Result<UploadTask>> uploadImage({
    required StorageType storageType,
    required File file,
  }) async {
    try {
      debugPrint(storageType.toString());
      String ref =
          '${storageType.toString()}/img-${DateTime.now().toString()}.jpeg';

      final storageRef = _firebase.ref().child(ref);
      final response = storageRef.putFile(
        file,
        SettableMetadata(
          cacheControl: "public, max-age=300",
          contentType: "image/png",
          customMetadata: {"user": "123"},
        ),
      );
      await response.whenComplete(() => debugPrint('File uploaded'));
      await response.catchError(() => debugPrint('Error uploaded'));

      debugPrint(response.toString());
      return Result.success(response);
    } on FirebaseException catch (e) {
      debugPrint(e.message);
      return Result.error(FailureError(e));
    }
  }

  // deleteImage(int index) async {
  //   await storage.ref(refs[index].fullPath).delete();
  //   arquivos.removeAt(index);
  //   refs.removeAt(index);
  //   setState(() {});
  // }
}
