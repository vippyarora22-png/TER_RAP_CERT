@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Certificate Status Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
serviceQuality: #X,
sizeCategory: #S,
dataClass: #MIXED
}
// @OData.publish: true
define view entity ZTER_I_CERTIFICATESTATUS as select from zter_certi_state as Certi_state
 association to parent ZTER_I_CERTIFICATE as _Certificate
 on $projection.CertUuid = _Certificate.CertUuid
 and $projection.Compound = _Certificate.Compound
{
    key Certi_state.state_uuid as StateUuid,
    Certi_state.cert_uuid as CertUuid,
  
    Certi_state.chemical as Compound,
    Certi_state.version as Version,
    Certi_state.status as Status, 
    // Certi_state.status_old as StatusOld,
    @Semantics.user.lastChangedBy: true
    Certi_state.last_changed_by as LastChangedBy,
    @Semantics.systemDateTime.lastChangedAt: true
    Certi_state.last_changed_at as LastChangedAt,
    @Semantics.systemDateTime.localInstanceLastChangedAt: true
    Certi_state.local_last_changed_at as LocalLastChangedAt,
    _Certificate
}

