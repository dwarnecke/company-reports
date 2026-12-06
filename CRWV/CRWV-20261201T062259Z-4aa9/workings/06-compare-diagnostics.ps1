[CmdletBinding()]
param([switch]$AsObject)
$ErrorActionPreference = 'Stop'
$wantCompareObject = [bool]$AsObject

# Outside forecast amounts in USD billions, from MarketScreener. The last
# quarterly estimate available is Q3 2028. Each month is one third of Q4.
$annualConsensus = @(
    @{Sales=27.138d; NI=-2.061d}, @{Sales=45.049d; NI=-.5588d}
)
$decQuarterSums = @(
    @{Sales=4.851d; NI=-.5379d}, @{Sales=8.422d; NI=-.3093d},
    @{Sales=45.049d-9.496d-10.520d-11.831d; NI=-.5588d-(-.2269d)-(-.1137d)-.07887d}
)
$outside = @{
    Sonde=@{Shares=.5821d; Rate=.11d; R=@{A=.14d; B=.12d; C=.11d}; G=.03d; ExtraYears=4; BearFloor=4.62d}
    Vertex=@{Shares=.551536602d; Rate=.05d; G=0d}
    Dilikoglu=@{Rate=.13d; Dashboard=.12d}
    TON=@{Shares=.575d; Early=.16d; Terminal=@{A=.13d; B=.183d}; R=.105d; G=@{A=.04d; B=.04d; C=.03d}}
    Charged=@{Shares=.559d; Rate=.13d; G=.025d; R=.20d; Horizon=9; Tax=.25d; EBITMultiple=12d; EarningsMultiple=12d; EquityRate=.15d}
}

# Dot-source the independently verified Refute implementation for its unchanged
# operating schedules, tax assumptions and reusable terminal tax routine.
$valuation = . (Join-Path $PSScriptRoot '05-refute-independent-valuation.ps1') -AsObject
$reference = $valuation.Corrected
$testFactor = 1d
foreach ($period in 1..2) { $testFactor *= 1.10d }
Assert-Near (121d/$testFactor) 100d 'Known discount'

$rebased = @(for ($i=0; $i -lt 2; $i++) {
    $consensusSales=$annualConsensus[$i].Sales+($decQuarterSums[$i].Sales-$decQuarterSums[$i+1].Sales)/3
    $consensusNI=$annualConsensus[$i].NI+($decQuarterSums[$i].NI-$decQuarterSums[$i+1].NI)/3
    $weightedSales=0d; $weightedNI=0d
    foreach ($value in $reference.Values | Where-Object { $_.Annual }) {
        $weightedSales += $value.Probability*$value.Annual[$i].Revenue
        $weightedNI += $value.Probability*$value.Annual[$i].NI
    }
    $likely = ($reference.Values | Where-Object ID -EQ B).Annual[$i]
    $gap=$consensusNI-$likely.NI
    $scale=($consensusSales-$likely.Revenue)*$likely.NI/$likely.Revenue
    [pscustomobject]@{
        Period=$i+1; ConsensusSales=$consensusSales; ConsensusNI=$consensusNI; ConsensusEPS=$consensusNI/$valuation.Shares
        WeightedSales=$weightedSales; WeightedNI=$weightedNI; WeightedEPS=$weightedNI/$valuation.Shares
        BSales=$likely.Revenue; BNI=$likely.NI; BEPS=$likely.NI/$valuation.Shares
        NetGap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale
    }
})

function Get-FirmTax($value,[int]$horizon) {
    $nol=$openingNOL; $credits=$openingCredits
    $taxes = foreach ($line in ($value.Annual | Select-Object -First $horizon)) {
        $taxable=$domesticFleetFraction*$line.EBIT-$line.TaxDepAdjustment
        $nolUsed=[math]::Min($nol,(Positive ($taxable*$nolLimit)))
        $nol += (Positive (-$taxable))-$nolUsed
        $creditUsed=[math]::Min($credits,(Positive (($taxable-$nolUsed)*$federalTax*$creditLimit)))
        $credits -= $creditUsed
        $other=[math]::Max($taxFloor*$line.Revenue,(Positive ($line.EBIT*($normalTax-$federalTax*$domesticFleetFraction))))
        $other+(Positive (($taxable-$nolUsed)*$federalTax-$creditUsed))
    }
    return @{Tax=@($taxes); NOL=$nol; Credits=$credits}
}

function Get-HalfYearFactor([decimal]$discount) {
    $guess=1d
    foreach ($iteration in 1..10) { $guess=($guess+(1+$discount)/$guess)/2 }
    Assert-Near ($guess*$guess) (1+$discount) 'Midyear discount factor'
    return $guess
}

function Test-Conventions([hashtable]$configuration) {
    $denominator=$valuation.Shares
    if ($configuration.ContainsKey('Shares')) { $denominator=$configuration.Shares }
    $evaluation = @(foreach ($value in $reference.Values) {
        if ($value.ID -eq 'D') {
            [pscustomobject]@{ID='D'; Weight=$value.Probability; Value=$value.Value}
            continue
        }
        $horizon=10
        if ($configuration.Horizon) { $horizon=$configuration.Horizon }
        $useFlatTax=$configuration.ContainsKey('FlatTax')
        $terminalNOPATRate=$normalTax
        if ($useFlatTax) { $terminalNOPATRate=$configuration.FlatTax }
        $case = $cases | Where-Object { $_.ID -eq $value.ID }
        $factor=1d; $pv=0d
        $firmInputs=$null
        if ($configuration.Firm -and -not $useFlatTax) { $firmInputs=Get-FirmTax $value $horizon }
        $flat=$valuation.Rate
        if ($configuration.ContainsKey('Rate')) { $flat=$configuration.Rate }
        if ($configuration.Midyear) { $factor=1d/(Get-HalfYearFactor $flat) }
        $longRate=$flat
        if ($configuration.Path -ge 2 -and $outside.TON.Terminal.ContainsKey($value.ID)) { $longRate=$outside.TON.Terminal[$value.ID] }
        for ($i=0; $i -lt $horizon; $i++) {
            $line=$value.Annual[$i]
            $yearRate=$flat
            if ($configuration.Path -ge 1 -and $i -lt 4) { $yearRate=$outside.TON.Early }
            if ($configuration.Path -ge 2 -and $i -ge 4 -and $outside.TON.Terminal.ContainsKey($value.ID)) {
                $yearRate=$outside.TON.Early+($longRate-$outside.TON.Early)*($i-3)/6
            }
            $periodCash=$line.OwnerCF
            if ($configuration.Firm) {
                # Remove financing interest including CIP interest that was paid
                # through gross capex, then recompute tax on unlevered income.
                $operatingTax=0d
                if ($useFlatTax) { $operatingTax=Positive ($line.EBIT*$configuration.FlatTax) }
                else { $operatingTax=$firmInputs.Tax[$i] }
                $periodCash=$line.EBIT-$operatingTax-$line.Invest+$line.CapitalizedInterest
            }
            $factor*=1+$yearRate
            $pv+=$periodCash/$factor
        }
        $g=$value.G; $marginal=$value.R
        if ($configuration.ContainsKey('G')) {
            if ($configuration.G -is [hashtable]) { $g=$configuration.G[$value.ID] }
            else { $g=$configuration.G }
        }
        if ($configuration.ContainsKey('R')) {
            if ($configuration.R -is [hashtable]) { $marginal=$configuration.R[$value.ID] }
            else { $marginal=$configuration.R }
        }
        $last=$value.Annual[$horizon-1]
        if ($configuration.EBITMultiple) {
            $raw=($pv+$last.EBIT*$configuration.EBITMultiple/$factor+$valuation.Excess-$valuation.OpeningDebt)/$denominator
            [pscustomobject]@{ID=$value.ID; Weight=$value.Probability; Value=(Positive $raw)}
            continue
        }
        if ($configuration.EarningsMultiple) {
            $raw=$last.NI*$configuration.EarningsMultiple/$factor/$denominator
            [pscustomobject]@{ID=$value.ID; Weight=$value.Probability; Value=(Positive $raw)}
            continue
        }
        $sale11=$last.Revenue*(1+$g)
        $profit11=$last.EBIT*(1+$g)
        $da11=$last.DA*(1+$g)
        $newInvestment=$g/$marginal*$profit11*(1-$terminalNOPATRate)
        $terminalCapex=$da11+$newInvestment-$g*$last.OtherOperatingStock
        $terminalCIP=$last.CIP
        $taxDelta=$qualifiedEquipmentFraction*(($terminalCapex-$g*$terminalCIP)*$case.Equipment-$last.EquipmentDA*(1+$g))
        $coupon=$last.Debt*[decimal]$case.Interest[$horizon-1]
        $capitalized=[math]::Min($coupon,$capitalizedInterestOnCIP*$terminalCIP*(1+$g/2))
        $interest=$coupon-$capitalized
        $deduction=Positive (($profit11+$da11)*$loanInterestLimit)
        $debtDraw=$valuation.L*$newInvestment
        $nol=$last.NOL; $credits=$last.Credits
        $debtAtOpening=0d
        $oldInterestBank=$last.DomesticInterestCarry
        if ($configuration.Firm) {
            $interest=0d; $deduction=0d; $debtDraw=0d; $oldInterestBank=0d
            $nol=$firmInputs.NOL; $credits=$firmInputs.Credits
            $debtAtOpening=$valuation.OpeningDebt
        }
        $operatingTaxBase=$profit11-[math]::Min($interest,$deduction)
        $otherTax=[math]::Max($taxFloor*$sale11,(Positive ($operatingTaxBase*($normalTax-$federalTax*$domesticFleetFraction))))
        $federalTaxable=$domesticFleetFraction*$operatingTaxBase-$taxDelta
        $recurringTax=$otherTax+$federalTax*(Positive $federalTaxable)
        $finiteBenefit=0d
        if ($useFlatTax) { $recurringTax=Positive ($operatingTaxBase*$configuration.FlatTax) }
        else { $finiteBenefit=DiscountTaxAttributes $federalTaxable ($interest*$domesticFleetFraction) ($deduction*$domesticFleetFraction) $sale11 $g $longRate $nol $credits $oldInterestBank $true $otherTax }
        if ($configuration.Firm) { $newInvestment -= $capitalized }
        $nextCash=$profit11-$interest-$recurringTax-$newInvestment+$debtDraw+($longRate-$g)*$finiteBenefit
        # Moving an unchanged perpetuity's boundary is a timing identity. This
        # models no unpublished explicit forecasts for the additional years.
        for ($shift=0; $shift -lt $configuration.ExtraYears; $shift++) {
            $factor*=1+$longRate
            $pv+=$nextCash/$factor
            $nextCash*=1+$g
        }
        $raw=($pv+$nextCash/($longRate-$g)/$factor+$valuation.Excess-$debtAtOpening)/$denominator
        $floored=Positive $raw
        if ($configuration.ContainsKey('BearFloor') -and $value.ID -eq 'C') { $floored=[math]::Max($floored,$configuration.BearFloor) }
        [pscustomobject]@{ID=$value.ID; Weight=$value.Probability; Value=$floored}
    })
    $total=0d
    foreach ($value in $evaluation) { $total+=$value.Weight*$value.Value }
    return $total
}

function Add-Bridge([string]$method,[array]$steps) {
    $current=$reference.Weighted
    foreach ($step in $steps) {
        $next=Test-Conventions $step.Inputs
        [pscustomobject]@{Method=$method; Step=$step.Label; Effect=$next-$current; Weighted=$next}
        $current=$next
    }
}
$default=Test-Conventions @{}
Assert-Near $default $reference.Weighted 'Refute bridge replication'
$commonFirm=@{Firm=$true}
$chargedStart=@{Firm=$true; Rate=$outside.Charged.Rate; Shares=$outside.Charged.Shares}
$chargedAtGrowth=$chargedStart.Clone(); $chargedAtGrowth.G=$outside.Charged.G
$chargedAtReturn=$chargedAtGrowth.Clone(); $chargedAtReturn.R=$outside.Charged.R
$chargedAtHorizon=$chargedAtReturn.Clone(); $chargedAtHorizon.Horizon=$outside.Charged.Horizon
$chargedFinal=$chargedAtHorizon.Clone(); $chargedFinal.FlatTax=$outside.Charged.Tax
$bridge = @(
    Add-Bridge 'Morningstar' @(
        @{Label='Firm cash flow, same rate'; Inputs=$commonFirm},
        @{Label='One year at mature ratios before perpetuity'; Inputs=@{Firm=$true; ExtraYears=1}}
    )
    Add-Bridge 'Sonde' @(
        @{Label='Firm cash flow, same rate'; Inputs=$commonFirm},
        @{Label='Midyear cash receipt convention'; Inputs=@{Firm=$true; Midyear=$true}},
        @{Label='11% WACC, hold R'; Inputs=@{Firm=$true; Midyear=$true; Rate=$outside.Sonde.Rate}},
        @{Label='582.1m shares'; Inputs=@{Firm=$true; Midyear=$true; Rate=$outside.Sonde.Rate; Shares=$outside.Sonde.Shares}},
        @{Label='3% terminal growth'; Inputs=@{Firm=$true; Midyear=$true; Rate=$outside.Sonde.Rate; Shares=$outside.Sonde.Shares; G=$outside.Sonde.G}},
        @{Label='A/B/C terminal return 14%/12%/11%'; Inputs=@{Firm=$true; Midyear=$true; Rate=$outside.Sonde.Rate; Shares=$outside.Sonde.Shares; G=$outside.Sonde.G; R=$outside.Sonde.R}},
        @{Label='Shift unchanged perpetuity boundary to 2040'; Inputs=@{Firm=$true; Midyear=$true; Rate=$outside.Sonde.Rate; Shares=$outside.Sonde.Shares; G=$outside.Sonde.G; R=$outside.Sonde.R; ExtraYears=$outside.Sonde.ExtraYears}},
        @{Label='C at $4.62 tangible book floor'; Inputs=@{Firm=$true; Midyear=$true; Rate=$outside.Sonde.Rate; Shares=$outside.Sonde.Shares; G=$outside.Sonde.G; R=$outside.Sonde.R; ExtraYears=$outside.Sonde.ExtraYears; BearFloor=$outside.Sonde.BearFloor}}
    )
    Add-Bridge 'VertexUno' @(
        @{Label='Firm cash flow, same rate'; Inputs=$commonFirm},
        @{Label='5% discount, hold R'; Inputs=@{Firm=$true; Rate=$outside.Vertex.Rate}},
        @{Label='551.537m shares'; Inputs=@{Firm=$true; Rate=$outside.Vertex.Rate; Shares=$outside.Vertex.Shares}},
        @{Label='Zero growth mature year'; Inputs=@{Firm=$true; Rate=$outside.Vertex.Rate; Shares=$outside.Vertex.Shares; G=$outside.Vertex.G}}
    )
    Add-Bridge 'Dilikoglu report' @(
        @{Label='13% quote applied as a rate-only owner-cash stress'; Inputs=@{Rate=$outside.Dilikoglu.Rate}}
    )
    Add-Bridge 'Dilikoglu dashboard' @(
        @{Label='12% quote applied as a rate-only owner-cash stress'; Inputs=@{Rate=$outside.Dilikoglu.Dashboard}}
    )
    Add-Bridge 'TON618' @(
        @{Label='575m opening denominator'; Inputs=@{Shares=$outside.TON.Shares}},
        @{Label='16% equity discount through 2030'; Inputs=@{Shares=$outside.TON.Shares; Path=1}},
        @{Label='Fade A/B equity rates to 13%/18.3%'; Inputs=@{Shares=$outside.TON.Shares; Path=2}},
        @{Label='4%/4%/3% terminal growth'; Inputs=@{Shares=$outside.TON.Shares; Path=2; G=$outside.TON.G}},
        @{Label='10.5% fleet hurdle proxy for R'; Inputs=@{Shares=$outside.TON.Shares; Path=2; G=$outside.TON.G; R=$outside.TON.R}}
    )
    Add-Bridge 'Charged Alpha DCF' @(
        @{Label='Firm cash flow, same rate'; Inputs=$commonFirm},
        @{Label='13% enterprise discount, hold R'; Inputs=@{Firm=$true; Rate=$outside.Charged.Rate}},
        @{Label='559m share denominator'; Inputs=$chargedStart},
        @{Label='2.5% terminal growth'; Inputs=$chargedAtGrowth},
        @{Label='20% terminal return'; Inputs=$chargedAtReturn},
        @{Label='Nine explicit years'; Inputs=$chargedAtHorizon},
        @{Label='Flat 25% operating cash tax'; Inputs=$chargedFinal}
    )
)
$chargedDCF=Test-Conventions $chargedFinal
$chargedEBIT=Test-Conventions @{Firm=$true; Rate=$outside.Charged.Rate; Shares=$outside.Charged.Shares; Horizon=4; EBITMultiple=$outside.Charged.EBITMultiple; FlatTax=$outside.Charged.Tax}
$chargedPE=Test-Conventions @{Rate=$outside.Charged.EquityRate; Shares=$outside.Charged.Shares; Horizon=4; EarningsMultiple=$outside.Charged.EarningsMultiple}
$chargedBlend=.50d*$chargedDCF+.25d*$chargedEBIT+.25d*$chargedPE
$bridge += [pscustomobject]@{Method='Charged Alpha blend'; Step='Add 25% each 2030 12x EBIT and 12x EPS'; Effect=$chargedBlend-$chargedDCF; Weighted=$chargedBlend}
if ($wantCompareObject) {
    [pscustomobject]@{Refute=$reference; Consensus=$rebased; Bridge=$bridge; Q4FY28=$decQuarterSums[2]}
} else {
    "Refute weighted USD/share: $($reference.Weighted.ToString('F5'))"
    $rebased | Format-List
    $bridge | Format-Table Method,Step,@{L='Effect';E={$_.Effect.ToString('F4')}},@{L='Weighted';E={$_.Weighted.ToString('F4')}} -AutoSize
}
