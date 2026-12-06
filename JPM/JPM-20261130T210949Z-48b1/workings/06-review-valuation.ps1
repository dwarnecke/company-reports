$ErrorActionPreference = 'Stop'

# USD billions except per-share values, shares in billions, and decimal rates.
# In each historical pair the entries are Q3 fixed income, Q3 equities,
# Q4 fixed income, Q4 equities from the respective JPM earnings exhibits.
$marketComponents = @(
    [decimal[]]@(4.548,2.069,4.068,1.779),
    [decimal[]]@(4.651,2.501,5.006,2.043),
    [decimal[]]@(5.613,3.331,5.380,2.859)
)
$latestMarkets = [decimal]5.366+[decimal]4.954
$discountRate = [decimal]0.0493+[decimal]0.0441
$dilutedShares = [decimal]2.655609509+[decimal]0.0044
$transferFromA = [decimal]0.05
$tolerance = [decimal]0.000000001
$expectedEffects = [decimal[]]@(-0.03739947,-0.31689408,-1.07413546)

# Preferred share counts from the 3Q26 10-Q, Note 17, and dividends per share
# from JPM's August 14, September 15, October 15 and November 13 notices.
$prefCounts = @(
    [decimal[]]@(150000,300000,300000),
    [decimal[]]@(125750),
    [decimal[]]@(169625,185000,90000,150000,185000,200000,250000),
    [decimal[]]@(150000,300000,300000)
)
$prefRates = @(
    [decimal[]]@(165.36,162.50,152.50),
    [decimal[]]@(168.16),
    [decimal[]]@(143.75,150.00,118.75,113.75,115.63,105.00,171.88),
    [decimal[]]@(180.52,162.50,152.50)
)
$newCase = @{
    Name='Wholesale Payments Migration'; G=[decimal]0.0275; R=[decimal]0.105; KeepACredit=$true
    Growth=@{
        WholesaleNii=[decimal[]]@(-.005,-.010,-.018,-.024,-.022,-.016,-.012,-.006,-.003)
        WholesaleFees=[decimal[]]@(-.004,-.009,-.015,-.021,-.020,-.015,-.010,-.006,-.003)
    }
    Costs=@{Cib=[decimal[]]@(.004,.008,.014,.023,.027,.027,.025,.023,.022)}
    Balance=@{
        DepositGrowth=[decimal[]]@(-.001,-.003,-.005,-.007,-.007,-.006,-.004,-.003,-.002)
        RwaGrowth=[decimal[]]@(0,-.001,-.002,-.003,-.003,-.002,-.002,-.001,-.001)
        Capex=[decimal[]]@(.001,.002,.003,.003,.002,.001,0,0,0)
    }
}

# Reuse the original fiscal driver inputs and aggregation. Rebuild the opening
# bridge, cash retention, discounting and printed-value checks independently.
. (Join-Path $PSScriptRoot '04-refute-independent-valuation.ps1') | Out-Null

function Round-Cents([decimal]$Amount) { [decimal]::Round($Amount,2,[MidpointRounding]::AwayFromZero) }
function Dollars([decimal]$Amount) { '$'+('{0:F2}' -f (Round-Cents $Amount)) }

function Build-Opening([decimal]$Markets,[decimal]$Paid,[decimal]$Payable,[decimal]$PrefCharge) {
    $q4Revenue = (Sum-Decimal $quarter4)+$Markets-$quarter4[5]-$q4Fte
    $bookIncome = (($q4Revenue-(Sum-Decimal $q4Expense)-(Sum-Decimal $q4Credit)) *
        ([decimal]1-$q4Tax)*[decimal]2/[decimal]3-$PrefCharge)*([decimal]1-$participant)
    $assetLiquidity = $cash+$bookIncome-$octoberDividend-$Paid+$Payable
    $otherClaims = $accruals-$octoberDividend-$Paid+$Payable
    $bookCommon = $common+$bookIncome
    $assets = $assetLiquidity+$netLoans+$tradingBalance+$otherAssets+$fixed
    Check-Equal $assets ($deposits+$matched+$otherClaims+$debt+$preferred+$bookCommon) 'November balance'
    [pscustomobject]@{Common=$bookCommon; Retained=$bookIncome; Assets=$assets; Liquid=$assetLiquidity
        QuarterRevenue=$q4Revenue; Paid=$Paid; Payable=$Payable}
}

function Review-Path($Scenario,[decimal]$Markets,$Opening) {
    $quarter4 = [decimal[]]$quarter4.Clone()
    $quarter4[5] = $Markets
    $fiscal = @(Fiscal-Schedule $Scenario ($debt*$interestRate))
    if ($Scenario.KeepACredit) {
        $baseCredit = @(Fiscal-Schedule $cases.A ($debt*$interestRate))
        for ($j=0;$j -lt $fiscal.Count;$j++) { $fiscal[$j].Credit = $baseCredit[$j].Credit }
    }
    $prevEquity = $Opening.Common
    $prevDebt = $debt
    $projectedRwa = $rwa+$bridgeRwa
    $discountDenominator = [decimal]1
    $pv = [decimal]0
    $openingQuarter = $fiscal[0]
    $priorRevenue = $openingQuarter.PriorRevenue*[decimal]4
    $priorCost = $openingQuarter.PriorExpense*[decimal]4
    $priorCredit = $openingQuarter.PriorCredit*[decimal]4
    for ($n=0;$n -lt 10;$n++) {
        $year = $fiscal[$n]
        $netRevenue = ($priorRevenue+[decimal]11*$year.Revenue)/[decimal]12
        $netCost = ($priorCost+[decimal]11*$year.Expense)/[decimal]12
        $netCredit = ($priorCredit+[decimal]11*$year.Credit)/[decimal]12
        $ebit = $netRevenue-$netCost-$netCredit
        $tax = $operating.Tax[$n]
        $rwaGrowth = $operating.RwaGrowth[$n]
        $capitalRatio = $operating.Cet1[$n]
        if ($n -gt 0) {
            $rwaGrowth += Rate-At $Scenario.Balance 'RwaGrowth' ($n-1)
            $capitalRatio += Rate-At $Scenario.Balance 'Cet1' ($n-1)
        }
        $projectedRwa += $projectedRwa*$rwaGrowth
        $targetEquity = $capitalRatio*$projectedRwa+$common-$cet1
        $retainedCommon = $targetEquity-$prevEquity
        $newDebt = $retainedCommon*$leverage/([decimal]1-$leverage)
        $commonIncome = (($ebit-$prevDebt*$interestRate)*([decimal]1-$tax)-$preferredCash)*([decimal]1-$participant)
        $distribution = $commonIncome-$retainedCommon
        $discountDenominator *= [decimal]1+$discountRate
        $pv += $distribution/$discountDenominator
        $prevEquity = $targetEquity
        $prevDebt += $newDebt
        $priorRevenue = $year.Revenue
        $priorCost = $year.Expense
        $priorCredit = $year.Credit
        if ($n -eq 0) { $p1Cash=$distribution }
    }
    $p11Ebit = $ebit*([decimal]1+$Scenario.G)
    $nopat = $p11Ebit*([decimal]1-$tax)
    $p11Common = (($p11Ebit-$prevDebt*$interestRate)*([decimal]1-$tax)-$preferredCash)*([decimal]1-$participant)
    $p11NetInvestment = $nopat*$Scenario.G/$Scenario.R
    $p11Cash = $p11Common-$p11NetInvestment*([decimal]1-$leverage)
    $pvTerminal = $p11Cash/($discountRate-$Scenario.G)/$discountDenominator
    $perShare = ($pv+$pvTerminal+$excess)/$dilutedShares
    [pscustomobject]@{Value=[math]::Max([decimal]0,$perShare); P1Cash=$p1Cash; PvPeriods=$pv
        PvTerminal=$pvTerminal; TerminalInvestment=$p11NetInvestment; DiscountFactor=[decimal]1/$discountDenominator}
}

function Read-OutcomeTable([string]$Document) {
    $outcomes = [ordered]@{}
    foreach ($match in [regex]::Matches($Document,'(?m)^\| ([A-G]) \| ([^|]+?) \| (0\.\d+) \| \$([0-9.]+) \|\r?$')) {
        $outcomes[$match.Groups[1].Value] = [pscustomobject]@{Name=$match.Groups[2].Value.Trim()
            Probability=[decimal]$match.Groups[3].Value; Value=[decimal]$match.Groups[4].Value}
    }
    $outcomes
}

function Require-Change([string]$Doc,[string]$Finding,[string]$Id,[decimal]$BeforeP,[decimal]$AfterP,
    [string]$BeforeValue,[decimal]$AfterValue) {
    $arrow = [char]0x2192
    $afterMoney = Dollars $AfterValue
    $literal = '| {0} | {1} | {2:F2} {3} {4:F2} | {5} {3} {6} |' -f $Finding,$Id,$BeforeP,$arrow,$AfterP,$BeforeValue,$afterMoney
    if (-not $Doc.Contains($literal)) { throw "Missing or mismatched log row for $Finding $Id" }
}

Check-Equal $discountRate $r 'Sourced discount rate' $tolerance
Check-Equal $dilutedShares $shares 'Diluted share estimate' $tolerance
Check-Equal $leverage ([decimal]246.679/[decimal]619.047) 'Filed financing share' $tolerance
$known = [decimal]1
for ($k=0;$k -lt 2;$k++) { $known *= [decimal]1.10 }
Check-Equal ([decimal]121/$known) 100 'Known discount check' $tolerance

$distributions = for ($cohort=0;$cohort -lt $prefCounts.Count;$cohort++) {
    $value = [decimal]0
    for ($j=0;$j -lt $prefCounts[$cohort].Count;$j++) {
        $value += $prefCounts[$cohort][$j]*$prefRates[$cohort][$j]
    }
    $value/[decimal]1000000000
}
$preferredPaid = $distributions[0]+$distributions[1]
$preferredPayable = $distributions[2]+$distributions[3]
$seasonRatios = foreach ($pair in $marketComponents) { ($pair[2]+$pair[3])/($pair[0]+$pair[1]) }
$marketAdjustment = ($seasonRatios | Sort-Object)[1]*$latestMarkets
$modelOpening = Build-Opening ([decimal]10.500) 0 0 ($preferredCash/[decimal]6)
$r1Opening = Build-Opening ([decimal]10.500) $preferredPaid $preferredPayable $preferredPayable
$c1Opening = Build-Opening $marketAdjustment $preferredPaid $preferredPayable $preferredPayable
'R1 settled {0:F9} | payable {1:F9} | opening common {2:F9}' -f $preferredPaid,$preferredPayable,$r1Opening.Common
'C1 fourth-quarter Markets {0:F9} | GAAP revenue {1:F9} | opening common {2:F9}' -f $marketAdjustment,$c1Opening.QuarterRevenue,$c1Opening.Common
Check-Equal $r1Opening.Common ([decimal]362.005660185) 'R1 opening book' $tolerance
Check-Equal $c1Opening.Common ([decimal]361.494681522) 'C1 opening book' $tolerance

$refuteDocument = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$compareDocument = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
$refuteReported = Read-OutcomeTable $refuteDocument
$finalReported = Read-OutcomeTable $compareDocument
Check-Equal $refuteReported.Count 6 'Refute outcome count'
Check-Equal $finalReported.Count 7 'Compare outcome count'
$modelWeight = [decimal]0
$r1Weight = [decimal]0
$c1Weight = [decimal]0
$finalWeight = [decimal]0
$recomputed = @{}
foreach ($id in $cases.Keys) {
    $spec = $cases[$id]
    $odds = $probability[$id]
    $before = Review-Path $spec ([decimal]10.500) $modelOpening
    $r1Value = Review-Path $spec ([decimal]10.500) $r1Opening
    $c1Value = Review-Path $spec $marketAdjustment $c1Opening
    Check-Equal (Round-Cents $before.Value) $published[$id][0] "$id original value"
    Check-Equal (Round-Cents $r1Value.Value) $refuteReported[$id].Value "$id R1 value"
    Check-Equal $odds $refuteReported[$id].Probability "$id R1 probability"
    Require-Change $refuteDocument 'R1' $id $odds $odds (Dollars $before.Value) $r1Value.Value
    Require-Change $compareDocument 'C1' $id $odds $odds (Dollars $r1Value.Value) $c1Value.Value
    $recomputed[$id] = [pscustomobject]@{Name=$spec.Name; Value=$c1Value.Value}
    $modelWeight += $before.Value*$odds
    $r1Weight += $r1Value.Value*$odds
    $c1Weight += $c1Value.Value*$odds
    '{0} original {1:F8} | R1 {2:F8} | C1 {3:F8} | P1 owner cash {4:F6} | P11 net investment {5:F6} | PV years 1-10 {6:F6} | terminal PV {7:F6}' -f $id,$before.Value,$r1Value.Value,$c1Value.Value,$c1Value.P1Cash,$c1Value.TerminalInvestment,$c1Value.PvPeriods,$c1Value.PvTerminal
}
$newValue = Review-Path $newCase $marketAdjustment $c1Opening
$recomputed.G = [pscustomobject]@{Name=$newCase.Name; Value=$newValue.Value}
$recomputed.F = [pscustomobject]@{Name=$refuteReported.F.Name; Value=$recovery/$dilutedShares}
Require-Change $compareDocument 'C2' 'A' $probability.A ($probability.A-$transferFromA) (Dollars $recomputed.A.Value) $recomputed.A.Value
Require-Change $compareDocument 'C2' 'G' 0 $transferFromA ([string][char]0x2014) $newValue.Value
$probability.A -= $transferFromA
$probability.Add('G',$transferFromA)
Check-Equal (Sum-Decimal $probability.Values) 1 'Probability total' $tolerance
'G C2 {0:F8} | P1 owner cash {1:F6} | P11 net investment {2:F6} | PV years 1-10 {3:F6} | terminal PV {4:F6}' -f $newValue.Value,$newValue.P1Cash,$newValue.TerminalInvestment,$newValue.PvPeriods,$newValue.PvTerminal

$displayWeight = [decimal]0
$jsonLines = foreach ($id in $finalReported.Keys) {
    $observed = $finalReported[$id]
    $odds = $probability[$id]
    $step = [decimal]0.05
    if ($odds -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($odds -le 0 -or ($odds % $step) -ne 0) { throw "$id invalid probability step" }
    if ($observed.Name -cne $recomputed[$id].Name) { throw "$id name mismatch" }
    Check-Equal $odds $observed.Probability "$id printed probability"
    Check-Equal (Round-Cents $recomputed[$id].Value) $observed.Value "$id printed unit value"
    $displayWeight += $odds*$observed.Value
    $finalWeight += $odds*$recomputed[$id].Value
    $encodedName = ConvertTo-Json -InputObject $observed.Name -Compress
    $jsonFields = [string]::Format([Globalization.CultureInfo]::InvariantCulture,
        '"name": {0}, "probability": {1:F2}, "fair_value": {2:F2}', $encodedName,$odds,$observed.Value)
    '  {'+$jsonFields+'}'
}
$effects = @(($r1Weight-$modelWeight),($c1Weight-$r1Weight),($finalWeight-$c1Weight))
for ($i=0;$i -lt $expectedEffects.Count;$i++) {
    Check-Equal $effects[$i] $expectedEffects[$i] "Applied effect $i" ([decimal]0.00000001)
}
'Weighted R1 {0:F8} | after C1 {1:F8} | after C2 unrounded {2:F8} | printed rows {3:F8} | corrected display {4:F2}' -f $r1Weight,$c1Weight,$finalWeight,$displayWeight,(Round-Cents $displayWeight)
'Applied effects R1 {0:F8} | C1 {1:F8} | C2 {2:F8}' -f $effects[0],$effects[1],$effects[2]
$publishedHeadline = [regex]::Match($compareDocument,'\*\*Probability-weighted\*\* \| \*\*1\.00\*\* \| \*\*\$([0-9.]+)\*\*')
if (-not $publishedHeadline.Success) { throw 'Missing printed Compare total' }
$previousDisplay = [decimal]$publishedHeadline.Groups[1].Value
'V1 display {0:F2} -> {1:F2} | difference {2:F2}' -f $previousDisplay,(Round-Cents $displayWeight),((Round-Cents $displayWeight)-$previousDisplay)
$newline = [Environment]::NewLine
$payload = '['+$newline+($jsonLines -join (','+$newline))+$newline+']'
$decoded = ConvertFrom-Json -InputObject $payload
Check-Equal $decoded.Count $finalReported.Count 'JSON row count'
$keys = @($finalReported.Keys)
for ($i=0;$i -lt $decoded.Count;$i++) {
    $fields = @($decoded[$i].PSObject.Properties.Name)
    $row = $finalReported[$keys[$i]]
    if (($fields -join ',') -cne 'name,probability,fair_value' -or $decoded[$i].name -cne $row.Name) {
        throw 'JSON shape or name mismatch'
    }
    Check-Equal ([decimal]$decoded[$i].probability) $row.Probability 'JSON probability'
    Check-Equal ([decimal]$decoded[$i].fair_value) $row.Value 'JSON fair value'
}
$payload
