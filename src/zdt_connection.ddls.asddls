@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Data definition Connection'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@UI.headerInfo: {
    typeName: 'Connection',
    typeNamePlural: 'Connections',
    typeImageUrl: '',
    imageUrl: '',
    title: {
        type: #STANDARD,
        label: 'Connection',
        iconUrl: '',
        criticality: '',
        criticalityRepresentation: #WITHOUT_ICON
    },
    description: {
        type: #STANDARD,
        label: '',
        iconUrl: '',
        criticalityRepresentation: #WITHOUT_ICON
    }
}

@Search.searchable: true
define view entity ZDT_CONNECTION
  as select from /dmo/connection
  association [1..*] to ZDT_FLIGHT  as _Flight  on  $projection.CarrierId    = _Flight.CarrierId
                                                and $projection.ConnectionId = _Flight.ConnectionId

  association [1]    to ZDT_CARRIER as _Carrier on  $projection.CarrierId = _Carrier.CarrierId

{

      @UI.facet: [{
          id: 'Connection',
          purpose: #STANDARD,
          position: 10,
          label: 'Connection',
          type: #IDENTIFICATION_REFERENCE
      },
      {
          id: 'Flight',
          purpose: #STANDARD,
          position: 20,
          label: 'Flights',
          type: #LINEITEM_REFERENCE,
          targetElement: '_Flight'

      }]

      @UI.lineItem: [{ position: 10 }]
      @UI.identification: [{ position: 10 }]
      @UI.selectionField: [{ position: 10 }]
      @Search.defaultSearchElement: true
      @ObjectModel.text.association: '_Carrier'
  key carrier_id      as CarrierId,
      @UI.lineItem: [{ position: 20 }]
      @UI.identification: [{ position: 20 }]
      @UI.selectionField: [{ position: 20 }]
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
  key connection_id   as ConnectionId,
      @UI.lineItem: [{ position: 30 }]
      @UI.identification: [{ position: 30 }]
      @UI.selectionField: [{ position: 30 }]
      @Consumption.valueHelpDefinition: [{ entity: {
          name: 'ZDT_Airport',
          element: 'AirportId'
      } } ]
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      airport_from_id as AirportFromId,
      @UI.lineItem: [{ position: 40 }]
      @UI.identification: [{ position: 40 }]
      @UI.selectionField: [{ position: 40 }]
      @Consumption.valueHelpDefinition: [{ entity: {
          name: 'ZDT_Airport',
          element: 'AirportId'
      } } ]      
      @Search.defaultSearchElement: true
      airport_to_id   as AirportToId,
      @UI.lineItem: [{ position: 50 }]
      @UI.identification: [{ position: 50 }]
      departure_time  as DepartureTime,
      @UI.lineItem: [{ position: 60 }]
      @UI.identification: [{ position: 60 }]
      arrival_time    as ArrivalTime,
      @UI.lineItem: [{ position: 70 }]
      @UI.identification: [{ position: 70 }]
      distance        as Distance,
      @UI.lineItem: [{ position: 80 }]
      @UI.identification: [{ position: 80 }]
      distance_unit   as DistanceUnit,

      //Association
      _Flight,
      _Carrier
}
