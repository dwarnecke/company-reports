# Boeing research-stage one-off and normalization inputs.
# USD millions. Positive charges reduce reported profit; gains increase it.

$test = [decimal]7 - [decimal]2
if ($test -ne [decimal]5) { throw "Decimal arithmetic sanity test failed" }

$history = @(
    [pscustomobject]@{ Year=2021; DispositionGain=[decimal]277; Impairment=[decimal]98; BcaProgramCharges=[decimal]3460; AbnormalProduction=[decimal]2355; BdsFiveProgramCharges=[decimal](402+318+214); LegalSettlement=[decimal]0 },
    [pscustomobject]@{ Year=2022; DispositionGain=[decimal]6; Impairment=[decimal]112; BcaProgramCharges=[decimal]0; AbnormalProduction=[decimal]1753; BdsFiveProgramCharges=[decimal]4448; LegalSettlement=[decimal]200 },
    [pscustomobject]@{ Year=2023; DispositionGain=[decimal]2; Impairment=[decimal]46; BcaProgramCharges=[decimal]0; AbnormalProduction=[decimal]1527; BdsFiveProgramCharges=[decimal]1585; LegalSettlement=[decimal]0 },
    [pscustomobject]@{ Year=2024; DispositionGain=[decimal]46; Impairment=[decimal]112; BcaProgramCharges=[decimal](4079+443); AbnormalProduction=$null; BdsFiveProgramCharges=[decimal]5013; LegalSettlement=[decimal]244 },
    [pscustomobject]@{ Year=2025; DispositionGain=[decimal]9672; Impairment=[decimal]45; BcaProgramCharges=[decimal]5283; AbnormalProduction=$null; BdsFiveProgramCharges=[decimal]802; LegalSettlement=[decimal]445 }
)

"DECIMAL TEST: 7 - 2 = $test"
""
"IDENTIFIED ONE-OFF / PROGRAM ITEMS"
$history | ForEach-Object {
    "{0}: disposition gains={1}; impairment={2}; BCA program/grounding charges={3}; abnormal production={4}; BDS five-program charges={5}; legal settlement={6}" -f $_.Year,$_.DispositionGain,$_.Impairment,$_.BcaProgramCharges,$_.AbnormalProduction,$_.BdsFiveProgramCharges,$_.LegalSettlement
}

# TTM cash-flow reconciliation line items: FY2025 + 9M2026 - 9M2025.
$ttmDispositionGains = [decimal]9672 + [decimal]79 - [decimal]63
$ttmImpairments = [decimal]45 + [decimal]122 - [decimal]32
$ttm777x767Charges = [decimal]5283 + [decimal]86 - [decimal]5140
$ttmOtherCharges = [decimal]264 + [decimal]-1 - [decimal]217
""
"TTM CASH-FLOW RECONCILIATION ITEMS"
"Net disposition gains: 9672 + 79 - 63 = $ttmDispositionGains"
"Investment/asset impairment: 45 + 122 - 32 = $ttmImpairments"
"777X and 767 reach-forward losses: 5283 + 86 - 5140 = $ttm777x767Charges"
"Other charges and credits: 264 + (-1) - 217 = $ttmOtherCharges"

# The Digital Aviation gain and 2026 HRL-equity-method gain are disclosed components;
# net disposition gains also include offsetting items and therefore do not equal their sum.
$digitalGain = [decimal]9566
$hrlGain = [decimal]252
"Identified components: Digital Aviation gain=$digitalGain; 2026 HRL equity-method disposition gain=$hrlGain"
