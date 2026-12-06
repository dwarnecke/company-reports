# Alphabet (GOOGL) review-stage independent recomputation at November 12, 2026.
# Units are USD millions except per-share values and rates. All valuation
# arithmetic uses [decimal]; discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function ReviewD([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function ReviewF([decimal]$Value, [int]$Places = 2) { return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) }
function ReviewP([decimal]$Value, [int]$Places = 3) { return (($Value*(ReviewD '100')).ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture)+'%') }
function ReviewAssert([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label) {
    [decimal]$Difference=$Actual-$Expected
    if($Difference -lt (ReviewD '0')){$Difference=-$Difference}
    if($Difference -gt $Tolerance){throw "$Label failed: actual=$Actual expected=$Expected tolerance=$Tolerance"}
}

ReviewAssert ((ReviewD '2')+(ReviewD '3')) (ReviewD '5') (ReviewD '0') 'Known decimal calculation'

# Load only the disclosed model driver arrays and interest-rate path. The
# review function below rebuilds every changed outcome independently.
. .\03-model-dcf.ps1 | Out-Null

$ReviewValuationDate=[datetime]'2026-11-12'
$ReviewR=(ReviewD '0.0510')+(ReviewD '0.0441')
$ReviewShares=ReviewD '12478.751'
$ReviewFiledDebt=ReviewD '126118'
$ReviewOriginalIC=ReviewD '433339'
$ReviewGrossExcess=ReviewD '370328'
$ReviewBrokerPayable=ReviewD '3886'
$ReviewInvestmentDTL=((ReviewD '116316')+(ReviewD '9377'))*(ReviewD '0.21')
$ReviewFiledIC=$ReviewOriginalIC+$ReviewBrokerPayable+$ReviewInvestmentDTL
$ReviewExcessAssets=$ReviewGrossExcess-$ReviewBrokerPayable-$ReviewInvestmentDTL
$ReviewL=$ReviewFiledDebt/$ReviewFiledIC
$ReviewWaymoLoan=ReviewD '5000'
$ReviewEuroNetProceeds=(ReviewD '5970')*(ReviewD '1.1081')
$ReviewOpeningIC=$ReviewFiledIC+$ReviewWaymoLoan+$ReviewEuroNetProceeds
$ReviewOpeningDebt=$ReviewFiledDebt+$ReviewWaymoLoan+$ReviewEuroNetProceeds
$ReviewOperatingInterest=((ReviewD '30000')-(ReviewD '15695'))*(ReviewD '0.0412')

# Independent TTM baseline reconstruction for the lines touched by refute.
$ReviewTTM=@(
    [pscustomobject]@{Line='Revenue';FY=ReviewD '402836';Current=ReviewD '357269';Prior=ReviewD '289007'},
    [pscustomobject]@{Line='Net income available to common';FY=ReviewD '132170';Current=ReviewD '200855';Prior=ReviewD '97715'},
    [pscustomobject]@{Line='P&E depreciation';FY=ReviewD '21136';Current=ReviewD '21955';Prior=ReviewD '15096'},
    [pscustomobject]@{Line='Capital expenditures';FY=ReviewD '91447';Current=ReviewD '131953';Prior=ReviewD '63596'},
    [pscustomobject]@{Line='Operating working-capital investment';FY=ReviewD '-3844';Current=ReviewD '35132';Prior=ReviewD '797'}
)
foreach($Baseline in $ReviewTTM){
    $Baseline | Add-Member -NotePropertyName TTM -NotePropertyValue ($Baseline.FY+$Baseline.Current-$Baseline.Prior)
    ReviewAssert ($Baseline.TTM-$Baseline.Current+$Baseline.Prior) $Baseline.FY (ReviewD '0') ("TTM "+$Baseline.Line)
}

function Invoke-ReviewOutcome {
    param([Parameter(Mandatory)]$Outcome)

    $Rows=@()
    [decimal]$Search=0;[decimal]$YouTube=0;[decimal]$Network=0;[decimal]$Subs=0;[decimal]$Cloud=0;[decimal]$Bets=0
    [decimal]$OpeningIC=$ReviewOpeningIC
    [decimal]$OpeningDebt=$ReviewOpeningDebt
    [decimal]$DiscountDenominator=1
    [decimal]$PVExplicit=0

    for($T=0;$T -lt 10;$T++){
        if($T -eq 0){
            $Search=$Outcome.P1.Search;$YouTube=$Outcome.P1.YouTube;$Network=$Outcome.P1.Network
            $Subs=$Outcome.P1.Subs;$Cloud=$Outcome.P1.Cloud;$Bets=$Outcome.P1.Bets
        } else {
            $Search*=((ReviewD '1')+$Outcome.SearchGrowth[$T])
            $YouTube*=((ReviewD '1')+$Outcome.YouTubeGrowth[$T])
            $Network*=((ReviewD '1')+$Outcome.NetworkGrowth[$T])
            $Subs*=((ReviewD '1')+$Outcome.SubsGrowth[$T])
            $Cloud*=((ReviewD '1')+$Outcome.CloudGrowth[$T])
            $Bets*=((ReviewD '1')+$Outcome.BetsGrowth[$T])
        }
        [decimal]$Services=$Search+$YouTube+$Network+$Subs
        [decimal]$Revenue=$Services+$Cloud+$Bets
        [decimal]$OperatingIncome=($Services*$Outcome.ServicesMargin[$T])+($Cloud*$Outcome.CloudMargin[$T])+$Outcome.BetsOI[$T]-($Revenue*$Outcome.AlphaCost[$T])
        [decimal]$Interest=$OpeningDebt*$InterestRate[$T]
        [decimal]$Pretax=$OperatingIncome-$Interest+$ReviewOperatingInterest
        [decimal]$Tax=if($Pretax -gt 0){$Pretax*$Outcome.Tax[$T]}else{ReviewD '0'}
        [decimal]$NetIncome=$Pretax-$Tax
        [decimal]$DA=$Revenue*$Outcome.DA[$T]
        [decimal]$Capex=$Revenue*$Outcome.Capex[$T]
        [decimal]$WC=$Revenue*$Outcome.WC[$T]
        [decimal]$NetInvestment=$Capex-$DA+$WC
        [decimal]$NetBorrowing=$ReviewL*$NetInvestment
        [decimal]$OwnerCash=$NetIncome+$DA-$Capex-$WC+$NetBorrowing
        [decimal]$ClosingIC=$OpeningIC+$NetInvestment
        [decimal]$ClosingDebt=$OpeningDebt+$NetBorrowing
        $DiscountDenominator*=((ReviewD '1')+$ReviewR)
        [decimal]$PV=$OwnerCash/$DiscountDenominator
        $PVExplicit+=$PV

        ReviewAssert $Revenue ($Search+$YouTube+$Network+$Subs+$Cloud+$Bets) (ReviewD '0.000001') ("$($Outcome.ID) revenue P$($T+1)")
        ReviewAssert $OwnerCash ($NetIncome+$DA-$Capex-$WC+$NetBorrowing) (ReviewD '0.000001') ("$($Outcome.ID) owner cash P$($T+1)")
        ReviewAssert $ClosingIC ($OpeningIC+$NetInvestment) (ReviewD '0.000001') ("$($Outcome.ID) IC P$($T+1)")
        ReviewAssert $ClosingDebt ($OpeningDebt+$NetBorrowing) (ReviewD '0.000001') ("$($Outcome.ID) debt P$($T+1)")

        $Rows += [pscustomobject]@{
            Period=$T+1;EndDate=$ReviewValuationDate.AddYears($T+1).ToString('yyyy-MM-dd')
            Revenue=$Revenue;OperatingIncome=$OperatingIncome;Interest=$Interest;Tax=$Tax;NetIncome=$NetIncome
            DA=$DA;Capex=$Capex;WC=$WC;NetInvestment=$NetInvestment;NetBorrowing=$NetBorrowing
            OwnerCash=$OwnerCash;OpeningIC=$OpeningIC;ClosingIC=$ClosingIC;OpeningDebt=$OpeningDebt;ClosingDebt=$ClosingDebt;PV=$PV
        }
        $OpeningIC=$ClosingIC;$OpeningDebt=$ClosingDebt
    }

    $Last=$Rows[-1]
    [decimal]$TermSearch=$Search*((ReviewD '1')+$Outcome.G)
    [decimal]$TermYouTube=$YouTube*((ReviewD '1')+$Outcome.G)
    [decimal]$TermNetwork=$Network*((ReviewD '1')+$Outcome.G)
    [decimal]$TermSubs=$Subs*((ReviewD '1')+$Outcome.G)
    [decimal]$TermCloud=$Cloud*((ReviewD '1')+$Outcome.G)
    [decimal]$TermBets=$Bets*((ReviewD '1')+$Outcome.G)
    [decimal]$TermServices=$TermSearch+$TermYouTube+$TermNetwork+$TermSubs
    [decimal]$TermRevenue=$TermServices+$TermCloud+$TermBets
    [decimal]$TermBetsOI=$Outcome.BetsOI[9]*($TermRevenue/$Last.Revenue)
    [decimal]$TermOperatingIncome=($TermServices*$Outcome.ServicesMargin[9])+($TermCloud*$Outcome.CloudMargin[9])+$TermBetsOI-($TermRevenue*$Outcome.AlphaCost[9])
    [decimal]$TermInterest=$OpeningDebt*$InterestRate[9]
    [decimal]$TermPretax=$TermOperatingIncome-$TermInterest
    [decimal]$TermTax=if($TermPretax -gt 0){$TermPretax*$Outcome.Tax[9]}else{ReviewD '0'}
    [decimal]$TermNetIncome=$TermPretax-$TermTax
    [decimal]$TermDA=$TermRevenue*$Outcome.DA[9]
    [decimal]$TermCapex=$TermRevenue*$Outcome.Capex[9]
    [decimal]$TermWC=$TermRevenue*$Outcome.WC[9]
    [decimal]$TermNetInvestment=$TermCapex-$TermDA+$TermWC
    [decimal]$TermNetBorrowing=$ReviewL*$TermNetInvestment
    [decimal]$TermOwnerCash=$TermNetIncome+$TermDA-$TermCapex-$TermWC+$TermNetBorrowing
    [decimal]$OperatingInterestAfterTax=$ReviewOperatingInterest*((ReviewD '1')-$Outcome.Tax[9])
    [decimal]$TerminalValue=($TermOwnerCash/($ReviewR-$Outcome.G))+($OperatingInterestAfterTax/$ReviewR)
    [decimal]$PVTerminal=$TerminalValue/$DiscountDenominator
    [decimal]$EquityValue=$PVExplicit+$PVTerminal+$ReviewExcessAssets
    [decimal]$PerShare=$EquityValue/$ReviewShares

    [pscustomobject]@{
        Outcome=$Outcome;Rows=$Rows;PVExplicit=$PVExplicit;TerminalRevenue=$TermRevenue;TerminalOperatingIncome=$TermOperatingIncome
        TerminalInterest=$TermInterest;TerminalNetIncome=$TermNetIncome;TerminalDA=$TermDA;TerminalCapex=$TermCapex;TerminalWC=$TermWC
        TerminalNetInvestment=$TermNetInvestment;TerminalNetBorrowing=$TermNetBorrowing;TerminalOwnerCash=$TermOwnerCash
        TerminalValue=$TerminalValue;PVTerminal=$PVTerminal;EquityValue=$EquityValue;PerShare=$PerShare
    }
}

$EarlierCompareValues=@{
    O1=ReviewD '300.952494';O2=ReviewD '157.997106';O3=ReviewD '125.137024';O4=ReviewD '86.423992';O5=ReviewD '27.510831'
}
$ReviewResults=foreach($Outcome in $Outcomes){Invoke-ReviewOutcome $Outcome}

[decimal]$ProbabilityTotal=0;[decimal]$WeightedExact=0;[decimal]$WeightedDisplayed=0
$FinalRows=@()
foreach($Result in $ReviewResults){
    $ID=$Result.Outcome.ID
    ReviewAssert $Result.PerShare $EarlierCompareValues[$ID] (ReviewD '0.000001') ("Earlier compare value $ID")
    $ProbabilityTotal+=$Result.Outcome.Probability
    $WeightedExact+=$Result.Outcome.Probability*$Result.PerShare
    [decimal]$Rounded=[decimal]::Round($Result.PerShare,2,[MidpointRounding]::AwayFromZero)
    $WeightedDisplayed+=$Result.Outcome.Probability*$Rounded
    $FinalRows += [pscustomobject]@{ID=$ID;Name=$Result.Outcome.Name;Probability=$Result.Outcome.Probability;Exact=$Result.PerShare;FairValue=$Rounded}
}
ReviewAssert $ProbabilityTotal (ReviewD '1') (ReviewD '0.000000001') 'Probability total'
[decimal]$WeightedExactRounded=[decimal]::Round($WeightedExact,2,[MidpointRounding]::AwayFromZero)
[decimal]$WeightedDisplayedRounded=[decimal]::Round($WeightedDisplayed,2,[MidpointRounding]::AwayFromZero)

$FinalJson=@'
[
  {"name": "Platform Flywheel", "probability": 0.25, "fair_value": 300.95},
  {"name": "Managed Migration", "probability": 0.35, "fair_value": 158.00},
  {"name": "Cloud Offset", "probability": 0.17, "fair_value": 125.14},
  {"name": "Search Subsidy", "probability": 0.15, "fair_value": 86.42},
  {"name": "Dual Erosion", "probability": 0.08, "fair_value": 27.51}
]
'@
$ParsedJson=$FinalJson|ConvertFrom-Json
if($ParsedJson.Count -ne $FinalRows.Count){throw 'JSON outcome count mismatch'}
for($I=0;$I -lt $ParsedJson.Count;$I++){
    $PropertyNames=@($ParsedJson[$I].PSObject.Properties.Name)
    if(($PropertyNames -join ',') -ne 'name,probability,fair_value'){throw "JSON property mismatch row $I"}
    if($ParsedJson[$I].name -ne $FinalRows[$I].Name){throw "JSON name mismatch row $I"}
    ReviewAssert ([decimal]$ParsedJson[$I].probability) $FinalRows[$I].Probability (ReviewD '0.000000001') ("JSON probability row $I")
    ReviewAssert ([decimal]$ParsedJson[$I].fair_value) $FinalRows[$I].FairValue (ReviewD '0.000000001') ("JSON value row $I")
}

"KNOWN TEST: 2 + 3 = 5"
"TOUCHED BASELINE"
$ReviewTTM|ForEach-Object{"$($_.Line): FY=$(ReviewF $_.FY 0), current YTD=$(ReviewF $_.Current 0), prior YTD=$(ReviewF $_.Prior 0), TTM=$(ReviewF $_.TTM 0)"}
"CORRECTED CONSTANTS: r=$(ReviewP $ReviewR 2); shares=$(ReviewF $ReviewShares 3); excess assets=$(ReviewF $ReviewExcessAssets 3); filed IC=$(ReviewF $ReviewFiledIC 3); L=$(ReviewP $ReviewL 6); opening IC=$(ReviewF $ReviewOpeningIC 3); opening debt=$(ReviewF $ReviewOpeningDebt 3); operating interest=$(ReviewF $ReviewOperatingInterest 3)"
foreach($Result in $ReviewResults){
    "SCHEDULE $($Result.Outcome.ID) $($Result.Outcome.Name)"
    $Result.Rows|ForEach-Object{"P$($_.Period) $($_.EndDate): Rev=$(ReviewF $_.Revenue 3); NI=$(ReviewF $_.NetIncome 3); DA=$(ReviewF $_.DA 3); Capex=$(ReviewF $_.Capex 3); WC=$(ReviewF $_.WC 3); NB=$(ReviewF $_.NetBorrowing 3); OCF=$(ReviewF $_.OwnerCash 3); OpenIC=$(ReviewF $_.OpeningIC 3); CloseIC=$(ReviewF $_.ClosingIC 3); OpenDebt=$(ReviewF $_.OpeningDebt 3); CloseDebt=$(ReviewF $_.ClosingDebt 3); PV=$(ReviewF $_.PV 3)"}
    "TERMINAL: Rev=$(ReviewF $Result.TerminalRevenue 3); NI=$(ReviewF $Result.TerminalNetIncome 3); DA=$(ReviewF $Result.TerminalDA 3); Capex=$(ReviewF $Result.TerminalCapex 3); WC=$(ReviewF $Result.TerminalWC 3); NB=$(ReviewF $Result.TerminalNetBorrowing 3); OCF=$(ReviewF $Result.TerminalOwnerCash 3); TV=$(ReviewF $Result.TerminalValue 3); PVTV=$(ReviewF $Result.PVTerminal 3); explicit PV=$(ReviewF $Result.PVExplicit 3); equity=$(ReviewF $Result.EquityValue 3); per share=$(ReviewF $Result.PerShare 6); earlier=$(ReviewF $EarlierCompareValues[$Result.Outcome.ID] 6)"
}
"FINAL CHECK: probability=$(ReviewF $ProbabilityTotal 9); exact weighted=$(ReviewF $WeightedExact 6) -> $(ReviewF $WeightedExactRounded 2); displayed-table weighted=$(ReviewF $WeightedDisplayed 6) -> $(ReviewF $WeightedDisplayedRounded 2)"
"JSON PARSED: rows=$($ParsedJson.Count); exact properties and values match final displayed table"

