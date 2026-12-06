param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-path-inputs.ps1')

# Primary filings supply the opening data. USD millions, share count in millions.
$openingData = @{
    Unrestricted = 156.098d+318.012d+140.697d
    CashFloor = 75d; Restricted = 15.404d; Investments = 7.982d+3.515d
    Debtors = 7.499d; Prepaid = 24.741d; Creditors = 12.553d+46.774d
    Fixed = 13.919d; OperatingLongTerm = 2.204d; LeaseAsset = 212.489d
    LeaseLiability = 20.979d+135.434d; Debt = 75d
    Shares = 140.358512d+6.298156d
    QuarterOps = 285.889d-200.459d; QuarterCapex = 2.776d-1.888d
}
$nominalYield = 0.0508d
$riskPremium = 0.0462d
$rate = $nominalYield + $riskPremium
$g = 0.02d
$now = [datetime]'2026-12-04'
$lastBalance = [datetime]'2026-09-30'
$yearEnd = [datetime]'2026-12-31'
$lastP1 = $now.AddYears(1)
$quarterDays = ($yearEnd-$lastBalance).Days
$stubShare = [decimal]($yearEnd-$now).Days/$quarterDays
$newYearShare = [decimal]($lastP1-$yearEnd).Days/365d
$mark = $openingData.Unrestricted - ($openingData.QuarterOps+$openingData.QuarterCapex)*($now-$lastBalance).Days/$quarterDays
$excess = $mark - $openingData.CashFloor + $openingData.Investments
$cashOperating = $openingData.CashFloor+$openingData.Restricted
$openingWC = $openingData.Debtors+$openingData.Prepaid-$openingData.Creditors
$openingOther = $openingData.OperatingLongTerm+$openingData.LeaseAsset-$openingData.LeaseLiability
$capital0 = $cashOperating+$openingWC+$openingData.Fixed+$openingOther
$debtToCapital = $openingData.Debt/$capital0
$borrowCost = 0.111d
$leases = @(139d,125d,110d,94d,81d,70d,60d,53d,48d,46d)
$netLeases = @(50d,44d,38d,32d,27d,22d,17d,13d,10d,8d)
$standardCost = @(0.19d,0.18d,0.165d,0.15d,0.14d,0.137d,0.135d,0.135d,0.14d,0.14d)
$ids = @('A','B','C','D','E','F','G','H','I')
$names = @{'A'='Dual Franchise';'B'='HAE and Neuropathy';'C'='HAE Franchise';'D'='Cardiac Rescue';'E'='Neuropathy Rescue';'F'='Restricted HAE';'G'='Partner Pivot';'H'='Capital Failure';'I'='Patent Interruption'}
$size5 = @{A=1942.5d;B=1142.5d;C=950d;D=742.5d;E=143d;F=117d;G=35d;I=225d}
$size10 = @{A=2724.8d;B=684.8d;C=510d;D=1959.8d;E=151.8d;F=96d;G=60d;I=1400d}

function Get-TaxBill([hashtable]$pools, [decimal]$taxable, [int]$period) {
    if ($period -ge 3) { $pools.StateCredit=0d }
    if ($period -ge 8) { $pools.OldNol=0d; $pools.FedCredit=0d }
    if ($taxable -le 0) {
        $pools.StateNol -= $taxable
        $pools.FedNol -= $taxable
        return 0d
    }
    $stateUsed = [math]::Min($pools.StateNol, $taxable/2d)
    $pools.StateNol -= $stateUsed
    $stateBeforeCredit = ($taxable-$stateUsed)*.05d
    $stateCreditUsed = [math]::Min($pools.StateCredit, $stateBeforeCredit/2d)
    $pools.StateCredit -= $stateCreditUsed
    $state = $stateBeforeCredit-$stateCreditUsed
    $fedBase = $taxable-$state
    $oldUsed = [math]::Min($pools.OldNol, $fedBase)
    $pools.OldNol -= $oldUsed
    $fedBase -= $oldUsed
    $recentUsed = [math]::Min($pools.FedNol,$fedBase*.80d)
    $pools.FedNol -= $recentUsed
    $fedBeforeCredit = ($fedBase-$recentUsed)*.21d
    $federalCreditUsed = [math]::Min($pools.FedCredit, $fedBeforeCredit-.25d*[math]::Max(0d,$fedBeforeCredit-.025d))
    $pools.FedCredit -= $federalCreditUsed
    $fedBeforeCredit-$federalCreditUsed+$state
}
function Get-Discount([decimal]$r, [int]$period) {
    $factor = 1d
    for ($j=1;$j -le $period;$j++) { $factor *= 1d+$r }
    $factor
}
if ((121d/(Get-Discount .1d 2)) -ne 100d -or (60d+40d-100d) -ne 0d) { throw 'Known PV and balance checks failed.' }

function Rebuild-Path([string]$id,[decimal]$r,[bool]$fixProfit,[switch]$ShareLoss,[switch]$Freeze,[switch]$NoBorrow) {
    if ($id -eq 'H') {
        $claims = 79d+48d+60d+27d
        $estate = 115d+$openingData.Restricted+14d-$claims
        $raw = $estate/(Get-Discount $r 3)/$openingData.Shares
        return [pscustomobject]@{ID=$id; Probability=.05d; Raw=$raw; Value=[math]::Max(0d,$raw); Years=@()}
    }
    $forecast = $pathInputs[$id]
    $pricesH = $productPrices.H
    $pricesC = $productPrices.C
    if ($id -eq 'F') { $pricesH = $productPrices.FH }
    if ($id -eq 'I') { $pricesH = $productPrices.IH; $pricesC=$productPrices.IC }
    $taxPools = @{OldNol=36.9d; FedNol=1634.4d; StateNol=1678d; StateCredit=86.4d; FedCredit=175.5d}
    $fixed = $openingData.Fixed
    $priorWC = $openingWC
    $priorOther = $openingOther
    $netDebt = $openingData.Debt
    $equity = $capital0-$netDebt
    $pdv = 0d
    $sumOwner = 0d
    $minOwner = 0d
    $sumSbc = 0d
    $sbcAtMin = 0d
    $years = @()
    foreach ($i in 0..9) {
        $period = $i+1
        $volumeH = if ($forecast.H) { [decimal]$forecast.H[$i] } else { 0d }
        $volumeC = if ($forecast.C) { [decimal]$forecast.C[$i] } else { 0d }
        $volumeP = if ($forecast.P) { [decimal]$forecast.P[$i] } else { 0d }
        if ($id -in @('A','B','C')) {
            if ($period -eq 1) { $volumeH=125d }
            if ($period -eq 2) { $volumeH=430d }
        }
        $salesH = $volumeH*$pricesH[$i]
        $salesC = $volumeC*$pricesC[$i]
        $salesP = $volumeP*$productPrices.P[$i]
        $drugSales = $salesH+$salesC+$salesP
        $foreignClaim = if ($id -eq 'I') { 0.06d } else { 0d }
        $costH = $salesH*($standardCost[$i]+$foreignClaim)
        $costATTR = ($salesC+$salesP)*($standardCost[$i]+.02d+$foreignClaim)
        $cost = $costH+$costATTR
        $trials = [decimal]$forecast.K[$i]
        $research = [decimal]$forecast.RD[$i]
        $fieldFixed = [decimal]$forecast.field[$i]
        $admin = [decimal]$forecast.admin[$i]
        $sbc = [decimal]$forecast.sbc[$i]
        $deal = [decimal]$forecast.other[$i] + .25d*$trials
        $capex = [decimal]$forecast.facility[$i]
        $da = .18d*$fixed+.09d*$capex
        if ($period -eq 1) {
            $trials = $trials*$newYearShare+25d*$stubShare
            $research = $research*$newYearShare+47d*$stubShare
            $fieldFixed = $fieldFixed*$newYearShare+17d*$stubShare
            $admin = $admin*$newYearShare+25d*$stubShare
            $sbc = $sbc*$newYearShare+13.588d*$stubShare
            $deal = $deal*$newYearShare+7.163d*$stubShare
            $capex = $capex*$newYearShare+$openingData.QuarterCapex*$stubShare
            $da = 7.6d*$newYearShare+1.9d*$stubShare
        }
        $sales = $drugSales+$deal
        $attrField = if ($drugSales -gt 0) { ($salesC+$salesP)/$drugSales*$fieldFixed } else { 0d }
        $commercialContribution = .955d*($salesC+$salesP)-$costATTR-$attrField
        $oldCommonCost = if ($fixProfit) { 0d } else { $trials }
        # The form agreement's profit schedule permits a negative true-up, including
        # a no-sales example. Preserve earlier allocation of costs qualified as shared.
        $settlement = $commercialContribution-$oldCommonCost
        if (!$ShareLoss) { $settlement = [math]::Max(0d,$settlement) }
        $profitShare = .25d*$settlement
        $field = $fieldFixed+.045d*$drugSales
        $ebit = $sales-($cost+$trials+$research+$field+$admin+$sbc+$da+$profitShare)
        $ar = .125d*$drugSales+.22d*$deal
        $inv = .35d*$cost
        $prepaid = 12d+.015d*($research+$trials+$field)
        $creditors = .125d*($research+$trials+$field+$admin)+.135d*$cost
        $lease = $leases[$i]
        if ($id -in @('E','F','G') -and $period -ge 4) { $lease*=.60d }
        $leaseAsset = $lease+$netLeases[$i]
        $operatingLongTerm = 2.204d
        if ($period -ge 5) { $operatingLongTerm += .002d*$drugSales }
        $other = $operatingLongTerm+$leaseAsset-$lease
        if ($Freeze -and ($period -gt $forecast.fade)) {
            $atFade = $years[$forecast.fade-1]
            $newScale = $sales/$atFade.Revenue
            $da = $atFade.DA*$newScale
            $capex = $atFade.Capex*$newScale
            $ebit = $atFade.Ebit*$newScale
            $ar = $atFade.AR*$newScale
            $inv = $atFade.Inventory*$newScale
            $prepaid = $atFade.Prepaid*$newScale
            $creditors = $atFade.Creditors*$newScale
        }
        $wc = $ar+$inv+$prepaid-$creditors
        $fixedClosing = $fixed+$capex-$da
        $investment = $fixedClosing-$fixed+$wc-$priorWC+$other-$priorOther
        $changeDebt = 0d
        if (!$NoBorrow) {
            if ($forecast.pa) { $changeDebt=[decimal]$forecast.pa[$i] }
            if ($period -ge 6 -and $id -notin @('E','F','G')) { $changeDebt=[math]::Max(-$netDebt,$investment*$debtToCapital) }
        }
        $fee = if ($period -le 3) { 1.05d } else { 0d }
        $interest = $netDebt*$borrowCost+$fee
        $tax = Get-TaxBill $taxPools ($ebit-$interest) $period
        $income = $ebit-$interest-$tax
        $ocf = $income-$investment+$changeDebt
        $netDebt += $changeDebt
        $assets = $cashOperating+$ar+$inv+$prepaid+$fixedClosing+$operatingLongTerm+$leaseAsset
        $nondebtLiabilities = $creditors+$lease
        $equity = $equity+$income-$ocf
        $residual = $assets-$nondebtLiabilities-$netDebt-$equity
        if ([math]::Abs($residual)-gt .000000001d) { throw "Balance residual $residual for $id/$period" }
        $pv = $ocf/(Get-Discount $r $period)
        $pdv += $pv
        $sumOwner += $ocf
        $sumSbc += $sbc
        if ($sumOwner -lt $minOwner) { $minOwner=$sumOwner; $sbcAtMin=$sumSbc }
        $years += [pscustomobject][ordered]@{
            ID=$id; P=$period; HAE=$salesH; CM=$salesC; PN=$salesP; ReimbursementsAndLicenses=$deal; Revenue=$sales
            COGS=$cost; RD=($trials+$research); QualifiedATTR=$trials; Field=$field; Admin=$admin; SBC=$sbc; CoCo=$profitShare
            DA=$da; Ebit=$ebit; Interest=$interest; Tax=$tax; NetIncome=$income
            Capex=$capex; dWC=($wc-$priorWC); dOther=($other-$priorOther); CapitalSpend=$investment; Borrowing=$changeDebt
            FCFE=$ocf; PV=$pv; AR=$ar; Inventory=$inv; Prepaid=$prepaid; Creditors=$creditors
            PPE=$fixedClosing; LeaseAsset=$leaseAsset; Lease=$lease; Assets=$assets; OpLiab=$nondebtLiabilities; Debt=$netDebt; Equity=$equity; BalanceResidual=$residual
        }
        $fixed=$fixedClosing
        $priorWC=$wc
        $priorOther=$other
    }
    $end = $years[-1]
    $profitBeforeInterest = $end.Ebit*(1d+$g)
    $afterTaxOp = $profitBeforeInterest*.7505d
    $afterTaxIncome = ($profitBeforeInterest-$netDebt*$borrowCost)*.7505d
    $terminalInvestment = $afterTaxOp*$g/$r
    $debtFunds = if ($NoBorrow) { 0d } else { $terminalInvestment*$debtToCapital }
    $terminalFlow = $afterTaxIncome-$terminalInvestment+$debtFunds
    $terminalPv = $terminalFlow/($r-$g)/(Get-Discount $r 10)
    $unfloored = ($pdv+$terminalPv+$excess)/$openingData.Shares
    [pscustomobject][ordered]@{
        ID=$id; Probability=[decimal]$forecast.prob; Raw=$unfloored; Value=[math]::Max(0d,$unfloored); Years=$years
        PVPeriods=$pdv; PVTerminal=$terminalPv; TerminalNI=$afterTaxIncome; TerminalNOPAT=$afterTaxOp; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$debtFunds; TerminalFCFE=$terminalFlow; R=$r; PeakOwnerFunding=-$minOwner; SbcAtFundingPeak=$sbcAtMin
    }
}

function Get-FairValue($rows,[switch]$FromPrinted) {
    $sum = 0d
    foreach ($item in $rows) {
        $value = if ($FromPrinted) { [math]::Round([decimal]$item.Value,2,[System.MidpointRounding]::AwayFromZero) } else { $item.Value }
        $sum += $item.Probability*$value
    }
    $sum
}

$before = @(foreach ($id in $ids) { Rebuild-Path $id $rate $false })
$afterF1 = @(foreach ($id in $ids) { Rebuild-Path $id $rate $true })
$after = @(foreach ($id in $ids) { Rebuild-Path $id $rate $true -ShareLoss })
$previous = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$prob = 0d
$compare = foreach ($ending in $after) {
    $id = $ending.ID
    $initial = $before | Where-Object ID -eq $id
    $first = $afterF1 | Where-Object ID -eq $id
    $old = $previous | Where-Object ID -eq $id
    $reported = [decimal]$old.Value
    if ([math]::Abs($reported-$initial.Value) -gt .000000001d -or [math]::Abs([decimal]$old.Raw-$initial.Raw) -gt .000000001d) {
        throw "Independent reproduction differs for $id, original $reported, rebuilt $($initial.Value), raw $($initial.Raw)."
    }
    $minus = Rebuild-Path $id ($rate-.01d) $true -ShareLoss
    $plus = Rebuild-Path $id ($rate+.01d) $true -ShareLoss
    $unfinanced = Rebuild-Path $id $rate $true -ShareLoss -NoBorrow
    $frozen = Rebuild-Path $id $rate $true -ShareLoss -Freeze
    $oldFreeze = Rebuild-Path $id $rate $false -Freeze
    if ([math]::Abs([decimal]$old.Frozen-$oldFreeze.Value) -gt .000000001d) { throw "Original freeze differs for $id." }
    $prob += $ending.Probability
    if ($ending.Years.Count) {
        foreach ($year in @(5,10)) {
            $baseSize = if($year -eq 5){$size5[$id]}else{$size10[$id]}
            if ([math]::Abs($ending.Years[$year-1].Revenue/$baseSize-1d) -gt .25d) { throw "Size check failed for $id/$year." }
        }
    }
    [pscustomobject][ordered]@{
        ID=$id; Name=$names[$id]; Probability=$ending.Probability; Reported=$reported; OriginalRebuilt=$initial.Value; OriginalUnfloored=$initial.Raw
        AfterF1=$first.Value; AfterF1Unfloored=$first.Raw; Corrected=$ending.Value; CorrectedUnfloored=$ending.Raw; RawEffect=($ending.Value-$reported)
        Minus100=$minus.Value; Plus100=$plus.Value; NoBorrow=$unfinanced.Value; Freeze=$frozen.Value
        PV=$ending.PVPeriods; TVPV=$ending.PVTerminal; TerminalNI=$ending.TerminalNI; TerminalNOPAT=$ending.TerminalNOPAT
        TerminalInvestment=$ending.TerminalInvestment; TerminalBorrow=$ending.TerminalBorrow; TerminalFCFE=$ending.TerminalFCFE
        PeakOwnerFunding=$ending.PeakOwnerFunding; SBCAtFundingPeak=$ending.SbcAtFundingPeak
    }
}
if ([math]::Abs($prob-1d) -gt .000000001d) { throw "Probability total $prob" }
foreach($p in $after.Probability) {
    if ((100d*$p)%1d -ne 0d -or ($p -ge .10d -and (20d*$p)%1d -ne 0d)) { throw "Probability step invalid: $p." }
}
$beforeWeighted = Get-FairValue $before
$midWeighted = Get-FairValue $afterF1
$afterWeighted = Get-FairValue $after
$printedWeighted = Get-FairValue $after -FromPrinted
'Opening cash {0:F6}; excess {1:F6}; shares {2:F6}; capital {3:F6}; L {4:F8}; r {5:F4}' -f $mark,$excess,$openingData.Shares,$capital0,$debtToCapital,$rate
'Original weighted {0:F8}; F1 {1:F8}; F2 {2:F8}; corrected {3:F8}; from printed {4:F8}; probabilities {5:F9}' -f $beforeWeighted,($midWeighted-$beforeWeighted),($afterWeighted-$midWeighted),$afterWeighted,$printedWeighted,$prob
foreach ($v in $compare) {
    '{0} original {1:F4} corrected {2:F4} raw {3:F4}; sensitivities {4:F2}/{5:F2}/{6:F2}/{7:F2}; PV {8:F2}, terminal PV {9:F2}' -f $v.ID,$v.Reported,$v.Corrected,$v.CorrectedUnfloored,$v.Minus100,$v.Plus100,$v.NoBorrow,$v.Freeze,$v.PV,$v.TVPV
}
if ($WriteFiles) {
    $after | ForEach-Object {$_.Years} | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-schedules.csv')
    $compare | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
    $jsonRows = @(foreach($row in $compare) {
        $name = ConvertTo-Json $row.Name -Compress
        $culture = [Globalization.CultureInfo]::InvariantCulture
        $probabilityText = ([decimal]$row.Probability).ToString('F2',$culture)
        $valueText = [math]::Round([decimal]$row.Corrected,2,[System.MidpointRounding]::AwayFromZero).ToString('F2',$culture)
        '  {"name": '+$name+', "probability": '+$probabilityText+', "fair_value": '+$valueText+'}'
    })
    $json = '['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
    $parsed = ConvertFrom-Json -InputObject $json
    if ($parsed.Count -ne $compare.Count) { throw 'JSON count mismatch.' }
    $jSum=0d
    foreach($i in 0..($parsed.Count-1)) {
        if ($parsed[$i].psobject.Properties.Name.Count -ne 3 -or $parsed[$i].name -cne $compare[$i].Name -or [decimal]$parsed[$i].probability -ne $compare[$i].Probability -or [decimal]$parsed[$i].fair_value -ne [math]::Round([decimal]$compare[$i].Corrected,2,[System.MidpointRounding]::AwayFromZero)) { throw "JSON row $i mismatch." }
        $jSum += [decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
    }
    if ([math]::Abs($jSum-$printedWeighted) -gt .000000001d) { throw 'JSON total mismatch.' }
    $json | Set-Content -Encoding ASCII (Join-Path $PSScriptRoot '03-refute-outcomes.json')
}

