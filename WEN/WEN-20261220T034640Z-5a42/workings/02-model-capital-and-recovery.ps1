$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Allocation assumptions for consolidated investment amounts, in USD millions.
$baseCorporateCapex = 30.
$corporateCapexGrowth = .023
$baseInternationalPerStore = .120
$internationalCapexGrowth = .023
$baseRealEstateCapex = 16.
$realEstateCapexGrowth = .018
$workingCapitalExCash = .012
$fy27Weight = $q4.NextFiscalElapsed/$q4.NextFiscalDays
$q4Weight = $q4.DaysRemaining/($q4.Weeks*7)

$allocation = foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-annual.csv")
    foreach ($year in $annual) {
        $i = [int]$year.Year - 1
        $headCapex = $baseCorporateCapex * [math]::Pow(1+$corporateCapexGrowth,$i)
        $intCapex = $baseIntOwnUnits * $baseInternationalPerStore * [math]::Pow(1+$internationalCapexGrowth,$i)
        $realCapex = $baseRealEstateCapex*$case.Property[$i]*[math]::Pow(1+$realEstateCapexGrowth,$i)
        $otherHead = $case.Cloud[$i]
        $otherReal = $case.Fund[$i]+[math]::Max(0.,$case.Property[$i]-1)*8
        if ($i -eq 0) {
            $headCapex = $headCapex*$fy27Weight + ($baseCorporateCapex/4)*$q4Weight
            $intCapex = $intCapex*$fy27Weight + ($baseIntOwnUnits*$baseInternationalPerStore/4)*$q4Weight
            $realCapex = $realCapex*$fy27Weight + ($baseRealEstateCapex/4)*$q4Weight
            $otherHead = $otherHead*$fy27Weight + $q4.Cloud*$q4Weight
            $otherReal = $otherReal*$fy27Weight + $q4.Fund*$q4Weight
        }
        $usCapex = [double]$year.Capex-$headCapex-$intCapex-$realCapex
        $usOther = [double]$year.Other-$otherReal-$otherHead
        $wcFactors = @([double]$year.Us,[double]$year.Int,[double]$year.Real)
        $segmentWC = @($wcFactors | ForEach-Object {$_*$workingCapitalExCash})
        $segmentWC[0] += $case.WCAdjust[$i]
        $headWC = [double]$year.WC-($segmentWC | Measure-Object -Sum).Sum
        $interestCoverage = [double]$year.EBIT/[double]$year.Interest
        [pscustomobject]@{
            Id=$id; Period=[int]$year.Year; USCapex=$usCapex; InternationalCapex=$intCapex; RealEstateCapex=$realCapex; HQCapex=$headCapex
            USOther=$usOther; InternationalOther=0.; RealEstateOther=$otherReal; HQOther=$otherHead
            USWC=$segmentWC[0]; InternationalWC=$segmentWC[1]; RealEstateWC=$segmentWC[2]; HQWC=$headWC
            USCapexPerStore=$usCapex/[double]$year.Own; EBITInterest=$interestCoverage
        }
    }
}
$allocation | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-segment-capital.csv')
$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('### Segment capital estimates')
$lines.Add('')
$lines.Add('| ID | P | Capex US / Intl / RE / HQ | Other investment US / Intl / RE / HQ | End WC US / Intl / RE / HQ | EBIT/cash interest |')
$lines.Add('|---|---:|---:|---:|---:|---:|')
foreach ($x in $allocation | Where-Object Period -In 1,5,10) {
    $lines.Add(('| {0} | {1} | {2:F1}/{3:F1}/{4:F1}/{5:F1} | {6:F1}/{7:F1}/{8:F1}/{9:F1} | {10:F1}/{11:F1}/{12:F1}/{13:F1} | {14:F2}x |' -f $x.Id,$x.Period,$x.USCapex,$x.InternationalCapex,$x.RealEstateCapex,$x.HQCapex,$x.USOther,$x.InternationalOther,$x.RealEstateOther,$x.HQOther,$x.USWC,$x.InternationalWC,$x.RealEstateWC,$x.HQWC,$x.EBITInterest))
}
$lines.Add('')
$lines.Add('### Takeover cash receipts')
$lines.Add('')
$lines.Add('| Time in years | Receipt per share | PV per share |')
$lines.Add('|---:|---:|---:|')
foreach ($time in $deal.PaymentTimes) { $lines.Add(('| {0:F2} | {1:F2} | {2:F4} |' -f $time,$deal.Dividend,($deal.Dividend/[math]::Pow(1+$r,$time)))) }
$lines.Add(('| {0:F2} | {1:F2} | {2:F4} |' -f $deal.Time,$deal.Price,($deal.Price/[math]::Pow(1+$r,$deal.Time))))

$lines.Add('')
$lines.Add('### Restructuring P3 waterfall')
$lines.Add('')
$lines.Add('| Line | Value |')
$lines.Add('|---|---:|')
$ev = $distress.Ebitda*$distress.Multiple
$residual = $ev+$distress.Cash-$distress.Costs-$distress.Senior-$distress.OtherClaims
$pvResidual = $residual/[math]::Pow(1+$r,$distress.Time)
$lines.Add(('| Rent-adjusted EBITDA times multiple | {0:F0} times {1:F1}x |' -f $distress.Ebitda,$distress.Multiple))
$lines.Add(('| Operating value | {0:F0} |' -f $ev))
$lines.Add(('| Cash | {0:F0} |' -f $distress.Cash))
$lines.Add(('| Administrative and wind-down costs | -{0:F0} |' -f $distress.Costs))
$lines.Add(('| Senior secured debt | -{0:F0} |' -f $distress.Senior))
$lines.Add(('| Other claims | -{0:F0} |' -f $distress.OtherClaims))
$lines.Add(('| Unfloored common residual / PV / PV per share | {0:F0} / {1:F2} / {2:F4} |' -f $residual,$pvResidual,($pvResidual/$shares)))
$lines.Add(('| Floored PV per share | {0:F2} |' -f ([math]::Max(0.,$pvResidual)/$shares)))
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-capital-and-recovery.md')
$lines
