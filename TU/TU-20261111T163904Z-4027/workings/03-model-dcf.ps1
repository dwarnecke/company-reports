# TELUS Corporation (TU) model-stage DCF
# All monetary amounts are CAD millions unless stated otherwise.
# Ratios are decimals. The script uses decimal arithmetic throughout, including
# discount-factor construction; dates and primary-source locators are in the
# accompanying model-stage document.

$ErrorActionPreference = 'Stop'

function D([string]$value) { [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function A([string[]]$values) { @($values | ForEach-Object { D $_ }) }
function F([decimal]$value, [int]$decimals = 1) { $value.ToString("N$decimals", [Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$value, [int]$decimals = 1) { ($value * (D '100')).ToString("N$decimals", [Globalization.CultureInfo]::InvariantCulture) + '%' }
function Assert-Close([string]$name, [decimal]$actual, [decimal]$expected, [decimal]$tolerance) {
    [decimal]$difference = $actual - $expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $tolerance) { throw "$name failed: actual=$actual expected=$expected" }
}

# Required arithmetic sanity check.
$known = (D '2') + (D '3')
Assert-Close 'Known 2 + 3 test' $known (D '5') (D '0')

# Common valuation constants.
$treasury10y = D '0.0498'       # U.S. Treasury, 2026-11-10
$impliedERP = D '0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10y + $impliedERP
Assert-Close 'Equity hurdle' $r (D '0.0939') (D '0')

$valuationDate = [datetime]'2026-11-11'
$shares = D '1618'
$excessAssets = D '458'
$grossDebtSep30 = D '31360'
$commonEquitySep30 = D '13443'
$nciEquitySep30 = D '808'
$investedCapitalSep30 = $grossDebtSep30 + $commonEquitySep30 + $nciEquitySep30 - $excessAssets
$L = $grossDebtSep30 / $investedCapitalSep30

# Bridge the 42 days from the latest balance-sheet date to the valuation date.
# The estimate uses Q3 annualized D&A and capex, TTM working-capital investment,
# and TTM other identified reinvestment. It prevents pre-valuation cash from
# being counted as a future receipt.
$stubDays = D '42'
$daysInYear = D '365'
$stubCapexAnnual = D '2804'
$stubDAAnnual = D '3988'
$stubWCAnnual = D '-334'
$stubOtherAnnual = D '587'
$stubNetInvestment = ($stubCapexAnnual - $stubDAAnnual + $stubWCAnnual + $stubOtherAnnual) * $stubDays / $daysInYear
$stubNetBorrowing = $L * $stubNetInvestment
$openingInvestedCapital = $investedCapitalSep30 + $stubNetInvestment
$openingGrossDebt = $grossDebtSep30 + $stubNetBorrowing
$openingTestNetDebt = (D '25981') + $stubNetBorrowing

# Operating-balance-sheet components at September 30, rolled through the same
# stub. Productive assets are filed PP&E plus intangibles. Other operating
# capital includes goodwill. Net operating working capital is the residual that
# reconciles the operating invested-capital definition.
$openingProductiveSep30 = (D '18115') + (D '19799')
$openingOtherCapitalSep30 = D '8097'
$openingNwcSep30 = $investedCapitalSep30 - $openingProductiveSep30 - $openingOtherCapitalSep30
$openingProductive = $openingProductiveSep30 + (($stubCapexAnnual - $stubDAAnnual) * $stubDays / $daysInYear)
$openingNwc = $openingNwcSep30 + ($stubWCAnnual * $stubDays / $daysInYear)
$openingOtherCapital = $openingOtherCapitalSep30 + ($stubOtherAnnual * $stubDays / $daysInYear)
Assert-Close 'Opening operating balance sheet' ($openingProductive + $openingNwc + $openingOtherCapital) $openingInvestedCapital (D '0.0000001')

# Q3 annualized starting segment revenues from external customers.
$baseMobile = D '9184'   # Q3 mobile external revenue 2,296 x 4
$baseFixed = D '6232'    # Q3 fixed external revenue 1,558 x 4
$baseHealth = D '2116'   # Q3 Health external revenue 529 x 4
$baseDigital = D '2548'  # Q3 Digital external revenue 637 x 4

$taxRate = D '0.25'
$nciClaimRate = D '0.001'
$inflation = D '0.02'
$realErosionThreshold = D '3697.5' # 85% of 2025 TTech EBITDA less capex, 4,350
$costSavingsThreshold = D '675'    # 75% of announced 900 exit-rate target
$aiRevenueThreshold = D '500'

# Historical book-return comparisons. The 2025 denominator uses debt plus
# owners' equity less cash above the same C$850 operating minimum. The TTM
# impairment-normalized comparison uses September 2026 operating capital.
$investedCapital2025 = (D '31459') + (D '16579') - ((D '2621') - (D '850'))
$nopat2025 = (D '2363') * ((D '1') - $taxRate)
$roic2025 = $nopat2025 / $investedCapital2025
$ttmNormalizedOperatingIncome = (D '-592') + (D '2935')
$ttmNormalizedNopat = $ttmNormalizedOperatingIncome * ((D '1') - $taxRate)
$ttmNormalizedRoic = $ttmNormalizedNopat / $investedCapitalSep30

function New-Scenario {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [string[]]$MobileVolume, [string[]]$MobilePrice,
        [string[]]$FixedVolume, [string[]]$FixedPrice,
        [string[]]$HealthVolume, [string[]]$HealthPrice,
        [string[]]$DigitalVolume, [string[]]$DigitalPrice,
        [string[]]$TTechMargin, [string[]]$HealthMargin, [string[]]$DigitalMargin,
        [string[]]$CorporateCost,
        [string[]]$RestructuringRate, [string[]]$DARate, [string[]]$CapexRate,
        [string[]]$WCRate, [string[]]$OtherRate, [string[]]$DebtRate,
        [string[]]$Savings, [string[]]$AIRevenue,
        [string[]]$DisposalShare, [string[]]$Control,
        [string]$TerminalGrowth, [int]$TriggerPeriod = 0,
        [int]$SalePeriod = 0, [string]$SaleProceeds = '0',
        [string]$HealthRetained = '1', [string]$DigitalRetained = '1'
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        MobileVolume=A $MobileVolume; MobilePrice=A $MobilePrice
        FixedVolume=A $FixedVolume; FixedPrice=A $FixedPrice
        HealthVolume=A $HealthVolume; HealthPrice=A $HealthPrice
        DigitalVolume=A $DigitalVolume; DigitalPrice=A $DigitalPrice
        TTechMargin=A $TTechMargin; HealthMargin=A $HealthMargin; DigitalMargin=A $DigitalMargin
        CorporateCost=A $CorporateCost
        RestructuringRate=A $RestructuringRate; DARate=A $DARate; CapexRate=A $CapexRate
        WCRate=A $WCRate; OtherRate=A $OtherRate; DebtRate=A $DebtRate
        Savings=A $Savings; AIRevenue=A $AIRevenue
        DisposalShare=A $DisposalShare; Control=A $Control
        TerminalGrowth=D $TerminalGrowth; TriggerPeriod=$TriggerPeriod
        SalePeriod=$SalePeriod; SaleProceeds=D $SaleProceeds
        HealthRetained=D $HealthRetained; DigitalRetained=D $DigitalRetained
    }
}

# Each scenario is a representative path inside the outcome, not a variable
# ladder. Growth is built from volume and price/mix for every segment.
$scenarios = @()
$scenarios += New-Scenario -Id 'O1' -Name 'Integrated renewal' -Probability (D '0.24') `
      -MobileVolume @('0.010','0.012','0.012','0.012','0.010','0.010','0.009','0.008','0.007','0.006') -MobilePrice @('0.004','0.006','0.007','0.008','0.009','0.010','0.011','0.012','0.013','0.014') `
      -FixedVolume @('0.012','0.013','0.014','0.014','0.013','0.012','0.011','0.010','0.009','0.008') -FixedPrice @('0.002','0.004','0.006','0.008','0.010','0.011','0.012','0.013','0.014','0.015') `
      -HealthVolume @('0.002','0.010','0.020','0.025','0.025','0.025','0.023','0.020','0.018','0.016') -HealthPrice @('0.018','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020') `
      -DigitalVolume @('-0.015','0.010','0.025','0.035','0.035','0.035','0.030','0.025','0.020','0.015') -DigitalPrice @('0.005','0.010','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015') `
      -TTechMargin @('0.423','0.430','0.438','0.454','0.453','0.454','0.455','0.455','0.453','0.453') -HealthMargin @('0.175','0.185','0.195','0.205','0.210','0.212','0.212','0.210','0.205','0.205') -DigitalMargin @('0.100','0.115','0.130','0.145','0.150','0.150','0.148','0.145','0.140','0.140') `
      -CorporateCost @('100','95','90','85','80','80','80','80','80','80') `
      -RestructuringRate @('0.015','0.012','0.008','0.005','0.004','0.0035','0.003','0.003','0.003','0.003') -DARate @('0.198','0.190','0.180','0.170','0.160','0.150','0.140','0.132','0.120','0.120') -CapexRate @('0.132','0.125','0.118','0.112','0.108','0.106','0.105','0.106','0.110','0.110') `
      -WCRate @('0.004','0.004','0.004','0.004','0.004','0.004','0.004','0.004','0.004','0.004') -OtherRate @('0.025','0.027','0.030','0.032','0.034','0.036','0.038','0.039','0.053','0.053') -DebtRate @('0.0484','0.0490','0.0495','0.0500','0.0500','0.0500','0.0500','0.0500','0.0500','0.0500') `
      -Savings @('250','475','625','720','780','820','850','875','900','900') -AIRevenue @('150','175','175','160','150','140','130','120','110','100') `
      -DisposalShare @('0','0','0','0','0','0','0','0','0','0') -Control @('1','1','1','1','1','1','1','1','1','1') -TerminalGrowth '0.030'

$scenarios += New-Scenario -Id 'O2' -Name 'Focused core' -Probability (D '0.29') `
      -MobileVolume @('0.007','0.008','0.009','0.010','0.010','0.009','0.009','0.008','0.007','0.006') -MobilePrice @('0.003','0.004','0.005','0.006','0.007','0.008','0.009','0.010','0.011','0.012') `
      -FixedVolume @('0.009','0.010','0.011','0.011','0.011','0.010','0.010','0.009','0.008','0.007') -FixedPrice @('0.001','0.002','0.003','0.004','0.005','0.006','0.007','0.008','0.009','0.010') `
      -HealthVolume @('-0.005','0.000','0.005','0.010','0.012','0.012','0.012','0.011','0.010','0.009') -HealthPrice @('0.012','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015') `
      -DigitalVolume @('-0.030','-0.015','0.000','0','0','0','0','0','0','0') -DigitalPrice @('0.000','0.005','0.010','0','0','0','0','0','0','0') `
      -TTechMargin @('0.421','0.428','0.435','0.430','0.428','0.427','0.421','0.420','0.418','0.418') -HealthMargin @('0.170','0.175','0.180','0.190','0.195','0.198','0.198','0.197','0.193','0.193') -DigitalMargin @('0.090','0.095','0.100','0','0','0','0','0','0','0') `
      -CorporateCost @('100','95','90','70','65','65','65','65','65','65') `
      -RestructuringRate @('0.016','0.014','0.010','0.006','0.005','0.004','0.004','0.004','0.004','0.004') -DARate @('0.198','0.190','0.180','0.158','0.150','0.142','0.135','0.130','0.120','0.120') -CapexRate @('0.130','0.123','0.116','0.112','0.110','0.108','0.107','0.108','0.112','0.112') `
      -WCRate @('0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035') -OtherRate @('0.022','0.024','0.026','0.035','0.038','0.040','0.043','0.045','0.056','0.056') -DebtRate @('0.0484','0.0490','0.0495','0.0495','0.0495','0.0495','0.0495','0.0495','0.0495','0.0495') `
      -Savings @('225','425','575','675','730','770','800','825','850','850') -AIRevenue @('140','165','165','140','125','115','105','95','90','85') `
      -DisposalShare @('0','0','0.60','0.60','0.60','0.60','0.60','0.60','0.60','0.60') -Control @('1','1','0','0','0','0','0','0','0','0') -TerminalGrowth '0.025' -SalePeriod 3 -SaleProceeds '3000' -HealthRetained '0.40' -DigitalRetained '0'

$scenarios += New-Scenario -Id 'O3' -Name 'Managed stagnation' -Probability (D '0.28') `
      -MobileVolume @('0.002','0.003','0.003','0.003','0.002','0.002','0.001','0.001','0.000','0.000') -MobilePrice @('0.001','0.002','0.003','0.004','0.005','0.006','0.007','0.008','0.009','0.010') `
      -FixedVolume @('0.004','0.004','0.004','0.003','0.003','0.002','0.002','0.001','0.001','0.000') -FixedPrice @('0.000','0.001','0.002','0.003','0.004','0.005','0.006','0.007','0.008','0.009') `
      -HealthVolume @('-0.010','-0.005','0.000','0.003','0.005','0.005','0.005','0.005','0.004','0.003') -HealthPrice @('0.010','0.010','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012') `
      -DigitalVolume @('-0.040','-0.030','-0.020','-0.010','0.000','0.005','0.005','0.005','0.004','0.003') -DigitalPrice @('0.000','0.002','0.004','0.006','0.008','0.010','0.010','0.010','0.010','0.010') `
      -TTechMargin @('0.425','0.425','0.425','0.425','0.425','0.424','0.423','0.422','0.420','0.420') -HealthMargin @('0.165','0.165','0.168','0.170','0.172','0.173','0.173','0.172','0.170','0.170') -DigitalMargin @('0.080','0.080','0.082','0.085','0.088','0.090','0.090','0.089','0.087','0.087') `
      -CorporateCost @('105','105','105','105','105','105','105','105','105','105') `
      -RestructuringRate @('0.004','0.006','0.008','0.008','0.008','0.008','0.009','0.010','0.010','0.010') -DARate @('0.198','0.190','0.181','0.172','0.164','0.156','0.148','0.140','0.125','0.125') -CapexRate @('0.128','0.124','0.121','0.118','0.116','0.114','0.113','0.113','0.115','0.115') `
      -WCRate @('0.0025','0.0025','0.0025','0.0025','0.0025','0.0025','0.0025','0.0025','0.0025','0.0025') -OtherRate @('0.015','0.018','0.021','0.024','0.027','0.030','0.032','0.034','0.041','0.041') -DebtRate @('0.0484','0.0490','0.0500','0.0510','0.0520','0.0520','0.0520','0.0520','0.0520','0.0520') `
      -Savings @('175','325','425','500','550','575','600','600','600','600') -AIRevenue @('100','120','120','90','75','65','55','50','45','40') `
      -DisposalShare @('0','0','0','0','0','0','0','0','0','0') -Control @('1','1','1','1','1','1','1','1','1','1') -TerminalGrowth '0.020'

$scenarios += New-Scenario -Id 'O4' -Name 'Competitive erosion' -Probability (D '0.16') `
      -MobileVolume @('-0.010','-0.015','-0.020','-0.020','-0.020','-0.018','-0.016','-0.014','-0.012','-0.010') -MobilePrice @('-0.005','-0.005','-0.004','-0.003','-0.002','-0.001','0.000','0.002','0.004','0.006') `
      -FixedVolume @('-0.005','-0.010','-0.015','-0.018','-0.020','-0.018','-0.016','-0.014','-0.012','-0.010') -FixedPrice @('-0.005','-0.005','-0.005','-0.004','-0.003','-0.002','0.000','0.002','0.004','0.006') `
      -HealthVolume @('-0.030','-0.035','-0.040','-0.040','-0.035','-0.030','-0.025','-0.020','-0.015','-0.010') -HealthPrice @('0.000','0.000','0.000','0.002','0.004','0.006','0.008','0.010','0.012','0.014') `
      -DigitalVolume @('-0.080','-0.080','-0.070','-0.060','-0.050','-0.040','-0.030','-0.020','-0.010','0.000') -DigitalPrice @('-0.010','-0.010','-0.005','0.000','0.002','0.004','0.006','0.008','0.010','0.012') `
      -TTechMargin @('0.400','0.385','0.370','0.355','0.340','0.330','0.325','0.322','0.320','0.320') -HealthMargin @('0.145','0.135','0.125','0.115','0.105','0.100','0.098','0.096','0.095','0.095') -DigitalMargin @('0.055','0.035','0.015','0.000','-0.010','-0.015','-0.015','-0.012','-0.010','-0.010') `
      -CorporateCost @('110','115','120','125','130','130','130','130','130','130') `
      -RestructuringRate @('0.018','0.022','0.026','0.030','0.030','0.028','0.025','0.022','0.018','0.018') -DARate @('0.195','0.185','0.175','0.165','0.155','0.145','0.135','0.125','0.110','0.110') -CapexRate @('0.115','0.105','0.095','0.088','0.082','0.078','0.076','0.085','0.110','0.110') `
      -WCRate @('-0.002','-0.002','-0.002','-0.002','-0.001','-0.001','0','0','0','0') -OtherRate @('0.008','0.006','0.004','0.003','0.002','0.001','0','0','0','0') -DebtRate @('0.0500','0.0525','0.0550','0.0575','0.0600','0.0625','0.0650','0.0650','0.0650','0.0650') `
      -Savings @('100','175','225','250','250','250','250','250','250','250') -AIRevenue @('50','60','50','35','25','20','15','10','10','10') `
      -DisposalShare @('0','0','0','0','0','0','0','0','0','0') -Control @('1','1','1','1','1','1','1','1','1','1') -TerminalGrowth '0.000'

$scenarios += New-Scenario -Id 'O5' -Name 'Financing break' -Probability (D '0.03') `
      -MobileVolume @('-0.015','-0.030','0','0','0','0','0','0','0','0') -MobilePrice @('-0.010','-0.015','0','0','0','0','0','0','0','0') `
      -FixedVolume @('-0.010','-0.025','0','0','0','0','0','0','0','0') -FixedPrice @('-0.010','-0.015','0','0','0','0','0','0','0','0') `
      -HealthVolume @('-0.050','-0.080','0','0','0','0','0','0','0','0') -HealthPrice @('-0.010','-0.020','0','0','0','0','0','0','0','0') `
      -DigitalVolume @('-0.100','-0.150','0','0','0','0','0','0','0','0') -DigitalPrice @('-0.020','-0.030','0','0','0','0','0','0','0','0') `
      -TTechMargin @('0.380','0.330','0','0','0','0','0','0','0','0') -HealthMargin @('0.120','0.060','0','0','0','0','0','0','0','0') -DigitalMargin @('0.030','-0.030','0','0','0','0','0','0','0','0') `
      -CorporateCost @('120','150','0','0','0','0','0','0','0','0') `
      -RestructuringRate @('0.030','0.050','0','0','0','0','0','0','0','0') -DARate @('0.195','0.180','0','0','0','0','0','0','0','0') -CapexRate @('0.105','0.075','0','0','0','0','0','0','0','0') `
      -WCRate @('-0.003','-0.006','0','0','0','0','0','0','0','0') -OtherRate @('0.005','0.002','0','0','0','0','0','0','0','0') -DebtRate @('0.055','0.075','0','0','0','0','0','0','0','0') `
      -Savings @('50','75','0','0','0','0','0','0','0','0') -AIRevenue @('25','20','0','0','0','0','0','0','0','0') `
      -DisposalShare @('0','0','0','0','0','0','0','0','0','0') -Control @('1','1','1','1','1','1','1','1','1','1') -TerminalGrowth '0.000' -TriggerPeriod 3

function Get-Index([int]$period, [bool]$holdPreFade) {
    if ($holdPreFade -and $period -ge 8) { return 6 }
    return $period - 1
}

function Invoke-Scenario {
    param([pscustomobject]$Scenario, [decimal]$DiscountRate = $r, [bool]$ZeroBorrowing = $false, [bool]$HoldPreFade = $false)

    $rows = @()
    $mobile = $baseMobile; $fixed = $baseFixed; $health = $baseHealth; $digital = $baseDigital
    $debt = $openingGrossDebt; $testNetDebt = $openingTestNetDebt
    $productive = $openingProductive; $nwc = $openingNwc; $otherCapital = $openingOtherCapital
    $aiCumulative = D '0'; $pv = D '0'; $factor = D '1'

    for ($period = 1; $period -le 10; $period++) {
        $idx = Get-Index $period $HoldPreFade
        $endDate = $valuationDate.AddYears($period).AddDays(-1).ToString('yyyy-MM-dd')
        $triggered = ($Scenario.TriggerPeriod -gt 0 -and $period -ge $Scenario.TriggerPeriod)

        if ($triggered) {
            $factor = $factor * ((D '1') + $DiscountRate)
            $rows += [pscustomobject]@{Period=$period; EndDate=$endDate; Mobile=0; Fixed=0; Health=0; Digital=0; Revenue=0; AdjEBITDA=0; Restructuring=0; DA=0; EBIT=0; Interest=0; Tax=0; NCI=0; NetIncome=0; Capex=0; WCInvestment=0; OtherReinvestment=0; RegularNetInvestment=0; NetBorrowing=0; OwnerCash=0; OwnerCashMargin=0; ProductiveAssets=0; NWC=0; OtherCapital=0; InvestedCapital=0; Debt=$debt; TestNetDebt=$testNetDebt; Leverage=99; TTechRealProxy=0; Savings=0; AICumulative=$aiCumulative; DisposalShare=0; Control=1; HealthOrganicGrowth=0; DigitalOrganicGrowth=0; FinancingBreak=1; PV=0}
            continue
        }

        $mobileGrowth = (((D '1') + $Scenario.MobileVolume[$idx]) * ((D '1') + $Scenario.MobilePrice[$idx])) - (D '1')
        $fixedGrowth = (((D '1') + $Scenario.FixedVolume[$idx]) * ((D '1') + $Scenario.FixedPrice[$idx])) - (D '1')
        $healthGrowth = (((D '1') + $Scenario.HealthVolume[$idx]) * ((D '1') + $Scenario.HealthPrice[$idx])) - (D '1')
        $digitalGrowth = (((D '1') + $Scenario.DigitalVolume[$idx]) * ((D '1') + $Scenario.DigitalPrice[$idx])) - (D '1')

        $mobile = $mobile * ((D '1') + $mobileGrowth)
        $fixed = $fixed * ((D '1') + $fixedGrowth)
        $health = $health * ((D '1') + $healthGrowth)
        $digital = $digital * ((D '1') + $digitalGrowth)

        if ($Scenario.SalePeriod -gt 0 -and $period -eq ($Scenario.SalePeriod + 1)) {
            $health = $health * $Scenario.HealthRetained
            $digital = $digital * $Scenario.DigitalRetained
        }

        $ttech = $mobile + $fixed
        $revenue = $ttech + $health + $digital
        $adjEBITDA = ($ttech * $Scenario.TTechMargin[$idx]) + ($health * $Scenario.HealthMargin[$idx]) + ($digital * $Scenario.DigitalMargin[$idx]) - $Scenario.CorporateCost[$idx]
        $restructuring = $revenue * $Scenario.RestructuringRate[$idx]
        $da = $revenue * $Scenario.DARate[$idx]
        $ebit = $adjEBITDA - $restructuring - $da
        $interest = $debt * $Scenario.DebtRate[$idx]
        $preTax = $ebit - $interest
        # O5 does not recognize a tax benefit on pre-trigger losses because a
        # distressed common holder cannot rely on realizing deferred tax assets.
        $tax = if ($Scenario.Id -eq 'O5' -and $preTax -lt 0) { D '0' } else { $preTax * $taxRate }
        $nci = $revenue * $nciClaimRate
        $netIncome = $preTax - $tax - $nci
        $capex = $revenue * $Scenario.CapexRate[$idx]
        $wcInvestment = $revenue * $Scenario.WCRate[$idx]
        $otherReinvestment = $revenue * $Scenario.OtherRate[$idx]
        $regularNetInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $regularNetBorrowing = if ($ZeroBorrowing) { D '0' } else { $L * $regularNetInvestment }

        # Asset-sale proceeds are non-recurring negative other reinvestment and
        # are matched by equal debt repayment; the two owner-cash bridge lines
        # therefore offset. Ordinary investment continues to use L.
        $saleProceeds = if ($Scenario.SalePeriod -eq $period) { $Scenario.SaleProceeds } else { D '0' }
        $netBorrowing = $regularNetBorrowing - $saleProceeds
        $reportedOtherReinvestment = $otherReinvestment - $saleProceeds
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $reportedOtherReinvestment + $netBorrowing

        $productive = $productive + $capex - $da
        $nwc = $nwc + $wcInvestment
        $otherCapital = $otherCapital + $otherReinvestment - $saleProceeds
        $investedCapital = $productive + $nwc + $otherCapital
        $debt = $debt + $netBorrowing
        $testNetDebt = $testNetDebt + $netBorrowing

        $ttechCapex = $capex * (D '0.90')
        $ttechProxyNominal = ($ttech * $Scenario.TTechMargin[$idx]) - $ttechCapex
        $inflationFactor = D '1'
        for ($j=1; $j -le $period; $j++) { $inflationFactor = $inflationFactor * ((D '1') + $inflation) }
        $ttechRealProxy = $ttechProxyNominal / $inflationFactor
        $leverage = if ($adjEBITDA -gt 0) { $testNetDebt / $adjEBITDA } else { D '99' }
        $aiCumulative += $Scenario.AIRevenue[$idx]
        $financingBreak = if ($Scenario.TriggerPeriod -eq ($period + 1)) { 0 } else { 0 }

        $factor = $factor * ((D '1') + $DiscountRate)
        $rowPV = $ownerCash / $factor
        $pv += $rowPV
        $rows += [pscustomobject]@{Period=$period; EndDate=$endDate; Mobile=$mobile; Fixed=$fixed; Health=$health; Digital=$digital; Revenue=$revenue; AdjEBITDA=$adjEBITDA; Restructuring=$restructuring; DA=$da; EBIT=$ebit; Interest=$interest; Tax=$tax; NCI=$nci; NetIncome=$netIncome; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$reportedOtherReinvestment; RegularNetInvestment=$regularNetInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=($ownerCash/$revenue); ProductiveAssets=$productive; NWC=$nwc; OtherCapital=$otherCapital; InvestedCapital=$investedCapital; Debt=$debt; TestNetDebt=$testNetDebt; Leverage=$leverage; TTechRealProxy=$ttechRealProxy; Savings=$Scenario.Savings[$idx]; AICumulative=$aiCumulative; DisposalShare=$Scenario.DisposalShare[$idx]; Control=$Scenario.Control[$idx]; HealthOrganicGrowth=$healthGrowth; DigitalOrganicGrowth=$digitalGrowth; FinancingBreak=$financingBreak; PV=$rowPV}
    }

    if ($Scenario.TriggerPeriod -eq 0) {
        $last = $rows[-1]
        $terminalOwnerCash = $last.OwnerCash * ((D '1') + $Scenario.TerminalGrowth)
        $terminalValue = $terminalOwnerCash / ($DiscountRate - $Scenario.TerminalGrowth)
        $terminalPV = $terminalValue / $factor
        $pv += $terminalPV
    } else {
        $terminalOwnerCash = D '0'; $terminalValue = D '0'; $terminalPV = D '0'
    }
    $equityValueUnfloored = $pv + $excessAssets
    $equityValue = if ($equityValueUnfloored -lt 0) { D '0' } else { $equityValueUnfloored }
    [pscustomobject]@{Scenario=$Scenario; Rows=$rows; PVExplicit=($pv-$terminalPV); TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; TerminalPV=$terminalPV; EquityValueUnfloored=$equityValueUnfloored; EquityValue=$equityValue; PerShare=($equityValue/$shares)}
}

$results = [ordered]@{}
foreach ($s in $scenarios) {
    $main = Invoke-Scenario $s
    $zero = Invoke-Scenario $s -ZeroBorrowing $true
    $lowRate = Invoke-Scenario $s -DiscountRate ($r - (D '0.01'))
    $highRate = Invoke-Scenario $s -DiscountRate ($r + (D '0.01'))
    $preFade = Invoke-Scenario $s -HoldPreFade $true
    $results[$s.Id] = [pscustomobject]@{Main=$main; ZeroBorrowing=$zero; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade}
}

# Partition diagnostics and validation.
foreach ($s in $scenarios) {
    $rows = $results[$s.Id].Main.Rows
    if ($s.Id -eq 'O1') {
        $p4=$rows[3]
        if (-not ($p4.Savings -ge $costSavingsThreshold -and $p4.Leverage -le (D '3') -and $p4.AICumulative -ge $aiRevenueThreshold -and $p4.HealthOrganicGrowth -gt 0 -and $rows[2].HealthOrganicGrowth -gt 0 -and $p4.DigitalOrganicGrowth -gt 0 -and $rows[2].DigitalOrganicGrowth -gt 0 -and $p4.Control -eq 1)) { throw 'O1 partition bundle failed' }
    }
    if ($s.Id -eq 'O2' -and $rows[2].DisposalShare -lt (D '0.50')) { throw 'O2 disposal test failed' }
    if ($s.Id -eq 'O4' -and -not ($rows[4].TTechRealProxy -le $realErosionThreshold -and $rows[5].TTechRealProxy -le $realErosionThreshold)) { throw 'O4 erosion test failed' }
    if ($s.Id -eq 'O5' -and $rows[2].FinancingBreak -ne 1) { throw 'O5 financing test failed' }
}

$probabilitySum = D '0'; $weightedPerShare = D '0'
foreach ($s in $scenarios) { $probabilitySum += $s.Probability; $weightedPerShare += $s.Probability * $results[$s.Id].Main.PerShare }
Assert-Close 'Probability sum' $probabilitySum (D '1') (D '0.000000001')

Write-Output "Arithmetic test: 2 + 3 = $known (PASS)"
Write-Output ("r={0}; Treasury={1}; ERP={2}; L={3}; opening invested capital={4}; opening debt={5}" -f (P $r 2),(P $treasury10y 2),(P $impliedERP 2),(P $L 4),(F $openingInvestedCapital 3),(F $openingGrossDebt 3))
Write-Output ''

foreach ($s in $scenarios) {
    $bundle=$results[$s.Id]; $m=$bundle.Main
    Write-Output ("{0} {1}: value/share={2}; no-normal-borrowing={3}; r-100bp={4}; r+100bp={5}; pre-fade-ratios={6}; unfloored equity={7}" -f $s.Id,$s.Name,(F $m.PerShare 2),(F $bundle.ZeroBorrowing.PerShare 2),(F $bundle.LowRate.PerShare 2),(F $bundle.HighRate.PerShare 2),(F $bundle.PreFade.PerShare 2),(F $m.EquityValueUnfloored 1))
    Write-Output 'P|End|Mobile|Fixed|Health|Digital|Revenue|AdjEBITDA|Restruct|D&A|EBIT|Interest|Tax|CommonNI|Capex|WCinv|OtherReinv|NetBorrow|OwnerCash|OCF%|Debt|InvestedCapital|Leverage|TTechRealProxy|Savings|AIcum|Disposed%|FinBreak'
    foreach ($x in $m.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}|{22}|{23}|{24}|{25}|{26}|{27}" -f $x.Period,$x.EndDate,(F $x.Mobile),(F $x.Fixed),(F $x.Health),(F $x.Digital),(F $x.Revenue),(F $x.AdjEBITDA),(F $x.Restructuring),(F $x.DA),(F $x.EBIT),(F $x.Interest),(F $x.Tax),(F $x.NetIncome),(F $x.Capex),(F $x.WCInvestment),(F $x.OtherReinvestment),(F $x.NetBorrowing),(F $x.OwnerCash),(P $x.OwnerCashMargin),(F $x.Debt),(F $x.InvestedCapital),(F $x.Leverage 2),(F $x.TTechRealProxy),(F $x.Savings),(F $x.AICumulative),(P $x.DisposalShare 0),$x.FinancingBreak)
    }
    Write-Output 'Operating balance sheet: P|Productive assets|Net operating WC|Other operating capital|Invested capital|Debt'
    foreach ($x in $m.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $x.Period,(F $x.ProductiveAssets),(F $x.NWC),(F $x.OtherCapital),(F $x.InvestedCapital),(F $x.Debt))
    }
    Write-Output 'Partition tests: P|Finance break|TTech real EBITDA-capex|Early erosion pass|Late erosion pass|Disposed share|Savings|Leverage|Health 2yr positive|Digital 2yr positive|AI cumulative|Control|O1 bundle pass'
    for ($i=0; $i -lt 10; $i++) {
        $x=$m.Rows[$i]
        $health2 = if ($i -ge 1 -and $m.Rows[$i-1].HealthOrganicGrowth -gt 0 -and $x.HealthOrganicGrowth -gt 0) {1} else {0}
        $digital2 = if ($i -ge 1 -and $m.Rows[$i-1].DigitalOrganicGrowth -gt 0 -and $x.DigitalOrganicGrowth -gt 0) {1} else {0}
        $early = if ($i -ge 5 -and $m.Rows[4].TTechRealProxy -le $realErosionThreshold -and $m.Rows[5].TTechRealProxy -le $realErosionThreshold) {1} else {0}
        $earlyAverage = ($m.Rows[2].TTechRealProxy + $m.Rows[3].TTechRealProxy + $m.Rows[4].TTechRealProxy) / (D '3')
        $lateAverage = ($m.Rows[7].TTechRealProxy + $m.Rows[8].TTechRealProxy + $m.Rows[9].TTechRealProxy) / (D '3')
        $late = if ($i -eq 9 -and $lateAverage -le ((D '0.85') * $earlyAverage)) {1} else {0}
        $bundlePass = if ($i -eq 3 -and $x.Savings -ge $costSavingsThreshold -and $x.Leverage -le (D '3') -and $health2 -eq 1 -and $digital2 -eq 1 -and $x.AICumulative -ge $aiRevenueThreshold -and $x.Control -eq 1) {1} else {0}
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}" -f $x.Period,$x.FinancingBreak,(F $x.TTechRealProxy),$early,$late,(P $x.DisposalShare 0),(F $x.Savings),(F $x.Leverage 2),$health2,$digital2,(F $x.AICumulative),$x.Control,$bundlePass)
    }
    Write-Output ("PV explicit={0}; terminal OCF={1}; terminal value={2}; PV terminal={3}; equity+excess={4}" -f (F $m.PVExplicit),(F $m.TerminalOwnerCash),(F $m.TerminalValue),(F $m.TerminalPV),(F $m.EquityValue))
    if ($s.TriggerPeriod -eq 0) {
        $last=$m.Rows[9]; $prior=$m.Rows[8]
        $nopat=$last.EBIT*((D '1')-$taxRate)
        $priorNopat=$prior.EBIT*((D '1')-$taxRate)
        $netInvestment=$last.RegularNetInvestment
        $reinvestmentRate=$netInvestment/$nopat
        $impliedNewROC=if ($reinvestmentRate -ne 0) {$s.TerminalGrowth/$reinvestmentRate} else {D '0'}
        $averageIC=($last.InvestedCapital+$prior.InvestedCapital)/(D '2')
        $terminalBookROIC=$nopat/$averageIC
        $deltaIC=$last.InvestedCapital-$prior.InvestedCapital
        $balanceSheetROC=if ($deltaIC -ne 0) {($nopat-$priorNopat)/$deltaIC} else {D '0'}
        Write-Output ("Terminal: revenue={0}; adj EBITDA margin={1}; D&A={2}; capex={3}; WC investment={4}; other reinvestment={5}; net investment={6}; NOPAT={7}; reinvestment rate={8}; g={9}; g/reinvestment={10}; NOPAT/average IC={11}; incremental NOPAT/delta IC={12}" -f (F $last.Revenue),(P ($last.AdjEBITDA/$last.Revenue)),(F $last.DA),(F $last.Capex),(F $last.WCInvestment),(F $last.OtherReinvestment),(F $netInvestment),(F $nopat),(P $reinvestmentRate),(P $s.TerminalGrowth),(P $impliedNewROC),(P $terminalBookROIC),(P $balanceSheetROC))
    }
    Write-Output ''
}
Write-Output ("Probability sum={0}; weighted per-share value={1}" -f (F $probabilitySum 9),(F $weightedPerShare 2))
Write-Output ("Historical return comparisons: 2025 NOPAT={0}; 2025 invested capital={1}; 2025 ROIC={2}; TTM impairment-normalized NOPAT={3}; September 2026 invested capital={4}; normalized ROIC={5}" -f (F $nopat2025),(F $investedCapital2025),(P $roic2025),(F $ttmNormalizedNopat),(F $investedCapitalSep30),(P $ttmNormalizedRoic))
Write-Output 'All arithmetic, probability, operating-balance-sheet, and partition-path checks PASS.'
