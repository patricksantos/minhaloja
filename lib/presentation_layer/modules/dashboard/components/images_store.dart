import 'dart:io';

import 'package:cross_file_image/cross_file_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:image_picker/image_picker.dart';
import 'package:insta_image_viewer/insta_image_viewer.dart';
import 'package:minhaloja/infra/infra.dart';
import 'package:minhaloja/presentation_layer/components/default_file_image.dart';
import 'package:minhaloja/presentation_layer/components/loading_manager.dart';
import 'package:minhaloja/presentation_layer/modules/dashboard/cubit/dashboard_cubit.dart';

class ImagesStore extends StatefulWidget {
  const ImagesStore({super.key});

  @override
  State<ImagesStore> createState() => _ImagesStoreState();
}

class _ImagesStoreState extends State<ImagesStore> with LoadingManager {
  late AuthCubit _authController;
  late DashboardCubit _dashboardCubit;

  XFile? logoUrl;
  XFile? backgroundUrl;

  @override
  void initState() {
    super.initState();
    _authController = Modular.get<AuthCubit>();
    _dashboardCubit = Modular.get<DashboardCubit>();
    Future.delayed(Duration.zero, () => executeStreams(context));
  }

  void executeStreams(BuildContext context) {
    handleLoadingOverlay(_dashboardCubit.loadingStream.stream, context);
  }

  @override
  Widget build(BuildContext context) {
    final design = DesignSystem.of(context);
    return BlocBuilder<AuthCubit, AuthState>(
      bloc: _authController,
      builder: (context, snapshot) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Images',
              style: design.h2(color: Colors.white),
            ),
            SizedBox(height: 10.height),
            if (logoUrl != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InstaImageViewer(
                    child: SizedBox(
                      height: 120,
                      child: Image(image: XFileImage(logoUrl!)),
                    ),
                  ),
                ],
              ),
            SizedBox(height: 10.height),
            DefaultFileImage(
              context: context,
              label: 'Selecione a sua Logo',
              onPressed: (value) async {
                setState(() {
                  logoUrl = value;
                });
                await _authController.uploadFile(
                  storageType: StorageType.store,
                  file: File(value?.path ?? ''),
                );
              },
            ),
            SizedBox(height: 8.height),
            if (backgroundUrl != null)
              InstaImageViewer(
                child: SizedBox(
                  height: 120,
                  child: Image(image: XFileImage(backgroundUrl!)),
                ),
              ),
            SizedBox(height: 8.height),
            DefaultFileImage(
              context: context,
              label: 'Selecione uma imagem de fundo',
              onPressed: (value) async {
                setState(() {
                  backgroundUrl = value;
                });
                await _authController.uploadFile(
                  storageType: StorageType.store,
                  file: File(value?.path ?? ''),
                );
              },
            ),
            SizedBox(height: 8.height)
          ],
        );
      },
    );
  }
}
