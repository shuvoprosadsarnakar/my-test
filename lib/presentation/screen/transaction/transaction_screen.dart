import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsl_flutter_template/core/injector/injector.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction/cubits/transaction_cubit.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction/listeners/transaction_listener.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction/transaction_portrait_view.dart';
import 'package:tsl_flutter_template/presentation/widgets/widgets.dart';

@RoutePage()
class TransactionScreen extends Screen {
  const TransactionScreen({super.key});

  @override
  Widget buildViewWrapper({required Widget child}) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => injector<TransactionCubit>()..getTransactionList(),
        ),
      ],
      child: TransactionListener(child: child),
    );
  }

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return const TransactionPortraitView();
  }
}
