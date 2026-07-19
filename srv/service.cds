using { RiskManagement as my } from '../db/schema.cds';
using { API_BUSINESS_PARTNER as external } from './external/API_BUSINESS_PARTNER';

@path : '/service/RiskManagementService'
service RiskManagementService
{
    @cds.redirection.target
    @odata.draft.enabled
    entity Risks @(restrict: [
        { grant: ['READ'], to: 'RiskViewer' },
        { grant: ['*'],  to: 'RiskManager' }
    ]) as projection on my.Risks;

    @cds.redirection.target
    @odata.draft.enabled
    entity Mitigations @(restrict: [
        { grant: ['READ'], to: 'RiskViewer' },
        { grant: ['*'],  to: 'RiskManager' }
    ]) as projection on my.Mitigations;

    @readonly
    entity BusinessPartners as projection on external.A_BusinessPartner {
        key BusinessPartner,
        Customer,
        Supplier,
        BusinessPartnerCategory,
        BusinessPartnerFullName,
        BusinessPartnerIsBlocked
    };
}

annotate RiskManagementService with @requires :
[
    'authenticated-user'
];