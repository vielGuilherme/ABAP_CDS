@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ajuda de pesquisa aeroporto'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZDT_Airport
  as select from /dmo/airport
{
      @UI.selectionField: [{ position: 10 }]
  key airport_id as AirportId,
      @UI.selectionField: [{ position: 20 }]
      name       as Name,
      @UI.selectionField: [{ position: 30 }]
      city       as City,
      @UI.selectionField: [{ position: 40 }]
      country    as Country
}
