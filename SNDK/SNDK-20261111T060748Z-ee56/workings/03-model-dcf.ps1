# Sandisk (SNDK) stage 03 model
# All monetary amounts are USD millions except per-share values.
# Periods are twelve months from the 2026-11-11 valuation date.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function PctArray([string[]]$Values) {
    $result = @()
    foreach ($value in $Values) { $result += (Dec $value) / [decimal]100 }
    return ,$result
}

function NumArray([string[]]$Values) {
    $result = @()
    foreach ($value in $Values) { $result += (Dec $value) }
    return ,$result
}

function Fmt([decimal]$Value, [int]$Digits = 1) {
    return $Value.ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture)
}

function FmtPct([decimal]$Value, [int]$Digits = 1) {
    return ($Value * [decimal]100).ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture) + '%'
}

# Required arithmetic check.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }

# Common constants.
$treasury10y = Dec '0.0498'       # U.S. Treasury, 2026-11-10
$impliedErp = Dec '0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10y + $impliedErp
$terminalGrowth = Dec '0.03'
$shares = Dec '150.289365'        # pre-split diluted shares, millions
$postSplitShares = $shares * [decimal]8
$excessCash = Dec '3706'
$nanya = Dec '2289'
$excessAssets = $excessCash + $nanya

# Latest operating balance sheet, 2026-10-02.
$openingOperatingCash = Dec '1500'
$openingNwc = (Dec '6585') + (Dec '3016') + ((Dec '574') - (Dec '70')) -
    ((Dec '736') + (Dec '549') + (Dec '329') + (Dec '447') + (Dec '1597') + (Dec '777') + (Dec '752') + (Dec '381'))
$openingCapitalAssets = (Dec '705') + (Dec '827') + (Dec '1370')
$openingGoodwill = Dec '4995'
$openingInvestedCapital = $openingOperatingCash + $openingNwc + $openingCapitalAssets + $openingGoodwill
$openingDebt = [decimal]0
$L = $openingDebt / $openingInvestedCapital

$periodEnds = @('2027-11-10','2028-11-10','2029-11-10','2030-11-10','2031-11-10','2032-11-10','2033-11-10','2034-11-10','2035-11-10','2036-11-10')
$industryGrowth = PctArray @('20','20','18','17','16','15','14','13','12','11')
$valuationRunRateRevenue = Dec '44124' # Q1 FY2027 revenue annualized

# The P1 forecast is assembled from 52/91 of guided Q2 FY2027, full Q3 and Q4
# FY2027, full Q1 FY2028 and 40/91 of Q2 FY2028. Outcome-specific quarterly
# judgments create the P1 totals allocated below by end market.
$p1Component = [ordered]@{
    O1 = NumArray @('12400','11800','11600','11800','12000')
    O2 = NumArray @('12400','12600','13000','13500','14000')
    O3 = NumArray @('12400','12600','13000','13500','14000')
    O4 = NumArray @('12400','12200','12300','12700','13000')
    O5 = NumArray @('12400','12400','12600','13200','13500')
    O6 = NumArray @('12400','12600','13000','13500','14000')
}

function P1Total([decimal[]]$QuarterRevenue) {
    return $QuarterRevenue[0] * (Dec '52') / (Dec '91') +
        $QuarterRevenue[1] + $QuarterRevenue[2] + $QuarterRevenue[3] +
        $QuarterRevenue[4] * (Dec '40') / (Dec '91')
}

$p1Totals = [ordered]@{}
foreach ($id in $p1Component.Keys) { $p1Totals[$id] = P1Total $p1Component[$id] }

# Outcome configurations. Growth arrays have a placeholder in P1 and then
# end-market revenue growth for P2-P10. Gross margin and operating expense
# include SBC; SBC is shown separately only as a memorandum item.
$cfg = [ordered]@{}

$cfg.O1 = [ordered]@{
    Name='Formal Restructuring'; Probability=Dec '0.01'; P1Mix=PctArray @('43','53','4')
    DcGrowth=PctArray @('0','5','-25','-100','0','0','0','0','0','0')
    EdgeGrowth=PctArray @('0','3','-25','-100','0','0','0','0','0','0')
    ConsumerGrowth=PctArray @('0','0','-25','-100','0','0','0','0','0','0')
    Gross=PctArray @('75','40','5','0','0','0','0','0','0','0')
    Opex=PctArray @('9','15','25','0','0','0','0','0','0','0')
    Tax=PctArray @('14.3','15','0','0','0','0','0','0','0','0')
    DA=PctArray @('0.5','0.7','1.0','0','0','0','0','0','0','0')
    Capex=PctArray @('0.8','1.0','1.0','0','0','0','0','0','0','0')
    Other=PctArray @('2.0','3.0','5.0','0','0','0','0','0','0','0')
    Nwc=PctArray @('12','12','12','0','0','0','0','0','0','0')
    SBC=PctArray @('1.2','1.5','2.0','0','0','0','0','0','0','0')
    Formal=NumArray @('0','0','0','1','1','1','1','1','1','1')
    FvCoverage=NumArray @('100','100','100','100','100','100','100','100','100','100')
    SupplyLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfCustomers=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfShare=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfGp=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FirmLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    OutsideNbm=NumArray @('30','35','45','55','65','70','75','80','85','90')
    PricingCyclic=NumArray @('0','0','0','1','1','1','1','1','1','1')
    Terminal=$false; PreFade=2
}

$cfg.O2 = [ordered]@{
    Name='Supply Fracture'; Probability=Dec '0.04'; P1Mix=PctArray @('46','50','4')
    DcGrowth=PctArray @('0','18','16','14','10','8','7','6','-40','1')
    EdgeGrowth=PctArray @('0','10','9','8','7','6','5','4','-40','1')
    ConsumerGrowth=PctArray @('0','2','2','2','2','2','2','2','-40','1')
    Gross=PctArray @('84','82','80','78','75','70','64','58','5','10')
    Opex=PctArray @('6','6','6.5','7','7.5','8','8.5','9','15','14')
    Tax=PctArray @('14.3','15','16','17','18','19','20','20','0','0')
    DA=PctArray @('0.5','0.6','0.7','0.8','0.9','1.0','1.0','1.0','1.5','2.0')
    Capex=PctArray @('0.8','1.0','1.2','1.4','1.5','1.7','1.8','1.9','8.0','5.0')
    Other=PctArray @('1.5','2.0','2.5','3.0','3.0','3.0','3.0','3.0','10.0','5.0')
    Nwc=PctArray @('10','10','10','10','10','10','10','10','15','15')
    SBC=PctArray @('1.2','1.3','1.4','1.5','1.6','1.7','1.8','1.9','2.5','2.5')
    Formal=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FvCoverage=NumArray @('100','100','100','100','100','100','100','100','50','65')
    SupplyLoss=NumArray @('0','0','0','0','0','0','0','0','40','39.4')
    HbfCustomers=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfShare=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfGp=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FirmLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    OutsideNbm=NumArray @('30','32','35','40','45','45','45','45','70','75')
    PricingCyclic=NumArray @('0','0','0','0','0','0','0','0','1','1')
    Terminal=$true; PreFade=7
}

$cfg.O3 = [ordered]@{
    Name='HBF Platform'; Probability=Dec '0.14'; P1Mix=PctArray @('46','50','4')
    DcGrowth=PctArray @('0','20','28','28','28','26','18','14','10','4')
    EdgeGrowth=PctArray @('0','10','10','9','8','7','6','5','4','3')
    ConsumerGrowth=PctArray @('0','2','2','2','2','2','2','2','2','2')
    Gross=PctArray @('84','82','81','80','78','74','68','60','54','49')
    Opex=PctArray @('6','6.5','7','7.5','8','8.5','9','9.5','10','11')
    Tax=PctArray @('14.3','15','16','17','18','19','20','20','20','20')
    DA=PctArray @('0.5','0.6','0.8','1.0','1.2','1.4','1.5','1.5','1.4','1.2')
    Capex=PctArray @('1.0','1.3','2.0','2.5','3.0','3.2','3.0','2.8','2.5','2.2')
    Other=PctArray @('2.0','3.0','5.0','7.0','8.0','8.0','7.0','6.0','5.0','0')
    Nwc=PctArray @('10','10','11','11','11','11','11','10.5','10','10')
    SBC=PctArray @('1.2','1.3','1.5','1.7','1.8','2.0','2.0','2.0','2.0','2.0')
    Formal=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FvCoverage=NumArray @('100','100','100','100','100','100','100','100','100','100')
    SupplyLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfCustomers=NumArray @('0','0','0','1','2','3','4','4','5','5')
    HbfShare=NumArray @('0','0','2','6','10','16','20','22','23','24')
    HbfGp=NumArray @('0','0','0','1','1','1','1','1','1','1')
    FirmLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    OutsideNbm=NumArray @('30','32','35','38','40','40','40','40','40','40')
    PricingCyclic=NumArray @('0','0','0','0','0','0','0','0','0','0')
    Terminal=$true; PreFade=4
}

$cfg.O4 = [ordered]@{
    Name='Competitive Displacement'; Probability=Dec '0.09'; P1Mix=PctArray @('44','52','4')
    DcGrowth=PctArray @('0','8','-3','-12','-12','-10','-7','-4','0','2')
    EdgeGrowth=PctArray @('0','3','-5','-10','-10','-7','-5','-2','1','2')
    ConsumerGrowth=PctArray @('0','0','-3','-5','-5','-3','0','1','2','2')
    Gross=PctArray @('80','70','55','40','30','25','24','25','28','31')
    Opex=PctArray @('8','9','10','12','14','15','15','14','13','13')
    Tax=PctArray @('14.3','15','16','17','18','19','20','20','20','20')
    DA=PctArray @('0.5','0.7','0.9','1.1','1.2','1.2','1.1','1.0','1.0','1.0')
    Capex=PctArray @('1.0','1.2','1.5','2.0','2.0','1.8','1.5','1.3','1.2','1.2')
    Other=PctArray @('2.0','3.0','3.0','3.0','2.5','2.0','1.8','1.5','1.5','0')
    Nwc=PctArray @('11','11','12','12','12','12','12','12','12','12')
    SBC=PctArray @('1.2','1.5','1.8','2.0','2.2','2.5','2.5','2.5','2.5','2.5')
    Formal=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FvCoverage=NumArray @('100','100','100','100','100','100','100','100','100','100')
    SupplyLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfCustomers=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfShare=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfGp=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FirmLoss=NumArray @('0','0','0','1','1','1','1','1','1','1')
    OutsideNbm=NumArray @('30','35','40','45','48','48','48','48','48','48')
    PricingCyclic=NumArray @('0','0','0','0','0','0','0','0','0','0')
    Terminal=$true; PreFade=4
}

$cfg.O5 = [ordered]@{
    Name='Contract Reset'; Probability=Dec '0.22'; P1Mix=PctArray @('45','51','4')
    DcGrowth=PctArray @('0','14','6','-20','22','-14','18','-10','12','4')
    EdgeGrowth=PctArray @('0','10','3','-15','18','-10','12','-6','8','4')
    ConsumerGrowth=PctArray @('0','2','0','-10','10','-5','5','-2','3','2')
    Gross=PctArray @('82','72','50','18','45','25','40','28','38','36')
    Opex=PctArray @('7','8','9','11','10','12','11','12','11','12')
    Tax=PctArray @('14.3','15','16','17','18','19','20','20','20','20')
    DA=PctArray @('0.5','0.7','0.9','1.0','1.0','1.0','1.0','1.0','1.0','1.0')
    Capex=PctArray @('1.0','1.2','1.5','1.2','2.5','1.2','2.0','1.2','1.8','1.5')
    Other=PctArray @('2.0','2.5','3.0','1.5','4.0','1.5','3.0','1.5','2.5','0')
    Nwc=PctArray @('11','11','11','12','11','12','11','12','11','11')
    SBC=PctArray @('1.2','1.4','1.6','2.0','1.8','2.2','2.0','2.2','2.0','2.0')
    Formal=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FvCoverage=NumArray @('100','100','100','100','100','100','100','100','100','100')
    SupplyLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfCustomers=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfShare=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfGp=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FirmLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    OutsideNbm=NumArray @('30','35','45','55','65','70','75','80','80','80')
    PricingCyclic=NumArray @('0','0','0','1','1','1','1','1','1','1')
    Terminal=$true; PreFade=4
}

$cfg.O6 = [ordered]@{
    Name='Contracted Incumbent'; Probability=Dec '0.50'; P1Mix=PctArray @('46','50','4')
    DcGrowth=PctArray @('0','18','16','14','10','8','7','6','5','4')
    EdgeGrowth=PctArray @('0','10','9','8','7','6','5','4','3','3')
    ConsumerGrowth=PctArray @('0','2','2','2','2','2','2','2','2','2')
    Gross=PctArray @('84','82','80','78','75','70','64','58','52','47')
    Opex=PctArray @('6','6','6.5','7','7.5','8','8.5','9','9.5','10')
    Tax=PctArray @('14.3','15','16','17','18','19','20','20','20','20')
    DA=PctArray @('0.5','0.6','0.7','0.8','0.9','1.0','1.0','1.0','1.0','1.0')
    Capex=PctArray @('0.8','1.0','1.2','1.4','1.5','1.7','1.8','1.9','2.0','2.0')
    Other=PctArray @('1.5','2.0','2.5','3.0','3.0','3.0','3.0','3.0','3.0','0')
    Nwc=PctArray @('10','10','10','10','10','10','10','10','10','10')
    SBC=PctArray @('1.2','1.3','1.4','1.5','1.6','1.7','1.8','1.9','2.0','2.0')
    Formal=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FvCoverage=NumArray @('100','100','100','100','100','100','100','100','100','100')
    SupplyLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfCustomers=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfShare=NumArray @('0','0','0','0','0','0','0','0','0','0')
    HbfGp=NumArray @('0','0','0','0','0','0','0','0','0','0')
    FirmLoss=NumArray @('0','0','0','0','0','0','0','0','0','0')
    OutsideNbm=NumArray @('30','32','35','40','45','45','40','40','40','40')
    PricingCyclic=NumArray @('0','0','0','0','0','0','0','0','0','0')
    Terminal=$true; PreFade=4
}

# Repeated-decimal discount factors, avoiding binary-power rounding.
$discountFactor = @()
$factor = [decimal]1
foreach ($t in 1..10) {
    $factor = $factor * ([decimal]1 + $r)
    $discountFactor += $factor
}

function DiscountFactors([decimal]$Rate) {
    $values = @(); $f = [decimal]1
    foreach ($t in 1..10) { $f = $f * ([decimal]1 + $Rate); $values += $f }
    return ,$values
}

$industryIndex = @([decimal]1)
foreach ($g in $industryGrowth) { $industryIndex += $industryIndex[-1] * ([decimal]1 + $g) }

$models = [ordered]@{}

foreach ($id in $cfg.Keys) {
    $c = $cfg[$id]
    $rows = @()
    $dc = @(); $edge = @(); $consumer = @(); $total = @()
    $p1 = $p1Totals[$id]
    $dc += $p1 * $c.P1Mix[0]
    $edge += $p1 * $c.P1Mix[1]
    $consumer += $p1 * $c.P1Mix[2]
    $total += $dc[0] + $edge[0] + $consumer[0]
    foreach ($i in 1..9) {
        if ($c.Formal[$i] -eq [decimal]1) {
            $dc += [decimal]0; $edge += [decimal]0; $consumer += [decimal]0; $total += [decimal]0
        } else {
            $dc += $dc[-1] * ([decimal]1 + $c.DcGrowth[$i])
            $edge += $edge[-1] * ([decimal]1 + $c.EdgeGrowth[$i])
            $consumer += $consumer[-1] * ([decimal]1 + $c.ConsumerGrowth[$i])
            $total += $dc[-1] + $edge[-1] + $consumer[-1]
        }
    }

    $priorNwc = $openingNwc
    $priorCapital = $openingCapitalAssets
    $priorDebt = $openingDebt
    $hbfQualified = $false

    foreach ($i in 0..9) {
        $formalEvent = $c.Formal[$i] -eq [decimal]1
        if ($formalEvent) {
            $row = [ordered]@{
                Period=$i+1; End=$periodEnds[$i]; DC=[decimal]0; Edge=[decimal]0; Consumer=[decimal]0; Revenue=[decimal]0
                Growth=[decimal]-1; GrossMargin=[decimal]0; GrossProfit=[decimal]0; Opex=[decimal]0; EBIT=[decimal]0
                Interest=[decimal]0; Pretax=[decimal]0; Tax=[decimal]0; NetIncome=[decimal]0; SBC=[decimal]0
                DA=[decimal]0; Capex=[decimal]0; WCInvestment=[decimal]0; OtherReinvestment=[decimal]0
                NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0; OwnerCashMargin=[decimal]0
                OperatingCash=[decimal]0; NWC=[decimal]0; CapitalAssets=[decimal]0; Goodwill=[decimal]0
                InvestedCapital=[decimal]0; Debt=[decimal]0
            }
            $rows += [pscustomobject]$row
            $priorNwc=[decimal]0; $priorCapital=[decimal]0; $priorDebt=[decimal]0
            continue
        }

        $revenue = $total[$i]
        $growth = if ($i -eq 0) { $revenue / $valuationRunRateRevenue - [decimal]1 } else { $revenue / $total[$i-1] - [decimal]1 }
        $grossProfit = $revenue * $c.Gross[$i]
        $opex = $revenue * $c.Opex[$i]
        $ebit = $grossProfit - $opex
        $interest = $priorDebt * [decimal]0 # no funded debt; facility is undrawn
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt [decimal]0) { $pretax * $c.Tax[$i] } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $da = $revenue * $c.DA[$i]
        $capex = $revenue * $c.Capex[$i]
        $nwc = $revenue * $c.Nwc[$i]
        $wcInvestment = $nwc - $priorNwc
        $other = $revenue * $c.Other[$i]

        # In terminal-capable paths, P10 already carries the steady-state
        # reinvestment burden needed to prevent return on new capital above r.
        if ($i -eq 9 -and $c.Terminal -and $netIncome -gt [decimal]0) {
            $requiredNetInvestment = $netIncome * $terminalGrowth / $r
            $otherNeeded = $requiredNetInvestment - ($capex - $da + $wcInvestment)
            $other = if ($otherNeeded -gt [decimal]0) { $otherNeeded } else { [decimal]0 }
        }

        $netInvestment = $capex - $da + $wcInvestment + $other
        $netBorrowing = $L * $netInvestment
        $debt = $priorDebt + $netBorrowing
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        $capitalAssets = $priorCapital + $capex + $other - $da
        $operatingCash = $openingOperatingCash
        $goodwill = $openingGoodwill
        $investedCapital = $operatingCash + $nwc + $capitalAssets + $goodwill
        $row = [ordered]@{
            Period=$i+1; End=$periodEnds[$i]; DC=$dc[$i]; Edge=$edge[$i]; Consumer=$consumer[$i]; Revenue=$revenue
            Growth=$growth; GrossMargin=$c.Gross[$i]; GrossProfit=$grossProfit; Opex=$opex; EBIT=$ebit
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; SBC=$revenue*$c.SBC[$i]
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OwnerCashMargin=if($revenue -ne [decimal]0){$ownerCash/$revenue}else{[decimal]0}
            OperatingCash=$operatingCash; NWC=$nwc; CapitalAssets=$capitalAssets; Goodwill=$goodwill
            InvestedCapital=$investedCapital; Debt=$debt
        }
        $rows += [pscustomobject]$row
        $priorNwc=$nwc; $priorCapital=$capitalAssets; $priorDebt=$debt
    }

    # Partition tests and ordered assignment.
    $tests = @()
    foreach ($i in 0..9) {
        $t = $i + 1
        $gapPp = [decimal]0
        if ($t -ge 3) {
            $baseIndex = $t - 3
            $baseCompany = if ($baseIndex -eq 0) { $valuationRunRateRevenue } else { $rows[$baseIndex-1].Revenue }
            $companyGrowth = if ($baseCompany -ne [decimal]0) { $rows[$i].Revenue / $baseCompany - [decimal]1 } else { [decimal]-1 }
            $marketGrowth = $industryIndex[$t] / $industryIndex[$baseIndex] - [decimal]1
            $gapPp = ($marketGrowth - $companyGrowth) * [decimal]100
        }
        $pass1 = if ($c.Formal[$i] -eq [decimal]1) { 1 } else { 0 }
        $pass2 = if ($c.FvCoverage[$i] -lt (Dec '75') -and $c.SupplyLoss[$i] -ge (Dec '25')) { 1 } else { 0 }
        $currentHbf = ($t -le 5 -and $c.HbfCustomers[$i] -ge (Dec '2') -and $c.HbfShare[$i] -ge (Dec '10') -and $c.HbfGp[$i] -eq [decimal]1)
        if ($currentHbf) { $hbfQualified = $true }
        $pass3 = if ($hbfQualified) { 1 } else { 0 }
        $pass4 = if ($t -ge 3 -and $gapPp -ge (Dec '10') -and $c.FirmLoss[$i] -eq [decimal]1) { 1 } else { 0 }
        $pass5 = if ($t -ge 3 -and $c.OutsideNbm[$i] -gt (Dec '50') -and $c.PricingCyclic[$i] -eq [decimal]1) { 1 } else { 0 }
        $assigned = if ($pass1) {'O1'} elseif ($pass2) {'O2'} elseif ($pass3) {'O3'} elseif ($pass4) {'O4'} elseif ($pass5) {'O5'} else {'O6'}
        $tests += [pscustomobject][ordered]@{
            Period=$t; End=$periodEnds[$i]; Formal=$c.Formal[$i]; O1Pass=$pass1
            FvCoverage=$c.FvCoverage[$i]; SupplyLoss=$c.SupplyLoss[$i]; O2Pass=$pass2
            HbfCustomers=$c.HbfCustomers[$i]; HbfShare=$c.HbfShare[$i]; HbfGp=$c.HbfGp[$i]; O3Pass=$pass3
            GrowthGapPp=$gapPp; FirmLoss=$c.FirmLoss[$i]; O4Pass=$pass4
            OutsideNbm=$c.OutsideNbm[$i]; PricingCyclic=$c.PricingCyclic[$i]; O5Pass=$pass5; Assigned=$assigned
        }
    }

    # Terminal mechanics.
    $terminal = $null
    $terminalOwnerCash = [decimal]0
    $terminalValue = [decimal]0
    $preFadeTerminalValue = [decimal]0
    if ($c.Terminal) {
        $p10 = $rows[9]
        $revenue11 = $p10.Revenue * ([decimal]1 + $terminalGrowth)
        $gross11 = $revenue11 * $c.Gross[9]
        $opex11 = $revenue11 * $c.Opex[9]
        $ebit11 = $gross11 - $opex11
        $tax11 = if ($ebit11 -gt [decimal]0) { $ebit11 * $c.Tax[9] } else { [decimal]0 }
        $ni11 = $ebit11 - $tax11
        $da11 = $revenue11 * $c.DA[9]
        $capex11 = $revenue11 * $c.Capex[9]
        $nwc11 = $revenue11 * $c.Nwc[9]
        $wc11 = $nwc11 - $p10.NWC
        $required11 = if ($ni11 -gt [decimal]0) { $ni11 * $terminalGrowth / $r } else { [decimal]0 }
        if ($ni11 -gt [decimal]0) {
            $other11 = $required11 - ($capex11 - $da11 + $wc11)
            if ($other11 -lt [decimal]0) { $other11 = [decimal]0 }
        } else {
            # A solvent but uneconomic supply-fracture path continues to require
            # replacement-capacity funding. Owners bear the negative perpetuity;
            # only the formal-restructuring outcome terminates that obligation.
            $other11 = $revenue11 * $c.Other[9]
        }
        $netInvestment11 = $capex11 - $da11 + $wc11 + $other11
        $netBorrow11 = $L * $netInvestment11
        $terminalOwnerCash = $ni11 + $da11 - $capex11 - $wc11 - $other11 + $netBorrow11
        $terminalValue = $terminalOwnerCash / ($r - $terminalGrowth)
        $capital11 = $p10.CapitalAssets + $capex11 + $other11 - $da11
        $ic11 = $openingOperatingCash + $nwc11 + $capital11 + $openingGoodwill
        $reinvestmentRate = if ($ni11 -ne [decimal]0) { $netInvestment11 / $ni11 } else { [decimal]0 }
        $ronicGrowth = if ($reinvestmentRate -ne [decimal]0) { $terminalGrowth / $reinvestmentRate } else { [decimal]0 }
        $deltaIc = $ic11 - $p10.InvestedCapital
        $ronicBs = if ($deltaIc -ne [decimal]0) { ($ni11 - $p10.NetIncome) / $deltaIc } else { [decimal]0 }

        # Sensitivity holding P5 (or configured pre-fade) ratios indefinitely.
        $pf = [int]$c.PreFade
        $pfRevenue11 = $revenue11
        $pfEbit11 = $pfRevenue11 * ($c.Gross[$pf] - $c.Opex[$pf])
        $pfTax11 = if ($pfEbit11 -gt [decimal]0) { $pfEbit11 * $c.Tax[$pf] } else { [decimal]0 }
        $pfNi11 = $pfEbit11 - $pfTax11
        $pfDa11 = $pfRevenue11 * $c.DA[$pf]
        $pfCapex11 = $pfRevenue11 * $c.Capex[$pf]
        $pfWc11 = $p10.Revenue * $terminalGrowth * $c.Nwc[$pf]
        $pfOther11 = $pfRevenue11 * $c.Other[$pf]
        $pfOwnerCash11 = $pfNi11 + $pfDa11 - $pfCapex11 - $pfWc11 - $pfOther11
        $preFadeTerminalValue = $pfOwnerCash11 / ($r - $terminalGrowth)
        $terminal = [pscustomobject][ordered]@{
            Revenue=$revenue11; GrossMargin=$c.Gross[9]; OpexRatio=$c.Opex[9]; NetIncome=$ni11
            DA=$da11; Capex=$capex11; WCInvestment=$wc11; OtherReinvestment=$other11
            NetInvestment=$netInvestment11; NetBorrowing=$netBorrow11; OwnerCash=$terminalOwnerCash
            ReinvestmentRate=$reinvestmentRate; RonicGrowth=$ronicGrowth; InvestedCapital=$ic11
            DeltaInvestedCapital=$deltaIc; RonicBalanceSheet=$ronicBs; TerminalValue=$terminalValue
            PreFadePeriod=$pf+1; PreFadeOwnerCash=$pfOwnerCash11; PreFadeTerminalValue=$preFadeTerminalValue
        }
    }

    # Present values at base rate and rate sensitivities.
    $pvExplicit = [decimal]0
    foreach ($i in 0..9) { $pvExplicit += $rows[$i].OwnerCash / $discountFactor[$i] }
    $pvTerminal = if ($c.Terminal) { $terminalValue / $discountFactor[9] } else { [decimal]0 }
    $unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    $equity = if ($unflooredEquity -gt [decimal]0) { $unflooredEquity } else { [decimal]0 }
    $perShare = $equity / $shares

    $preFadeEquity = if ($c.Terminal) { $pvExplicit + $preFadeTerminalValue / $discountFactor[9] + $excessAssets } else { $equity }
    if ($preFadeEquity -lt [decimal]0) { $preFadeEquity = [decimal]0 }

    $sens = [ordered]@{}
    foreach ($rateName in @('Low','Base','High')) {
        $rate = if ($rateName -eq 'Low') { $r - (Dec '0.01') } elseif ($rateName -eq 'High') { $r + (Dec '0.01') } else { $r }
        $dfs = DiscountFactors $rate
        $pv = [decimal]0
        foreach ($i in 0..9) { $pv += $rows[$i].OwnerCash / $dfs[$i] }
        if ($c.Terminal) { $pv += ($terminalOwnerCash / ($rate - $terminalGrowth)) / $dfs[9] }
        $pv += $excessAssets
        if ($pv -lt [decimal]0) { $pv = [decimal]0 }
        $sens[$rateName] = $pv / $shares
    }

    $models[$id] = [pscustomobject][ordered]@{
        ID=$id; Name=$c.Name; Probability=$c.Probability; Rows=$rows; Tests=$tests; Terminal=$terminal
        PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; ExcessAssets=$excessAssets
        UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$perShare
        PerSharePostSplit=$perShare/[decimal]8; PerShareNoBorrow=$perShare
        PreFadePerShare=$preFadeEquity/$shares; RateLow=$sens.Low; RateBase=$sens.Base; RateHigh=$sens.High
    }
}

# Weighted scenario value and exact probability check.
$probabilitySum = [decimal]0
$weightedPerShare = [decimal]0
foreach ($id in $models.Keys) {
    $probabilitySum += $models[$id].Probability
    $weightedPerShare += $models[$id].Probability * $models[$id].PerShare
}
if ($probabilitySum -ne [decimal]1) { throw "Probabilities do not sum to one: $probabilitySum" }

Write-Output "DECIMAL_TEST|1+2=$known"
Write-Output ("CONSTANTS|Treasury={0}|ERP={1}|r={2}|g={3}|Shares={4}|PostSplitShares={5}|ExcessCash={6}|Nanya={7}|ExcessAssets={8}|OpeningNWC={9}|OpeningCapitalAssets={10}|OpeningGoodwill={11}|OpeningInvestedCapital={12}|Debt={13}|L={14}" -f (FmtPct $treasury10y 2),(FmtPct $impliedErp 2),(FmtPct $r 2),(FmtPct $terminalGrowth 2),(Fmt $shares 6),(Fmt $postSplitShares 6),(Fmt $excessCash 0),(Fmt $nanya 0),(Fmt $excessAssets 0),(Fmt $openingNwc 0),(Fmt $openingCapitalAssets 0),(Fmt $openingGoodwill 0),(Fmt $openingInvestedCapital 0),(Fmt $openingDebt 0),(FmtPct $L 2))

Write-Output 'P1_COMPONENTS|ID|Q2FY27|Q3FY27|Q4FY27|Q1FY28|Q2FY28|P1Total'
foreach ($id in $p1Component.Keys) {
    $q=$p1Component[$id]
    Write-Output ("P1_COMPONENTS|{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f $id,(Fmt $q[0] 0),(Fmt $q[1] 0),(Fmt $q[2] 0),(Fmt $q[3] 0),(Fmt $q[4] 0),(Fmt $p1Totals[$id] 1))
}

foreach ($id in $models.Keys) {
    $m=$models[$id]
    Write-Output ("OUTCOME|{0}|{1}|Probability={2}|PerShare={3}|PostSplit={4}|NoBorrow={5}|UnflooredEquity={6}|PVExplicit={7}|PVTerminal={8}|ExcessAssets={9}|PreFadePerShare={10}|Rate-100bp={11}|RateBase={12}|Rate+100bp={13}" -f $id,$m.Name,(FmtPct $m.Probability 0),(Fmt $m.PerShare 2),(Fmt $m.PerSharePostSplit 2),(Fmt $m.PerShareNoBorrow 2),(Fmt $m.UnflooredEquity 1),(Fmt $m.PvExplicit 1),(Fmt $m.PvTerminal 1),(Fmt $m.ExcessAssets 1),(Fmt $m.PreFadePerShare 2),(Fmt $m.RateLow 2),(Fmt $m.RateBase 2),(Fmt $m.RateHigh 2))
    Write-Output 'SCHEDULE|P|End|DC|Edge|Consumer|Revenue|Growth|GM|GP|Opex|EBIT|Interest|Pretax|Tax|NI|SBC|DA|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OwnerCash|OCMargin'
    foreach($x in $m.Rows){
        Write-Output ("SCHEDULE|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}|{22}|{23}" -f $x.Period,$x.End,(Fmt $x.DC 1),(Fmt $x.Edge 1),(Fmt $x.Consumer 1),(Fmt $x.Revenue 1),(FmtPct $x.Growth 1),(FmtPct $x.GrossMargin 1),(Fmt $x.GrossProfit 1),(Fmt $x.Opex 1),(Fmt $x.EBIT 1),(Fmt $x.Interest 1),(Fmt $x.Pretax 1),(Fmt $x.Tax 1),(Fmt $x.NetIncome 1),(Fmt $x.SBC 1),(Fmt $x.DA 1),(Fmt $x.Capex 1),(Fmt $x.WCInvestment 1),(Fmt $x.OtherReinvestment 1),(Fmt $x.NetInvestment 1),(Fmt $x.NetBorrowing 1),(Fmt $x.OwnerCash 1),(FmtPct $x.OwnerCashMargin 1))
    }
    Write-Output 'BALANCE|P|End|OperatingCash|NWC|CapitalAssets|Goodwill|InvestedCapital|Debt'
    foreach($x in $m.Rows){
        Write-Output ("BALANCE|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $x.Period,$x.End,(Fmt $x.OperatingCash 1),(Fmt $x.NWC 1),(Fmt $x.CapitalAssets 1),(Fmt $x.Goodwill 1),(Fmt $x.InvestedCapital 1),(Fmt $x.Debt 1))
    }
    Write-Output 'TEST|P|End|Formal|O1|FVCover|SupplyLoss|O2|HBFCust|HBFRevPct|HBFGP|O3|GapPp|FirmLoss|O4|OutsideNBM|PricingCyclic|O5|Assigned'
    foreach($x in $m.Tests){
        Write-Output ("TEST|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}" -f $x.Period,$x.End,(Fmt $x.Formal 0),$x.O1Pass,(Fmt $x.FvCoverage 0),(Fmt $x.SupplyLoss 1),$x.O2Pass,(Fmt $x.HbfCustomers 0),(Fmt $x.HbfShare 1),(Fmt $x.HbfGp 0),$x.O3Pass,(Fmt $x.GrowthGapPp 1),(Fmt $x.FirmLoss 0),$x.O4Pass,(Fmt $x.OutsideNbm 0),(Fmt $x.PricingCyclic 0),$x.O5Pass,$x.Assigned)
    }
    if($null -ne $m.Terminal){
        $z=$m.Terminal
        Write-Output ("TERMINAL|Revenue={0}|GM={1}|OpexRatio={2}|NI={3}|DA={4}|Capex={5}|WCInv={6}|OtherReinv={7}|NetInv={8}|NetBorrow={9}|OwnerCash={10}|ReinvestRate={11}|RONIC_g_over_RR={12}|InvestedCapital={13}|DeltaIC={14}|RONIC_BS={15}|TV={16}|PreFadeP={17}|PreFadeOCF={18}|PreFadeTV={19}" -f (Fmt $z.Revenue 1),(FmtPct $z.GrossMargin 1),(FmtPct $z.OpexRatio 1),(Fmt $z.NetIncome 1),(Fmt $z.DA 1),(Fmt $z.Capex 1),(Fmt $z.WCInvestment 1),(Fmt $z.OtherReinvestment 1),(Fmt $z.NetInvestment 1),(Fmt $z.NetBorrowing 1),(Fmt $z.OwnerCash 1),(FmtPct $z.ReinvestmentRate 1),(FmtPct $z.RonicGrowth 2),(Fmt $z.InvestedCapital 1),(Fmt $z.DeltaInvestedCapital 1),(FmtPct $z.RonicBalanceSheet 2),(Fmt $z.TerminalValue 1),$z.PreFadePeriod,(Fmt $z.PreFadeOwnerCash 1),(Fmt $z.PreFadeTerminalValue 1))
    } else {
        Write-Output 'TERMINAL|None; recovery/impairment mechanism'
    }
}

Write-Output ("WEIGHTED|ProbabilitySum={0}|PerShare={1}|PostSplitPerShare={2}" -f (Fmt $probabilitySum 9),(Fmt $weightedPerShare 2),(Fmt ($weightedPerShare/[decimal]8) 2))
