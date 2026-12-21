# One-at-a-time ranges determined before looking for new primary evidence.
# Each endpoint explicitly maps to a business quantity, a legal threshold, or a disclosed measure.
$ranges = @(
    [pscustomobject]@{ Key='CommonPaidVolume'; Low=([decimal]8.2/10.7); High=([decimal]12.6/10.7); Reason='P10 A 8.2 to 12.6 million active equivalents, shared change for A/S/R' }
    [pscustomobject]@{ Key='RapidPaidVolume'; Low=([decimal]18/22.8); High=([decimal]27/22.8); Reason='P10 C 18 to 27 million, equivalent to about one quarter to one third of mapped C pool' }
    [pscustomobject]@{ Key='PortablePaidVolume'; Low=([decimal]6.3/7.35); High=([decimal]8/7.35); Reason='P10 B 6.3 to 8 million, around lower and upper routing retention' }
    [pscustomobject]@{ Key='MatureInferenceCost'; Low=([decimal]0.032/0.03968); High=([decimal]0.049/0.03968); Reason='A final API serving cost $0.032 to $0.049 per standard billable job, from own utilization and peer routing evidence' }
    [pscustomobject]@{ Key='NetMeterPrice'; Low=([decimal]0.100/0.128); High=([decimal]0.150/0.128); Reason='A mature direct unit yield $0.10 to $0.15 reflecting premium job mix versus cheap routing' }
    [pscustomobject]@{ Key='Growth'; Low=[decimal]0.0302; High=[decimal]0.04244; Reason='Mature real growth from 1% to SEP long-run 2.2%, compounded with 2% inflation' }
    [pscustomobject]@{ Key='CapitalIntensity'; Low=([decimal]0.105/0.141); High=([decimal]0.180/0.141); Reason='A terminal PP&E additions 10.5 to 18.0% of sales, hosted-heavy versus more in-house' }
    [pscustomobject]@{ Key='LateReinvestment'; Low=([decimal]0.028/0.044); High=([decimal]0.056/0.044); Reason='A late net other investment 2.8 to 5.6% sales, deposits and ecosystem acquisitions' }
    [pscustomobject]@{ Key='TakeOrPay'; Low=([decimal]66.5/70.7); High=([decimal]87.7/70.7); Reason='Published $70.7bn 12mo benchmark less $4.2bn terminable or plus $17bn early exposure on unpriced tranches' }
    [pscustomobject]@{ Key='OwnerSBC'; Low=([decimal]0.0374/0.042); High=([decimal]0.0795/0.042); Reason='A mature SBC at disclosed Microsoft FY26 ratio and Adobe FY26 stock-based/deferred compensation ratio'  }
    [pscustomobject]@{ Key='PartnerTake'; Low=[decimal]0.12; High=[decimal]0.27; Reason='Range around current all-in selling/marketplace costs after direct selling costs' }
    [pscustomobject]@{ Key='DaysShift'; Low=[decimal]-9; High=[decimal]14; Reason='A terminal DSO 26 to 49 days, direct upfront to cloud-heavy collections' }
    [pscustomobject]@{ Key='OtherTax'; Low=[decimal]0.02; High=[decimal]0.06; Reason='23-27% blended statutory burden above 21% federal' }
    [pscustomobject]@{ Key='InitialNOLUse'; Low=[decimal]0.40; High=[decimal]1; Reason='40-100% of disclosed old losses and tax credits recognized in modeled jurisdictions' }
    [pscustomobject]@{ Key='AnnualTaxShield'; Low=[decimal]0.6; High=[decimal]2.4; Reason='Federal annual dollar benefit $0.6-2.4bn, given ownership constraint unknown and disclosed starting pool' }
    [pscustomobject]@{ Key='DebtCoupon'; Low=[decimal]0.052; High=[decimal]0.09; Reason='Near-Treasury lease financing to quoted Broadcom PIK economics' }
    [pscustomobject]@{ Key='AssetReserve'; Low=[decimal]10; High=[decimal]22; Reason='Two times $5bn covenant to slightly above a Q1 of next-year contractual payments' }
    [pscustomobject]@{ Key='BenefitRelease'; Low=[decimal]0; High=[decimal]1; Reason='Initial consolidated treasury stock to full external release' }
    [pscustomobject]@{ Key='ExitRecovery'; Low=([decimal]25/38.10); High=([decimal]70/38.10); Reason='Gross realization $25-70bn anchored by working capital, specialized assets and IP in distress' }
)

