$ErrorActionPreference='Stop'

# USD and shares in millions, except prices and per-share values.
$recordedBasicA=[decimal]1730329427
$recordedBasicB=[decimal]290118430
$recordedRsus=[decimal]109
$recordedOptions=[decimal]77
$recordedStrike=[decimal]2.26
$researchReferencePrice=[decimal]4.16
$sponsorEarnout=[decimal]5.162315
$reinforceFeeDelta=[decimal]-0.05
$originalCreditYear=10
$reviewedCreditYear=11
$expectedIds=@('A','B','C','D')
$expectedNames=@('Industrial Platform','Competitive Scale','Corridor Carrier','Capital Impairment')
$expectedWeights=[decimal[]]@(0.25,0.35,0.20,0.20)
$expectedRaw=[decimal[]]@(5.737234435093498,-1.426622588591604,-0.088496022135005,-0.006045161671571)
$expectedEffects=[decimal[]]@(-0.3476220615910777,0.0214808291607107,0,0.0034206309174057)
$expectedSensitivities=@{
    A=[decimal[]]@(7.330570011369204,4.522481497822298,5.737234435093498,6.292514137203224)
    B=[decimal[]]@(-1.463208795301463,-1.389721067693526,-1.426622588591604,-1.471911132393309)
    C=[decimal[]]@(-0.086367093322460,-0.088263855000007,-0.088496022135005,-0.136469178991850)
    D=[decimal[]]@(-0.006157054932329,-0.005936291108559,-0.006045161671571)
}
$expectedLog=@{
    '04-reinforce.md'=@('N1/A','N1/B')
    '05-refute.md'=@('R1/A','R1/B','R1/C','R2/B','R2/C','R3/A','R3/B','R3/C','R3/D')
    '06-compare.md'=@('C7/B','C7/C')
}
$displayRounding=[MidpointRounding]::AwayFromZero
$tolerance=[decimal]0.000000001
$expectedPrinted=@'
[
  {"name": "Industrial Platform", "probability": 0.25, "fair_value": 5.74},
  {"name": "Competitive Scale", "probability": 0.35, "fair_value": 0.00},
  {"name": "Corridor Carrier", "probability": 0.20, "fair_value": 0.00},
  {"name": "Capital Impairment", "probability": 0.20, "fair_value": 0.00}
]
'@

function Assert-Near([decimal]$actual,[decimal]$expected,[string]$description) {
    if ([Math]::Abs($actual-$expected) -gt $tolerance) {
        throw "${description}: got $actual, expected $expected."
    }
}
Assert-Near ([decimal]121 / ([decimal]1.10*[decimal]1.10)) 100 'Two-period discount check'

# Replay the ledger using the original Model engine and driver arrays.
# The prior Refute engine is separate and serves as the comparison target.
$origin=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$entryPoint=$origin.IndexOf('$probability=$distressProbability')
if ($entryPoint -lt 0) { throw 'Original model entry point not found.' }
$origin=$origin.Substring(0,$entryPoint)
$patches=[ordered]@{
    '$statRate = $federalRate + $stateRate'='$statRate = $federalRate + $stateRate - $taxDeduction*$stateRate*$federalRate'
    '$taxable=[Math]::Max([decimal]0,$taxIncome)'=@'
$stateTax=$stateRate*[Math]::Max([decimal]0,$taxIncome)
        $taxable=[Math]::Max([decimal]0,$taxIncome-$taxDeduction*$stateTax)
'@
    '$tax=$federalTax-$creditUsed+$stateRate*$taxable'='$tax=$federalTax-$creditUsed+$stateTax'
    '$tailEbit=$last.Ebit;'='$tailEbit=$last.Ebit*(1-$taxDeduction*$stateRate);'
    'while ($tailNol -gt 0 -and $tailEbit -gt 0)'='while ($tailEbit -gt 0 -and ($tailNol -gt 0 -or ($credit -gt 0 -and $tailP -lt $federalCreditLastPeriod)))'
    '$taxShieldPv+=$tailUsed*$federalRate/$tailDiscount'=@'
$tailCredit=[decimal]0
        if ($tailP -le $federalCreditLastPeriod) {
            $tailCredit=[Math]::Min($credit,($tailEbit-$tailUsed)*$federalRate*$creditMaxTaxShare)
            $credit-=$tailCredit
        }
        $taxShieldPv+=($tailUsed*$federalRate+$tailCredit)/$tailDiscount
'@
}
foreach ($anchor in $patches.Keys) {
    if (!$origin.Contains($anchor)) { throw "Missing model anchor $anchor" }
    $origin=$origin.Replace($anchor,$patches[$anchor])
}
$engine=[scriptblock]::Create($origin)

function Recompute([decimal]$feeDelta,[int]$taxDeduction,[int]$creditYear,[decimal]$excludedEarnout,
    [bool]$checkSensitivities=$false) {
    . $engine
    $federalCreditLastPeriod=$creditYear
    $basicShares=($recordedBasicA+$recordedBasicB)/1000000
    $dilutedShares=$basicShares+$recordedRsus+
        $recordedOptions*(1-$recordedStrike/$researchReferencePrice)
    Assert-Near $dilutedShares $shares 'Original diluted denominator'
    $shares=$dilutedShares-$excludedEarnout
    $oldIndustrialFee=$cases[0].DP[9]
    foreach ($case in $cases | Where-Object { $_.Id -in @('A','B') }) {
        for ($p=0;$p -lt 10;$p++) { $case.DP[$p]+=$feeDelta*$p/9 }
    }
    for ($p=0;$p -lt 10;$p++) {
        $cases[0].LongDirectRatio[$p]*=$oldIndustrialFee/$cases[0].DP[9]
    }
    $results=[ordered]@{}
    $weighted=[decimal]0
    foreach ($case in $cases) {
        $result=Get-DCF $case $rate $leverage $false
        $results[$case.Id]=$result
        $weighted+=$result.Value*$case.Probability
        Assert-Near $result.Rows[0].Discount (1/(1+$rate)) "$($case.Id) period-one timing"
        Assert-Near $result.TerminalInvestment ($growth/$result.R*$result.TerminalNopat) "$($case.Id) terminal investment"
        if ($checkSensitivities) {
            $sensitivity=@(
                (Get-DCF $case ($rate-[decimal]0.01) $leverage $false)
                (Get-DCF $case ($rate+[decimal]0.01) $leverage $false)
                (Get-DCF $case $rate 0 $false)
                (Get-DCF $case $rate $leverage $true)
            )
            for ($s=0;$s -lt $sensitivity.Count;$s++) {
                Assert-Near $sensitivity[$s].Unfloored $expectedSensitivities[$case.Id][$s] "$($case.Id) sensitivity $s"
            }
        }
    }
    $results.D=[pscustomobject]@{
        Unfloored=$distressUnfloored*$dilutedShares/$shares
        Value=$distressValue*$dilutedShares/$shares
        Recovery=$distressNet
        DiscountFactor=1/$distressDiscount
    }
    $weighted+=$distressProbability*$results.D.Value
    if ($checkSensitivities) {
        $rates=@(($rate-[decimal]0.01),($rate+[decimal]0.01),$rate)
        for ($s=0;$s -lt $rates.Count;$s++) {
            $divisor=[decimal]1
            for ($p=1;$p -le $recoveryPeriod;$p++) { $divisor*=1+$rates[$s] }
            Assert-Near ($distressNet/$divisor/$shares) $expectedSensitivities.D[$s] "D sensitivity $s"
        }
    }
    [pscustomobject]@{
        Weighted=$weighted; Results=$results; Shares=$shares; Rate=$rate
        Weights=@($cases.Probability)+@($distressProbability)
        NetExcess=$excess-$earnoutClaim; StartingIC=$openingIC; SeptemberIC=$sepIC
    }
}

$before=Recompute 0 0 $originalCreditYear 0
$fee=Recompute $reinforceFeeDelta 0 $originalCreditYear 0
$stateTax=Recompute $reinforceFeeDelta 1 $originalCreditYear 0
$credit=Recompute $reinforceFeeDelta 1 $reviewedCreditYear 0
$final=Recompute $reinforceFeeDelta 1 $reviewedCreditYear $sponsorEarnout $true
$effects=@(($fee.Weighted-$before.Weighted),($stateTax.Weighted-$fee.Weighted),
    ($credit.Weighted-$stateTax.Weighted),($final.Weighted-$credit.Weighted))
for ($i=0;$i -lt $expectedEffects.Count;$i++) {
    Assert-Near $effects[$i] $expectedEffects[$i] "Inherited finding effect index $i"
}

# Where P11 falls in the explicit forecast, R2 uses the same eligibility
# window as where P11 falls in the tax tail. A has exhausted its credit.
Assert-Near $final.Results.A.Rows[10].CreditUsed 0 'A period-eleven credit'
Assert-Near ($credit.Results.B.TaxShieldPV-$stateTax.Results.B.TaxShieldPV) ([decimal]0.2092723434919481) 'B additional P11 credit PV'
Assert-Near ($credit.Results.C.TaxShieldPV-$stateTax.Results.C.TaxShieldPV) ([decimal]0.2899818632741272) 'C additional P11 credit PV'

$table=foreach ($i in 0..3) {
    $id=$expectedIds[$i]
    $result=$final.Results[$id]
    $weight=[decimal]$final.Weights[$i]
    Assert-Near $weight $expectedWeights[$i] "$id Weigh probability"
    Assert-Near ($weight % [decimal]0.05) 0 "$id probability step"
    Assert-Near $result.Unfloored $expectedRaw[$i] "$id Refute unfloored value"
    [pscustomobject]@{
        ID=$id; Name=$expectedNames[$i]; Probability=$weight
        PerShare=[Math]::Round($result.Value,2,$displayRounding)
    }
}
$document=ConvertFrom-Json -InputObject $expectedPrinted
if (!$expectedPrinted.TrimStart().StartsWith('[') -or $document.Count -ne $table.Count) { throw 'JSON array length or shape.' }
$totalWeight=[decimal]0
$sumPrinted=[decimal]0
for ($i=0;$i -lt $table.Count;$i++) {
    $row=$table[$i]; $entry=$document[$i]
    $fields=@($entry.PSObject.Properties.Name | Sort-Object)
    if (($fields -join ',') -cne 'fair_value,name,probability' -or
        $entry.name -cne $row.Name -or $entry.probability -is [string] -or $entry.fair_value -is [string]) {
        throw "Unexpected JSON row $i"
    }
    Assert-Near ([decimal]$entry.probability) $row.Probability "JSON probability $i"
    Assert-Near ([decimal]$entry.fair_value) $row.PerShare "JSON fair value $i"
    $totalWeight+=$row.Probability
    $sumPrinted+=$row.Probability*$row.PerShare
}
Assert-Near $totalWeight 1 'Probability total'
foreach ($file in $expectedLog.Keys) {
    $path=Join-Path (Split-Path -Parent $PSScriptRoot) $file
    $report=Get-Content -LiteralPath $path -Raw -Encoding UTF8
    $anchor=$report.LastIndexOf('## Change log')
    if ($anchor -lt 0) { throw "Missing change log in $file" }
    $observed=@(foreach ($match in [regex]::Matches($report.Substring($anchor),'(?m)^\| (N1|R[123]|C7) \| ([A-D]) \| ([^|]+) \| ([^|]+) \|')) {
        if ($match.Groups[3].Value -notmatch '0\.\d\d\s+\u2192\s+0\.\d\d' -or
            $match.Groups[4].Value -notmatch '\$\d+\.\d+\s+\u2192\s+\$\d+\.\d+') {
            throw "Missing before or after in $file"
        }
        "$($match.Groups[1].Value)/$($match.Groups[2].Value)"
    })
    if (($observed -join ',') -ne ($expectedLog[$file] -join ',')) { throw "Unexpected change-log entries in $file" }
    if ($file -in @('05-refute.md','06-compare.md')) {
        $tableStart=$report.LastIndexOf('## Outcome table')
        if ($tableStart -lt 0 -or $tableStart -ge $anchor) { throw "Missing outcome table in $file" }
        $priorRows=[regex]::Matches($report.Substring($tableStart,$anchor-$tableStart),
            '(?m)^\| ([A-D]) \| ([^|]+) \| (\d+\.\d+) \| \$(\d+\.\d+) \|')
        if ($priorRows.Count -ne $table.Count) { throw "Incorrect outcome count in $file" }
        for ($i=0;$i -lt $priorRows.Count;$i++) {
            $fields=$priorRows[$i].Groups
            if ($fields[1].Value -cne $table[$i].ID -or $fields[2].Value.Trim() -cne $table[$i].Name) {
                throw "Outcome ID or name changed in $file"
            }
            Assert-Near ([decimal]$fields[3].Value) $table[$i].Probability "$file weight $i"
            $priorValue=[Math]::Round($final.Results[$table[$i].ID].Value,4,$displayRounding)
            Assert-Near ([decimal]$fields[4].Value) $priorValue "$file value $i"
        }
    }
}
$table | Format-Table
foreach ($id in @('A','B','C')) {
    $result=$final.Results[$id]
    [pscustomobject]@{
        ID=$id; P1Revenue=$result.Rows[0].Revenue; P1OwnerCash=$result.Rows[0].OwnerCF
        OwnerPV=$result.OwnerPV; TerminalValue=$result.TerminalValue; TerminalPV=$result.TerminalPV
        TerminalInvestment=$result.TerminalInvestment; TaxTailPV=$result.TaxShieldPV; Unfloored=$result.Unfloored
    } | Format-List
}
"D residual=$($final.Results.D.Recovery) with factor=$($final.Results.D.DiscountFactor), raw=$($final.Results.D.Unfloored)"
"Shares=$($final.Shares), rate=$($final.Rate), net excess=$($final.NetExcess), capital at September=$($final.SeptemberIC), capital at valuation=$($final.StartingIC)"
"N1/R1/R2/R3 sequential effects: $($effects -join ', ')"
"Unrounded weighted=$($final.Weighted)"
"Weighted from published outcomes before rounding=$sumPrinted"
"Weighted from published outcomes to the cent=$([Math]::Round($sumPrinted,2,$displayRounding))"
$expectedPrinted
