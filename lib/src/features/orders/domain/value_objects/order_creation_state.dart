import 'package:equatable/equatable.dart';

enum OrderCreationStep {
  fabricSelection,
  modelSelection,
  customerMeasurements,
  additionalOptions,
  orderInfo,
  orderConfirmation,
}

class OrderCreationState extends Equatable {
  final OrderCreationStep currentStep;
  final bool isLoading;
  final String? error;
  final bool isStepValid;

  const OrderCreationState({
    required this.currentStep,
    required this.isLoading,
    this.error,
    required this.isStepValid,
  });

  factory OrderCreationState.initial() {
    return OrderCreationState(
      currentStep: OrderCreationStep.fabricSelection,
      isLoading: false,
      error: null,
      isStepValid: false,
    );
  }

  OrderCreationState copyWith({
    OrderCreationStep? currentStep,
    bool? isLoading,
    String? error,
    bool? isStepValid,
  }) {
    return OrderCreationState(
      currentStep: currentStep ?? this.currentStep,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isStepValid: isStepValid ?? this.isStepValid,
    );
  }

  String get stepTitle {
    switch (currentStep) {
      case OrderCreationStep.fabricSelection:
        return 'اختيار القماش';
      case OrderCreationStep.modelSelection:
        return 'اختيار الموديلات';
      case OrderCreationStep.customerMeasurements:
        return 'قياسات العميل';
      case OrderCreationStep.additionalOptions:
        return 'خيارات إضافية';
      case OrderCreationStep.orderInfo:
        return 'معلومات الطلب';
      case OrderCreationStep.orderConfirmation:
        return 'تأكيد الطلب';
    }
  }

  @override
  List<Object?> get props => [currentStep, isLoading, error, isStepValid];
}
