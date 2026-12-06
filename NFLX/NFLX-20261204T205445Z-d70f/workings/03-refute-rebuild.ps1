[CmdletBinding()]
param([switch]$Save,[switch]$OriginalFiscalBaseline,[switch]$Inspect)
$ErrorActionPreference = 'Stop'
# Reuse only the model's forecast inputs. The original cash-flow and DCF code is not loaded.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Direct source transcriptions, USD billions unless specified. September 10-Q and October letter.
$statement = @{
    Cash=8.194275d; Investments=0.028678d; Equity=29.286253d; DebtBook=15.132394d; DebtPar=15.337d
    CurrentOtherAssets=4.999384d; TradePayables=0.860098d; Accruals=3.301264d; DeferredRevenue=1.779633d
    LongOtherAssets=8.293521d; LongOtherLiabilities=2.714209d; LeaseCurrent=0.435730d
    ForwardAssets=0.001123d; ForwardLiabilities=0.145158d; ContentAssets=34.605477d
    CurrentContentLiabilities=3.885069d; LongContentLiabilities=1.723034d; FixedAssets=2.560619d
    CommonShares=4.106325903d; Q3Dilution=0.060664d; SeptemberRevenueYTD=37.683871d
    SeptemberOperatingCashYTD=10.196296d; SeptemberCapexYTD=0.693540d
    SeptemberContentAmortYTD=12.764663d; SeptemberContentPaymentsYTD=14.977300d
    FY2025Revenue=45.183036d; NineMonth2025Revenue=33.132274d
    LastQuarterRevenue=12.874176d; LastQuarterEBIT=4.458600d; LastQuarterNI=3.663927d
    GuidanceQ4Sales=13.442d; GuidanceQ4EBIT=3.500d; GuidanceQ4NI=2.787d
    GuidanceFYFCF=12d; GuidanceCashContentToAmort=1.10d; NovemberNote=1d
}
$historicalCash = @{ 2022=16.659728d; 2023=13.140305d; 2024=17.002752d; 2025=17.707455d }
$publishedRate = 0.0508d + 0.0462d
$publishedValues = @{ A=62.7907d; B=83.5443d; C=23.6571d; D=28.8754d; E=0d }
$publishedSize = @{ A=@(67.9d,92.5d); B=@(84.75d,137d); C=@(51.575d,53.125d); D=@(57.9d,68.84d) }
$smallDiscount = 1d / 1.1d
if ([math]::Abs(121d * $smallDiscount * $smallDiscount - 100d) -gt 0.000000000000000001d) { throw 'Known discount test failed' }
if ($publishedRate -ne ($Treasury + $ERP)) { throw 'Discount rate differs from cited inputs' }
$sumProb = 0d
foreach ($key in $Probability.Keys) {
    $p = $Probability[$key]
    if ($p -ge 0.10d -and ($p % 0.05d) -ne 0d) { throw "Invalid probability increment for $key" }
    if (($p % 0.01d) -ne 0d) { throw "Probability precision for $key" }
    $sumProb += $p
}
if ([math]::Abs($sumProb - 1d) -gt 0.000000001d) { throw 'Probability sum failed' }

$shares = $statement.CommonShares + $statement.Q3Dilution
$filedLiquid = $statement.Cash + $statement.Investments
$filedAfterSwapIC = $statement.Equity + $statement.DebtBook + $statement.ForwardLiabilities - $statement.ForwardAssets + $OperatingCash - $filedLiquid
$fundShare = $statement.DebtPar / $filedAfterSwapIC
$q4ForecastFCF = $statement.GuidanceFYFCF - ($statement.SeptemberOperatingCashYTD - $statement.SeptemberCapexYTD)
$q4ContentCash = ($statement.SeptemberContentAmortYTD + $Q4.ContentAmort) * $statement.GuidanceCashContentToAmort - $statement.SeptemberContentPaymentsYTD
$historicalCash[2026] = $statement.SeptemberContentPaymentsYTD + $q4ContentCash
$q4Residual = $statement.GuidanceQ4NI + $Q4.ContentAmort + $Q4.OtherDA + $Q4.SBC - $Q4.RadfordCapex - $Q4.OrdinaryCapex - $q4ContentCash - $q4ForecastFCF
$q4Elapsed = 65d / 92d
$q4Remains = 27d / 92d
$estimatedPreDateCash = ($q4ForecastFCF + $Q4.RadfordCapex) * $q4Elapsed - $Q4.RadfordCapex
$excessAssets = $filedLiquid + $estimatedPreDateCash - $statement.NovemberNote - $OperatingCash - $CashUnavailable
$openingDebt = $statement.DebtPar - $statement.NovemberNote
$openingNetContent = $statement.ContentAssets - $statement.CurrentContentLiabilities - $statement.LongContentLiabilities + $q4Elapsed * ($q4ContentCash - $Q4.ContentAmort)
$openingFixed = $statement.FixedAssets + $Q4.RadfordCapex + $q4Elapsed * ($Q4.OrdinaryCapex - $Q4.OtherDA * $OtherDASharePPandE)
$openingCurrent = $statement.CurrentOtherAssets - $statement.ForwardAssets - $statement.TradePayables - $statement.Accruals + $statement.LeaseCurrent - $statement.DeferredRevenue + $q4Elapsed * $q4Residual * $Q4.OtherOperatingWCShare
$openingOther = $statement.LongOtherAssets - $statement.LongOtherLiabilities - $statement.LeaseCurrent + $statement.ForwardLiabilities + $q4Elapsed * ($q4Residual * (1d - $Q4.OtherOperatingWCShare) - $Q4.OtherDA * (1d - $OtherDASharePPandE))
$openingWideWC = $openingCurrent + $OperatingCash
$startingIC = $openingNetContent + $openingFixed + $openingOther + $openingWideWC
$contentLiabilitiesFraction = ($statement.CurrentContentLiabilities + $statement.LongContentLiabilities) / $statement.ContentAssets
$q4OneTime = $statement.GuidanceQ4Sales * $Q4.SeveranceMargin
$q4Ads = $Q4.FullYearAds - $Q4.NineMonthAdsEstimate
$guideFullYearRevenue = $statement.SeptemberRevenueYTD + $statement.GuidanceQ4Sales
$actualQ42025Revenue = $statement.FY2025Revenue - $statement.NineMonth2025Revenue
$priorMatchedRevenue = $guideFullYearRevenue + $q4Remains * ($actualQ42025Revenue - $statement.GuidanceQ4Sales)
$comparisonRevenue = $priorMatchedRevenue
if ($OriginalFiscalBaseline) { $comparisonRevenue = $guideFullYearRevenue }

function Get-ForecastInputs {
    param([string]$ID)
    $caseInput = $Path[$ID]
    $lastMemberTotal = $InitialAccounts
    $cashByYear = $historicalCash.Clone()
    for ($n = 0; $n -lt 10; $n++) {
        $year = 2027 + $n
        $position = ($n + 1d) / 10d
        $members = $caseInput.Accounts[$n]
        $subscription = 0d
        $adMemberFraction = 0d
        for ($region = 0; $region -lt 4; $region++) {
            $mix = $InitialRegionShares[$region] * (1d - $position) + $caseInput.Region[$region] * $position
            $adMix = $InitialAdTier[$region] * (1d - $position) + $caseInput.Tier[$region] * $position
            $planYield = $caseInput.Price[$n] * $RegionPriceRelatives[$region]
            $subscription += $members / 1000d * $mix * $planYield * (1d - $adMix * (1d - $AdTierPriceRelatives[$region]))
            $adMemberFraction += $mix * $adMix
        }
        $totalHours = $members * $caseInput.Hours[$n] / 1000d
        $partnerHours = $caseInput.PartnerHours[$n]
        $billableHours = $totalHours * $adMemberFraction * $caseInput.AdEngagement + $partnerHours
        $ads = $billableHours * $caseInput.CPM[$n] * $caseInput.Load[$n] * $caseInput.Fill[$n] / 1000d
        $partner = $caseInput.PartnerFee[$n]
        $sales = $subscription + $ads + $partner
        $cashByYear[$year] = $caseInput.Content[$n] * $sales
        $amortization = 0d
        for ($v = 0; $v -lt 5; $v++) {
            $amortization += $cashByYear[$year - $v] * ($ContentVintageMix[0] * $LicensedAmort[$v] + $ContentVintageMix[1] * $ProducedAmort[$v])
        }
        $acquisitions = $members - $lastMemberTotal * (1d - $caseInput.Churn[$n])
        $lastMemberTotal = $members
        $payrollAndOverhead = $sales * ($caseInput.Marketing[$n] + $caseInput.Tech[$n] + $caseInput.GA[$n]) + $acquisitions * $MarketingAcquisitionDollars / 1000d
        $direct = $subscription * $caseInput.Direct[$n] + ($ads + $partner) * $AdAndPartnerVariableCost + ($totalHours + $partnerHours) * $StreamingDeliveryPerHour
        [pscustomobject]@{
            Revenue=$sales; Subscription=$subscription; Ads=$ads; Partner=$partner; Member=$members; ContentCash=$cashByYear[$year]
            ContentAmort=$amortization; NonContentExpense=$payrollAndOverhead + $direct; PPandECapex=$sales * $caseInput.Capex[$n]
            OtherDA=$sales * $caseInput.DA[$n]; WCShare=$caseInput.WC[$n]; Tax=0.18d + ($caseInput.Tax - 0.18d) * [math]::Min(1d,$n / 5d)
            DebtRate=0.056d + ($caseInput.Borrow - 0.056d) * [math]::Min(1d,$n / 4d)
        }
    }
}

function Measure-Case {
    param([string]$ID,[decimal]$Rate,[decimal]$FinanceShare,[switch]$FreezeYearsSixToTen)
    $caseInput = $Path[$ID]
    $annual = @(Get-ForecastInputs $ID)
    $fourthQuarter = @{
        Revenue=$statement.GuidanceQ4Sales; Subscription=$statement.GuidanceQ4Sales-$q4Ads; Ads=$q4Ads; Partner=0d; ContentCash=$q4ContentCash
        ContentAmort=$Q4.ContentAmort; NonContentExpense=$statement.GuidanceQ4Sales-$Q4.ContentAmort-$statement.GuidanceQ4EBIT-$q4OneTime
        PPandECapex=$Q4.OrdinaryCapex; OtherDA=$Q4.OtherDA; Tax=$Q4.Tax
    }
    $debt = $openingDebt
    $content = $openingNetContent
    $fixed = $openingFixed
    $other = $openingOther
    $working = $openingWideWC
    $common = $startingIC - $openingDebt
    $previousSales = $comparisonRevenue
    $discountDivisor = 1d
    $pvCashFlow = 0d
    $resultRows = [System.Collections.Generic.List[object]]::new()
    for ($n=0; $n -lt 10; $n++) {
        $year = 2027 + $n
        $previousSource = $fourthQuarter
        $previousFraction = $q4Remains
        if ($n -gt 0) {
            $previousSource = $annual[$n-1]
            $previousFraction = 27d / (365d + [int][datetime]::IsLeapYear($year-1))
        }
        $yearFraction = 1d - 27d / (365d + [int][datetime]::IsLeapYear($year))
        $now = $annual[$n]
        $combined = @{}
        foreach ($key in 'Revenue','Subscription','Ads','Partner','ContentCash','ContentAmort','NonContentExpense','PPandECapex','OtherDA') {
            $combined[$key] = $previousFraction * $previousSource.$key + $yearFraction * $now.$key
        }
        $sales = $combined.Revenue
        $nextWorking = $sales * ($CashOperatingScale + $now.WCShare)
        if ($FreezeYearsSixToTen -and $n -ge 5) {
            $anchor = $resultRows[4]
            $scale = $sales / $anchor.Revenue
            foreach ($key in 'ContentCash','ContentAmort','NonContentExpense','PPandECapex','OtherDA') { $combined[$key] = $anchor.$key * $scale }
            $nextWorking = $anchor.WideWC * $scale
        }
        $incomeTaxRate = (1d - $yearFraction) * $previousSource.Tax + $yearFraction * $now.Tax
        $ebit = $sales - $combined.ContentAmort - $combined.NonContentExpense
        $interest = $debt * $now.DebtRate
        $income = ($ebit - $interest) * (1d - $incomeTaxRate)
        $deltaWorking = $nextWorking - $working
        $otherFlow = ($sales - $previousSales) * $caseInput.Other
        $special = 0d
        if ($n -eq 0) {
            $otherFlow += $q4Residual * (1d - $Q4.OtherOperatingWCShare) * $q4Remains
            $special = $q4OneTime * (1d - $Q4.Tax) * $q4Remains
        }
        $content += $combined.ContentCash - $combined.ContentAmort
        $fixed += $combined.PPandECapex - $combined.OtherDA * $OtherDASharePPandE
        $other += $otherFlow - $combined.OtherDA * (1d - $OtherDASharePPandE)
        $previousIC = $common + $debt
        $working = $nextWorking
        $invested = $content + $fixed + $other + $working
        $capitalNeed = $combined.PPandECapex + $combined.ContentCash + $otherFlow + $deltaWorking - $combined.ContentAmort - $combined.OtherDA
        if ([math]::Abs($invested - $previousIC - $capitalNeed) -gt 0.00000001d) { throw "Investment bridge $ID $year" }
        $newBorrowing = $capitalNeed * $FinanceShare
        $cashFlow = $income - $special - $capitalNeed + $newBorrowing
        $debt += $newBorrowing
        $common += $income - $special - $cashFlow
        $grossContent = $content / (1d - $contentLiabilitiesFraction)
        $netAssets = $grossContent + $fixed + $other + $working - $grossContent * $contentLiabilitiesFraction
        if ([math]::Abs($netAssets - $debt - $common) -gt 0.00000001d) { throw "Balance $ID $year" }
        $discountDivisor *= 1d + $Rate
        $pvCashFlow += $cashFlow / $discountDivisor
        $resultRows.Add([pscustomobject]@{
            Year=$year; Revenue=$sales; Growth=$sales/$previousSales-1d; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$incomeTaxRate
            Income=$income; CashFlow=$cashFlow; NetInvest=$capitalNeed; NetBorrow=$newBorrowing; ContentCash=$combined.ContentCash; ContentAmort=$combined.ContentAmort
            NonContentExpense=$combined.NonContentExpense; PPandECapex=$combined.PPandECapex; OtherDA=$combined.OtherDA; WideWC=$working; IC=$invested; Debt=$debt; Equity=$common
        })
        $previousSales = $sales
    }
    $last = $resultRows[9]
    $returnOnNew = $Rate
    if ($caseInput.Moat) { $returnOnNew = $MoatReturn }
    $terminalEBIT = $last.EBIT * (1d + $TerminalGrowth)
    $terminalNOPAT = $terminalEBIT * (1d - $last.Tax)
    $terminalIncome = $terminalNOPAT - $debt * $annual[9].DebtRate * (1d - $last.Tax)
    $terminalReinvest = $terminalNOPAT * $TerminalGrowth / $returnOnNew
    $terminalCash = $terminalIncome - $terminalReinvest * (1d - $FinanceShare)
    $terminalAmount = $terminalCash / ($Rate - $TerminalGrowth)
    $shareValue = ($pvCashFlow + $terminalAmount / $discountDivisor + $excessAssets) / $shares
    [pscustomobject]@{
        ID=$ID; Value=[math]::Max(0d,$shareValue); Unfloored=$shareValue; Periods=$resultRows; Fiscal=$annual
        TerminalNOPAT=$terminalNOPAT; TerminalReinvest=$terminalReinvest; TerminalFlow=$terminalCash; TerminalValue=$terminalAmount
        TerminalR=$returnOnNew; PVPeriods=$pvCashFlow; PVTerminal=$terminalAmount/$discountDivisor
    }
}

function Measure-Recovery {
    param([decimal]$Rate)
    $assetValue = $E.StabilizedAfterTaxCash / $Rate + $E.SaleAssets
    $eventCash = $assetValue - $E.CreditorPrincipal - $E.OtherClaimsAndCosts
    for ($n = 0; $n -lt $E.EventPeriod; $n++) { $eventCash /= 1d + $Rate }
    return ($eventCash / $shares)
}

$cases = [ordered]@{}
$summary = foreach ($id in $Path.Keys) {
    $base = Measure-Case $id $publishedRate $fundShare
    $cases[$id] = $base
    if ($OriginalFiscalBaseline -and [math]::Abs($base.Value - $publishedValues[$id]) -gt 0.000055d) {
        if (-not $Inspect) { throw "Value mismatch for $id. Published $($publishedValues[$id]) and rebuilt $($base.Value)." }
    }
    $p5 = $base.Periods[4].Revenue
    $p10 = $base.Periods[9].Revenue
    $gap5 = $p5 / $publishedSize[$id][0] - 1d
    $gap10 = $p10 / $publishedSize[$id][1] - 1d
    if ([math]::Abs($gap5) -gt 0.25d -or [math]::Abs($gap10) -gt 0.25d) { throw "Sizing exception for $id" }
    $down = Measure-Case $id ($publishedRate-0.01d) $fundShare
    $up = Measure-Case $id ($publishedRate+0.01d) $fundShare
    $nodebt = Measure-Case $id $publishedRate 0d
    $freeze = Measure-Case $id $publishedRate $fundShare -FreezeYearsSixToTen
    [pscustomobject]@{ ID=$id; Modeled=$publishedValues[$id]; Rebuilt=$base.Value; P1=$base.Periods[0].Revenue; P5=$p5; P10=$p10; Gap5=$gap5; Gap10=$gap10; NOPAT=$base.TerminalNOPAT; Reinvest=$base.TerminalReinvest; Terminal=$base.TerminalValue; TerminalFlow=$base.TerminalFlow; PVPeriods=$base.PVPeriods; PVTerminal=$base.PVTerminal; Down=$down.Value; Up=$up.Value; NoDebt=$nodebt.Value; Freeze=$freeze.Value }
}
$eUnfloored = Measure-Recovery $publishedRate
$finalWeighted = 0d
$printedWeighted = 0d
foreach ($id in $Path.Keys) {
    $finalWeighted += $Probability[$id] * $cases[$id].Value
    $printedWeighted += $Probability[$id] * [math]::Round($cases[$id].Value,2,[MidpointRounding]::AwayFromZero)
}
$finalWeighted += $Probability.E * [math]::Max(0d,$eUnfloored)
$printedWeighted += $Probability.E * [math]::Round([math]::Max(0d,$eUnfloored),2,[MidpointRounding]::AwayFromZero)
if (-not $Inspect -and [math]::Round($finalWeighted,2) -ne [math]::Round($printedWeighted,2)) { throw "Final rounded weighted values differ. Unrounded sum $finalWeighted and printed sum $printedWeighted." }
$diagnostic = foreach ($n in 0,1) {
    $wr = 0d; $wn = 0d
    foreach ($id in $Path.Keys) {
        $wr += $Probability[$id] * $cases[$id].Periods[$n].Revenue
        $wn += $Probability[$id] * $cases[$id].Periods[$n].Income
    }
    [pscustomobject]@{ Period=$n+1; RevenueA=$cases.A.Periods[$n].Revenue; IncomeA=$cases.A.Periods[$n].Income; EPSA=$cases.A.Periods[$n].Income/$shares; WeightedRevenue=$wr; WeightedIncome=$wn; WeightedEPS=$wn/$shares; WeightAssignedToGoingConcerns=1d-$Probability.E }
}
$narrative = @(
    ('Rate {0} L {1:F9} Shares {2:F9} Excess {3:F9} Opening IC {4:F9} opening debt {5:F3}' -f $publishedRate,$fundShare,$shares,$excessAssets,$startingIC,$openingDebt)
    ('Q4 implied free cash {0:F6}; Q4 residual {1:F6}; pre-date cash {2:F6}; Q4 content cash {3:F6}' -f $q4ForecastFCF,$q4Residual,$estimatedPreDateCash,$q4ContentCash)
    ('Prior comparable sales {0:F9}; FY2026 guidance-based sales {1:F9}' -f $comparisonRevenue,$guideFullYearRevenue)
    ('E unfloored $ {0:F6}; floor $ {1:F2}; lower/higher r unfloored {2:F6} / {3:F6}' -f $eUnfloored,([math]::Max(0d,$eUnfloored)),(Measure-Recovery ($publishedRate-0.01d)),(Measure-Recovery ($publishedRate+0.01d)))
    ('Weighted {0:F9}; from printed values {1:F6}; probabilities {2:F2}' -f $finalWeighted,$printedWeighted,$sumProb)
)
$narrative
$summary | Format-Table -AutoSize
$diagnostic | Format-Table -AutoSize
if ($Save) {
    $summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation-check.csv') -Encoding UTF8 -NoTypeInformation
    @($narrative; ''; ($summary | Format-Table -AutoSize | Out-String -Width 310); ($diagnostic | Format-Table -AutoSize | Out-String -Width 230)) | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuild-results.txt') -Encoding UTF8
    $diagnostic | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-comparison.csv') -Encoding UTF8 -NoTypeInformation
    foreach ($id in $Path.Keys) {
        $target = Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"
        $cases[$id].Periods | Export-Csv -LiteralPath $target -Encoding UTF8 -NoTypeInformation
    }
}
