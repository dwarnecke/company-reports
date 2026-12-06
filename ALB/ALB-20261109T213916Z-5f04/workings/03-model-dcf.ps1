$ErrorActionPreference = 'Stop'

# Albemarle (ALB) ten-period equity DCF by weigh-stage outcome.
# All monetary amounts are USD millions unless stated otherwise.
# Volumes are kt LCE; lithium prices are USD/kg LCE; probabilities and rates are decimals.

Write-Output 'DECIMAL TEST'
$decimalTest = [decimal]'0.1' + [decimal]'0.2'
if ($decimalTest -ne [decimal]'0.3') { throw 'Decimal arithmetic test failed.' }
Write-Output ("0.1 + 0.2 = {0}" -f $decimalTest)

function DA([string[]]$values) {
    $result = @()
    foreach ($value in $values) { $result += [decimal]$value }
    return $result
}

function Sum-Decimal($items) {
    [decimal]$total = 0
    foreach ($item in $items) { $total += [decimal]$item }
    return $total
}

$valuationDate = [datetime]'2026-11-09'
$treasury10Y = [decimal]'0.0488' # U.S. Treasury, 2026-11-09 nominal 10-year par yield
$impliedERP = [decimal]'0.0420'  # Damodaran, 2026-10-01 TTM adjusted-payout implied ERP
$r = $treasury10Y + $impliedERP
$shares = [decimal]'137.136849'
$excessAssets = [decimal]'1345.999'

# 2026-09-30 operating balance sheet. Excess cash is excluded from invested capital.
$openingDebt = [decimal]'1881.352'
$openingEquity = [decimal]'10533.854'
$openingInvestedCapital = $openingDebt + $openingEquity - $excessAssets
$openingPPE = [decimal]'8383.981'
$openingNWC = [decimal]'502.603' # AR + other receivables + inventory - AP - accrued - current deferred revenue
$openingOtherIC = $openingInvestedCapital - $openingPPE - $openingNWC
$L = $openingDebt / $openingInvestedCapital
$depreciationRate = [decimal]'0.078'
$preferredDividendP1 = [decimal]'51.000' # valuation date through mandatory conversion on 2027-03-01
$stubAdjustment = [decimal]'0' # no unaudited 2026-10-01 to 2026-11-09 cash estimate is added

Write-Output ''
Write-Output 'CONSTANTS'
Write-Output ("Treasury10Y={0:P4}; ERP={1:P4}; r={2:P4}; shares={3:N6}; excess assets={4:N3}" -f $treasury10Y,$impliedERP,$r,$shares,$excessAssets)
Write-Output ("Invested capital={0:N3} = debt {1:N3} + equity {2:N3} - excess assets {3:N3}; L={4:P6}" -f $openingInvestedCapital,$openingDebt,$openingEquity,$excessAssets,$L)
Write-Output ("Opening PPE={0:N3}; opening NWC={1:N3}; opening other operating IC={2:N3}" -f $openingPPE,$openingNWC,$openingOtherIC)

# Period-1 comparison benchmarks from Q3 results and FY2026 guidance.
[decimal]$q3Revenue = [decimal]'1553.097'
[decimal]$q3AdjustedEbitda = [decimal]'645.510'
[decimal]$q3Capex = [decimal]'80.374'
[decimal]$q3DandA = [decimal]'168.404'
[decimal]$q3AnnualRevenue = $q3Revenue * [decimal]4
[decimal]$q3AdjustedEbitdaMargin = $q3AdjustedEbitda / $q3Revenue
[decimal]$q3AnnualCapex = $q3Capex * [decimal]4
[decimal]$q3AnnualDandA = $q3DandA * [decimal]4
[decimal]$guidanceRevenueMid = ([decimal]'5700' + [decimal]'6000') / [decimal]2
[decimal]$guidanceEbitdaMid = ([decimal]'2400' + [decimal]'2600') / [decimal]2
[decimal]$guidanceEbitdaMarginMid = $guidanceEbitdaMid / $guidanceRevenueMid
Write-Output ("P1 benchmarks: FY2026 `$20/kg guidance revenue midpoint={0:N3}; EBITDA midpoint={1:N3}; margin={2:P3}; capex=300-350; D&A=660-680" -f $guidanceRevenueMid,$guidanceEbitdaMid,$guidanceEbitdaMarginMid)
Write-Output ("P1 benchmarks: Q3 annualized revenue={0:N3}; adjusted EBITDA margin={1:P3}; capex={2:N3}; D&A={3:N3}; actual tax rate=16.4%" -f $q3AnnualRevenue,$q3AdjustedEbitdaMargin,$q3AnnualCapex,$q3AnnualDandA)

# Interest rate paid on opening debt in each period. The path reflects current
# guidance and refinancing of the 2028 notes into the current rate environment.
$interestRates = DA @('0.065','0.063','0.062','0.061','0.060','0.060','0.060','0.060','0.060','0.060')

function New-OutcomeInput {
    param(
        [string]$ID,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$TerminalGrowth,
        [decimal[]]$ESVolume,
        [decimal[]]$ESPrice,
        [decimal[]]$ESMix,
        [decimal[]]$SpecRevenue,
        [decimal[]]$OtherRevenue,
        [decimal[]]$ESEbitdaMargin,
        [decimal[]]$SpecEbitdaMargin,
        [decimal[]]$CorporateEbitda,
        [decimal[]]$Capex,
        [decimal[]]$NWCRatio,
        [decimal[]]$OtherReinvestment,
        [decimal[]]$TaxRate,
        [decimal[]]$Impairment,
        [decimal[]]$SpecialReceipt,
        [int[]]$ForcedDebtPayoff,
        [int]$RestructurePeriod
    )
    return [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth;
        ESVolume=$ESVolume; ESPrice=$ESPrice; ESMix=$ESMix; SpecRevenue=$SpecRevenue;
        OtherRevenue=$OtherRevenue; ESEbitdaMargin=$ESEbitdaMargin;
        SpecEbitdaMargin=$SpecEbitdaMargin; CorporateEbitda=$CorporateEbitda;
        Capex=$Capex; NWCRatio=$NWCRatio; OtherReinvestment=$OtherReinvestment;
        TaxRate=$TaxRate; Impairment=$Impairment; SpecialReceipt=$SpecialReceipt;
        ForcedDebtPayoff=$ForcedDebtPayoff; RestructurePeriod=$RestructurePeriod
    }
}

$zeroReceipts = DA @('0','0','0','0','0','0','0','0','0','0')
$noPayoff = @(0,0,0,0,0,0,0,0,0,0)

$inputs = @()
$inputs += New-OutcomeInput -ID 'O1' -Name 'Resource expansion' -Probability ([decimal]'0.29') -TerminalGrowth ([decimal]'0.025') `
    -ESVolume (DA @('248','255','265','285','305','320','330','339','347','355')) `
    -ESPrice (DA @('16.50','15.50','15.75','16.00','16.25','16.50','16.70','16.85','17.00','17.15')) `
    -ESMix (DA @('0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90')) `
    -SpecRevenue (DA @('1550','1612','1676','1735','1787','1841','1893','1944','1995','2045')) `
    -OtherRevenue (DA @('50','50','51','52','53','54','55','56','57','58')) `
    -ESEbitdaMargin (DA @('0.390','0.370','0.385','0.405','0.430','0.445','0.450','0.450','0.445','0.440')) `
    -SpecEbitdaMargin (DA @('0.240','0.240','0.235','0.232','0.230','0.228','0.226','0.224','0.222','0.220')) `
    -CorporateEbitda (DA @('-40','-40','-40','-41','-41','-42','-42','-43','-43','-44')) `
    -Capex (DA @('425','500','700','900','800','650','700','775','850','925')) `
    -NWCRatio (DA @('0.085','0.088','0.090','0.092','0.092','0.090','0.089','0.088','0.087','0.086')) `
    -OtherReinvestment (DA @('75','75','100','125','100','75','75','75','75','75')) `
    -TaxRate (DA @('0.18','0.18','0.18','0.19','0.19','0.20','0.20','0.20','0.20','0.20')) `
    -Impairment (DA @('0','0','0','0','0','0','0','0','0','0')) -SpecialReceipt $zeroReceipts -ForcedDebtPayoff $noPayoff -RestructurePeriod 0

$inputs += New-OutcomeInput -ID 'O2' -Name 'Core harvest' -Probability ([decimal]'0.43') -TerminalGrowth ([decimal]'0.025') `
    -ESVolume (DA @('248','250','252','254','256','258','260','262','264','266')) `
    -ESPrice (DA @('15.00','14.50','14.75','15.00','15.20','15.40','15.60','15.80','16.00','16.20')) `
    -ESMix (DA @('0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90')) `
    -SpecRevenue (DA @('1530','1576','1623','1668','1713','1756','1798','1841','1883','1925')) `
    -OtherRevenue (DA @('50','50','51','52','53','54','55','56','57','58')) `
    -ESEbitdaMargin (DA @('0.360','0.335','0.345','0.355','0.362','0.368','0.372','0.374','0.372','0.370')) `
    -SpecEbitdaMargin (DA @('0.240','0.238','0.235','0.232','0.230','0.228','0.226','0.224','0.222','0.220')) `
    -CorporateEbitda (DA @('-40','-40','-40','-41','-41','-42','-42','-43','-43','-44')) `
    -Capex (DA @('360','390','450','525','600','650','675','700','725','750')) `
    -NWCRatio (DA @('0.080','0.080','0.081','0.081','0.082','0.082','0.083','0.083','0.084','0.084')) `
    -OtherReinvestment (DA @('75','50','50','50','50','50','50','50','50','50')) `
    -TaxRate (DA @('0.18','0.18','0.18','0.19','0.19','0.20','0.20','0.20','0.20','0.20')) `
    -Impairment (DA @('0','0','0','0','0','0','0','0','0','0')) -SpecialReceipt $zeroReceipts -ForcedDebtPayoff $noPayoff -RestructurePeriod 0

$inputs += New-OutcomeInput -ID 'O3' -Name 'Conversion retreat' -Probability ([decimal]'0.18') -TerminalGrowth ([decimal]'0.015') `
    -ESVolume (DA @('225','205','200','202','204','206','208','210','212','214')) `
    -ESPrice (DA @('14.00','12.50','13.00','13.40','13.70','14.00','14.25','14.50','14.75','15.00')) `
    -ESMix (DA @('0.88','0.86','0.86','0.86','0.86','0.86','0.86','0.86','0.86','0.86')) `
    -SpecRevenue (DA @('1480','1502','1525','1548','1571','1595','1619','1643','1668','1693')) `
    -OtherRevenue (DA @('50','45','45','46','47','48','49','50','51','52')) `
    -ESEbitdaMargin (DA @('0.300','0.220','0.245','0.265','0.280','0.290','0.295','0.300','0.300','0.300')) `
    -SpecEbitdaMargin (DA @('0.225','0.220','0.220','0.220','0.218','0.216','0.214','0.212','0.210','0.208')) `
    -CorporateEbitda (DA @('-50','-55','-50','-48','-47','-46','-46','-45','-45','-45')) `
    -Capex (DA @('300','250','300','400','500','575','625','675','700','700')) `
    -NWCRatio (DA @('0.090','0.090','0.085','0.082','0.080','0.080','0.080','0.080','0.080','0.080')) `
    -OtherReinvestment (DA @('750','450','250','125','100','75','50','50','50','50')) `
    -TaxRate (DA @('0.17','0.17','0.17','0.18','0.18','0.19','0.19','0.20','0.20','0.20')) `
    -Impairment (DA @('0','500','300','0','0','0','0','0','0','0')) -SpecialReceipt $zeroReceipts -ForcedDebtPayoff $noPayoff -RestructurePeriod 0

# O4 transaction receipt: capitalize normalized Year-4 Specialties owner cash,
# then apply a judgmental tax, separation and execution haircut.
[decimal]$o4SpecRevenueBase = [decimal]'1623'
[decimal]$o4SpecEbitdaMargin = [decimal]'0.235'
[decimal]$o4SpecDandARatio = [decimal]'0.070'
[decimal]$o4SpecCapex = [decimal]'100'
[decimal]$o4SpecWCInvestment = [decimal]'5'
[decimal]$o4SpecOtherReinvestment = [decimal]'10'
[decimal]$o4SpecTaxRate = [decimal]'0.20'
[decimal]$o4SpecOwnerCash = (($o4SpecRevenueBase * $o4SpecEbitdaMargin - $o4SpecRevenueBase * $o4SpecDandARatio) * ([decimal]1 - $o4SpecTaxRate)) + ($o4SpecRevenueBase * $o4SpecDandARatio) - $o4SpecCapex - $o4SpecWCInvestment - $o4SpecOtherReinvestment
[decimal]$o4SpecForwardOwnerCash = $o4SpecOwnerCash * ([decimal]1 + [decimal]'0.02')
[decimal]$o4SpecGrossGoingConcern = $o4SpecForwardOwnerCash / ($r - [decimal]'0.02')
[decimal]$o4SpecNetReceipt = [decimal]'2600'
[decimal]$o4SpecHaircut = [decimal]1 - ($o4SpecNetReceipt / $o4SpecGrossGoingConcern)
Write-Output ("O4 receipt bridge: normalized owner cash={0:N3}; forward owner cash={1:N3}; gross going-concern value={2:N3}; haircut={3:P3}; net receipt={4:N3}" -f $o4SpecOwnerCash,$o4SpecForwardOwnerCash,$o4SpecGrossGoingConcern,$o4SpecHaircut,$o4SpecNetReceipt)
$o4Receipts = DA @('0','0','2600','0','0','0','0','0','0','0')
$o4Payoff = @(0,0,1,0,0,0,0,0,0,0)
$inputs += New-OutcomeInput -ID 'O4' -Name 'Portfolio transaction' -Probability ([decimal]'0.08') -TerminalGrowth ([decimal]'0.020') `
    -ESVolume (DA @('248','250','252','254','256','258','260','262','264','266')) `
    -ESPrice (DA @('15.00','14.75','15.00','15.20','15.40','15.60','15.80','16.00','16.20','16.40')) `
    -ESMix (DA @('0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90')) `
    -SpecRevenue (DA @('1530','1576','1623','0','0','0','0','0','0','0')) `
    -OtherRevenue (DA @('50','50','20','20','20','21','21','22','22','23')) `
    -ESEbitdaMargin (DA @('0.360','0.340','0.350','0.360','0.368','0.375','0.380','0.382','0.380','0.378')) `
    -SpecEbitdaMargin (DA @('0.240','0.238','0.235','0','0','0','0','0','0','0')) `
    -CorporateEbitda (DA @('-40','-40','-100','-60','-58','-56','-54','-52','-50','-50')) `
    -Capex (DA @('360','390','470','350','425','500','550','600','650','700')) `
    -NWCRatio (DA @('0.080','0.080','0.081','0.070','0.070','0.071','0.071','0.072','0.072','0.073')) `
    -OtherReinvestment (DA @('75','30','175','30','50','50','50','50','50','50')) `
    -TaxRate (DA @('0.18','0.18','0.20','0.19','0.19','0.20','0.20','0.20','0.20','0.20')) `
    -Impairment (DA @('0','0','0','0','0','0','0','0','0','0')) -SpecialReceipt $o4Receipts -ForcedDebtPayoff $o4Payoff -RestructurePeriod 0

$inputs += New-OutcomeInput -ID 'O5' -Name 'Financial restructuring' -Probability ([decimal]'0.02') -TerminalGrowth ([decimal]'0') `
    -ESVolume (DA @('210','175','0','0','0','0','0','0','0','0')) `
    -ESPrice (DA @('11.00','9.00','0','0','0','0','0','0','0','0')) `
    -ESMix (DA @('0.86','0.82','0','0','0','0','0','0','0','0')) `
    -SpecRevenue (DA @('1400','1200','0','0','0','0','0','0','0','0')) `
    -OtherRevenue (DA @('40','20','0','0','0','0','0','0','0','0')) `
    -ESEbitdaMargin (DA @('0.120','0.020','0','0','0','0','0','0','0','0')) `
    -SpecEbitdaMargin (DA @('0.120','0.080','0','0','0','0','0','0','0','0')) `
    -CorporateEbitda (DA @('-100','-120','0','0','0','0','0','0','0','0')) `
    -Capex (DA @('180','100','0','0','0','0','0','0','0','0')) `
    -NWCRatio (DA @('0.143','0.167','0','0','0','0','0','0','0','0')) `
    -OtherReinvestment (DA @('600','900','0','0','0','0','0','0','0','0')) `
    -TaxRate (DA @('0','0','0','0','0','0','0','0','0','0')) `
    -Impairment (DA @('0','1200','0','0','0','0','0','0','0','0')) -SpecialReceipt $zeroReceipts -ForcedDebtPayoff $noPayoff -RestructurePeriod 2

function Get-OutcomeModel {
    param($Spec)
    $rows = @()
    [decimal]$debt = $openingDebt
    [decimal]$ppe = $openingPPE
    [decimal]$nwc = $openingNWC
    [decimal]$otherIC = $openingOtherIC
    [decimal]$discountFactor = 1
    [decimal]$pvCash = 0
    [decimal]$pvNoBorrowCash = 0
    [decimal]$constantDebt = $openingDebt

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $endDate = $valuationDate.AddYears($period)
        if ($Spec.RestructurePeriod -gt 0 -and $period -gt $Spec.RestructurePeriod) {
            $row = [pscustomobject]@{ Period=$period; EndDate=$endDate; ESVolume=[decimal]0; ESPrice=[decimal]0; ESRevenue=[decimal]0; SpecRevenue=[decimal]0; OtherRevenue=[decimal]0; Revenue=[decimal]0; ESEbitda=[decimal]0; SpecEbitda=[decimal]0; EBITDA=[decimal]0; DandA=[decimal]0; EBIT=[decimal]0; Interest=[decimal]0; Pretax=[decimal]0; Tax=[decimal]0; CommonNI=[decimal]0; SBC=[decimal]0; Capex=[decimal]0; WCInvestment=[decimal]0; OtherReinvestment=[decimal]0; NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0; SpecialReceipt=[decimal]0; TotalEquityCash=[decimal]0; DebtEnd=$debt; PPEEnd=$ppe; NWCEnd=$nwc; OtherICEnd=$otherIC; ICEnd=($ppe+$nwc+$otherIC); NOPAT=[decimal]0; DiscountFactor=$discountFactor; PVCash=[decimal]0; NoBorrowOwnerCash=[decimal]0; PVNoBorrow=[decimal]0 }
            $rows += $row
            continue
        }

        [decimal]$esRevenue = $Spec.ESVolume[$i] * $Spec.ESPrice[$i] * $Spec.ESMix[$i]
        [decimal]$specRevenue = $Spec.SpecRevenue[$i]
        [decimal]$otherRevenue = $Spec.OtherRevenue[$i]
        [decimal]$revenue = $esRevenue + $specRevenue + $otherRevenue
        [decimal]$esEbitda = $esRevenue * $Spec.ESEbitdaMargin[$i]
        [decimal]$specEbitda = $specRevenue * $Spec.SpecEbitdaMargin[$i]
        [decimal]$ebitda = $esEbitda + $specEbitda + $Spec.CorporateEbitda[$i]
        [decimal]$danda = $ppe * $depreciationRate
        [decimal]$ebit = $ebitda - $danda
        [decimal]$interest = $debt * $interestRates[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $Spec.TaxRate[$i] }
        [decimal]$preferredDividend = 0
        if ($period -eq 1) { $preferredDividend = $preferredDividendP1 }
        [decimal]$commonNI = $pretax - $tax - $preferredDividend
        [decimal]$sbc = $revenue * [decimal]'0.006'
        [decimal]$nwcEnd = $revenue * $Spec.NWCRatio[$i]
        [decimal]$wcInvestment = $nwcEnd - $nwc
        [decimal]$otherReinvestment = $Spec.OtherReinvestment[$i]
        [decimal]$netInvestment = $Spec.Capex[$i] - $danda + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment

        # O5: lenders provide no incremental capital in the representative distress path.
        if ($Spec.ID -eq 'O5') { $netBorrowing = 0 }
        # O4: the Specialties sale at P3 repays all then-outstanding debt, consistent
        # with the use of 2026 divestiture proceeds for debt reduction.
        if ($Spec.ForcedDebtPayoff[$i] -eq 1) { $netBorrowing = -$debt }
        if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }

        [decimal]$ownerCash = $commonNI + $danda - $Spec.Capex[$i] - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$totalEquityCash = $ownerCash + $Spec.SpecialReceipt[$i]
        $discountFactor = $discountFactor * ([decimal]1 + $r)
        [decimal]$pv = $totalEquityCash / $discountFactor
        $pvCash += $pv

        # Net-borrowing-zero sensitivity: debt stays at the opening balance and
        # interest is recomputed on that balance; operating assumptions are unchanged.
        [decimal]$noBorrowInterest = $constantDebt * $interestRates[$i]
        [decimal]$noBorrowPretax = $ebit - $noBorrowInterest
        [decimal]$noBorrowTax = 0
        if ($noBorrowPretax -gt 0) { $noBorrowTax = $noBorrowPretax * $Spec.TaxRate[$i] }
        [decimal]$noBorrowNI = $noBorrowPretax - $noBorrowTax - $preferredDividend
        [decimal]$noBorrowOwnerCash = $noBorrowNI + $danda - $Spec.Capex[$i] - $wcInvestment - $otherReinvestment
        [decimal]$pvNoBorrow = ($noBorrowOwnerCash + $Spec.SpecialReceipt[$i]) / $discountFactor
        $pvNoBorrowCash += $pvNoBorrow

        [decimal]$ppeEnd = $ppe + $Spec.Capex[$i] - $danda - $Spec.Impairment[$i]
        if ($ppeEnd -lt 0) { $ppeEnd = 0 }
        [decimal]$otherICEnd = $otherIC + $otherReinvestment
        [decimal]$debtEnd = $debt + $netBorrowing
        [decimal]$nopat = $ebit
        if ($ebit -gt 0) { $nopat = $ebit * ([decimal]1 - $Spec.TaxRate[$i]) }

        $row = [pscustomobject]@{
            Period=$period; EndDate=$endDate; ESVolume=$Spec.ESVolume[$i]; ESPrice=$Spec.ESPrice[$i]; ESRevenue=$esRevenue; SpecRevenue=$specRevenue; OtherRevenue=$otherRevenue; Revenue=$revenue; ESEbitda=$esEbitda; SpecEbitda=$specEbitda; EBITDA=$ebitda; DandA=$danda; EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; CommonNI=$commonNI; SBC=$sbc; Capex=$Spec.Capex[$i]; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; SpecialReceipt=$Spec.SpecialReceipt[$i]; TotalEquityCash=$totalEquityCash; DebtEnd=$debtEnd; PPEEnd=$ppeEnd; NWCEnd=$nwcEnd; OtherICEnd=$otherICEnd; ICEnd=($ppeEnd+$nwcEnd+$otherICEnd); NOPAT=$nopat; DiscountFactor=$discountFactor; PVCash=$pv; NoBorrowOwnerCash=$noBorrowOwnerCash; PVNoBorrow=$pvNoBorrow
        }
        $rows += $row
        $debt = $debtEnd; $ppe = $ppeEnd; $nwc = $nwcEnd; $otherIC = $otherICEnd
    }

    [decimal]$terminalCash = 0
    [decimal]$terminalNoBorrowCash = 0
    [decimal]$terminalValue = 0
    [decimal]$terminalNoBorrowValue = 0
    [decimal]$terminalRevenue = 0
    [decimal]$terminalEbitda = 0
    [decimal]$terminalDandA = 0
    [decimal]$terminalCapex = 0
    [decimal]$terminalWCInvestment = 0
    [decimal]$terminalOtherReinvestment = 0
    [decimal]$terminalNetInvestment = 0
    [decimal]$terminalNetBorrowing = 0
    [decimal]$terminalNOPAT = 0
    [decimal]$terminalReinvestmentRate = 0
    [decimal]$terminalRONIC = 0
    [decimal]$balanceRONIC = 0
    [decimal]$preFadePerShare = 0

    if ($Spec.RestructurePeriod -eq 0) {
        $last = $rows[9]
        $preFade = $rows[4]
        [decimal]$g = $Spec.TerminalGrowth
        [decimal]$esRevenue11 = $last.ESRevenue * ([decimal]1 + $g)
        [decimal]$specRevenue11 = $last.SpecRevenue * ([decimal]1 + $g)
        [decimal]$otherRevenue11 = $last.OtherRevenue * ([decimal]1 + $g)
        $terminalRevenue = $esRevenue11 + $specRevenue11 + $otherRevenue11
        $terminalEbitda = $esRevenue11 * $Spec.ESEbitdaMargin[9] + $specRevenue11 * $Spec.SpecEbitdaMargin[9] + $Spec.CorporateEbitda[9] * ([decimal]1 + $g)
        # Stable terminal D&A/revenue ratio: period-10 D&A grows with revenue.
        $terminalDandA = $last.DandA * ([decimal]1 + $g)
        [decimal]$terminalEBIT = $terminalEbitda - $terminalDandA
        [decimal]$terminalInterest = $last.DebtEnd * $interestRates[9]
        [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
        [decimal]$terminalTax = 0
        if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $Spec.TaxRate[9] }
        [decimal]$terminalNI = $terminalPretax - $terminalTax
        $terminalWCInvestment = $last.NWCEnd * $g
        $terminalOtherReinvestment = $last.OtherICEnd * $g
        [decimal]$terminalFixedNetInvestment = $last.PPEEnd * $g
        $terminalCapex = $terminalDandA + $terminalFixedNetInvestment
        $terminalNetInvestment = $terminalFixedNetInvestment + $terminalWCInvestment + $terminalOtherReinvestment
        $terminalNetBorrowing = $L * $terminalNetInvestment
        $terminalCash = $terminalNI + $terminalDandA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
        [decimal]$terminalNoBorrowInterest = $openingDebt * $interestRates[9]
        [decimal]$terminalNoBorrowPretax = $terminalEBIT - $terminalNoBorrowInterest
        [decimal]$terminalNoBorrowTax = 0
        if ($terminalNoBorrowPretax -gt 0) { $terminalNoBorrowTax = $terminalNoBorrowPretax * $Spec.TaxRate[9] }
        [decimal]$terminalNoBorrowNI = $terminalNoBorrowPretax - $terminalNoBorrowTax
        $terminalNoBorrowCash = $terminalNoBorrowNI + $terminalDandA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment
        $terminalValue = $terminalCash / ($r - $g)
        $terminalNoBorrowValue = $terminalNoBorrowCash / ($r - $g)
        $terminalNOPAT = $terminalEBIT
        if ($terminalEBIT -gt 0) { $terminalNOPAT = $terminalEBIT * ([decimal]1 - $Spec.TaxRate[9]) }
        if ($terminalNOPAT -ne 0) { $terminalReinvestmentRate = $terminalNetInvestment / $terminalNOPAT }
        if ($terminalReinvestmentRate -ne 0) { $terminalRONIC = $g / $terminalReinvestmentRate }
        [decimal]$deltaIC = $terminalNetInvestment
        if ($deltaIC -ne 0) { $balanceRONIC = ($terminalNOPAT - $last.NOPAT) / $deltaIC }

        # Pre-fade sensitivity: keep P5 EBITDA and invested-capital/revenue ratios
        # in the terminal year while leaving P1-P10 cash flows unchanged.
        [decimal]$preFadeEbitdaMargin = $preFade.EBITDA / $preFade.Revenue
        [decimal]$preFadeICRatio = $preFade.ICEnd / $preFade.Revenue
        [decimal]$preFadeDandARatio = $preFade.DandA / $preFade.Revenue
        [decimal]$preFadeEbitda11 = $terminalRevenue * $preFadeEbitdaMargin
        [decimal]$preFadeDandA11 = $terminalRevenue * $preFadeDandARatio
        [decimal]$preFadeEBIT11 = $preFadeEbitda11 - $preFadeDandA11
        [decimal]$preFadePretax11 = $preFadeEBIT11 - $terminalInterest
        [decimal]$preFadeTax11 = 0
        if ($preFadePretax11 -gt 0) { $preFadeTax11 = $preFadePretax11 * $Spec.TaxRate[9] }
        [decimal]$preFadeNI11 = $preFadePretax11 - $preFadeTax11
        [decimal]$preFadeNetInvestment11 = $terminalRevenue * $preFadeICRatio * $g
        [decimal]$preFadeFCFE11 = $preFadeNI11 - ([decimal]1 - $L) * $preFadeNetInvestment11
        [decimal]$preFadeTV = $preFadeFCFE11 / ($r - $g)
        [decimal]$preFadeEquity = $pvCash + $preFadeTV / $rows[9].DiscountFactor + $excessAssets + $stubAdjustment
        $preFadePerShare = $preFadeEquity / $shares
    }

    [decimal]$pvTerminal = 0
    [decimal]$pvNoBorrowTerminal = 0
    if ($Spec.RestructurePeriod -eq 0) {
        $pvTerminal = $terminalValue / $rows[9].DiscountFactor
        $pvNoBorrowTerminal = $terminalNoBorrowValue / $rows[9].DiscountFactor
    }
    [decimal]$unflooredEquity = $pvCash + $pvTerminal + $excessAssets + $stubAdjustment
    [decimal]$equity = $unflooredEquity
    if ($equity -lt 0) { $equity = 0 }
    [decimal]$perShare = $equity / $shares
    [decimal]$unflooredPerShare = $unflooredEquity / $shares
    [decimal]$noBorrowEquity = $pvNoBorrowCash + $pvNoBorrowTerminal + $excessAssets + $stubAdjustment
    if ($noBorrowEquity -lt 0) { $noBorrowEquity = 0 }
    [decimal]$noBorrowPerShare = $noBorrowEquity / $shares

    # Distress mechanism: no cash is distributed before P2 and common recovery is
    # zero. Negative owner funding consumes excess assets; report the lower of the
    # schedule value and zero, with the common floor at zero.
    if ($Spec.ID -eq 'O5') {
        $unflooredEquity = $pvCash + $excessAssets
        $unflooredPerShare = $unflooredEquity / $shares
        $equity = 0; $perShare = 0; $noBorrowEquity = 0; $noBorrowPerShare = 0
    }

    function Get-ValueAtRate([decimal]$testRate) {
        [decimal]$factor = 1
        [decimal]$pv = 0
        foreach ($row in $rows) {
            $factor *= ([decimal]1 + $testRate)
            $pv += $row.TotalEquityCash / $factor
        }
        if ($Spec.RestructurePeriod -eq 0) {
            $pv += ($terminalCash / ($testRate - $Spec.TerminalGrowth)) / $factor
            $pv += $excessAssets
            $value = $pv / $shares
            if ($value -lt 0) { return [decimal]0 }
            return $value
        }
        return [decimal]0
    }

    $lowRateValue = Get-ValueAtRate ($r - [decimal]'0.01')
    $highRateValue = Get-ValueAtRate ($r + [decimal]'0.01')

    return [pscustomobject]@{
        Input=$Spec; Rows=$rows; PVCash=$pvCash; PVTerminal=$pvTerminal; TerminalCash=$terminalCash; TerminalValue=$terminalValue; TerminalRevenue=$terminalRevenue; TerminalEbitda=$terminalEbitda; TerminalDandA=$terminalDandA; TerminalCapex=$terminalCapex; TerminalWCInvestment=$terminalWCInvestment; TerminalOtherReinvestment=$terminalOtherReinvestment; TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing; TerminalNOPAT=$terminalNOPAT; TerminalReinvestmentRate=$terminalReinvestmentRate; TerminalRONIC=$terminalRONIC; BalanceRONIC=$balanceRONIC; UnflooredEquity=$unflooredEquity; UnflooredPerShare=$unflooredPerShare; EquityValue=$equity; PerShare=$perShare; NoBorrowPerShare=$noBorrowPerShare; LowRatePerShare=$lowRateValue; HighRatePerShare=$highRateValue; PreFadePerShare=$preFadePerShare
    }
}

$models = @()
foreach ($outcomeSpec in $inputs) { $models += Get-OutcomeModel $outcomeSpec }

function Get-PartitionTests {
    param($Model)
    $testRows = @()
    for ($i = 0; $i -lt 10; $i++) {
        [int]$distress = 0; [decimal]$emergencyEquity = 0
        [decimal]$transactionShare = 0; [int]$transactionPass = 0
        [decimal]$newCapacity = 0; [int]$commercial = 0; [int]$positiveMonths = 0; [int]$expansionPass = 0
        [decimal]$closedCapacity = 0; [decimal]$closureCash = 0; [int]$retreatPass = 0
        switch ($Model.Input.ID) {
            'O1' {
                $newCapacity = (DA @('0','0','0','30','50','70','80','90','100','105'))[$i]
                if ($i -ge 3) { $commercial = 1 }
                if ($i -ge 4) { $positiveMonths = ($i - 3) * 12 }
                if (($newCapacity -ge 25) -and ($commercial -eq 1) -and ($positiveMonths -ge 12)) { $expansionPass = 1 }
            }
            'O3' {
                $closedCapacity = (DA @('0','25','25','25','25','25','25','25','25','25'))[$i]
                $closureCash = (DA @('500','800','950','1025','1075','1100','1100','1100','1100','1100'))[$i]
                if (($closedCapacity -ge 20) -or ($closureCash -ge 500)) { $retreatPass = 1 }
            }
            'O4' {
                if ($i -ge 2) { $transactionShare = [decimal]'0.35'; $transactionPass = 1 }
            }
            'O5' {
                if ($i -ge 1) {
                    $distress = 1; $emergencyEquity = [decimal]'0.25'
                    $closedCapacity = [decimal]'25'; $closureCash = [decimal]'900'; $retreatPass = 1
                }
            }
        }
        $testRows += [pscustomobject]@{Period=$i+1; EndDate=$valuationDate.AddYears($i+1); Distress=$distress; EmergencyEquity=$emergencyEquity; TransactionShare=$transactionShare; TransactionPass=$transactionPass; NewCapacity=$newCapacity; Commercial=$commercial; PositiveMonths=$positiveMonths; ExpansionPass=$expansionPass; ClosedCapacity=$closedCapacity; ClosureCash=$closureCash; RetreatPass=$retreatPass}
    }
    return $testRows
}

foreach ($model in $models) {
    Write-Output ''
    Write-Output ("===== {0} {1} =====" -f $model.Input.ID,$model.Input.Name)
    Write-Output 'P|End|ESVol|ESPrice|ESRev|SpecRev|OtherRev|Revenue|EBITDA|D&A|EBIT|Interest|Tax|CommonNI|SBC|Capex|WCInv|OtherReinv|NetBorrow|OwnerCash|Receipt|DebtEnd|PPEEnd|NWCEnd|OtherICEnd|ICEnd|PV'
    foreach ($row in $model.Rows) {
        Write-Output ("{0}|{1:yyyy-MM-dd}|{2:N1}|{3:N2}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N1}|{19:N1}|{20:N1}|{21:N1}|{22:N1}|{23:N1}|{24:N1}|{25:N1}|{26:N1}" -f $row.Period,$row.EndDate,$row.ESVolume,$row.ESPrice,$row.ESRevenue,$row.SpecRevenue,$row.OtherRevenue,$row.Revenue,$row.EBITDA,$row.DandA,$row.EBIT,$row.Interest,$row.Tax,$row.CommonNI,$row.SBC,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.SpecialReceipt,$row.DebtEnd,$row.PPEEnd,$row.NWCEnd,$row.OtherICEnd,$row.ICEnd,$row.PVCash)
    }
    Write-Output ("PV explicit={0:N3}; PV terminal={1:N3}; unfloored equity={2:N3}; per share={3:N2}; no-net-borrowing per share={4:N2}" -f $model.PVCash,$model.PVTerminal,$model.UnflooredEquity,$model.PerShare,$model.NoBorrowPerShare)
    Write-Output ("Rate sensitivity: r-100bp={0:N2}; r+100bp={1:N2}; P5-ratios-held terminal sensitivity={2:N2}" -f $model.LowRatePerShare,$model.HighRatePerShare,$model.PreFadePerShare)
    if ($model.Input.RestructurePeriod -eq 0) {
        Write-Output ("Terminal year: revenue={0:N3}; EBITDA={1:N3}; D&A={2:N3}; capex={3:N3}; WC investment={4:N3}; other reinvestment={5:N3}; net investment={6:N3}; net borrowing={7:N3}; owner cash={8:N3}" -f $model.TerminalRevenue,$model.TerminalEbitda,$model.TerminalDandA,$model.TerminalCapex,$model.TerminalWCInvestment,$model.TerminalOtherReinvestment,$model.TerminalNetInvestment,$model.TerminalNetBorrowing,$model.TerminalCash)
        Write-Output ("Terminal reinvestment rate={0:P2}; implied RONIC g/reinvestment={1:P2}; balance-sheet incremental RONIC={2:P2}" -f $model.TerminalReinvestmentRate,$model.TerminalRONIC,$model.BalanceRONIC)
    }
    Write-Output 'PARTITION TESTS'
    Write-Output 'P|End|Distress|EmergencyEquityPct|TransactionPct|TxPass|NewCapacityKt|Commercial|PositiveMonths|ExpansionPass|ClosedCapacityKt|ClosureCash|RetreatPass'
    foreach ($test in (Get-PartitionTests $model)) {
        Write-Output ("{0}|{1:yyyy-MM-dd}|{2}|{3:N1}|{4:N1}|{5}|{6:N1}|{7}|{8}|{9}|{10:N1}|{11:N1}|{12}" -f $test.Period,$test.EndDate,$test.Distress,($test.EmergencyEquity*100),($test.TransactionShare*100),$test.TransactionPass,$test.NewCapacity,$test.Commercial,$test.PositiveMonths,$test.ExpansionPass,$test.ClosedCapacity,$test.ClosureCash,$test.RetreatPass)
    }
}

[decimal]$weightedValue = 0
[decimal]$probabilityTotal = 0
foreach ($model in $models) { $weightedValue += $model.Input.Probability * $model.PerShare; $probabilityTotal += $model.Input.Probability }
Write-Output ''
Write-Output 'OUTCOME VALUES'
foreach ($model in $models) {
    Write-Output ("{0}|{1}|prob={2:N2}|perShare={3:N2}|weighted={4:N2}" -f $model.Input.ID,$model.Input.Name,$model.Input.Probability,$model.PerShare,($model.Input.Probability*$model.PerShare))
}
Write-Output ("Probability total={0:N10}" -f $probabilityTotal)
Write-Output ("Probability-weighted scenario value per share={0:N2}" -f $weightedValue)

Write-Output ''
Write-Output 'P1 ADOPTED AND OWNER-CASH MARGINS'
Write-Output 'ID|P1Revenue|P1EBITDAMargin|P1Capex|P1D&A|P1TaxRate|P1OwnerCashMargin|P5OwnerCashMargin|P10OwnerCashMargin'
foreach ($model in $models) {
    $p1 = $model.Rows[0]; $p5 = $model.Rows[4]; $p10 = $model.Rows[9]
    [decimal]$p1EbitdaMargin = 0; [decimal]$p1OwnerMargin = 0; [decimal]$p5OwnerMargin = 0; [decimal]$p10OwnerMargin = 0
    if ($p1.Revenue -ne 0) { $p1EbitdaMargin = $p1.EBITDA / $p1.Revenue; $p1OwnerMargin = $p1.OwnerCash / $p1.Revenue }
    if ($p5.Revenue -ne 0) { $p5OwnerMargin = $p5.OwnerCash / $p5.Revenue }
    if ($p10.Revenue -ne 0) { $p10OwnerMargin = $p10.OwnerCash / $p10.Revenue }
    Write-Output ("{0}|{1:N3}|{2:P3}|{3:N3}|{4:N3}|{5:P2}|{6:P3}|{7:P3}|{8:P3}" -f $model.Input.ID,$p1.Revenue,$p1EbitdaMargin,$p1.Capex,$p1.DandA,$model.Input.TaxRate[0],$p1OwnerMargin,$p5OwnerMargin,$p10OwnerMargin)
}

# The exact 365-day P1 is Nov. 10, 2026 through Nov. 9, 2027. Allocate its
# representative annual path over the unelapsed current-quarter stub, the three
# full guided 2027 quarters, and the elapsed part of Q4 2027.
$p1Components = @(
    [pscustomobject]@{Label='2026Q4 remaining'; Days=[decimal]52},
    [pscustomobject]@{Label='2027Q1'; Days=[decimal]90},
    [pscustomobject]@{Label='2027Q2'; Days=[decimal]91},
    [pscustomobject]@{Label='2027Q3'; Days=[decimal]92},
    [pscustomobject]@{Label='2027Q4 through Nov-09'; Days=[decimal]40}
)
Write-Output ''
Write-Output 'P1 COMPONENT BUILD'
Write-Output 'ID|Component|Days|ESVolume|Revenue|Capex|D&A'
foreach ($model in $models) {
    $p1 = $model.Rows[0]
    foreach ($component in $p1Components) {
        [decimal]$weight = $component.Days / [decimal]365
        Write-Output ("{0}|{1}|{2:N0}|{3:N3}|{4:N3}|{5:N3}|{6:N3}" -f $model.Input.ID,$component.Label,$component.Days,($p1.ESVolume*$weight),($p1.Revenue*$weight),($p1.Capex*$weight),($p1.DandA*$weight))
    }
}
