class SearchRequest {
  final String? departVol1;
  final String? destinationVol1;
  final String? departVol2;
  final String? destinationVol2;
  final String? departVol3;
  final String? destinationVol3;
  final String? departVol4;
  final String? destinationVol4;
  final String? departVol5;
  final String? destinationVol5;
  
  final String? departleVol1;
  final String? departleVol2;
  final String? departleVol3;
  final String? departleVol4;
  final String? departleVol5;
  final String? retourleVol1;
  
  final String classe;
  final int qteADT;
  final int qteCHD;
  final int qteINF;
  final int typeSearch; // 1=OneWay, 2=RoundTrip, 3=MultiCity
  
  final String? refundable; // O=Refundable, N=NonRefundable
  final String? baggage;
  final List<String>? preferredAirlines;
  final bool calender; // +/- 3 days
  final List<String>? typGds; // G=All GDS, L=Low Cost
  
  SearchRequest({
    this.departVol1,
    this.destinationVol1,
    this.departVol2,
    this.destinationVol2,
    this.departVol3,
    this.destinationVol3,
    this.departVol4,
    this.destinationVol4,
    this.departVol5,
    this.destinationVol5,
    this.departleVol1,
    this.departleVol2,
    this.departleVol3,
    this.departleVol4,
    this.departleVol5,
    this.retourleVol1,
    required this.classe,
    required this.qteADT,
    this.qteCHD = 0,
    this.qteINF = 0,
    required this.typeSearch,
    this.refundable,
    this.baggage,
    this.preferredAirlines,
    this.calender = false,
    this.typGds,
  });
  
  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'classe': classe,
      'qteADT': qteADT,
      'qteCHD': qteCHD,
      'qteINF': qteINF,
      'typeSearch': typeSearch,
      'calender': calender,
    };
    
    if (departVol1 != null) json['departVol1'] = departVol1;
    if (destinationVol1 != null) json['destinationVol1'] = destinationVol1;
    if (departleVol1 != null) json['departleVol1'] = departleVol1;
    if (retourleVol1 != null) json['retourleVol1'] = retourleVol1;
    
    if (departVol2 != null) json['departVol2'] = departVol2;
    if (destinationVol2 != null) json['destinationVol2'] = destinationVol2;
    if (departleVol2 != null) json['departleVol2'] = departleVol2;
    
    if (departVol3 != null) json['departVol3'] = departVol3;
    if (destinationVol3 != null) json['destinationVol3'] = destinationVol3;
    if (departleVol3 != null) json['departleVol3'] = departleVol3;
    
    if (departVol4 != null) json['departVol4'] = departVol4;
    if (destinationVol4 != null) json['destinationVol4'] = destinationVol4;
    if (departleVol4 != null) json['departleVol4'] = departleVol4;
    
    if (departVol5 != null) json['departVol5'] = departVol5;
    if (destinationVol5 != null) json['destinationVol5'] = destinationVol5;
    if (departleVol5 != null) json['departleVol5'] = departleVol5;
    
    if (refundable != null) json['refundable'] = refundable;
    if (baggage != null) json['baggage'] = baggage;
    if (preferredAirlines != null) json['preferredAirlines'] = preferredAirlines;
    if (typGds != null) json['typGds'] = typGds;
    
    return json;
  }
  
  int get totalPassengers => qteADT + qteCHD + qteINF;
}

