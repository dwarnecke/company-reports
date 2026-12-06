$ErrorActionPreference = 'Stop'

# JPMorgan Chase & Co. - Review-stage independent recomputation
# Units: USD millions except per-share amounts; rates are decimals.

$test = [decimal]1.25 + [decimal]2.75
if ($test -ne [decimal]4.00) { throw 'Decimal arithmetic test failed.' }
function D([string]$x) { return [decimal]$x }
function Decimals([string[]]$values) {
    $result = @(); foreach ($value in $values) { $result += (D $value) }; return ,$result
}
function Discount-Factors([decimal]$rate) {
    $result = @(); $factor = D '1'
    foreach ($period in 1..10) {
        $factor *= ((D '1') + $rate)
        $result += ((D '1') / $factor)
    }
    return ,$result
}

# Import only the outcome driver arrays and original baseline definitions.
. .\03-model-dcf.ps1 | Out-Null

# Independently restated final inputs.
$reviewRate = (D '0.0515') + (D '0.0441')
$reviewShares = D '2660.009509'
$reviewExcessAssets = D '0'
$reviewAwardsFactor = ((D '55681') + (D '51837') - (D '42991')) / ((D '55949') + (D '52065') - (D '43204'))

$reviewReportedDebt = (D '71339') + (D '460160')
$reviewStructuredNotes = (D '14995') + (D '154004')
$reviewDebt = $reviewReportedDebt - $reviewStructuredNotes
$reviewEquity = D '372368'
$reviewIC = $reviewDebt + $reviewEquity
$reviewL = $reviewDebt / $reviewIC
$reviewOpeningGrowth = (D '0.04') * (D '46') / (D '365')
$reviewOpeningIC = $reviewIC * ((D '1') + $reviewOpeningGrowth)
$reviewOpeningDebt = $reviewOpeningIC * $reviewL

$reviewReportedRevenue = D '203153'
$reviewNormalizedRevenue = $reviewReportedRevenue - ((D '4600') + (D '1026') - (D '1061'))
$reviewFiledDebtInterest = (D '2298') + (D '17894') + (D '1633') + (D '13470') - (D '1732') - (D '13434')
$reviewEmbeddedInterestRatio = ($reviewFiledDebtInterest / $reviewNormalizedRevenue) * ($reviewDebt / $reviewReportedDebt)

$reviewQ4Revenue = ((D '28000') + (D '23136') + (D '658')) * (D '4')
$reviewQ4Expense = (D '27500') * (D '4')
$reviewQ4Provision = (D '2743') * (D '4')
$reviewQ4DA = (D '7584') / (D '9') * (D '12')
$reviewQ4Preferred = (D '369') * (D '4')
$reviewQ4Tax = D '0.24'
$reviewQ4Weight = (D '46') / (D '365')
$reviewFutureWeight = (D '319') / (D '365')

function Review-Outcome {
    param($Outcome,[bool]$AllocateAwards,[bool]$UseComponents,[bool]$UseCorrectedFunding)

    $discount = Discount-Factors $reviewRate
    $localL = if ($UseCorrectedFunding) { $reviewL } else { $L }
    $localOpeningIC = if ($UseCorrectedFunding) { $reviewOpeningIC } else { $openingIC }
    $localOpeningDebt = if ($UseCorrectedFunding) { $reviewOpeningDebt } else { $openingDebt }
    $localInterestRatio = if ($UseCorrectedFunding) { $reviewEmbeddedInterestRatio } else { $embeddedDebtInterestRatio }

    $ccb = $baseCCB; $cib = $baseCIB; $awm = $baseAWM; $corporate = $baseCorporate
    $rows = @(); $pvExplicit = D '0'

    foreach ($i in 0..9) {
        $nextCCB = $ccb * ((D '1') + $Outcome.CCB[$i])
        $nextCIB = $cib * ((D '1') + $Outcome.CIB[$i])
        $nextAWM = $awm * ((D '1') + $Outcome.AWM[$i])
        $nextCorporate = $corporate * ((D '1') + $Outcome.Corporate[$i])
        $fullYearRevenue = ($nextCCB + $nextCIB + $nextAWM + $nextCorporate) * $gaapFactor

        if ($UseComponents -and $i -eq 0) {
            $periodRevenue = $reviewQ4Revenue*$reviewQ4Weight + $fullYearRevenue*$reviewFutureWeight
            $segmentScale = $periodRevenue/$fullYearRevenue
            $nextCCB *= $segmentScale; $nextCIB *= $segmentScale
            $nextAWM *= $segmentScale; $nextCorporate *= $segmentScale
        }

        $ccb = $nextCCB; $cib = $nextCIB; $awm = $nextAWM; $corporate = $nextCorporate
        $revenue = ($ccb + $cib + $awm + $corporate) * $gaapFactor
        $addback = $revenue * $localInterestRatio
        $interest = $localOpeningDebt * $debtRates[$i]

        if ($UseComponents -and $i -eq 0) {
            $expense = $reviewQ4Expense*$reviewQ4Weight + ($fullYearRevenue*$Outcome.Expense[0])*$reviewFutureWeight
            $provision = $reviewQ4Provision*$reviewQ4Weight + ($fullYearRevenue*$Outcome.Provision[0])*$reviewFutureWeight
            $otherLoss = ($fullYearRevenue*$Outcome.OtherLoss[0])*$reviewFutureWeight
            $q4Pretax = $reviewQ4Revenue*((D '1')+$localInterestRatio) - $reviewQ4Expense - $reviewQ4Provision - $interest
            $futurePretax = $fullYearRevenue*((D '1')+$localInterestRatio-$Outcome.Expense[0]-$Outcome.Provision[0]-$Outcome.OtherLoss[0]) - $interest
            $tax = ($q4Pretax*$reviewQ4Tax)*$reviewQ4Weight + ($futurePretax*$Outcome.Tax[0])*$reviewFutureWeight
            $preferred = $reviewQ4Preferred*$reviewQ4Weight + (D '1169')*$reviewFutureWeight
            $da = $reviewQ4DA*$reviewQ4Weight + ($fullYearRevenue*$Outcome.DA[0])*$reviewFutureWeight
            $icGrowth = (D '0.04')*$reviewQ4Weight + $Outcome.ICGrowth[0]*$reviewFutureWeight
        } else {
            $expense = $revenue*$Outcome.Expense[$i]
            $provision = $revenue*$Outcome.Provision[$i]
            $otherLoss = $revenue*$Outcome.OtherLoss[$i]
            $pretaxForTax = $revenue+$addback-$expense-$provision-$otherLoss-$interest
            $tax = $pretaxForTax*$Outcome.Tax[$i]
            $preferred = D '1169'
            $da = $revenue*$Outcome.DA[$i]
            $icGrowth = $Outcome.ICGrowth[$i]
        }

        $pretax = $revenue+$addback-$expense-$provision-$otherLoss-$interest
        $commonEquityNI = $pretax-$tax-$preferred
        $commonNI = if ($AllocateAwards) { $commonEquityNI*$reviewAwardsFactor } else { $commonEquityNI }
        $endIC = $localOpeningIC*((D '1')+$icGrowth)
        $investment = $endIC-$localOpeningIC
        if (($Outcome.Id -eq 'O6') -and ($i -lt 2) -and ($commonNI -gt 0)) {
            $investment = $commonNI/((D '1')-$localL)
            $endIC = $localOpeningIC+$investment
        }
        $borrowing = $investment*$localL
        $ownerCash = $commonNI-$investment+$borrowing # D&A equals capex; WC is zero.
        $pv = $ownerCash*$discount[$i]
        $pvExplicit += $pv
        $debt = $endIC*$localL
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; CommonNI=$commonNI; DA=$da; Capex=$da
            Expense=$expense; Provision=$provision; OtherLoss=$otherLoss
            Investment=$investment; Borrowing=$borrowing; OwnerCash=$ownerCash
            IC=$endIC; Debt=$debt; PV=$pv
        }
        $localOpeningIC=$endIC; $localOpeningDebt=$debt
    }

    $last=$rows[9]
    $revenue11=$last.Revenue*((D '1')+$Outcome.G)
    $addback11=$revenue11*$localInterestRatio
    $expense11=$revenue11*$Outcome.Expense[9]
    $provision11=$revenue11*$Outcome.Provision[9]
    $otherLoss11=$revenue11*$Outcome.OtherLoss[9]
    $interest11=$last.Debt*$debtRates[9]
    $pretax11=$revenue11+$addback11-$expense11-$provision11-$otherLoss11-$interest11
    $commonEquityNI11=$pretax11*((D '1')-$Outcome.Tax[9])-(D '1169')
    $commonNI11=if($AllocateAwards){$commonEquityNI11*$reviewAwardsFactor}else{$commonEquityNI11}
    $investment11=$last.IC*$Outcome.G
    $borrowing11=$investment11*$localL
    $ownerCash11=$commonNI11-$investment11+$borrowing11
    $terminalValue=$ownerCash11/($reviewRate-$Outcome.G)
    $pvTerminal=$terminalValue*$discount[9]
    $equityValue=$pvExplicit+$pvTerminal+$reviewExcessAssets

    [pscustomobject]@{
        Rows=$rows; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
        PerShare=$equityValue/$reviewShares; Revenue11=$revenue11
        CommonNI11=$commonNI11; Investment11=$investment11
        Borrowing11=$borrowing11; OwnerCash11=$ownerCash11
    }
}

$published = [ordered]@{
    O1=D '362.31'; O2=D '302.60'; O3=D '228.23'; O4=D '200.91'
    O5=D '187.26'; O6=D '210.99'; O7=D '0.00'
}
$review = [ordered]@{}
foreach ($o in $outcomes) {
    $before = Review-Outcome $o $false $false $false
    $r1 = Review-Outcome $o $true $false $false
    $r2 = Review-Outcome $o $true $true $false
    $r3 = Review-Outcome $o $true $true $true
    $review[$o.Id]=[pscustomobject]@{Before=$before;R1=$r1;R2=$r2;Final=$r3}
    Write-Output ('OUTCOME|{0}|published {1:N2}|recomputed {2:N6}|rounded {3:N2}|difference {4:N6}' -f $o.Id,$published[$o.Id],$r3.PerShare,[math]::Round($r3.PerShare,2),($r3.PerShare-$published[$o.Id]))
    Write-Output ('EFFECTS|{0}|R1 {1:N6}|R2 {2:N6}|R3 {3:N6}' -f $o.Id,($r1.PerShare-$before.PerShare),($r2.PerShare-$r1.PerShare),($r3.PerShare-$r2.PerShare))
}

$probabilitySum=D '0'; $weightedExact=D '0'; $weightedDisplayed=D '0'
foreach($o in $outcomes){
    $probabilitySum += $o.Probability
    $weightedExact += $o.Probability*$review[$o.Id].Final.PerShare
    $weightedDisplayed += $o.Probability*$published[$o.Id]
}
$probabilitySum += D '0.005'
$weightedDisplayed += (D '0.005')*$published['O7']

$jsonText = @'
[
  {"name":"Scale Compounding","probability":0.23,"fair_value":362.31},
  {"name":"Franchise Durability","probability":0.50,"fair_value":302.60},
  {"name":"Capital Constraint","probability":0.10,"fair_value":228.23},
  {"name":"Distribution Erosion","probability":0.075,"fair_value":200.91},
  {"name":"Controls Constraint","probability":0.02,"fair_value":187.26},
  {"name":"Credit Impairment","probability":0.07,"fair_value":210.99},
  {"name":"Resolution Event","probability":0.005,"fair_value":0.00}
]
'@
$json = $jsonText | ConvertFrom-Json
if ($json.Count -ne 7) { throw 'JSON outcome count is not seven.' }
$jsonProbability = D '0'; $jsonWeighted = D '0'
for($i=0;$i -lt $json.Count;$i++) {
    $propertyNames = @($json[$i].PSObject.Properties.Name | Sort-Object)
    if (($propertyNames -join ',') -ne 'fair_value,name,probability') { throw "JSON fields invalid at row $i." }
    $jsonProbability += [decimal]$json[$i].probability
    $jsonWeighted += [decimal]$json[$i].probability*[decimal]$json[$i].fair_value
}

Write-Output ('CHECK|probability {0:N12}|weighted exact {1:N6}|weighted from displayed {2:N6}|rounded exact {3:N2}|rounded displayed {4:N2}' -f $probabilitySum,$weightedExact,$weightedDisplayed,[math]::Round($weightedExact,2),[math]::Round($weightedDisplayed,2))
Write-Output ('JSON|rows {0}|probability {1:N12}|weighted {2:N6}|parses yes|fields exact yes' -f $json.Count,$jsonProbability,$jsonWeighted)
