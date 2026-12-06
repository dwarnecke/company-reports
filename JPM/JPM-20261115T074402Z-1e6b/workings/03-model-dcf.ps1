$ErrorActionPreference = 'Stop'

# JPMorgan Chase & Co. - Model stage DCF
# Units: USD millions except per-share amounts; rates are decimals.
# The report documents the primary sources behind every input.

$test = [decimal]1.25 + [decimal]2.75
if ($test -ne [decimal]4.00) { throw 'Decimal arithmetic test failed.' }

function D([string]$x) { return [decimal]$x }
function A([string[]]$xs) {
    $a = @()
    foreach ($x in $xs) { $a += (D $x) }
    return ,$a
}
function F([decimal]$x) { return ('{0:N1}' -f $x) }
function P([decimal]$x) { return ('{0:P2}' -f $x) }

# Common constants.
$treasury10Y = D '0.0515'       # Treasury Daily Par Yield Curve, 2026-11-13
$impliedERP = D '0.0441'        # Damodaran TTM adjusted-payout ERP, 2026-11-01
$r = $treasury10Y + $impliedERP
$shares = D '2660.009509'
$excessAssets = D '0'
$valuationDate = [datetime]'2026-11-15'

# 2026-09-30 balance sheet.
$assets0930 = D '5091545'
$shortTermBorrowing = D '71339'
$longTermDebt = D '460160'
$debt0930 = $shortTermBorrowing + $longTermDebt
$equity0930 = D '372368'
$preferredEquity = D '21040'
$investedCapital0930 = $debt0930 + $equity0930
$operatingLiabilities0930 = $assets0930 - $investedCapital0930
$L = $debt0930 / $investedCapital0930

# Roll the latest balance sheet forward 46 days to the valuation date using the
# central outcome's 4.0% annual operating-balance growth. This puts post-quarter
# cash and reinvestment into opening balances, not into a future receipt.
$daysAfterBalanceSheet = D '46'
$daysInYear = D '365'
$openingGrowth = (D '0.04') * $daysAfterBalanceSheet / $daysInYear
$openingAssets = $assets0930 * ((D '1') + $openingGrowth)
$openingIC = $investedCapital0930 * ((D '1') + $openingGrowth)
$openingDebt = $openingIC * $L
$openingEquity = $openingIC - $openingDebt
$openingOperatingLiabilities = $openingAssets - $openingIC

# TTM normalization, FY2025 + 9M26 - 9M25.
$reportedRevenue = D '203153'
$reportedCommonNI = D '64810'
$daTTM = D '9896'
$sbcTTM = D '4138'
$revenueOneOffs = (D '4600') + (D '1026') - (D '1061')
$normalizedRevenue = $reportedRevenue - $revenueOneOffs
$normalizedExpense = (D '105444') + (D '326')
$normalizedProvision = (D '12420') - (D '2200')
$valuationDebtInterestTTM = (D '2298') + (D '17894') + (D '1633') + (D '13470') - (D '1732') - (D '13434')
$embeddedDebtInterestRatio = $valuationDebtInterestTTM / $normalizedRevenue
$baseDARatio = $daTTM / $reportedRevenue
$baseSBCRatio = $sbcTTM / $reportedRevenue

# Period-1 comparator calculations. Formal guidance covers NII and adjusted
# expense, not total revenue or margin; the totals below combine guidance with
# the latest-quarter noninterest-revenue/provision/tax/preferred run rates.
$q3NormalizedRevenue = (D '50172') + (D '658')
$q3NormalizedCommonNI = (D '14936') + (D '498')
$q3AnnualizedRevenue = $q3NormalizedRevenue * (D '4')
$q3NormalizedMargin = $q3NormalizedCommonNI / $q3NormalizedRevenue
$q3AnnualizedDA = (D '7584') / (D '9') * (D '12') # 9M proxy; standalone Q3 not disclosed
$guidanceQuarterRevenue = (D '28000') + (D '23136')
$guidanceAnnualizedRevenue = $guidanceQuarterRevenue * (D '4')
$guidancePretax = $guidanceQuarterRevenue - (D '27500') - (D '2743')
$guidanceCommonNI = $guidancePretax * ((D '1')-(D '0.24')) - (D '369')
$guidanceCommonMargin = $guidanceCommonNI / $guidanceQuarterRevenue

# TTM managed segment revenue, normalized only for identified revenue gains/losses.
$baseCCB = D '80407'
$baseCIB = (D '90341') - (D '263')
$baseAWM = D '26650'
$baseCorporate = (D '8834') - ((D '4600') + (D '763') - (D '1061'))
$baseManaged = $baseCCB + $baseCIB + $baseAWM + $baseCorporate
$gaapFactor = $normalizedRevenue / $baseManaged

$debtRates = A @('0.0400','0.0430','0.0455','0.0475','0.0490','0.0500','0.0510','0.0515','0.0520','0.0525')
$defaultDA = A @('0.0490','0.0485','0.0480','0.0470','0.0460','0.0450','0.0440','0.0430','0.0420','0.0410')
$defaultSBC = A @('0.0205','0.0203','0.0201','0.0200','0.0199','0.0198','0.0198','0.0197','0.0197','0.0197')

function Outcome {
    param($Id,$Name,$Probability,$G,$CCB,$CIB,$AWM,$Corporate,$Expense,$Provision,$OtherLoss,$Tax,$ICGrowth,$DA=$null,$SBC=$null)
    if ($null -eq $DA) { $DA = $script:defaultDA }
    if ($null -eq $SBC) { $SBC = $script:defaultSBC }
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=(D $Probability); G=(D $G)
        CCB=$CCB; CIB=$CIB; AWM=$AWM; Corporate=$Corporate
        Expense=$Expense; Provision=$Provision; OtherLoss=$OtherLoss; Tax=$Tax
        ICGrowth=$ICGrowth; DA=$DA; SBC=$SBC
    }
}

$outcomes = @(
    (Outcome 'O1' 'Scale Compounding' '0.230' '0.0375' `
        (A @('0.060','0.062','0.060','0.057','0.053','0.050','0.047','0.044','0.041','0.0375')) `
        (A @('0.058','0.062','0.058','0.054','0.050','0.047','0.044','0.041','0.039','0.0375')) `
        (A @('0.070','0.070','0.066','0.062','0.058','0.053','0.049','0.045','0.041','0.0375')) `
        (A @('0.025','0.030','0.032','0.034','0.035','0.036','0.037','0.0375','0.0375','0.0375')) `
        (A @('0.530','0.528','0.526','0.524','0.522','0.521','0.520','0.520','0.520','0.520')) `
        (A @('0.050','0.049','0.048','0.047','0.047','0.047','0.047','0.047','0.047','0.047')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235')) `
        (A @('0.045','0.050','0.050','0.048','0.045','0.042','0.040','0.038','0.0375','0.0375'))),
    (Outcome 'O2' 'Franchise Durability' '0.500' '0.0350' `
        (A @('0.040','0.040','0.038','0.037','0.036','0.035','0.034','0.034','0.035','0.035')) `
        (A @('0.038','0.037','0.035','0.034','0.033','0.032','0.032','0.033','0.034','0.035')) `
        (A @('0.052','0.050','0.047','0.044','0.041','0.038','0.036','0.035','0.035','0.035')) `
        (A @('0.010','0.015','0.020','0.025','0.028','0.030','0.032','0.034','0.035','0.035')) `
        (A @('0.545','0.542','0.540','0.538','0.537','0.536','0.535','0.535','0.535','0.535')) `
        (A @('0.052','0.052','0.051','0.050','0.050','0.050','0.050','0.050','0.050','0.050')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235')) `
        (A @('0.035','0.035','0.034','0.033','0.032','0.032','0.032','0.033','0.034','0.035'))),
    (Outcome 'O3' 'Capital Constraint' '0.100' '0.0325' `
        (A @('0.025','0.025','0.024','0.024','0.025','0.026','0.028','0.029','0.031','0.0325')) `
        (A @('0.025','0.024','0.023','0.023','0.024','0.026','0.028','0.029','0.031','0.0325')) `
        (A @('0.040','0.038','0.035','0.032','0.030','0.029','0.029','0.030','0.031','0.0325')) `
        (A @('-0.010','0.000','0.010','0.015','0.020','0.025','0.028','0.030','0.032','0.0325')) `
        (A @('0.565','0.565','0.560','0.557','0.554','0.552','0.550','0.550','0.550','0.550')) `
        (A @('0.065','0.065','0.063','0.061','0.060','0.059','0.058','0.058','0.058','0.058')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235')) `
        (A @('0.050','0.050','0.048','0.045','0.040','0.038','0.035','0.034','0.033','0.0325'))),
    (Outcome 'O4' 'Distribution Erosion' '0.075' '0.0250' `
        (A @('0.005','-0.005','-0.010','-0.005','0.000','0.008','0.015','0.020','0.023','0.025')) `
        (A @('0.020','0.015','0.010','0.010','0.012','0.015','0.018','0.021','0.023','0.025')) `
        (A @('0.010','0.000','-0.010','-0.005','0.000','0.008','0.015','0.020','0.023','0.025')) `
        (A @('-0.030','-0.020','-0.010','0.000','0.005','0.010','0.015','0.020','0.023','0.025')) `
        (A @('0.600','0.610','0.610','0.605','0.600','0.595','0.590','0.585','0.580','0.580')) `
        (A @('0.070','0.075','0.075','0.073','0.070','0.067','0.064','0.062','0.060','0.060')) `
        (A @('0','0','0','0','0','0','0','0','0','0')) `
        (A @('0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235','0.235')) `
        (A @('0.015','0.010','0.005','0.005','0.010','0.015','0.018','0.020','0.023','0.025'))),
    (Outcome 'O5' 'Controls Constraint' '0.020' '0.0300' `
        (A @('-0.040','-0.030','-0.010','0.010','0.020','0.028','0.032','0.032','0.031','0.030')) `
        (A @('-0.030','-0.020','0.000','0.015','0.025','0.030','0.033','0.032','0.031','0.030')) `
        (A @('-0.050','-0.040','-0.020','0.000','0.015','0.025','0.030','0.032','0.031','0.030')) `
        (A @('-0.100','-0.080','-0.040','0.000','0.015','0.025','0.030','0.031','0.030','0.030')) `
        (A @('0.650','0.670','0.650','0.610','0.580','0.560','0.550','0.545','0.540','0.540')) `
        (A @('0.070','0.075','0.070','0.065','0.060','0.057','0.055','0.054','0.053','0.053')) `
        (A @('0.060','0.050','0.030','0.010','0','0','0','0','0','0')) `
        (A @('0.240','0.240','0.240','0.240','0.235','0.235','0.235','0.235','0.235','0.235')) `
        (A @('0.030','0.030','0.025','0.020','0.020','0.025','0.028','0.030','0.030','0.030'))),
    (Outcome 'O6' 'Credit Impairment' '0.070' '0.0300' `
        (A @('-0.030','-0.020','0.000','0.020','0.035','0.040','0.038','0.035','0.032','0.030')) `
        (A @('-0.020','-0.010','0.010','0.025','0.035','0.038','0.036','0.033','0.031','0.030')) `
        (A @('-0.050','-0.030','0.000','0.020','0.035','0.040','0.038','0.035','0.032','0.030')) `
        (A @('-0.080','-0.050','-0.020','0.000','0.015','0.025','0.030','0.031','0.030','0.030')) `
        (A @('0.570','0.570','0.560','0.550','0.540','0.540','0.538','0.536','0.535','0.535')) `
        (A @('0.250','0.200','0.120','0.080','0.060','0.055','0.052','0.050','0.050','0.050')) `
        (A @('0.130','0.165','0.100','0.030','0.010','0','0','0','0','0')) `
        (A @('0.200','0.200','0.210','0.220','0.230','0.235','0.235','0.235','0.235','0.235')) `
        (A @('0.000','0.000','0.005','0.010','0.020','0.025','0.028','0.030','0.030','0.030')))
)

function Discount-Factors([decimal]$rate) {
    $factors = @(); $f = D '1'
    1..10 | ForEach-Object { $f = $f * ((D '1') + $rate); $factors += ((D '1') / $f) }
    return ,$factors
}

function Run-Outcome($o,[decimal]$discountRate,[bool]$zeroBorrowing=$false,[bool]$preFadeTerminal=$false) {
    $df = Discount-Factors $discountRate
    $rows = @()
    $ccb=$baseCCB; $cib=$baseCIB; $awm=$baseAWM; $corp=$baseCorporate
    $openingPeriodIC=$openingIC; $openingPeriodDebt=$openingDebt; $assets=$openingAssets
    $pvExplicit=D '0'
    for ($i=0; $i -lt 10; $i++) {
        $ccb *= ((D '1') + $o.CCB[$i]); $cib *= ((D '1') + $o.CIB[$i])
        $awm *= ((D '1') + $o.AWM[$i]); $corp *= ((D '1') + $o.Corporate[$i])
        $managed=$ccb+$cib+$awm+$corp; $revenue=$managed*$gaapFactor
        $recon=$revenue-$managed
        $interestAddback=$revenue*$embeddedDebtInterestRatio
        $expense=$revenue*$o.Expense[$i]
        $provision=$revenue*$o.Provision[$i]
        $otherLoss=$revenue*$o.OtherLoss[$i]
        $interest=$openingPeriodDebt*$debtRates[$i]
        $pretax=$revenue+$interestAddback-$expense-$provision-$otherLoss-$interest
        $tax=$pretax*$o.Tax[$i]
        $preferredDividends=D '1169'
        $commonNI=$pretax-$tax-$preferredDividends
        $da=$revenue*$o.DA[$i]; $capex=$da; $wc=D '0'
        $endingIC=$openingPeriodIC*((D '1')+$o.ICGrowth[$i])
        $otherInvestment=$endingIC-$openingPeriodIC
        # O6 explicitly retains every dollar of positive common income in the
        # first two stress years. With L held constant, total IC must rise by
        # common income / (1-L), leaving zero owner cash in the base financing case.
        if (($o.Id -eq 'O6') -and ($i -lt 2) -and ($commonNI -gt 0)) {
            $otherInvestment=$commonNI/((D '1')-$L)
            $endingIC=$openingPeriodIC+$otherInvestment
        }
        $netBorrowing = if ($zeroBorrowing) { D '0' } else { $otherInvestment*$L }
        $ownerCash=$commonNI+$da-$capex-$wc-$otherInvestment+$netBorrowing
        $pv=$ownerCash*$df[$i]; $pvExplicit+=$pv
        $growth=$revenue/$normalizedRevenue-(D '1')
        if ($i -gt 0) { $growth=$revenue/$rows[$i-1].Revenue-(D '1') }
        $assets=$assets*((D '1')+$growth)
        $debt=$endingIC*$L; $equity=$endingIC-$debt
        $opLiabilities=$assets-$endingIC
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            CCB=$ccb; CIB=$cib; AWM=$awm; Corporate=$corp; Reconciliation=$recon; Revenue=$revenue
            Expense=$expense; Provision=$provision; OtherLoss=$otherLoss; DebtInterest=$interest
            Pretax=$pretax; Tax=$tax; CommonNI=$commonNI; CommonMargin=$commonNI/$revenue; SBC=$revenue*$o.SBC[$i]
            DA=$da; Capex=$capex; WC=$wc; OtherInvestment=$otherInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue; Assets=$assets
            OperatingLiabilities=$opLiabilities; Debt=$debt; Equity=$equity; InvestedCapital=$endingIC
            DiscountFactor=$df[$i]; PV=$pv; Growth=$growth
        }
        $openingPeriodIC=$endingIC; $openingPeriodDebt=$debt
    }
    $last=$rows[9]
    $rev11=$last.Revenue*((D '1')+$o.G)
    $index=if($preFadeTerminal){4}else{9}
    $addback11=$rev11*$embeddedDebtInterestRatio
    $expense11=$rev11*$o.Expense[$index]
    $provision11=$rev11*$o.Provision[$index]
    $otherLoss11=$rev11*$o.OtherLoss[$index]
    $interest11=$last.Debt*$debtRates[$index]
    $pretax11=$rev11+$addback11-$expense11-$provision11-$otherLoss11-$interest11
    $tax11=$pretax11*$o.Tax[$index]
    $commonNI11=$pretax11-$tax11-(D '1169')
    $da11=$rev11*$o.DA[$index]
    $capex11=$da11
    $ic11=$last.InvestedCapital*((D '1')+$o.G)
    $investment11=$ic11-$last.InvestedCapital
    $borrow11=if($zeroBorrowing){D '0'}else{$investment11*$L}
    $ownerCash11=$commonNI11-$investment11+$borrow11
    $tv=$ownerCash11/($discountRate-$o.G)
    $pvTV=$tv*$df[9]
    $value=$pvExplicit+$pvTV+$excessAssets
    $perShare=$value/$shares
    $reinvestmentRate=if($commonNI11 -eq 0){D '0'}else{(($investment11-$borrow11)/$commonNI11)}
    $ronc=if($reinvestmentRate -eq 0){D '0'}else{$o.G/$reinvestmentRate}
    $balanceSheetReturn=if((($investment11-$borrow11)) -eq 0){D '0'}else{(($commonNI11-$last.CommonNI)/($investment11-$borrow11))}
    [pscustomobject]@{
        Rows=$rows; PVExplicit=$pvExplicit; Revenue11=$rev11; CommonNI11=$commonNI11
        DA11=$da11; Capex11=$capex11; WC11=(D '0')
        Investment11=$investment11; Borrow11=$borrow11; OwnerCash11=$ownerCash11
        TerminalValue=$tv; PVTerminal=$pvTV; Value=$value; PerShare=$perShare
        ReinvestmentRate=$reinvestmentRate; RONC=$ronc; BalanceSheetReturn=$balanceSheetReturn
    }
}

Write-Output ('Decimal test: {0:N2}' -f $test)
Write-Output ('r = {0:P2} + {1:P2} = {2:P2}' -f $treasury10Y,$impliedERP,$r)
Write-Output ('Debt = {0}; invested capital = {1}; L = {2:P6}' -f (F $debt0930),(F $investedCapital0930),$L)
Write-Output ('2026-09-30 assets {0}; operating liabilities {1}; debt {2}; equity {3}; IC {4}' -f (F $assets0930),(F $operatingLiabilities0930),(F $debt0930),(F $equity0930),(F $investedCapital0930))
Write-Output ('2026-11-15 pro forma opening assets {0}; operating liabilities {1}; debt {2}; equity {3}; IC {4}' -f (F $openingAssets),(F $openingOperatingLiabilities),(F $openingDebt),(F $openingEquity),(F $openingIC))
Write-Output ('Operating-liability funded share of assets {0:P6}; debt share of assets {1:P6}' -f ($operatingLiabilities0930/$assets0930),($debt0930/$assets0930))
Write-Output ('TTM reported revenue {0}; one-off revenue {1}; normalized revenue {2}; valuation-debt interest {3}; embedded ratio {4:P4}' -f (F $reportedRevenue),(F $revenueOneOffs),(F $normalizedRevenue),(F $valuationDebtInterestTTM),$embeddedDebtInterestRatio)
Write-Output ('Normalized TTM managed segments: CCB {0}; CIB {1}; AWM {2}; Corporate {3}; GAAP factor {4:P4}' -f (F $baseCCB),(F $baseCIB),(F $baseAWM),(F $baseCorporate),$gaapFactor)
Write-Output ('P1 comparators: Q3 normalized annual revenue {0}; margin {1:P4}; 9M annualized DA proxy {2}; guidance-implied annual revenue {3}; margin {4:P4}' -f (F $q3AnnualizedRevenue),$q3NormalizedMargin,(F $q3AnnualizedDA),(F $guidanceAnnualizedRevenue),$guidanceCommonMargin)

$results=[ordered]@{}
foreach($o in $outcomes){
    $base=Run-Outcome $o $r $false $false
    $noBorrow=Run-Outcome $o $r $true $false
    $lowRate=Run-Outcome $o ($r-(D '0.01')) $false $false
    $highRate=Run-Outcome $o ($r+(D '0.01')) $false $false
    $preFade=Run-Outcome $o $r $false $true
    $results[$o.Id]=[pscustomobject]@{Outcome=$o;Base=$base;NoBorrow=$noBorrow;LowRate=$lowRate;HighRate=$highRate;PreFade=$preFade}
    Write-Output ''
    Write-Output ("=== {0} {1} ===" -f $o.Id,$o.Name)
    Write-Output 'INCOME'
    Write-Output 'P|End|CCB|CIB|AWM|Corp|Recon|Revenue|Expense|Provision|OtherLoss|DebtInterest|Tax|CommonNI|Margin|SBC'
    foreach($x in $base.Rows){
        Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}' -f $x.Period,$x.EndDate,(F $x.CCB),(F $x.CIB),(F $x.AWM),(F $x.Corporate),(F $x.Reconciliation),(F $x.Revenue),(F $x.Expense),(F $x.Provision),(F $x.OtherLoss),(F $x.DebtInterest),(F $x.Tax),(F $x.CommonNI),(P $x.CommonMargin),(F $x.SBC))
    }
    Write-Output 'CASH_AND_BALANCE_SHEET'
    Write-Output 'P|End|DA|Capex|WC|OtherInv|NetBorrow|OwnerCash|OCFMargin|Assets|OpLiab|Debt|Equity|IC|DF|PV'
    foreach($x in $base.Rows){
        Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}' -f $x.Period,$x.EndDate,(F $x.DA),(F $x.Capex),(F $x.WC),(F $x.OtherInvestment),(F $x.NetBorrowing),(F $x.OwnerCash),(P $x.OwnerCashMargin),(F $x.Assets),(F $x.OperatingLiabilities),(F $x.Debt),(F $x.Equity),(F $x.InvestedCapital),('{0:N6}' -f $x.DiscountFactor),(F $x.PV))
    }
    Write-Output ('Terminal: revenue11 {0}; margin {1:P4}; DA {2}; capex {3}; WC {4}; net investment {5}; borrowing {6}; owner cash {7}; reinvestment rate {8:P4}; RONC {9:P4}; BS return {10:P4}' -f (F $base.Revenue11),($base.CommonNI11/$base.Revenue11),(F $base.DA11),(F $base.Capex11),(F $base.WC11),(F $base.Investment11),(F $base.Borrow11),(F $base.OwnerCash11),$base.ReinvestmentRate,$base.RONC,$base.BalanceSheetReturn)
    Write-Output ('Value: explicit PV {0}; terminal PV {1}; total {2}; per share ${3:N2}; no-borrow ${4:N2}; r-100bp ${5:N2}; r+100bp ${6:N2}; period-5 terminal ratios ${7:N2}' -f (F $base.PVExplicit),(F $base.PVTerminal),(F $base.Value),$base.PerShare,$noBorrow.PerShare,$lowRate.PerShare,$highRate.PerShare,$preFade.PerShare)
}

$weighted=D '0'
foreach($o in $outcomes){ $weighted += $o.Probability*$results[$o.Id].Base.PerShare }
# O7 Resolution Event: zero pre-event common receipts and zero common recovery.
$p7=D '0.005'; $v7=D '0'; $weighted += $p7*$v7
Write-Output ''
Write-Output ('Weighted scenario value per share: ${0:N2}' -f $weighted)
foreach($o in $outcomes){Write-Output ('{0}|{1}|{2:P3}|${3:N2}' -f $o.Id,$o.Name,$o.Probability,$results[$o.Id].Base.PerShare)}
Write-Output ('O7|Resolution Event|{0:P3}|${1:N2}' -f $p7,$v7)
