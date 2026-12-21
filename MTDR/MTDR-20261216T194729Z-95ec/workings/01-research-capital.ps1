$ErrorActionPreference = 'Stop'
# Dollar inputs in USD m unless indicated otherwise.
$basicShares = [decimal]123747774
$quarterDilution = [decimal]80000
$priorShares = [decimal]124262322
$parentCommitment = [decimal]2750
$parentDrawNovember = [decimal]2250
$lettersOfCredit = [decimal]53.059
$parentNotes = [decimal]2400
$jvRevolverSeptember = [decimal]1002
$jvRevolverPaymentNovember = [decimal]160
$jvNotesNovember = [decimal]850
$oilEquivalent2025 = [decimal]75.581
$production2026 = [decimal]223500
$proved2025 = [decimal]667.047
$proFormaProved2026 = [decimal]771
$extensions2025 = [decimal]135
$exploration2025 = [decimal]152.016
$development2025 = [decimal]1403.772
$netProvedAdditions2025 = [decimal]131.091
$costsIncurred2025 = [decimal]1891.910
$cashData = @(
    @{Period='FY23'; Ocf=1867.828; Capex=1362.155; Property=187.655; Acquisitions=1676.132},
    @{Period='FY24'; Ocf=2246.885; Capex=1512.403; Property=454.443; Acquisitions=1831.214},
    @{Period='FY25'; Ocf=2425.015; Capex=1844.245; Property=339.126; Acquisitions=0},
    @{Period='TTM'; Ocf=2476.555; Capex=1788.189; Property=1354.805; Acquisitions=830.908}
)
if (([decimal]125 - [decimal]25.125 - [decimal]10.125) -ne [decimal]89.75) { throw 'Known borrowing availability check failed.' }
'Estimated diluted shares {0}; change in basic since 2025 end: {1:P2}' -f ($basicShares+$quarterDilution), ($basicShares/$priorShares-1)
'November parent availability estimate USD {0:F3}m; illustrative consolidated gross debt USD {1:F3}m' -f ($parentCommitment-$parentDrawNovember-$lettersOfCredit), ($parentDrawNovember+$parentNotes+$jvRevolverSeptember-$jvRevolverPaymentNovember+$jvNotesNovember)
'FY25 and September 2026 simple reserve/production ratios: {0:F2} and {1:F2} years' -f ($proved2025/$oilEquivalent2025), ($proFormaProved2026/($production2026*365/1000000))
'Organic exploration/development per extension BOE {0:F2}; all-in cost per net added BOE {1:F2}; gross extensions/production {2:P0}' -f (($exploration2025+$development2025)/$extensions2025), ($costsIncurred2025/$netProvedAdditions2025), ($extensions2025/$oilEquivalent2025)
foreach ($row in $cashData) {
    $cashAfterDevelopment = [decimal]$row.Ocf - [decimal]$row.Capex
    '{0}: cash after development USD {1:F1}m, after acquisitions USD {2:F1}m' -f $row.Period, $cashAfterDevelopment, ($cashAfterDevelopment - [decimal]$row.Property - [decimal]$row.Acquisitions)
}
