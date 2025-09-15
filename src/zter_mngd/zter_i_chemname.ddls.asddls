@AbapCatalog.sqlViewName: 'ZTERICHEMNAMES'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Basic interface view on ZTER_CHEM_DET Table'
@Metadata.ignorePropagatedAnnotations: true
define view ZTER_I_CHEMNAME as select from zter_chem_det
{
    key chemical as Chemical,
    chem_name as ChemName
}
