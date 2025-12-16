import '../common/money.dart';

/// Reprice Response Model
/// Response from POST /api/flights/AirRevalidate/airRevalidate/CASH

class RepriceResponse {
  final List<ApiError>? errors;
  final bool isValid;
  final List<PricedItinerary> pricedItineraries;
  final bool success;
  final String? airelines;
  final String? departureCity;
  final String? destinationCity;
  final String? denierVol;
  final List<ExtraService>? extraServices;
  final List<List<ExtraService>>? extraServicess;
  final List<String>? rules;
  final String? erreurType;
  final bool? extrPerGroup;
  final String? tierCurrency;
  final String? customerCharge;
  final String? cabinClass;
  final AvailabilityRules? availabilityRules;
  final String? warningMsg;
  final UpSellList? upSellList;

  RepriceResponse({
    this.errors,
    required this.isValid,
    required this.pricedItineraries,
    required this.success,
    this.airelines,
    this.departureCity,
    this.destinationCity,
    this.denierVol,
    this.extraServices,
    this.extraServicess,
    this.rules,
    this.erreurType,
    this.extrPerGroup,
    this.tierCurrency,
    this.customerCharge,
    this.cabinClass,
    this.availabilityRules,
    this.warningMsg,
    this.upSellList,
  });

  factory RepriceResponse.fromJson(Map<String, dynamic> json) {
    return RepriceResponse(
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => ApiError.fromJson(e))
          .toList(),
      isValid: json['isValid'] ?? false,
      pricedItineraries: (json['pricedItineraries'] as List<dynamic>?)
              ?.map((e) => PricedItinerary.fromJson(e))
              .toList() ??
          [],
      success: json['success'] ?? false,
      airelines: json['airelines']?.toString(),
      departureCity: json['departureCity']?.toString(),
      destinationCity: json['destinationCity']?.toString(),
      denierVol: json['denierVol']?.toString(),
      extraServices: (json['extraServices'] as List<dynamic>?)
          ?.map((e) => ExtraService.fromJson(e))
          .toList(),
      extraServicess: (json['extraServicess'] as List<dynamic>?)
          ?.map((innerList) => (innerList as List<dynamic>)
              .map((e) => ExtraService.fromJson(e))
              .toList())
          .toList(),
      rules: (json['rules'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      erreurType: json['erreurType']?.toString(),
      extrPerGroup: json['extrPerGroup'],
      tierCurrency: json['tierCurrency']?.toString(),
      customerCharge: json['customerCharge']?.toString(),
      cabinClass: json['cabinClass']?.toString(),
      availabilityRules: json['availabilityRules'] != null
          ? AvailabilityRules.fromJson(json['availabilityRules'])
          : null,
      warningMsg: json['warningMsg']?.toString(),
      upSellList: json['upSellList'] != null
          ? UpSellList.fromJson(json['upSellList'])
          : null,
    );
  }
}

class PricedItinerary {
  final List<AirItineraryPricingInfo> airItineraryPricingInfos;
  final String? directionInd;
  final bool? isPassportMandatory;
  final bool? isResidentFare;
  final bool? isDomestic;
  final List<OriginDestinationOption> originDestinationOptions;
  final RequiredFieldsToBook requiredFieldsToBook;
  final List<String>? residentFareDocumentTypeLists;
  final int? sequenceNumber;
  final String? ticketType;
  final String validatingAirlineCode;
  final String? classType;
  final int nbStop;
  final String soldeBlock;
  final String codeGds;
  final int idGds;
  final String fareSourceCode;
  final String? refund;
  final String? fareType;
  final String? officeId;
  final String cabinClass;
  final FareRulesResponseModel? fareRulesResponseModel;
  final bool baggageAllowance;
  final String? gdsTimeZone;
  final String? gdsNotification;
  final String? gdsDisplayNotif;
  final String? gdsDevise;
  final int? idEntite;
  final String? codeDevise;
  final List<String>? typePassenger;
  final bool? onFareBasic;
  final String? gdsCountry;
  final bool? flightRequirements;
  final List<String>? fareFamilyList;
  final int? flightType;
  final bool? orderNow;
  final String? tourCode;
  final List<String>? accountCodes;
  final String? promoCode;
  final bool? negoFare;
  final List<String>? offerIds;
  final String? familyInformation;

  PricedItinerary({
    required this.airItineraryPricingInfos,
    this.directionInd,
    this.isPassportMandatory,
    this.isResidentFare,
    this.isDomestic,
    required this.originDestinationOptions,
    required this.requiredFieldsToBook,
    this.residentFareDocumentTypeLists,
    this.sequenceNumber,
    this.ticketType,
    required this.validatingAirlineCode,
    this.classType,
    required this.nbStop,
    required this.soldeBlock,
    required this.codeGds,
    required this.idGds,
    required this.fareSourceCode,
    this.refund,
    this.fareType,
    this.officeId,
    required this.cabinClass,
    this.fareRulesResponseModel,
    required this.baggageAllowance,
    this.gdsTimeZone,
    this.gdsNotification,
    this.gdsDisplayNotif,
    this.gdsDevise,
    this.idEntite,
    this.codeDevise,
    this.typePassenger,
    this.onFareBasic,
    this.gdsCountry,
    this.flightRequirements,
    this.fareFamilyList,
    this.flightType,
    this.orderNow,
    this.tourCode,
    this.accountCodes,
    this.promoCode,
    this.negoFare,
    this.offerIds,
    this.familyInformation,
  });

  factory PricedItinerary.fromJson(Map<String, dynamic> json) {
    return PricedItinerary(
      airItineraryPricingInfos: (json['airItineraryPricingInfos'] as List<dynamic>?)
              ?.map((e) => AirItineraryPricingInfo.fromJson(e))
              .toList() ??
          [],
      directionInd: json['directionInd']?.toString(),
      isPassportMandatory: json['isPassportMandatory'],
      isResidentFare: json['isResidentFare'],
      isDomestic: json['isDomestic'],
      originDestinationOptions: (json['originDestinationOptions'] as List<dynamic>?)
              ?.map((e) => OriginDestinationOption.fromJson(e))
              .toList() ??
          [],
      requiredFieldsToBook: RequiredFieldsToBook.fromJson(json['requiredFieldsToBook'] ?? {}),
      residentFareDocumentTypeLists: (json['residentFareDocumentTypeLists'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      sequenceNumber: json['sequenceNumber'],
      ticketType: json['ticketType']?.toString(),
      validatingAirlineCode: json['validatingAirlineCode']?.toString() ?? '',
      classType: json['classType']?.toString(),
      nbStop: json['nbStop'] ?? 0,
      soldeBlock: json['soldeBlock']?.toString() ?? '',
      codeGds: json['codeGds']?.toString() ?? '',
      idGds: json['idGds'] ?? 0,
      fareSourceCode: json['fareSourceCode']?.toString() ?? '',
      refund: json['refund']?.toString(),
      fareType: json['fareType']?.toString(),
      officeId: json['officeId']?.toString(),
      cabinClass: json['cabinClass']?.toString() ?? '',
      fareRulesResponseModel: json['fareRulesResponseModel'] != null
          ? FareRulesResponseModel.fromJson(json['fareRulesResponseModel'])
          : null,
      baggageAllowance: json['baggageAllowance'] ?? false,
      gdsTimeZone: json['gdsTimeZone']?.toString(),
      gdsNotification: json['gdsNotification']?.toString(),
      gdsDisplayNotif: json['gdsDisplayNotif']?.toString(),
      gdsDevise: json['gdsDevise']?.toString(),
      idEntite: json['idEntite'],
      codeDevise: json['codeDevise']?.toString(),
      typePassenger: (json['typePassenger'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      onFareBasic: json['onFareBasic'],
      gdsCountry: json['gdsCountry']?.toString(),
      flightRequirements: json['flightRequirements'],
      fareFamilyList: (json['fareFamilyList'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      flightType: json['flightType'],
      orderNow: json['orderNow'],
      tourCode: json['tourCode']?.toString(),
      accountCodes: (json['accountCodes'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      promoCode: json['promoCode']?.toString(),
      negoFare: json['negoFare'],
      offerIds: (json['offerIds'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      familyInformation: json['familyInformation']?.toString(),
    );
  }
}

class AirItineraryPricingInfo {
  final String? fareType;
  final String? isRefundable;
  final ItinTotalFare itinTotalFare;
  final List<PtcFareBreakdown> ptcFareBreakdowns;

  AirItineraryPricingInfo({
    this.fareType,
    this.isRefundable,
    required this.itinTotalFare,
    required this.ptcFareBreakdowns,
  });

  factory AirItineraryPricingInfo.fromJson(Map<String, dynamic> json) {
    return AirItineraryPricingInfo(
      fareType: json['fareType']?.toString(),
      isRefundable: json['isRefundable']?.toString(),
      itinTotalFare: ItinTotalFare.fromJson(json['itinTotalFare'] ?? {}),
      ptcFareBreakdowns: (json['ptcFareBreakdowns'] as List<dynamic>?)
              ?.map((e) => PtcFareBreakdown.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class ItinTotalFare {
  final Money? actualFare;
  final Money baseFare;
  final Money? equivFare;
  final Money? serviceTax;
  final Money totalFare;
  final Money? avgTotalFare;
  final Money? totalTax;
  final double totaleFare;
  final String? ccFee;
  final String? totalFareCC;
  final double agenceComm;
  final Money totalFareSource;
  final double discount;

  ItinTotalFare({
    this.actualFare,
    required this.baseFare,
    this.equivFare,
    this.serviceTax,
    required this.totalFare,
    this.avgTotalFare,
    this.totalTax,
    required this.totaleFare,
    this.ccFee,
    this.totalFareCC,
    required this.agenceComm,
    required this.totalFareSource,
    required this.discount,
  });

  factory ItinTotalFare.fromJson(Map<String, dynamic> json) {
    return ItinTotalFare(
      actualFare: json['actualFare'] != null ? Money.fromJson(json['actualFare']) : null,
      baseFare: Money.fromJson(json['baseFare'] ?? {}),
      equivFare: json['equivFare'] != null ? Money.fromJson(json['equivFare']) : null,
      serviceTax: json['serviceTax'] != null ? Money.fromJson(json['serviceTax']) : null,
      totalFare: Money.fromJson(json['totalFare'] ?? {}),
      avgTotalFare: json['avgTotalFare'] != null ? Money.fromJson(json['avgTotalFare']) : null,
      totalTax: json['totalTax'] != null ? Money.fromJson(json['totalTax']) : null,
      totaleFare: (json['totaleFare'] ?? 0).toDouble(),
      ccFee: json['ccFee']?.toString(),
      totalFareCC: json['totalFareCC']?.toString(),
      agenceComm: (json['agenceComm'] ?? 0).toDouble(),
      totalFareSource: Money.fromJson(json['totalFareSource'] ?? {}),
      discount: (json['discount'] ?? 0).toDouble(),
    );
  }
}

class PtcFareBreakdown {
  final PassengerFare passengerFare;
  final PassengerTypeQuantity passengerTypeQuantity;
  final AppliedRule? appliedRule;

  PtcFareBreakdown({
    required this.passengerFare,
    required this.passengerTypeQuantity,
    this.appliedRule,
  });

  factory PtcFareBreakdown.fromJson(Map<String, dynamic> json) {
    return PtcFareBreakdown(
      passengerFare: PassengerFare.fromJson(json['passengerFare'] ?? {}),
      passengerTypeQuantity: PassengerTypeQuantity.fromJson(json['passengerTypeQuantity'] ?? {}),
      appliedRule: json['appliedRule'] != null ? AppliedRule.fromJson(json['appliedRule']) : null,
    );
  }
}

class PassengerFare {
  final Money baseFare;
  final Money tax;
  final Money totalFare;
  final Money? adminFee;
  final Money? voidFee;
  final Money? refundFee;
  final Money totalFareSource;
  final double? discount;
  final double? agenceComm;
  final String? typeComm;

  PassengerFare({
    required this.baseFare,
    required this.tax,
    required this.totalFare,
    this.adminFee,
    this.voidFee,
    this.refundFee,
    required this.totalFareSource,
    this.discount,
    this.agenceComm,
    this.typeComm,
  });

  factory PassengerFare.fromJson(Map<String, dynamic> json) {
    return PassengerFare(
      baseFare: Money.fromJson(json['baseFare'] ?? {}),
      tax: Money.fromJson(json['tax'] ?? {}),
      totalFare: Money.fromJson(json['totalFare'] ?? {}),
      adminFee: json['adminFee'] != null ? Money.fromJson(json['adminFee']) : null,
      voidFee: json['voidFee'] != null ? Money.fromJson(json['voidFee']) : null,
      refundFee: json['refundFee'] != null ? Money.fromJson(json['refundFee']) : null,
      totalFareSource: Money.fromJson(json['totalFareSource'] ?? {}),
      discount: json['discount'] != null ? (json['discount'] as num).toDouble() : null,
      agenceComm: json['agenceComm'] != null ? (json['agenceComm'] as num).toDouble() : null,
      typeComm: json['typeComm']?.toString(),
    );
  }
}

class PassengerTypeQuantity {
  final String code;
  final int quantity;

  PassengerTypeQuantity({required this.code, required this.quantity});

  factory PassengerTypeQuantity.fromJson(Map<String, dynamic> json) {
    return PassengerTypeQuantity(
      code: json['code']?.toString() ?? '',
      quantity: json['quantity'] ?? 0,
    );
  }
}

class AppliedRule {
  final int? idRule;
  final String? name;
  // Add other fields as needed

  AppliedRule({this.idRule, this.name});

  factory AppliedRule.fromJson(Map<String, dynamic> json) {
    return AppliedRule(
      idRule: json['idRule'],
      name: json['name']?.toString(),
    );
  }
}

class OriginDestinationOption {
  final List<FlightSegment> flightSegment;

  OriginDestinationOption({required this.flightSegment});

  factory OriginDestinationOption.fromJson(Map<String, dynamic> json) {
    return OriginDestinationOption(
      flightSegment: (json['flightSegment'] as List<dynamic>?)
              ?.map((e) => FlightSegment.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class FlightSegment {
  final String arrivalAirportLocation;
  final String arrivalAirportLocationCode;
  final String arrivalDateTime;
  final String? arrivalDateModel;
  final String? arrivalTimeModel;
  final String? cabinClassCode;
  final String? cabinClassText;
  final String departureAirportLocationCode;
  final String departureAirportLocation;
  final String departureDateTime;
  final String? departureTimeModel;
  final String? departureDateModel;
  final bool? eticket;
  final String flightNumber;
  final int journeyDuration;
  final String fligthDuration;
  final String marketingAirlineCode;
  final String marketingAirline;
  final String? marriageGroup;
  final String? mealCode;
  final OperatingAirline? operatingAirline;
  final String? resBookDesigCode;
  final String? resBookDesigText;
  final SeatsRemaining? seatsRemaining;
  final int? stopQuantity;
  final List<StopQuantityInfo>? stopQuantityInformations;
  final bool? isReturn;
  final bool? isStop;
  final String? stopoverTime;
  final String? seat;
  final String? baggage;
  final String? equipment;

  FlightSegment({
    required this.arrivalAirportLocation,
    required this.arrivalAirportLocationCode,
    required this.arrivalDateTime,
    this.arrivalDateModel,
    this.arrivalTimeModel,
    this.cabinClassCode,
    this.cabinClassText,
    required this.departureAirportLocationCode,
    required this.departureAirportLocation,
    required this.departureDateTime,
    this.departureTimeModel,
    this.departureDateModel,
    this.eticket,
    required this.flightNumber,
    required this.journeyDuration,
    required this.fligthDuration,
    required this.marketingAirlineCode,
    required this.marketingAirline,
    this.marriageGroup,
    this.mealCode,
    this.operatingAirline,
    this.resBookDesigCode,
    this.resBookDesigText,
    this.seatsRemaining,
    this.stopQuantity,
    this.stopQuantityInformations,
    this.isReturn,
    this.isStop,
    this.stopoverTime,
    this.seat,
    this.baggage,
    this.equipment,
  });

  factory FlightSegment.fromJson(Map<String, dynamic> json) {
    return FlightSegment(
      arrivalAirportLocation: json['arrivalAirportLocation']?.toString() ?? '',
      arrivalAirportLocationCode: json['arrivalAirportLocationCode']?.toString() ?? '',
      arrivalDateTime: json['arrivalDateTime']?.toString() ?? '',
      arrivalDateModel: json['arrivalDateModel']?.toString(),
      arrivalTimeModel: json['arrivalTimeModel']?.toString(),
      cabinClassCode: json['cabinClassCode']?.toString(),
      cabinClassText: json['cabinClassText']?.toString(),
      departureAirportLocationCode: json['departureAirportLocationCode']?.toString() ?? '',
      departureAirportLocation: json['departureAirportLocation']?.toString() ?? '',
      departureDateTime: json['departureDateTime']?.toString() ?? '',
      departureTimeModel: json['departureTimeModel']?.toString(),
      departureDateModel: json['departureDateModel']?.toString(),
      eticket: json['eticket'],
      flightNumber: json['flightNumber']?.toString() ?? '',
      journeyDuration: json['journeyDuration'] ?? 0,
      fligthDuration: json['flightDuration']?.toString() ?? json['fligthDuration']?.toString() ?? '',
      marketingAirlineCode: json['marketingAirlineCode']?.toString() ?? '',
      marketingAirline: json['marketingAirline']?.toString() ?? '',
      marriageGroup: json['marriageGroup']?.toString(),
      mealCode: json['mealCode']?.toString(),
      operatingAirline: json['operatingAirline'] != null
          ? OperatingAirline.fromJson(json['operatingAirline'])
          : null,
      resBookDesigCode: json['resBookDesigCode']?.toString(),
      resBookDesigText: json['resBookDesigText']?.toString(),
      seatsRemaining: json['seatsRemaining'] != null
          ? SeatsRemaining.fromJson(json['seatsRemaining'])
          : null,
      stopQuantity: json['stopQuantity'],
      stopQuantityInformations: (json['stopQuantityInformations'] as List<dynamic>?)
          ?.map((e) => StopQuantityInfo.fromJson(e))
          .toList(),
      isReturn: json['isReturn'],
      isStop: json['isStop'],
      stopoverTime: json['stopoverTime']?.toString(),
      seat: json['seat']?.toString(),
      baggage: json['baggage']?.toString(),
      equipment: json['equipment']?.toString(),
    );
  }
}

class OperatingAirline {
  final String code;
  final String equipment;
  final String flightNumber;
  final String? name;

  OperatingAirline({
    required this.code,
    required this.equipment,
    required this.flightNumber,
    this.name,
  });

  factory OperatingAirline.fromJson(Map<String, dynamic> json) {
    return OperatingAirline(
      code: json['code']?.toString() ?? '',
      equipment: json['equipment']?.toString() ?? '',
      flightNumber: json['flightNumber']?.toString() ?? '',
      name: json['name']?.toString(),
    );
  }
}

class SeatsRemaining {
  final bool belowMinimum;
  final int number;

  SeatsRemaining({required this.belowMinimum, required this.number});

  factory SeatsRemaining.fromJson(Map<String, dynamic> json) {
    return SeatsRemaining(
      belowMinimum: json['belowMinimum'] ?? false,
      number: json['number'] ?? 0,
    );
  }
}

class StopQuantityInfo {
  final String arrivalDateTime;
  final String departureDateTime;
  final int duration;
  final String locationCode;
  final String stopOverEquipment;

  StopQuantityInfo({
    required this.arrivalDateTime,
    required this.departureDateTime,
    required this.duration,
    required this.locationCode,
    required this.stopOverEquipment,
  });

  factory StopQuantityInfo.fromJson(Map<String, dynamic> json) {
    return StopQuantityInfo(
      arrivalDateTime: json['arrivalDateTime']?.toString() ?? '',
      departureDateTime: json['departureDateTime']?.toString() ?? '',
      duration: json['duration'] ?? 0,
      locationCode: json['locationCode']?.toString() ?? '',
      stopOverEquipment: json['stopOverEquipment']?.toString() ?? '',
    );
  }
}

class RequiredFieldsToBook {
  final bool dobRequired;
  final bool titleRequired;
  final bool genderRequired;
  final bool nationalityRequired;
  final bool passportNumberRequired;
  final bool passportExpiryRequired;
  final bool? issueCountryRequired;
  final bool? nationalIDRequired;

  RequiredFieldsToBook({
    required this.dobRequired,
    required this.titleRequired,
    required this.genderRequired,
    required this.nationalityRequired,
    required this.passportNumberRequired,
    required this.passportExpiryRequired,
    this.issueCountryRequired,
    this.nationalIDRequired,
  });

  factory RequiredFieldsToBook.fromJson(Map<String, dynamic> json) {
    return RequiredFieldsToBook(
      dobRequired: json['dobRequired'] ?? false,
      titleRequired: json['titleRequired'] ?? false,
      genderRequired: json['genderRequired'] ?? false,
      nationalityRequired: json['nationalityRequired'] ?? false,
      passportNumberRequired: json['passportNumberRequired'] ?? false,
      passportExpiryRequired: json['passportExpiryRequired'] ?? false,
      issueCountryRequired: json['issueCountryRequired'],
      nationalIDRequired: json['nationalIDRequired'],
    );
  }
}

class FareRulesResponseModel {
  final List<BaggageInfo>? baggageInfos;
  final List<ApiError>? errors;
  final List<FareRule>? fareRules;
  final bool success;
  final String? target;

  FareRulesResponseModel({
    this.baggageInfos,
    this.errors,
    this.fareRules,
    required this.success,
    this.target,
  });

  factory FareRulesResponseModel.fromJson(Map<String, dynamic> json) {
    return FareRulesResponseModel(
      baggageInfos: (json['baggageInfos'] as List<dynamic>?)
          ?.map((e) => BaggageInfo.fromJson(e))
          .toList(),
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => ApiError.fromJson(e))
          .toList(),
      fareRules: (json['fareRules'] as List<dynamic>?)
          ?.map((e) => FareRule.fromJson(e))
          .toList(),
      success: json['success'] ?? false,
      target: json['target']?.toString(),
    );
  }
}

class BaggageInfo {
  final String arrival;
  final String baggage;
  final String departure;
  final String flightNo;
  final String aireline;

  BaggageInfo({
    required this.arrival,
    required this.baggage,
    required this.departure,
    required this.flightNo,
    required this.aireline,
  });

  factory BaggageInfo.fromJson(Map<String, dynamic> json) {
    return BaggageInfo(
      arrival: json['arrival']?.toString() ?? '',
      baggage: json['baggage']?.toString() ?? '',
      departure: json['departure']?.toString() ?? '',
      flightNo: json['flightNo']?.toString() ?? '',
      aireline: json['aireline']?.toString() ?? '',
    );
  }
}

class FareRule {
  final String airline;
  final String cityPair;
  final String fareBasis;
  final List<RuleDetail> ruleDetails;

  FareRule({
    required this.airline,
    required this.cityPair,
    required this.fareBasis,
    required this.ruleDetails,
  });

  factory FareRule.fromJson(Map<String, dynamic> json) {
    return FareRule(
      airline: json['airline']?.toString() ?? '',
      cityPair: json['cityPair']?.toString() ?? '',
      fareBasis: json['fareBasis']?.toString() ?? '',
      ruleDetails: (json['ruleDetails'] as List<dynamic>?)
              ?.map((e) => RuleDetail.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class RuleDetail {
  final String category;
  final String rules;

  RuleDetail({required this.category, required this.rules});

  factory RuleDetail.fromJson(Map<String, dynamic> json) {
    return RuleDetail(
      category: json['category']?.toString() ?? '',
      rules: json['rules']?.toString() ?? '',
    );
  }
}

class ExtraService {
  final String extraServiceKey;
  final String amount;
  final String currencyCode;
  final int decimalPlaces;
  final String description;
  final String maxQuantity;

  ExtraService({
    required this.extraServiceKey,
    required this.amount,
    required this.currencyCode,
    required this.decimalPlaces,
    required this.description,
    required this.maxQuantity,
  });

  factory ExtraService.fromJson(Map<String, dynamic> json) {
    return ExtraService(
      extraServiceKey: json['extraServiceKey']?.toString() ?? '',
      amount: json['amount']?.toString() ?? '',
      currencyCode: json['currencyCode']?.toString() ?? '',
      decimalPlaces: json['decimalPlaces'] ?? 0,
      description: json['description']?.toString() ?? '',
      maxQuantity: json['maxQuantity']?.toString() ?? '',
    );
  }
}

class AvailabilityRules {
  final List<FareRule>? fareRule;
  final List<AvailabilityRuleDetail> availabilityRuleDetails;

  AvailabilityRules({
    this.fareRule,
    required this.availabilityRuleDetails,
  });

  factory AvailabilityRules.fromJson(Map<String, dynamic> json) {
    return AvailabilityRules(
      fareRule: (json['fareRule'] as List<dynamic>?)
          ?.map((e) => FareRule.fromJson(e))
          .toList(),
      availabilityRuleDetails: (json['availabilityRuleDetails'] as List<dynamic>?)
              ?.map((e) => AvailabilityRuleDetail.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class AvailabilityRuleDetail {
  final String category;
  final List<String> ruleTxt;

  AvailabilityRuleDetail({required this.category, required this.ruleTxt});

  factory AvailabilityRuleDetail.fromJson(Map<String, dynamic> json) {
    return AvailabilityRuleDetail(
      category: json['category']?.toString() ?? '',
      ruleTxt: (json['ruleTxt'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
    );
  }
}

class UpSellList {
  final List<FamilyInformation> familyInformations;

  UpSellList({required this.familyInformations});

  factory UpSellList.fromJson(Map<String, dynamic> json) {
    return UpSellList(
      familyInformations: (json['familyInformations'] as List<dynamic>?)
              ?.map((e) => FamilyInformation.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class FamilyInformation {
  final List<String> fareFamilyname;
  final String? description;
  final String? refNumber;
  final String? carrier;

  FamilyInformation({
    required this.fareFamilyname,
    this.description,
    this.refNumber,
    this.carrier,
  });

  factory FamilyInformation.fromJson(Map<String, dynamic> json) {
    return FamilyInformation(
      fareFamilyname: (json['fareFamilyname'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      description: json['description']?.toString(),
      refNumber: json['refNumber']?.toString(),
      carrier: json['carrier']?.toString(),
    );
  }
}

class ApiError {
  final String code;
  final String message;
  final bool success;

  ApiError({required this.code, required this.message, required this.success});

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      code: json['code']?.toString() ?? '',
      message: json['message']?.toString() ?? '',
      success: json['success'] ?? false,
    );
  }
}

