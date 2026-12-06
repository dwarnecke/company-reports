$ErrorActionPreference = 'Stop'

# Filed amounts in USD millions, except rates and per-share values.
$sourceRate = [decimal]0.0493 + [decimal]0.0441
$asOf = [datetime]'2026-11-30'
$amounts = @{
    Revenue=@(67589,48456,58640); OperatingProfit=@(11151,8491,11594)
    NetIncome=@(8884,6482,9429); DA=@(2262,1664,1826)
    CapexExLeases=@(2821,1923,2012); LeaseCapex=@(1465,1021,1214)
    SBC=@(242,202,227); Acquisitions=@(47,26,893); RAndD=@(2148,1586,1749)
    FinanceAdditions=@(15329,10964,13123); FinanceCollections=@(13515,9890,12149)
    FinanceSales=@(71,26,56)
}
$ordinary = [decimal](36+10614+4855+8144+21552-1260)
$securities = [decimal]1572
$lenderShare = $ordinary/($ordinary+[decimal]21482-([decimal]7929+$securities-3827))
$wholesaleTransfer = [decimal](6816-(11051+14402-18800))
$expectedEffects = @{R1=[decimal]0.10; R2=[decimal]0.01; R3=[decimal]-2.27; C1=[decimal]-4.37; C2=[decimal]0}
$culture = [cultureinfo]::InvariantCulture

function Verify {
    param([decimal]$Actual,[decimal]$Expected,[string]$Label,[decimal]$Tolerance=0.00000001)
    if ([math]::Abs([decimal]($Actual-$Expected)) -gt $Tolerance) {
        throw "$Label differs ($Actual versus $Expected)."
    }
}
function Discount-AtEnd {
    param([decimal]$Rate,[int]$Periods)
    $factor = [decimal]1
    $annual = [decimal]1/(1+$Rate)
    for ($i=0; $i -lt $Periods; $i++) { $factor *= $annual }
    $factor
}
function Cents {
    param([decimal]$Value)
    [math]::Round($Value,2,[MidpointRounding]::AwayFromZero)
}
Verify (Discount-AtEnd 0.25 2) 0.64 'Known discount' 0
Verify ([decimal]0.60*80+[decimal]0.40*[decimal]12.50) 53 'Known weighted value' 0

. (Join-Path $PSScriptRoot '04-refute-independent.ps1') | Out-Null
Verify $sourceRate $r 'Discount rate' 0
Verify 459 $common 'Diluted shares' 0
Verify $lenderShare $L 'Debt share'
Verify $wholesaleTransfer $missingWholesaleLease 'R2 carrying amounts' 0
foreach ($item in $amounts.Keys) {
    $a = $amounts[$item]
    Verify ([decimal]$a[0]-$a[1]+$a[2]) $trailing[$item] "Filed TTM $item" 0
}
if ($asOf.AddYears(1) -ne [datetime]'2027-11-30' -or $asOf.AddYears(10) -ne [datetime]'2036-11-30') {
    throw 'Forecast dates shifted.'
}

# Recompute net income, investment, debt, equity, owner cash, discounting and
# terminal value from the fresh operating-driver run and its opening balances.
function Check-Run {
    param($Run,[string]$Id,[int]$Revision,[decimal]$Rate,[decimal]$BorrowFraction,[switch]$Held)
    $op = Opening-Position $Revision
    $case = $scenarios[$Id]
    $debtM = [decimal]$op.DebtM
    $debtF = [decimal]$op.DebtF
    $equity = [decimal]$op.Eq
    $credit = [decimal]$op.Credit*(1-$op.ProgramRatio)
    $ppe = [decimal]$op.PPEM+$op.PPEF
    $wc = [decimal]$op.Cash+$op.WC
    $other = [decimal]$op.Other
    $pv = [decimal]0
    if ($Run.Rows.Count -ne 10) { throw "$Id expected ten forecast periods." }

    $oneMonth = [decimal]1/[decimal]3
    $elevenMonths = [decimal]11/[decimal]12
    $industrialRevenue = $q4Industrial*$oneMonth
    foreach ($i in 0..4) {
        $volume = [decimal]$case.VolumeMix[$i][0]
        if ($Revision -ge 3 -and $Id -eq 'W2' -and $i -lt 2) {
            $volume = [decimal]$scenarios.W1.VolumeMix[$i][0]
        }
        $fiscalRevenue = [decimal]$fy26IndustrialByLine[$i]*(1+($volume+$case.Price[$i])/[decimal]100)
        $industrialRevenue += $fiscalRevenue*(1-$decWeights[$i])
    }
    $industrialRevenue += $fabickLatestSales*(1-$decWeights[5])
    $janCredit = $op.Credit+$oneMonth*$q4Credit
    $averageCredit = $janCredit*(1+[decimal]$case.Credit[0]*$elevenMonths/[decimal]200)
    $janLeasePPE = $op.PPEF+$q4FAssetChange*$oneMonth
    $financeRevenue = $q4FinanceSales*$oneMonth+($averageCredit+$janLeasePPE)*$elevenMonths*[decimal]$case.Finance[0][0]/[decimal]100
    Verify $industrialRevenue $Run.Rows[0].MP "$Id first-period industrial timing"
    Verify ($industrialRevenue+$financeRevenue) $Run.Rows[0].Revenue "$Id first-period revenue timing"

    foreach ($line in $Run.Rows) {
        $p = $line.Year
        $interest = $debtM*$line.DebtRateM+$debtF*$line.DebtRateF
        $pretax = $line.EBIT+$line.MP*$licenseRate-$interest
        $net = $pretax*(1-$tax)+$line.MP*$affiliateRate
        if ($p -le 3) { $net += $annualEarlyTaxCredit }
        $investment = $line.Capex-$line.DA-$line.Disposals+($line.WCN-$wc)+($line.Credit-$credit)+($line.Other-$other)
        $funding = $BorrowFraction*$investment
        $owner = $net-$investment+$funding
        Verify $net $line.NI "$Id P$p net income"
        Verify $investment $line.Investment "$Id P$p investment"
        Verify $funding ($line.DebtM+$line.DebtF-$debtM-$debtF) "$Id P$p net debt"
        Verify $owner $line.CF "$Id P$p owner cash"
        Verify ($ppe+$line.Capex-$line.DA-$line.Disposals) $line.PPE "$Id P$p PPE"
        Verify ($equity+$net-$owner) $line.Equity "$Id P$p equity"
        Verify ($line.WCN+$line.PPE+$line.Credit+$line.Other) ($line.DebtM+$line.DebtF+$line.Equity) "$Id P$p balance"
        if ($Held -and $p -gt $case.PreFade) {
            $pre = $Run.Rows[$case.PreFade-1]
            foreach ($item in @('EBIT','Capex','DA','WCN')) {
                Verify ($line.$item/$line.Revenue) ($pre.$item/$pre.Revenue) "$Id P$p held $item"
            }
        }
        $pv += $owner*(Discount-AtEnd $Rate $p)
        $debtM=$line.DebtM; $debtF=$line.DebtF; $equity=$line.Equity; $credit=$line.Credit
        $ppe=$line.PPE; $wc=$line.WCN; $other=$line.Other
    }
    $p10 = $Run.Rows[9]
    $g = [decimal]$case.G
    $return = $Rate
    if ($null -ne $case.Return) { $return = [decimal]$case.Return }
    $nopat = $p10.EBIT*(1-$tax)*(1+$g)
    $net11 = (1+$g)*($p10.EBIT*(1-$tax)+$p10.MP*($licenseRate*(1-$tax)+$affiliateRate)) -
        (1-$tax)*($debtM*$p10.DebtRateM+$debtF*$p10.DebtRateF)
    $investment11 = $nopat*$g/$return
    $tv = ($net11-$investment11*(1-$BorrowFraction))/($Rate-$g)
    $pvTerminal = $tv*(Discount-AtEnd $Rate 10)
    $value = [math]::Max([decimal]0,($pv+$pvTerminal+$op.Excess)/$common)
    Verify $pv $Run.PV "$Id interim PV"
    Verify $net11 $Run.NetNext "$Id terminal income"
    Verify $investment11 $Run.Reinvestment "$Id terminal investment"
    Verify $pvTerminal $Run.PVTV "$Id terminal PV"
    Verify $value $Run.Value "$Id value per share"
    $value
}

function Section {
    param([string]$Doc,[string]$Title)
    $match = [regex]::Match($Doc,('(?ms)^## '+[regex]::Escape($Title)+'\r?$\n(.*?)(?=^## |\z)'))
    if (!$match.Success) { throw "Missing section $Title." }
    $match.Groups[1].Value
}
function Number {
    param([string]$Text)
    [decimal]::Parse($Text,$culture)
}
function Outcomes {
    param([string]$Doc)
    $results = [ordered]@{}
    foreach ($line in (Section $Doc 'Outcome table') -split '\r?\n') {
        if ($line -match '^\|\s*(W[0-9]+)\s*\|\s*([^|]+?)\s*\|\s*([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|$') {
            if ($results.Contains($Matches[1])) { throw 'Duplicated outcome.' }
            $results[$Matches[1]] = @{Name=$Matches[2].Trim(); P=(Number $Matches[3]); V=(Number $Matches[4])}
        }
    }
    if ($results.Count -ne 4) { throw 'Four complete outcomes required.' }
    $results
}
function Changes {
    param([string]$Doc)
    foreach ($line in (Section $Doc 'Change log') -split '\r?\n') {
        if ($line -match '^\|\s*([RC][0-9]+)\s*\|\s*(W[0-9]+)\s*\|\s*([0-9.]+)\s*\u2192\s*([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\u2192\s*\$([0-9.]+)\s*\|$') {
            [pscustomobject]@{
                Stage=$Matches[1]; Id=$Matches[2]; BeforeP=(Number $Matches[3]); AfterP=(Number $Matches[4])
                BeforeV=(Number $Matches[5]); AfterV=(Number $Matches[6])
            }
        }
    }
}
function Roll-Log {
    param($Rows,$Changes)
    foreach ($change in $Changes) {
        $row=$Rows[$change.Id]
        Verify $row.P $change.BeforeP "$($change.Stage) $($change.Id) before probability" 0
        Verify $row.V $change.BeforeV "$($change.Stage) $($change.Id) before value" 0
        $row.P=$change.AfterP; $row.V=$change.AfterV
    }
}

$docModel = Get-Content (Join-Path $PSScriptRoot '..\03-model.md') -Raw -Encoding UTF8
$docRefute = Get-Content (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$docCompare = Get-Content (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
$baseRows = Outcomes $docModel
$refuteRows = Outcomes $docRefute
$finalRows = Outcomes $docCompare
$rollingRows = Outcomes $docModel
$logR = @(Changes $docRefute)
$logC = @(Changes $docCompare)
if ($logR.Count -ne 7 -or $logC.Count -ne 5) { throw 'Missing change log rows.' }
Roll-Log $rollingRows $logR
foreach ($id in $refuteRows.Keys) {
    Verify $rollingRows[$id].P $refuteRows[$id].P "Refute log probability $id" 0
    Verify $rollingRows[$id].V $refuteRows[$id].V "Refute log value $id" 0
}
Roll-Log $rollingRows $logC

$values = @{}
$recovery = @{}
$sens = @{}
$weightedAtRevision = [decimal[]]::new(4)
$openingOriginal = Opening-Position 0
foreach ($rev in 0..3) {
    $openingReview = Opening-Position $rev
    if ($rev -eq 1) {
        $cashAdjustment = (Sum-Decimal $q4Volume)*$nineMonthMixScale*$q4Expenses[2]*[decimal]2/[decimal]3
        Verify ($openingReview.Excess-$openingOriginal.Excess) $cashAdjustment 'R1 cash adjustment'
    }
    if ($rev -ge 2) { Verify ($openingOriginal.WC-$openingReview.WC) $wholesaleTransfer 'R2 working capital' }
    foreach ($id in $scenarios.Keys) {
        $initial = Rebuild-Outcome $id $rev $sourceRate 0
        $ramp = ($initial.Reinvestment-$initial.RatioCapital)/($initial.Rows[9].MP*(1+$scenarios[$id].G))
        $baseRun = Rebuild-Outcome $id $rev $sourceRate $ramp
        $values["$rev-$id"] = Check-Run $baseRun $id $rev $sourceRate $lenderShare
        Verify $baseRun.Reinvestment $baseRun.RatioCapital "$id stable-ratio investment"
        $weightedAtRevision[$rev] += $values["$rev-$id"]*$baseRows[$id].P
        if ($rev -eq 3) {
            $minus = $sourceRate-[decimal]0.01
            $plus = $sourceRate+[decimal]0.01
            $sens[$id] = @(
                (Check-Run (Rebuild-Outcome $id $rev $minus $ramp) $id $rev $minus $lenderShare)
                (Check-Run (Rebuild-Outcome $id $rev $plus $ramp) $id $rev $plus $lenderShare)
                (Check-Run (Rebuild-Outcome $id $rev $sourceRate $ramp 'unlevered investment') $id $rev $sourceRate 0)
                (Check-Run (Rebuild-Outcome $id $rev $sourceRate $ramp 'held ratios') $id $rev $sourceRate $lenderShare -Held)
            )
        }
    }
    $w4 = Rebuild-Recovery $rev
    $assets = @{
        Cash=$openingReview.CashAtValuation; Trade=($grossTrade+$twoThirds*$q4Wc-$openingReview.LeaseTransfer)
        Finance=($financialReceivables+$twoThirds*$q4Credit+$openingReview.LeaseTransfer)
        Inventory=$baseInventory; Prepaids=($prepaids-$prepaidSecurities)
        PPE=($openingReview.PPEM+$openingReview.PPEF); Intangible=409
        Other=(6699-$securities+$prepaidSecurities); Fabick=($fabickCash+$fabickHoldback); Securities=$securities
    }
    $proceeds = [decimal]0
    foreach ($asset in $assets.Keys) { $proceeds += [decimal]$assets[$asset]*[decimal]$w4AssetRecovery[$asset] }
    $allDebt = $ordinary+$dedicatedDebt
    $otherClaims = ($baseLiabilities-$allDebt)*$w4OtherClaimsRecovery+$fabickHoldback
    $remaining = $proceeds*(1-$w4EstateCost)-$allDebt-$otherClaims
    Verify $proceeds $w4.Gross 'W4 gross proceeds'
    $recovery[$rev] = $remaining*(Discount-AtEnd $sourceRate $w4Year)/$common
    Verify $recovery[$rev] $w4.Unfloored 'W4 independent discount and waterfall'
    $values["$rev-W4"] = [math]::Max([decimal]0,$recovery[$rev])
    $weightedAtRevision[$rev] += $values["$rev-W4"]*$baseRows.W4.P
}
$sens.W4 = @(
    [math]::Max([decimal]0,($remaining*(Discount-AtEnd ($sourceRate-[decimal]0.01) $w4Year)/$common))
    [math]::Max([decimal]0,($remaining*(Discount-AtEnd ($sourceRate+[decimal]0.01) $w4Year)/$common))
    $values['3-W4']
    $values['3-W4']
)
foreach ($line in (Section $docCompare 'Sensitivities') -split '\r?\n') {
    if ($line -match '^\|\s*(W[0-9]+)\s*\|\s*\$([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|$') {
        $id=$Matches[1]
        foreach ($i in 0..3) { Verify (Cents $sens[$id][$i]) (Number $Matches[($i+2)]) "$id sensitivity $i" 0 }
    }
}
foreach ($change in $logR) {
    $rev = [int]$change.Stage.Substring(1)
    $id = $change.Id
    Verify (Cents $values["$($rev-1)-$id"]) $change.BeforeV "$($change.Stage) $id before" 0
    Verify (Cents $values["$rev-$id"]) $change.AfterV "$($change.Stage) $id after" 0
}
foreach ($i in 1..3) {
    $effect = $weightedAtRevision[$i]-$weightedAtRevision[$i-1]
    Verify (Cents $effect) $expectedEffects["R$i"] "R$i effect" 0
    Print-Line @("R$i", $effect)
}
$c1Effect = ($values['3-W1']-$values['3-W2'])*[decimal]0.05
Verify (Cents $c1Effect) $expectedEffects.C1 'C1 effect' 0
Print-Line @('C1',$c1Effect)
foreach ($change in ($logC | Where-Object Stage -eq 'C2')) {
    Verify ($change.AfterP*$change.AfterV-$change.BeforeP*$change.BeforeV) $expectedEffects.C2 "C2 $($change.Id) effect" 0
}

$sum = [decimal]0
$printed = [decimal]0
$exact = [decimal]0
$jsonRows = foreach ($id in $finalRows.Keys) {
    $row = $finalRows[$id]
    $value = $values["3-$id"]
    Verify (Cents $values["0-$id"]) $baseRows[$id].V "$id Model-stage value" 0
    Verify (Cents $value) $row.V "$id Compare-stage value" 0
    Verify (Cents $value) $refuteRows[$id].V "$id Refute-stage value" 0
    Verify $rollingRows[$id].P $row.P "$id final log probability" 0
    Verify $rollingRows[$id].V $row.V "$id final log value" 0
    if ($row.Name -cne $baseRows[$id].Name) { throw "Outcome name mismatch for $id." }
    $probStep = [decimal]0.05
    if ($row.P -lt [decimal]0.10) { $probStep = [decimal]0.01 }
    if ($row.P -lt 0 -or $row.P -gt 1 -or $row.P % $probStep -ne 0) { throw "Invalid probability for $id." }
    $sum += $row.P
    $printed += $row.P*$row.V
    $exact += $row.P*$value
    '  {"name": ' + (ConvertTo-Json -InputObject $row.Name -Compress) + ', "probability": ' +
        $row.P.ToString('F2',$culture) + ', "fair_value": ' + $row.V.ToString('F2',$culture) + '}'
}
Verify $sum 1 'Total probability' 0.000000001
Verify (Cents $printed) (Cents $exact) 'Printed and unrounded totals' 0
$published = [regex]::Match((Section $docCompare 'Outcome table'),'\*\*\$([0-9.]+)\*\*')
Verify (Cents $printed) (Number $published.Groups[1].Value) 'Published weighted value' 0

$newline = [environment]::NewLine
$json = '[' + $newline + ($jsonRows -join (','+$newline)) + $newline + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed -isnot [array] -or $parsed.Length -ne 4) { throw 'JSON must be a bare four-element array.' }
$idx = 0
foreach ($id in $finalRows.Keys) {
    $item = $parsed[$idx]
    $row = $finalRows[$id]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $item.name -cne $row.Name) {
        throw "JSON record $id does not match."
    }
    Verify ([decimal]$item.probability) $row.P "$id JSON probability" 0
    Verify ([decimal]$item.fair_value) $row.V "$id JSON fair value" 0
    Print-Line @($id,$values["0-$id"],$values["3-$id"],$row.P,$row.V)
    $idx++
}
Print-Line @('W4 unfloored',$recovery[0],$recovery[3])
Print-Line @('Weighted from printed rows', $printed, 'Unrounded', $exact, 'Cents', (Cents $printed),'Probability',$sum)
Write-Output $json

