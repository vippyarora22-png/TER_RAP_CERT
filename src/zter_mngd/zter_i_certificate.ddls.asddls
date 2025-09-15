@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Certificate Management Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
serviceQuality: #X,
sizeCategory: #S,
dataClass: #MIXED
}
// @OData.publish: true
define root view entity ZTER_I_CERTIFICATE 
    as select from zter_certificate as Certificate
    composition [0..*] of ZTER_I_CERTIFICATESTATUS as _CertificateState
    association [0..1] to ZTER_I_CHEMNAME as _ChemName
    on $projection.Compound = _ChemName.Chemical 

{ 
    key Certificate.cert_uuid as CertUuid,
    key Certificate.chemical as Compound,
        
    Certificate.version as Version, 
    Certificate.cert_status as CertificationStatus,
    Certificate.cert_ce as CertificateCe,
    Certificate.cert_gs as CertificateGs,
    Certificate.cert_fcc as CertificateFcc,
    Certificate.cert_iso as CertificateIso,
    Certificate.cert_tuev as CertificateTuev,
   @Semantics.systemDateTime.localInstanceLastChangedAt: true
    Certificate.local_last_changed_at as LocalLastChangedAt,
    
    _CertificateState,
    _ChemName

}
