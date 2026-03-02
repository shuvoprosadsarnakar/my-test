import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsl_flutter_template/core/injector/injector.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction/cubits/transaction_cubit.dart';
import 'package:tsl_flutter_template/presentation/screen/transaction_details/transaction_details_portrait_view.dart';
import 'package:tsl_flutter_template/presentation/widgets/widgets.dart';

@RoutePage()
class TransactionDetailsScreen extends Screen {
  const TransactionDetailsScreen({super.key});

  @override
  Widget buildViewWrapper({required Widget child}) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => injector<TransactionCubit>()..getTransactionList(),
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildMobilePortraitView(BuildContext context) {
    return TransactionDetailsPortraitView();
  }
}
