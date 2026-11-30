/// Response models for the Tip Calculator API.

/// API Response wrapper.
class TipcalculatorResponse {
  final String status;
  final dynamic error;
  final TipcalculatorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TipcalculatorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TipcalculatorResponse.fromJson(Map<String, dynamic> json) => TipcalculatorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TipcalculatorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Tip Calculator API.

class TipcalculatorData {
  num? billAmount;
  num? tipPercentage;
  num? tipAmount;
  num? totalAmount;
  String? currency;
  num? splitBetween;
  TipcalculatorDataPerPerson? perPerson;
  List<TipcalculatorDataCommonTipAmountsItem>? commonTipAmounts;
  TipcalculatorDataFormatted? formatted;

  TipcalculatorData({
    this.billAmount,
    this.tipPercentage,
    this.tipAmount,
    this.totalAmount,
    this.currency,
    this.splitBetween,
    this.perPerson,
    this.commonTipAmounts,
    this.formatted,
  });

  factory TipcalculatorData.fromJson(Map<String, dynamic> json) => TipcalculatorData(
      billAmount: json['bill_amount'],
      tipPercentage: json['tip_percentage'],
      tipAmount: json['tip_amount'],
      totalAmount: json['total_amount'],
      currency: json['currency'],
      splitBetween: json['split_between'],
      perPerson: json['per_person'] != null ? TipcalculatorDataPerPerson.fromJson(json['per_person']) : null,
      commonTipAmounts: (json['common_tip_amounts'] as List?)?.map((e) => TipcalculatorDataCommonTipAmountsItem.fromJson(e)).toList(),
      formatted: json['formatted'] != null ? TipcalculatorDataFormatted.fromJson(json['formatted']) : null,
    );
}

class TipcalculatorDataPerPerson {
  num? billAmount;
  num? tipAmount;
  num? totalAmount;

  TipcalculatorDataPerPerson({
    this.billAmount,
    this.tipAmount,
    this.totalAmount,
  });

  factory TipcalculatorDataPerPerson.fromJson(Map<String, dynamic> json) => TipcalculatorDataPerPerson(
      billAmount: json['bill_amount'],
      tipAmount: json['tip_amount'],
      totalAmount: json['total_amount'],
    );
}

class TipcalculatorDataCommonTipAmountsItem {
  num? percentage;
  num? tipAmount;
  num? total;
  num? perPerson;

  TipcalculatorDataCommonTipAmountsItem({
    this.percentage,
    this.tipAmount,
    this.total,
    this.perPerson,
  });

  factory TipcalculatorDataCommonTipAmountsItem.fromJson(Map<String, dynamic> json) => TipcalculatorDataCommonTipAmountsItem(
      percentage: json['percentage'],
      tipAmount: json['tip_amount'],
      total: json['total'],
      perPerson: json['per_person'],
    );
}

class TipcalculatorDataFormatted {
  String? billAmount;
  String? tipAmount;
  String? totalAmount;
  String? perPersonTotal;

  TipcalculatorDataFormatted({
    this.billAmount,
    this.tipAmount,
    this.totalAmount,
    this.perPersonTotal,
  });

  factory TipcalculatorDataFormatted.fromJson(Map<String, dynamic> json) => TipcalculatorDataFormatted(
      billAmount: json['bill_amount'],
      tipAmount: json['tip_amount'],
      totalAmount: json['total_amount'],
      perPersonTotal: json['per_person_total'],
    );
}

class TipcalculatorRequest {
  double amount;
  double? percentage;
  int? people;
  String? currency;

  TipcalculatorRequest({
    required this.amount,
    this.percentage,
    this.people,
    this.currency,
  });

  Map<String, dynamic> toJson() => {
      'amount': amount,
      if (percentage != null) 'percentage': percentage,
      if (people != null) 'people': people,
      if (currency != null) 'currency': currency,
    };
}
