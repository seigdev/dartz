import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:moyo_dartz/environment.dart';
import 'package:moyo_dartz/http.dart';

class SomethingPage extends HookConsumerWidget {
  const SomethingPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataProvider = ref.watch(getDataProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(EnvironmentPath.baseUrl),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              dataProvider.when(
                data: (data) {
                  return data.fold(
                    (l) => Text(l.message),
                    (r) => Text(r.name),
                  );
                },
                error: (error, stack) {
                  return Text("$error");
                },
                loading: () {
                  return const Text("loaading oo");
                },
              ),
              ElevatedButton(
                onPressed: () {
                  DashboardService.tryError();
                },
                child: const Text("try error"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
