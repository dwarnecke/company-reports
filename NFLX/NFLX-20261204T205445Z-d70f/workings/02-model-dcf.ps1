[CmdletBinding()]
param(
    [ValidateSet('None','G','MoatReturn','Price','Accounts','Content','Overheads','Direct','AdYield','Capex','DA','WC','Cash','Other','Tax','Borrow','ERecovery')]
    [string]$Assumption = 'None',
    [decimal]$Change = 0d,
    [switch]$SummaryOnly,
    [switch]$SaveTables
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if ((121d / 1.1d / 1.1d) -ne 100d) { throw 'Known two-period discount check failed' }
if ($Probability.Count -ne 5) { throw 'Missing probability' }
$probCheck = 0d
foreach ($p in $Probability.Values) { $probCheck += $p }
if ($probCheck -ne 1d) { throw 'Probabilities do not sum to 1' }

$Rate = $Treasury + $ERP
$EffectiveG = $TerminalGrowth
$EffectiveR = $MoatReturn
$RequiredCash = $OperatingCash
switch ($Assumption) {
    'G' { $EffectiveG = $Change }
    'MoatReturn' { $EffectiveR = $Change }
    'Cash' { $RequiredCash = $Change }
}

$sepDate = [datetime]'2026-09-30'
$yearEnd = [datetime]'2026-12-31'
$elapsed = [decimal]($ValuationDate - $sepDate).Days / [decimal]($yearEnd - $sepDate).Days
$remaining = 1d - $elapsed
$baseRevenue = $Q4.NineMonthRevenue + $Q4.Revenue
$priorQ4Revenue = $Q4.PriorFiscalRevenue - $Q4.PriorNineMonthRevenue
# Compare period 1 to a trailing year with the same December 4 cutoff.
$priorPeriodRevenue = $baseRevenue + $remaining * ($priorQ4Revenue - $Q4.Revenue)
$q4CashContent = ($Q4.NineMonthAmort + $Q4.ContentAmort) * $Q4.FullYearCashToAmort - $Q4.NineMonthContentCash
$cashVintages = $Built2022To2025.Clone()
$cashVintages[2026] = $Q4.NineMonthContentCash + $q4CashContent
$q4FCF = $Q4.FullYearFCF - $Q4.NineMonthFCF
$q4NonContentWCAndOther = $Q4.NetIncome + $Q4.ContentAmort + $Q4.OtherDA + $Q4.SBC - $q4CashContent - $Q4.OrdinaryCapex - $Q4.RadfordCapex - $q4FCF
$bridgeFCF = ($q4FCF + $Q4.RadfordCapex) * $elapsed - $Q4.RadfordCapex
$dateLiquid = $Sept.Cash + $Sept.Investments + $bridgeFCF - $NovemberDebtRepayment
$excess = $dateLiquid - $RequiredCash - $CashUnavailable
$sepWC = $Sept.OtherCurrent - $Sept.InterestSwapAsset - $Sept.Payables - ($Sept.Accrued - $Sept.LeaseCurrent) - $Sept.DeferredRevenue
$sepOtherNet = $Sept.OtherNoncurrent - ($Sept.OtherLong - $Sept.InterestSwapLiability) - $Sept.LeaseCurrent
$sepNetContent = $Sept.Content - $Sept.ContentCurrent - $Sept.ContentLong
$filedIC = $sepNetContent + $Sept.PPandE + $sepWC + $sepOtherNet + $RequiredCash
$bookIC = $Sept.Equity + $Sept.CarryDebt + $Sept.InterestSwapLiability - $Sept.InterestSwapAsset - ($Sept.Cash + $Sept.Investments - $RequiredCash)
if ([math]::Abs($filedIC - $bookIC) -gt 0.000001d) { throw 'Filed operating balance sheet fails' }
$leverage = $Sept.ParDebt / $filedIC
$initialDebt = $Sept.ParDebt - $NovemberDebtRepayment

$opening = @{
    Cash=$RequiredCash
    ContentNet=$sepNetContent + ($q4CashContent - $Q4.ContentAmort) * $elapsed
    PPandE=$Sept.PPandE + $Q4.RadfordCapex + ($Q4.OrdinaryCapex - $Q4.OtherDA * $OtherDASharePPandE) * $elapsed
    WC=$sepWC + $q4NonContentWCAndOther * $Q4.OtherOperatingWCShare * $elapsed
    Other=$sepOtherNet + ($q4NonContentWCAndOther * (1d - $Q4.OtherOperatingWCShare) - $Q4.OtherDA * (1d - $OtherDASharePPandE)) * $elapsed
    Debt=$initialDebt
}
$opening.IC = $opening.Cash + $opening.ContentNet + $opening.PPandE + $opening.WC + $opening.Other
$opening.Equity = $opening.IC - $opening.Debt

$q4Ad = $Q4.FullYearAds - $Q4.NineMonthAdsEstimate
$q4OneOff = $Q4.Revenue * $Q4.SeveranceMargin
$q4Cost = @{
    Sub=$Q4.Revenue-$q4Ad; Ad=$q4Ad; Partner=0d; Revenue=$Q4.Revenue; Accounts=$InitialAccounts
    ContentAmort=$Q4.ContentAmort; ContentCash=$q4CashContent; Direct=2.00d; Marketing=0.86d; Tech=1.13d
    GA=$Q4.Revenue-$Q4.EBIT-$Q4.ContentAmort-$q4OneOff-2.00d-0.86d-1.13d
    Capex=$Q4.OrdinaryCapex; DA=$Q4.OtherDA; SBC=$Q4.SBC; Tax=$Q4.Tax
}
$q4Cost.AnnualSubYield = ($q4Cost.Sub * 4d) / ($q4Cost.Accounts / 1000d)

function New-FiscalForecast {
    param([hashtable]$Case)
    $vintages = $cashVintages.Clone()
    $previousAccounts = [decimal[]]::new(4)
    for ($j = 0; $j -lt 4; $j++) { $previousAccounts[$j] = $InitialAccounts * $InitialRegionShares[$j] }
    for ($i = 0; $i -lt 10; $i++) {
        $year = 2027 + $i
        $weight = [decimal]($i + 1) / 10d
        $accounts = $Case.Accounts[$i]
        $price = $Case.Price[$i]
        if ($Assumption -eq 'Accounts') { $accounts *= 1d + $Change * $weight }
        if ($Assumption -eq 'Price') { $price *= 1d + $Change * $weight }
        $sub = 0d
        $adMemberCount = 0d
        $grossAdds = 0d
        $geo = [ordered]@{}
        for ($j = 0; $j -lt 4; $j++) {
            $share = $InitialRegionShares[$j] + ($Case.Region[$j] - $InitialRegionShares[$j]) * $weight
            $tier = $InitialAdTier[$j] + ($Case.Tier[$j] - $InitialAdTier[$j]) * $weight
            $regionAccounts = $accounts * $share
            $retained = $previousAccounts[$j] * (1d - $Case.Churn[$i])
            $new = $regionAccounts - $retained
            if ($new -lt 0d) { throw 'Negative implied regional gross additions' }
            $adMembers = $regionAccounts * $tier
            $standard = $price * $RegionPriceRelatives[$j]
            $adPlan = $standard * $AdTierPriceRelatives[$j]
            $regionSub = (($regionAccounts - $adMembers) * $standard + $adMembers * $adPlan) / 1000d
            $sub += $regionSub
            $adMemberCount += $adMembers
            $grossAdds += $new
            $geo[$RegionNames[$j]] = [pscustomobject]@{ Accounts=$regionAccounts; AdAccounts=$adMembers; Retained=$retained; GrossAdds=$new; NonAdYield=$standard; AdPlanYield=$adPlan; Subs=$regionSub }
            $previousAccounts[$j] = $regionAccounts
        }
        $hours = $accounts * $Case.Hours[$i] / 1000d + $Case.PartnerHours[$i]
        $adHours = $adMemberCount * $Case.Hours[$i] / 1000d * $Case.AdEngagement + $Case.PartnerHours[$i]
        $netCPM = $Case.CPM[$i]
        if ($Assumption -eq 'AdYield') { $netCPM *= 1d + $Change * $weight }
        $ad = $adHours * $Case.Load[$i] * $Case.Fill[$i] * $netCPM / 1000d
        $fee = $Case.PartnerFee[$i]
        $revenue = $sub + $ad + $fee
        $cashContentRate = $Case.Content[$i]
        $directRate = $Case.Direct[$i]
        $capexRate = $Case.Capex[$i]
        $daRate = $Case.DA[$i]
        $otherOpex = 0d
        if ($Assumption -eq 'Content') { $cashContentRate += $Change * $weight }
        if ($Assumption -eq 'Direct') { $directRate += $Change * $weight }
        if ($Assumption -eq 'Overheads') { $otherOpex = $Change * $weight * $revenue }
        if ($Assumption -eq 'Capex') { $capexRate += $Change * $weight }
        if ($Assumption -eq 'DA') { $daRate += $Change * $weight }
        $vintages[$year] = $revenue * $cashContentRate
        $amort = 0d
        for ($lag = 0; $lag -lt $LicensedAmort.Count; $lag++) {
            $mixWeight = $LicensedAmort[$lag] * $ContentVintageMix[0] + $ProducedAmort[$lag] * $ContentVintageMix[1]
            $amort += $vintages[$year - $lag] * $mixWeight
        }
        $wcRatio = $Case.WC[$i]
        $cashTax = 0.18d + ($Case.Tax - 0.18d) * [math]::Min(1d, [decimal]$i / 5d)
        $debtRate = 0.056d + ($Case.Borrow - 0.056d) * [math]::Min(1d, [decimal]$i / 4d)
        if ($Assumption -eq 'WC') { $wcRatio += $Change * $weight }
        if ($Assumption -eq 'Tax') { $cashTax += $Change * $weight }
        if ($Assumption -eq 'Borrow') { $debtRate += $Change * $weight }
        [pscustomobject]@{
            Year=$year; Accounts=$accounts; AdAccounts=$adMemberCount; GrossAdds=$grossAdds; Geo=$geo
            Sub=$sub; AnnualSubYield=$sub * 1000d / $accounts; Ad=$ad; Partner=$fee; Revenue=$revenue
            Hours=$hours; AdHours=$adHours; Load=$Case.Load[$i]; Fill=$Case.Fill[$i]; CPM=$netCPM
            ContentCash=$vintages[$year]; ContentAmort=$amort; SBC=$revenue * 0.0109d
            Direct=$sub*$directRate + $hours*$StreamingDeliveryPerHour + ($ad+$fee)*$AdAndPartnerVariableCost
            Marketing=$revenue*$Case.Marketing[$i] + $grossAdds * $MarketingAcquisitionDollars / 1000d
            Tech=$revenue*$Case.Tech[$i]; GA=$revenue*$Case.GA[$i]+$otherOpex
            Capex=$revenue*$capexRate; DA=$revenue*$daRate
            WCRatio=$wcRatio; DebtRate=$debtRate; Tax=$cashTax
        }
    }
}

function Invoke-CaseForecast {
    param([hashtable]$Case,[decimal]$Discount,[bool]$NoNewDebt,[bool]$Freeze)
    $fiscal = @(New-FiscalForecast $Case)
    $balance = $opening.Clone()
    $periods = [System.Collections.Generic.List[object]]::new()
    $discountFactor = 1d
    $pv = 0d
    $lastRevenue = $priorPeriodRevenue
    $debtShare = $leverage
    if ($NoNewDebt) { $debtShare = 0d }

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $year = 2027 + $i
        $current = $fiscal[$i]
        $previous = $q4Cost
        $prevWeight = $remaining
        if ($i -gt 0) {
            $previous = $fiscal[$i-1]
            $previousDays = ([datetime]::new($year-1,12,31) - [datetime]::new($year-2,12,31)).Days
            $prevWeight = [decimal]($yearEnd - $ValuationDate).Days / [decimal]$previousDays
        }
        $currWeight = 1d - [decimal]($yearEnd - $ValuationDate).Days / [decimal]([datetime]::new($year,12,31) - [datetime]::new($year-1,12,31)).Days
        $line = @{}
        foreach ($key in 'Revenue','Sub','Ad','Partner','ContentCash','ContentAmort','Direct','Marketing','Tech','GA','Capex','DA','SBC') {
            $line[$key] = $previous.$key * $prevWeight + $current.$key * $currWeight
        }
        $stubAccountWeight = 1d - $currWeight
        $accounts = $previous.Accounts * $stubAccountWeight + $current.Accounts * $currWeight
        $ordinaryWC = $current.WCRatio * $line.Revenue
        $minimumCash = $line.Revenue * $CashOperatingScale * ($RequiredCash / $OperatingCash)
        $tax = $previous.Tax * $stubAccountWeight + $current.Tax * $currWeight
        if ($Freeze -and $period -gt $PreFadePeriod) {
            $preFade = $periods[$PreFadePeriod-1]
            foreach ($key in 'ContentCash','ContentAmort','Direct','Marketing','Tech','GA','Capex','DA') {
                $line[$key] = $preFade.$key / $preFade.Revenue * $line.Revenue
            }
            $ordinaryWC = $preFade.WC / $preFade.Revenue * $line.Revenue
            $minimumCash = $preFade.Cash / $preFade.Revenue * $line.Revenue
        }
        $ebit = $line.Revenue - $line.ContentAmort - $line.Direct - $line.Marketing - $line.Tech - $line.GA
        $interest = $balance.Debt * $current.DebtRate
        $pretax = $ebit - $interest
        $taxBill = $pretax * $tax
        $income = $pretax - $taxBill
        $severance = 0d
        $q4OtherRemaining = 0d
        if ($i -eq 0) {
            $severance = $q4OneOff * (1d - $Q4.Tax) * $remaining
            $q4OtherRemaining = $q4NonContentWCAndOther * (1d - $Q4.OtherOperatingWCShare) * $remaining
        }
        $wcInvestment = $ordinaryWC + $minimumCash - $balance.WC - $balance.Cash
        $otherRate = $Case.Other
        if ($Assumption -eq 'Other') { $otherRate += $Change }
        $otherNonContent = ($line.Revenue - $lastRevenue) * $otherRate + $q4OtherRemaining
        $otherInvestment = $line.ContentCash + $otherNonContent
        $totalDA = $line.ContentAmort + $line.DA
        $netInvestment = $line.Capex - $totalDA + $wcInvestment + $otherInvestment
        $borrowing = $debtShare * $netInvestment
        $ownerCF = $income + $totalDA - $line.Capex - $wcInvestment - $otherInvestment + $borrowing - $severance

        $nextContent = $balance.ContentNet + $line.ContentCash - $line.ContentAmort
        $grossContent = $nextContent / (1d - $ContentLiabilityShare)
        $contentPayable = $grossContent - $nextContent
        $nextPPandE = $balance.PPandE + $line.Capex - $line.DA * $OtherDASharePPandE
        $nextOther = $balance.Other + $otherNonContent - $line.DA * (1d - $OtherDASharePPandE)
        $ic = $minimumCash + $grossContent + $nextPPandE + $ordinaryWC + $nextOther - $contentPayable
        $debt = $balance.Debt + $borrowing
        $equity = $balance.Equity + $income - $severance - $ownerCF
        if ([math]::Abs($ic - $debt - $equity) -gt 0.0000001d) { throw "Unbalanced operating balance sheet for $($Case.Name) at $period" }
        if ([math]::Abs(($ic - $balance.IC) - $netInvestment) -gt 0.0000001d) { throw 'Capital investment roll-forward does not tie' }
        $beforeDebt = $balance.Debt
        $balance = @{ Cash=$minimumCash; ContentNet=$nextContent; PPandE=$nextPPandE; WC=$ordinaryWC; Other=$nextOther; IC=$ic; Debt=$debt; Equity=$equity }
        $discountFactor /= 1d + $Discount
        $present = $ownerCF * $discountFactor
        $pv += $present
        $periods.Add([pscustomobject]@{
            Period=$period; Year=$year; Accounts=$accounts; Yield=$line.Sub*1000d/$accounts; Revenue=$line.Revenue; Growth=$line.Revenue/$lastRevenue-1d
            Sub=$line.Sub; Ad=$line.Ad; Partner=$line.Partner; ContentAmort=$line.ContentAmort; ContentCash=$line.ContentCash
            Direct=$line.Direct; Marketing=$line.Marketing; Tech=$line.Tech; GA=$line.GA; SBC=$line.SBC; EBIT=$ebit; Margin=$ebit/$line.Revenue
            OpenDebt=$beforeDebt; Interest=$interest; Pretax=$pretax; TaxRate=$tax; Tax=$taxBill; Income=$income; Severance=$severance
            DA=$line.DA; TotalDA=$totalDA; Capex=$line.Capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment
            NetInvest=$netInvestment; Borrow=$borrowing; OwnerCF=$ownerCF; PV=$present; DF=$discountFactor
            Cash=$minimumCash; Content=$grossContent; ContentPayable=$contentPayable; PPandE=$nextPPandE; WC=$ordinaryWC; Other=$nextOther
            IC=$ic; Debt=$debt; Equity=$equity
        })
        $lastRevenue = $line.Revenue
    }

    $last = $periods[9]
    $terminalR = $Discount
    if ($Case.Moat) { $terminalR = $EffectiveR }
    if ($Discount -le $EffectiveG -or $terminalR -le $EffectiveG) { throw 'Invalid terminal rates' }
    $nextRevenue = $last.Revenue * (1d + $EffectiveG)
    $nextEBIT = $nextRevenue * $last.Margin
    $nextNOPAT = $nextEBIT * (1d - $last.TaxRate)
    $nextInterest = $last.Debt * $fiscal[9].DebtRate
    $nextIncome = ($nextEBIT - $nextInterest) * (1d - $last.TaxRate)
    $nextInvest = $EffectiveG / $terminalR * $nextNOPAT
    $nextBorrow = $debtShare * $nextInvest
    $nextOwner = $nextIncome - $nextInvest + $nextBorrow
    $tv = $nextOwner / ($Discount - $EffectiveG)
    $tvPV = $tv * $discountFactor
    $unfloored = ($pv + $tvPV + $excess) / $ShareCount
    [pscustomobject]@{
        Periods=$periods; Fiscal=$fiscal; Discount=$Discount; R=$terminalR; G=$EffectiveG; ReinvestRate=$EffectiveG/$terminalR
        NextRevenue=$nextRevenue; NextEBIT=$nextEBIT; NextNOPAT=$nextNOPAT; NextInterest=$nextInterest; NextIncome=$nextIncome
        NextInvest=$nextInvest; NextBorrow=$nextBorrow; NextOwner=$nextOwner; Terminal=$tv; PVT=$tvPV; PVP=$pv
        Equity=$pv+$tvPV+$excess; Unfloored=$unfloored; Value=[math]::Max(0d,$unfloored)
    }
}

function Invoke-Recovery {
    param([decimal]$Discount)
    $cash = $E.StabilizedAfterTaxCash
    if ($Assumption -eq 'ERecovery') { $cash = $Change }
    $sale = $cash / $Discount + $E.SaleAssets
    $residual = $sale - $E.CreditorPrincipal - $E.OtherClaimsAndCosts
    $pv = $residual
    for ($i = 0; $i -lt $E.EventPeriod; $i++) { $pv /= 1d + $Discount }
    $unfloored = $pv / $ShareCount
    [pscustomobject]@{ Value=[math]::Max(0d,$unfloored); Unfloored=$unfloored; Residual=$residual; Sale=$sale }
}

function Format-Table {
    param([string]$Title,[object[]]$Rows,[string[]]$Keys,[string[]]$Formats)
    Write-Output "### $Title"
    Write-Output ''
    Write-Output ('| ' + ($Keys -join ' | ') + ' |')
    Write-Output ('| ' + ((@('---:') * $Keys.Count) -join ' | ') + ' |')
    foreach ($row in $Rows) {
        $cells = for ($i = 0; $i -lt $Keys.Count; $i++) {
            $key = $Keys[$i]
            if ($null -eq $row.$key) { '-' }
            elseif ($Formats[$i]) { $row.$key.ToString($Formats[$i], [cultureinfo]::InvariantCulture) }
            else { $row.$key }
        }
        Write-Output ('| ' + ($cells -join ' | ') + ' |')
    }
    Write-Output ''
}

$results = [ordered]@{}
$weighted = 0d
foreach ($id in $Path.Keys) {
    $results[$id] = Invoke-CaseForecast $Path[$id] $Rate $false $false
    $weighted += $Probability[$id] * $results[$id].Value
}
$results['E'] = Invoke-Recovery $Rate
$weighted += $Probability['E'] * $results['E'].Value
if ($SummaryOnly) {
    [pscustomobject]@{ Assumption=$Assumption; Change=$Change; Weighted=$weighted; A=$results.A.Value; B=$results.B.Value; C=$results.C.Value; D=$results.D.Value; E=$results.E.Value }
    return
}

$constants = "Rate=$Rate Treasury=$Treasury ERP=$ERP g=$EffectiveG SharesBn=$ShareCount SeptInvestedCapital=$filedIC DebtShare=$leverage ValuationDateLiquid=$dateLiquid Excess=$excess PreDateFCF=$bridgeFCF Q4WCAndOther=$q4NonContentWCAndOther Q4CashContent=$q4CashContent"
Write-Output $constants
Write-Output ('Opening cash={0:F5}; net content={1:F5}; PP&E={2:F5}; WC={3:F5}; other={4:F5}; IC={5:F5}; debt={6:F5}; common={7:F5}' -f $opening.Cash,$opening.ContentNet,$opening.PPandE,$opening.WC,$opening.Other,$opening.IC,$opening.Debt,$opening.Equity)
$overview = foreach ($id in $Path.Keys) {
    $case=$Path[$id]
    $res=$results[$id]
    $last=$res.Periods[9]
    $p5=$res.Periods[4]
    $text = @(
        "## $id $($case.Name)"; ''
        Format-Table 'Income and operating drivers' $res.Periods @('Year','Accounts','Yield','Sub','Ad','Partner','Revenue','Growth','ContentAmort','Direct','Marketing','Tech','GA','SBC','EBIT','Margin','Interest','Tax','Income') @('0','F1','F1','F2','F2','F2','F2','P1','F2','F2','F2','F2','F2','F2','F2','P1','F2','F2','F2')
        Format-Table 'Owner cash flow and reconciliation' $res.Periods @('Year','Income','Severance','TotalDA','Capex','WCInvestment','ContentCash','OtherInvestment','NetInvest','Borrow','OwnerCF','PV') @('0','F2','F3','F2','F2','F2','F2','F2','F2','F2','F2','F2')
        Format-Table 'Operating balance sheet' $res.Periods @('Year','Cash','Content','ContentPayable','PPandE','WC','Other','IC','Debt','Equity') @('0','F2','F2','F2','F2','F2','F2','F2','F2','F2')
    )
    if ($SaveTables) {
        $text | Set-Content -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.md") -Encoding UTF8
        $res.Periods | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv") -NoTypeInformation -Encoding UTF8
        $regions = foreach ($fy in $res.Fiscal) {
            foreach ($region in $fy.Geo.Keys) {
                $row = $fy.Geo[$region]
                [pscustomobject]@{ Year=$fy.Year; Region=$region; Accounts=$row.Accounts; Retained=$row.Retained; GrossAdds=$row.GrossAdds; AdAccounts=$row.AdAccounts; NonAdYield=$row.NonAdYield; AdPlanYield=$row.AdPlanYield; Subs=$row.Subs }
            }
        }
        $regions | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-geography-$id.csv") -NoTypeInformation -Encoding UTF8
    }
    $down = Invoke-CaseForecast $case ($Rate-0.01d) $false $false
    $up = Invoke-CaseForecast $case ($Rate+0.01d) $false $false
    $noDebt = Invoke-CaseForecast $case $Rate $true $false
    $noFade = Invoke-CaseForecast $case $Rate $false $true
    [pscustomobject]@{ ID=$id; P5=$p5.Revenue; P10=$last.Revenue; Gap5=$p5.Revenue/$case.Research5-1d; Gap10=$last.Revenue/$case.Research10-1d; G10=$last.Growth; Margin=$last.Margin
        R=$res.R; Reinvest=$res.ReinvestRate; PVP=$res.PVP; PVT=$res.PVT; TV=$res.Terminal; Equity=$res.Equity; Unfloored=$res.Unfloored; Value=$res.Value
        TRev=$res.NextRevenue; TEBIT=$res.NextEBIT; TNOPAT=$res.NextNOPAT; TInt=$res.NextInterest; TNI=$res.NextIncome; TInv=$res.NextInvest; TBor=$res.NextBorrow; TCF=$res.NextOwner
        Down=$down.Value; Up=$up.Value; NoDebt=$noDebt.Value; NoFade=$noFade.Value }
}
$e0 = $results.E
$eDown = Invoke-Recovery ($Rate-0.01d)
$eUp = Invoke-Recovery ($Rate+0.01d)
$overview += [pscustomobject]@{ ID='E'; Sale=$e0.Sale; Residual=$e0.Residual; Unfloored=$e0.Unfloored; Value=$e0.Value; Down=$eDown.Value; Up=$eUp.Value; NoDebt=$e0.Value; NoFade=$e0.Value }
$overviewTable = Format-Table 'Valuation and required sensitivities' $overview @('ID','P5','P10','Gap5','Gap10','G10','Margin','R','Reinvest','PVP','PVT','TV','Equity','Unfloored','Value','TRev','TEBIT','TNOPAT','TInt','TNI','TInv','TBor','TCF','Down','Up','NoDebt','NoFade') @('','F2','F2','P2','P2','P2','P2','P2','P2','F2','F2','F2','F2','F4','F4','F2','F2','F2','F2','F2','F2','F2','F2','F4','F4','F4','F4')
$overviewTable
$distress = 'E estimated sale assets {0:F4}bn, shortfall {1:F4}bn and unfloored value {2:F4}' -f $e0.Sale,$e0.Residual,$e0.Unfloored
$distress
$resultLine = 'Probability-weighted equity value per share: {0:F6}' -f $weighted
$resultLine
if ($SaveTables) {
    @($constants; ''; $overviewTable; $distress; $resultLine) | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-values.md') -Encoding UTF8
}

