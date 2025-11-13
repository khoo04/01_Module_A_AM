class EconomyModel {
  final String country;
  final String code;
  final String flag;
  final int gdpUSDBN;
  final double growthPCT;
  final int tradeBalanceUSDBn;

  EconomyModel({
    required this.country,
    required this.code,
    required this.flag,
    required this.gdpUSDBN,
    required this.growthPCT,
    required this.tradeBalanceUSDBn,
  });

  factory EconomyModel.fromJson(Map<String, dynamic> json) {
    return EconomyModel(
      country: json['country'],
      code: json['code'],
      flag: json['flag'],
      gdpUSDBN: json['gdp_usd_bn'],
      growthPCT: json['growth_pct'],
      tradeBalanceUSDBn: json['trade_balance_usd_bn'],
    );
  }
}
