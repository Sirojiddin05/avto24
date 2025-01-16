import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/features/charging_processes/data/repositories_impl/transaction_history_repository_impl.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/usecases/get_transaction_history_usecase.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/bloc/transactions_bloc/transaction_history_bloc.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/pages/transaction_history_list.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/chargers_tab.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/chargings_list.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/app_bar_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/chevron_back_button.dart';
import 'package:avto_24_navigator_package/service_locator.dart';

class ChargingProcessesScreen extends StatefulWidget {
  const ChargingProcessesScreen({super.key});

  @override
  State<ChargingProcessesScreen> createState() => _ChargingProcessesScreenState();
}

class _ChargingProcessesScreenState extends State<ChargingProcessesScreen> with SingleTickerProviderStateMixin {
  late final TabController tabController;
  late final TransactionHistoryBloc transactionsBloc;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    transactionsBloc = TransactionHistoryBloc(
      GetTransactionHistoryUseCase(navigatorServiceLocator<TransactionHistoryRepositoryImpl>()),
    )..add(GetTransactionHistoryEvent());
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: BlocProvider.value(
        value: transactionsBloc,
        child: Scaffold(
          appBar: AppBarWrapper(
            hasBackButton: true,
            child: Row(
              children: [
                const ChevronBackButton(),
                Expanded(
                  child: ChargersTab(
                    tabController: tabController,
                  ),
                ),
              ],
            ),
          ),
          body: TabBarView(
            controller: tabController,
            physics: const BouncingScrollPhysics(),
            children: const [
              ChargingProcessList(),
              TransactionHistoryList(),
            ],
          ),
        ),
      ),
    );
  }
}
