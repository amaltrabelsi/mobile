import '../common/money.dart';
import 'flight_segment.dart';

// Availability Flight Details Response
// Response from POST /api/flights/AirLowFareSearch/flightDetails

class AvailabilityFlightDetailsResponse {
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

  AvailabilityFlightDetailsResponse({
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

  factory AvailabilityFlightDetailsResponse.fromJson(Map<String, dynamic> json) {
    return AvailabilityFlightDetailsResponse(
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
  final List<OriginDestinationOption> originDestinationOptions;
  final RequiredFieldsToBook requiredFieldsToBook;
  final String validatingAirlineCode;
  final int nbStop;
  final String soldeBlock;
  final String codeGds;
  final int idGds;
  final String fareSourceCode;
  final String cabinClass;
  final bool baggageAllowance;

  PricedItinerary({
    required this.airItineraryPricingInfos,
    required this.originDestinationOptions,
    required this.requiredFieldsToBook,
    required this.validatingAirlineCode,
    required this.nbStop,
    required this.soldeBlock,
    required this.codeGds,
    required this.idGds,
    required this.fareSourceCode,
    required this.cabinClass,
    required this.baggageAllowance,
  });

  factory PricedItinerary.fromJson(Map<String, dynamic> json) {
    return PricedItinerary(
      airItineraryPricingInfos: (json['airItineraryPricingInfos'] as List<dynamic>?)
              ?.map((e) => AirItineraryPricingInfo.fromJson(e))
              .toList() ??
          [],
      originDestinationOptions: (json['originDestinationOptions'] as List<dynamic>?)
              ?.map((e) => OriginDestinationOption.fromJson(e))
              .toList() ??
          [],
      requiredFieldsToBook: RequiredFieldsToBook.fromJson(json['requiredFieldsToBook'] ?? {}),
      validatingAirlineCode: json['validatingAirlineCode']?.toString() ?? '',
      nbStop: json['nbStop'] ?? 0,
      soldeBlock: json['soldeBlock']?.toString() ?? '',
      codeGds: json['codeGds']?.toString() ?? '',
      idGds: json['idGds'] ?? 0,
      fareSourceCode: json['fareSourceCode']?.toString() ?? '',
      cabinClass: json['cabinClass']?.toString() ?? '',
      baggageAllowance: json['baggageAllowance'] ?? false,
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
  final Money baseFare;
  final Money totalFare;
  final double totaleFare;
  final String? ccFee;
  final String? totalFareCC;
  final double agenceComm;
  final Money totalFareSource;
  final double discount;

  ItinTotalFare({
    required this.baseFare,
    required this.totalFare,
    required this.totaleFare,
    this.ccFee,
    this.totalFareCC,
    required this.agenceComm,
    required this.totalFareSource,
    required this.discount,
  });

  factory ItinTotalFare.fromJson(Map<String, dynamic> json) {
    return ItinTotalFare(
      baseFare: Money.fromJson(json['baseFare'] ?? {}),
      totalFare: Money.fromJson(json['totalFare'] ?? {}),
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

  PtcFareBreakdown({
    required this.passengerFare,
    required this.passengerTypeQuantity,
  });

  factory PtcFareBreakdown.fromJson(Map<String, dynamic> json) {
    return PtcFareBreakdown(
      passengerFare: PassengerFare.fromJson(json['passengerFare'] ?? {}),
      passengerTypeQuantity: PassengerTypeQuantity.fromJson(json['passengerTypeQuantity'] ?? {}),
    );
  }
}

class PassengerFare {
  final Money baseFare;
  final Money tax;
  final Money totalFare;

  PassengerFare({
    required this.baseFare,
    required this.tax,
    required this.totalFare,
  });

  factory PassengerFare.fromJson(Map<String, dynamic> json) {
    return PassengerFare(
      baseFare: Money.fromJson(json['baseFare'] ?? {}),
      tax: Money.fromJson(json['tax'] ?? {}),
      totalFare: Money.fromJson(json['totalFare'] ?? {}),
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

class OriginDestinationOption {
  final List<FlightSegmentDetail> flightSegment;

  OriginDestinationOption({required this.flightSegment});

  factory OriginDestinationOption.fromJson(Map<String, dynamic> json) {
    return OriginDestinationOption(
      flightSegment: (json['flightSegment'] as List<dynamic>?)
              ?.map((e) => FlightSegmentDetail.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class FlightSegmentDetail {
  final String arrivalAirportLocation;
  final String arrivalAirportLocationCode;
  final String arrivalDateTime;
  final String arrivalDateModel;
  final String arrivalTimeModel;
  final String cabinClassCode;
  final String cabinClassText;
  final String departureAirportLocationCode;
  final String departureAirportLocation;
  final String departureDateTime;
  final String departureTimeModel;
  final String departureDateModel;
  final String flightNumber;
  final int journeyDuration;
  final String fligthDuration;
  final String marketingAirlineCode;
  final String marketingAirline;
  final String? seat;
  final String? baggage;
  final String? equipment;

  FlightSegmentDetail({
    required this.arrivalAirportLocation,
    required this.arrivalAirportLocationCode,
    required this.arrivalDateTime,
    required this.arrivalDateModel,
    required this.arrivalTimeModel,
    required this.cabinClassCode,
    required this.cabinClassText,
    required this.departureAirportLocationCode,
    required this.departureAirportLocation,
    required this.departureDateTime,
    required this.departureTimeModel,
    required this.departureDateModel,
    required this.flightNumber,
    required this.journeyDuration,
    required this.fligthDuration,
    required this.marketingAirlineCode,
    required this.marketingAirline,
    this.seat,
    this.baggage,
    this.equipment,
  });

  factory FlightSegmentDetail.fromJson(Map<String, dynamic> json) {
    return FlightSegmentDetail(
      arrivalAirportLocation: json['arrivalAirportLocation']?.toString() ?? '',
      arrivalAirportLocationCode: json['arrivalAirportLocationCode']?.toString() ?? '',
      arrivalDateTime: json['arrivalDateTime']?.toString() ?? '',
      arrivalDateModel: json['arrivalDateModel']?.toString() ?? '',
      arrivalTimeModel: json['arrivalTimeModel']?.toString() ?? '',
      cabinClassCode: json['cabinClassCode']?.toString() ?? '',
      cabinClassText: json['cabinClassText']?.toString() ?? '',
      departureAirportLocationCode: json['departureAirportLocationCode']?.toString() ?? '',
      departureAirportLocation: json['departureAirportLocation']?.toString() ?? '',
      departureDateTime: json['departureDateTime']?.toString() ?? '',
      departureTimeModel: json['departureTimeModel']?.toString() ?? '',
      departureDateModel: json['departureDateModel']?.toString() ?? '',
      flightNumber: json['flightNumber']?.toString() ?? '',
      journeyDuration: json['journeyDuration'] ?? 0,
      fligthDuration: json['flightDuration']?.toString() ?? json['fligthDuration']?.toString() ?? '',
      marketingAirlineCode: json['marketingAirlineCode']?.toString() ?? '',
      marketingAirline: json['marketingAirline']?.toString() ?? '',
      seat: json['seat']?.toString(),
      baggage: json['baggage']?.toString(),
      equipment: json['equipment']?.toString(),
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

