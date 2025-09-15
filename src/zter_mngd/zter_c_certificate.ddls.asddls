@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view on ZTER_I_CERTIFICATE'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZTER_C_CERTIFICATE 
as projection on ZTER_I_CERTIFICATE
{
    key CertUuid,
    key Compound,
    Version,
    CertificationStatus,
    CertificateCe,
    CertificateGs,
    CertificateFcc,
    CertificateIso,
    CertificateTuev,
    LocalLastChangedAt,
    /* Associations */
    _CertificateState: redirected to composition child ZTER_C_CERTIFICATESTATUS,
    _ChemName
}
