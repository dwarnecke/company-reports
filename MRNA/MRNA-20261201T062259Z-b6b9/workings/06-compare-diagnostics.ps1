$ErrorActionPreference = 'Stop'

# Outside data are diagnostic only. Refute's driver inputs and valuation stay separate.
$sourceFile = Join-Path $PSScriptRoot '05-refute-recompute.ps1'
$source = Get-Content -LiteralPath $sourceFile -Raw
$first = $source.IndexOf('$ErrorActionPreference =')
$last = $source.IndexOf('if ([decimal]121 /')
if ($first -lt 0 -or $last -le $first) { throw 'Refute definitions could not be located.' }
. ([scriptblock]::Create($source.Substring($first, $last - $first)))

# MarketScreener Projected Income Statement, annual and quarterly USD millions.
$annual = @{
    2026=@{ Revenue=[decimal]2414; NI=[decimal]-2904; EBIT=[decimal]-3048; EBT=[decimal]-2870 }
    2027=@{ Revenue=[decimal]2688; NI=[decimal]-1679; EBIT=[decimal]-1904; EBT=[decimal]-1686 }
    2028=@{ Revenue=[decimal]3723; NI=[decimal]-1111; EBIT=[decimal]-1242; EBT=[decimal]-921.3 }
}
$fourthQuarter = @{
    2026=@{ Revenue=[decimal]597.7; NI=[decimal]-873.3; EBIT=[decimal]-851.7; EBT=[decimal]-769.8 }
    2027=@{ Revenue=[decimal]974.9; NI=[decimal]-304.1; EBIT=[decimal]-317; EBT=[decimal]-299.1 }
}
# Separately reported consensus EPS, S&P Global via Simply Wall St.
$publishedEPS = @{ 2026=[decimal]-7.29; 2027=[decimal]-4.45; 2028=[decimal]-2.98 }
# FactorsToday, August 21 scenario frames; these never enter the adopted model.
$illustrativeShares = [decimal[]](415,440)
$melanomaRate = [decimal]0.12
$centralOncologyMultiple = [decimal]10
$morningstarPublicFVE = [decimal]212

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100) { throw 'Decimal check failed.' }

$baseCases = [ordered]@{}
foreach ($id in $cases.Keys) { $baseCases[$id] = Measure-AuditCase $id $r 7 }
$defaultCase = Measure-Restructuring 7
$baseValue = Measure-Weighted (@($baseCases.Values) + @($defaultCase))
if ([math]::Abs($baseValue - [decimal]'5.7420478635751552194919978980') -gt [decimal]0.000000001) {
    throw "Refute value did not reproduce: $baseValue"
}
"Refute weighted value: $baseValue"
$baseCases.Values | Select-Object ID,Probability,Value | ConvertTo-Csv -NoTypeInformation
$coverage = 1 - $defaultCase.Probability

function Get-RebasedConsensus {
    param([int]$FiscalYear, [switch]$UniformLastStub)
    $line = [ordered]@{}
    foreach ($field in @('Revenue','NI','EBIT','EBT')) {
        $priorDecember = $fourthQuarter[($FiscalYear-1)][$field] / [decimal]3
        if ($FiscalYear -eq 2027) {
            $nextDecember = $fourthQuarter[$FiscalYear][$field] / [decimal]3
        } elseif ($UniformLastStub) {
            $nextDecember = $annual[$FiscalYear][$field] / [decimal]12
        } else {
            # Carry forward the last publicly visible Q4 share of each fiscal line.
            $nextDecember = $annual[$FiscalYear][$field] * $fourthQuarter[2027][$field] /
                $annual[2027][$field] / [decimal]3
        }
        $line[$field] = $annual[$FiscalYear][$field] + $priorDecember - $nextDecember
    }
    $line.EPS = $line.NI / $shares
    [pscustomobject]$line
}

foreach ($fiscalYear in @(2026,2027,2028)) {
    $ratio = $annual[$fiscalYear].NI / $publishedEPS[$fiscalYear]
    "FY$fiscalYear annual published EPS: $($publishedEPS[$fiscalYear]); NI/EPS diagnostic shares: $ratio"
}
'Consensus comparability'
$comparison = foreach ($index in @(0,1)) {
    $consensus = Get-RebasedConsensus (2027 + $index)
    $b = $baseCases.B.Rows[$index]
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    foreach ($case in $baseCases.Values) {
        $weightedRevenue += $case.Probability * $case.Rows[$index].Sales
        $weightedNI += $case.Probability * $case.Rows[$index].NI
    }
    [pscustomobject][ordered]@{
        Period=$index+1; Series='Rebased MarketScreener'
        Revenue=$consensus.Revenue; NI=$consensus.NI; EPS=$consensus.EPS
    }
    [pscustomobject][ordered]@{
        Period=$index+1; Series='Weighted contribution A-D'
        Revenue=$weightedRevenue; NI=$weightedNI; EPS=$weightedNI/$shares
    }
    [pscustomobject][ordered]@{
        Period=$index+1; Series='Weighted conditional on continuing'
        Revenue=$weightedRevenue/$coverage; NI=$weightedNI/$coverage; EPS=$weightedNI/$coverage/$shares
    }
    [pscustomobject][ordered]@{
        Period=$index+1; Series='Most likely B'
        Revenue=$b.Sales; NI=$b.NI; EPS=$b.NI/$shares
    }
}
$comparison | ConvertTo-Csv -NoTypeInformation
$uniform = Get-RebasedConsensus 2028 -UniformLastStub
"P2 uniform 2028 December stub, revenue / NI / EPS: $($uniform.Revenue) / $($uniform.NI) / $($uniform.EPS)"

'NI gap: consensus less B'
$gaps = foreach ($index in @(0,1)) {
    $c = Get-RebasedConsensus (2027 + $index)
    $b = $baseCases.B.Rows[$index]
    $gap = $c.NI - $b.NI
    $scale = ($c.Revenue - $b.Sales) * ($b.NI / $b.Sales)
    $consensusNonoperating = $c.EBT - $c.EBIT
    $consensusTaxesAndOther = $c.NI - $c.EBT
    $nonoperatingDifference = $consensusNonoperating + $b.Interest
    $taxAndOtherDifference = $consensusTaxesAndOther + $b.Tax
    $basisProxy = $nonoperatingDifference + $taxAndOtherDifference
    $marginProxy = $gap - $scale - $basisProxy
    if ([math]::Abs($basisProxy+$scale+$marginProxy-$gap) -gt [decimal]0.00000001) { throw 'Income bridge does not tie.' }
    [pscustomobject][ordered]@{
        Period=$index+1; Gap=$gap; BasisProxy=$basisProxy; Scale=$scale; MarginProxy=$marginProxy
        ConsensusEBIT=$c.EBIT; ConsensusEBT=$c.EBT; ConsensusNonOp=$consensusNonoperating
        ConsensusTaxAndOther=$consensusTaxesAndOther; BInterest=$b.Interest; BCashTax=$b.Tax
        NonOpDifference=$nonoperatingDifference; TaxAndOtherDifference=$taxAndOtherDifference
        BNetMargin=$b.NI/$b.Sales; EBITGap=$c.EBIT-$b.EBIT
        BCashCost=$b.COGS+$b.RD+$b.SGA-$b.DA-$b.SBC
    }
}
$gaps | ConvertTo-Csv -NoTypeInformation

function New-Carry {
    @{ Federal=$taxInputs.NOL; State=$taxInputs.StateNOL; Credit=$taxInputs.Credits }
}
function Get-OperatingClaim {
    param($Case)
    $carry = New-Carry
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $Case.Rows) {
        $tax = Get-AuditTax $row.EBIT $row.Sales $row.Period $carry
        $factor *= 1 + $r
        $pv += ($row.EBIT - $tax.Cash - $row.Investment) / $factor
    }
    $g = $cases[$Case.ID].Growth
    $projectedFCFF = $Case.P11Nopat - $Case.P11Investment
    $terminal = $projectedFCFF / ($r-$g)
    $annualizedFade = $projectedFCFF / (1+$r) +
        ($projectedFCFF*(1+$g) / ($r-$g)) / (1+$r)
    if ([math]::Abs($terminal - $annualizedFade) -gt [decimal]0.00000001) {
        throw 'One-year fade equivalence failed with R already at the discount rate.'
    }
    $tailEBIT = $Case.P11EBIT
    $tailSales = $Case.P11Sales
    $taxFactor = $factor
    $pvShields = [decimal]0
    for ($year=11; $year -le 40 -and $carry.Federal+$carry.State+$carry.Credit -gt 0; $year++) {
        $taxFactor *= 1 + $r
        $tax = Get-AuditTax $tailEBIT $tailSales $year $carry
        $pvShields += $tax.Relief / $taxFactor
        $tailEBIT *= 1 + $g
        $tailSales *= 1 + $g
    }
    $openingClaims = $principalTerm + $principalNotes + $principalLease
    $equity = $pv + $terminal/$factor + $pvShields + $Case.Excess - $legal/(1+$r) - $openingClaims
    [pscustomobject]@{
        ID=$Case.ID; Probability=$Case.Probability; Value=[math]::Max([decimal]0,$equity/$shares)
        PVExplicit=$pv; PVTerminal=$terminal/$factor; PVShields=$pvShields; Equity=$equity
    }
}
function Get-OwnerEquityAtDiscount {
    param($Case, [decimal]$Rate)
    $carry = New-Carry
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $Case.Rows) {
        $factor *= 1 + $Rate
        $pv += $row.OwnerCash / $factor
        $null = Get-AuditTax ($row.EBIT-$row.Interest) $row.Sales $row.Period $carry
    }
    $g = $cases[$Case.ID].Growth
    $terminal = $Case.P11Cash / ($Rate-$g)
    $ebit = $Case.P11EBIT
    $sales = $Case.P11Sales
    $taxFactor = $factor
    $pvShields = [decimal]0
    for ($year=11; $year -le 40 -and $carry.Federal+$carry.State+$carry.Credit -gt 0; $year++) {
        $taxFactor *= 1 + $Rate
        $tax = Get-AuditTax ($ebit-$Case.P11Interest) $sales $year $carry
        $pvShields += $tax.Relief / $taxFactor
        $ebit *= 1 + $g
        $sales *= 1 + $g
    }
    $pv + $terminal/$factor + $pvShields + $Case.Excess - $legal/(1+$Rate)
}

'Morningstar diagnostic, FCFF before WACC change'
$fcffCases = foreach ($case in $baseCases.Values) { Get-OperatingClaim $case }
$fcffCases | ConvertTo-Csv -NoTypeInformation
$fcffValue = Measure-Weighted (@($fcffCases) + @($defaultCase))
"Morningstar diagnostic FCFF: $fcffValue; effect=$($fcffValue-$baseValue); unreconciled to published FVE=$($morningstarPublicFVE-$fcffValue)"
'Morningstar diagnostic ten-year horizon and a one-year no-excess-return fade: zero additional effect.'

'FactorsToday diagnostic denominator'
foreach ($alternate in $illustrativeShares) {
    $v = $baseValue * $shares / $alternate
    "Shares=$alternate; weighted=$v; effect=$($v-$baseValue)"
}

# Isolate the modeled marginal melanoma cash stream in B, holding all other
# explicit operating inputs and the capital-return convention fixed.
$b = $baseCases.B
$storedStarts = $cases.B.OncologyStarts
try {
    $cases.B.OncologyStarts = [decimal[]]::new(10)
    $bWithout = Measure-AuditCase 'B' $r 7
} finally {
    $cases.B.OncologyStarts = $storedStarts
}
$baselineEquity = Get-OwnerEquityAtDiscount $b $r
if ([math]::Abs($baselineEquity - $b.EquityValue) -gt [decimal]0.00000001) {
    throw 'Discount-only bridge did not reproduce the corrected B equity value.'
}
$baselineMarginal = $b.EquityValue - $bWithout.EquityValue
$discountedMarginal = (Get-OwnerEquityAtDiscount $b $melanomaRate) -
    (Get-OwnerEquityAtDiscount $bWithout $melanomaRate)
$newRateB = [math]::Max([decimal]0, ($b.EquityValue + $discountedMarginal - $baselineMarginal)/$shares)
$rateEffect = $b.Probability * ($newRateB - $b.Value)

$marginalTerminalCf = $b.P11Cash - $bWithout.P11Cash
$marginalTerminal = $b.Terminal - $bWithout.Terminal
$multipleEquity = $b.EquityValue +
    ($centralOncologyMultiple*$marginalTerminalCf - $marginalTerminal)/$b.Rows[-1].Factor
$multipleB = [math]::Max([decimal]0,$multipleEquity/$shares)
$multipleEffect = $b.Probability * ($multipleB - $b.Value)
"12% modeled marginal melanoma stream in B, effect=$rateEffect; weighted=$($baseValue+$rateEffect)"
"10x modeled marginal melanoma terminal cash flow in B, effect=$multipleEffect; weighted=$($baseValue+$multipleEffect)"
"Refute cases after all diagnostics: $(Measure-Weighted (@($baseCases.Values) + @($defaultCase)))"

