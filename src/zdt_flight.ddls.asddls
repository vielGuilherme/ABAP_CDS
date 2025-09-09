@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Data definition Flight'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

@UI.headerInfo: {
    typeName: 'Flight',
    typeNamePlural: 'Flights'
}

@Search.searchable: true
define view entity ZDT_FLIGHT
  as select from /dmo/flight
  association [1..1] to ZDT_CARRIER as _Carrier on $projection.CarrierId = _Carrier.CarrierId
{
      @UI.lineItem: [{ position: 10 }]
      @UI.identification: [{ position: 10 }]
      @UI.selectionField: [{ position: 10 }]
      @Search.defaultSearchElement: true
  key carrier_id     as CarrierId,
      @UI.lineItem: [{ position: 20 }]
      @UI.identification: [{ position: 20 }]
      @UI.selectionField: [{ position: 20 }]
      @Search.defaultSearchElement: true
  key connection_id  as ConnectionId,
      @UI.lineItem: [{ position: 30 }]
      @UI.identification: [{ position: 30 }]
      @UI.selectionField: [{ position: 30 }]
      @Search.defaultSearchElement: true
  key flight_date    as FlightDate,
      @UI.lineItem: [{ position: 40 }]
      @UI.identification: [{ position: 40 }]
      @UI.selectionField: [{ position: 40 }]
      @Semantics.amount.currencyCode: 'CurrencyCode'
      price          as Price,
      @UI.lineItem: [{ position: 50 }]
      @UI.identification: [{ position: 20 }]
      //@UI.selectionField: [{ position: 50 }]
      @Search.defaultSearchElement: true
      currency_code  as CurrencyCode,
      @UI.lineItem: [{ position: 60 }]
      @UI.identification: [{ position: 60 }]
      //@UI.selectionField: [{ position: 60 }]
      @Search.defaultSearchElement: true
      plane_type_id  as PlaneTypeId,
      @UI.lineItem: [{ position: 70 }]
      @UI.identification: [{ position: 70 }]
      //@UI.selectionField: [{ position: 70 }]
      @Search.defaultSearchElement: true
      seats_max      as SeatsMax,
      @UI.lineItem: [{ position: 80 }]
      @UI.identification: [{ position: 80 }]
      //@UI.selectionField: [{ position: 80 }]
      @Search.defaultSearchElement: true
      seats_occupied as SeatsOccupied,

      //Associations
      _Carrier

}
