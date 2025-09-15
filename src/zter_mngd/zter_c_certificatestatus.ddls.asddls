@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view on ZTER_C_CERTIFICATESTATUS'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZTER_C_CERTIFICATESTATUS as projection on ZTER_I_CERTIFICATESTATUS
{
    key StateUuid,
    CertUuid,
    Compound,
    Version,
    Status,
    LastChangedBy,
    LastChangedAt,
    LocalLastChangedAt,
    /* Associations */
    _Certificate: redirected to parent ZTER_C_CERTIFICATE
}
