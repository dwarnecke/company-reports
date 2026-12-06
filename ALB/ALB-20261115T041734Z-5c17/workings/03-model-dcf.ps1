$ErrorActionPreference = 'Stop'

# Albemarle model-stage calculations. Monetary amounts are USD millions,
# volumes are thousand tonnes LCE, prices are USD/kg LCE-equivalent, rates are
# decimals, and shares are millions. All model arithmetic is decimal.

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$x, [int]$n = 1) { return $x.ToString("0.$(('0' * $n))", [Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$x, [int]$n = 1) { return (($x * (D '100')).ToString("0.$(('0' * $n))", [Globalization.CultureInfo]::InvariantCulture)) + '%' }
function DF([decimal]$rate, [int]$period) {
    $f = D '1'
    if ($period -gt 0) { 1..$period | ForEach-Object { $f = $f * ((D '1') + $rate) } }
    return $f
}
function DecArray([string[]]$items) { return @($items | ForEach-Object { D $_ }) }

# Required arithmetic smoke test.
$test = (D '1') + ((D '2') / (D '4'))
if ($test -ne (D '1.5')) { throw "Decimal arithmetic test failed: $test" }
"Decimal test: 1 + 2 / 4 = $(F $test 3) PASS"

# Common constants.
$valuationDate = [datetime]'2026-11-14'
$treasury10Y = D '0.0515'
$impliedERP = D '0.0441'
$r = $treasury10Y + $impliedERP
$g = D '0.025'
$shares = D '137.136849'
$excessAssets = D '1372.772'

# September 30, 2026 balance-sheet bridge.
$totalEquity = D '10820.029'
$openingDebt = D '1881.352'
$cash = D '1845.999'
$publicEquities = D '22.209'
$privateEquities = D '4.564'
$openingInvestedCapital = $totalEquity + $openingDebt - $cash - $publicEquities - $privateEquities
$L = $openingDebt / $openingInvestedCapital

# Operating working capital: trade AR + other AR + inventory + other current
# assets - third-party AP - related-party AP - accrued expenses - taxes payable.
$openingNWC = (D '606.375') + (D '145.065') + (D '1392.595') + (D '242.729') - (D '684.046') - (D '330.110') - (D '530.903') - (D '124.260')
$ttmRevenue = D '6153.172'
$openingNwcRatio = $openingNWC / $ttmRevenue
$openingLongLivedOperatingCapital = $openingInvestedCapital - $openingNWC

"`nCOMMON CONSTANTS"
"Treasury $(P $treasury10Y 2) + ERP $(P $impliedERP 2) = r $(P $r 2)"
"Invested capital = equity $(F $totalEquity 3) + debt $(F $openingDebt 3) - cash $(F $cash 3) - public equities $(F $publicEquities 3) - private equities $(F $privateEquities 3) = $(F $openingInvestedCapital 3)"
"L = debt $(F $openingDebt 3) / invested capital $(F $openingInvestedCapital 3) = $(P $L 6)"
"Operating NWC = $(F $openingNWC 3); NWC/TTM revenue = $(P $openingNwcRatio 3); opening long-lived operating capital = $(F $openingLongLivedOperatingCapital 3)"

# Each solvent outcome is a complete representative operating path. Arrays are
# periods 1-10 ending on each anniversary of the valuation date. Period 10
# capex is solved from the terminal reinvestment rate rather than hard-coded.
$scenarios = @(
    [pscustomobject]@{
        ID='O1'; Name='Disciplined brownfields'; Probability=D '0.47'; G=$g
        Volume=DecArray @('246','260','273','286','297','307','315','321','326','328')
        Price=DecArray @('17.50','17.80','18.10','18.40','18.70','19.00','19.30','19.60','20.00','20.40')
        SpecialtiesRevenue=DecArray @('1500','1530','1561','1592','1624','1656','1689','1723','1757','1801')
        OtherRevenue=DecArray @('120','120','122','124','126','129','132','135','138','142')
        EnergyMargin=DecArray @('0.50','0.48','0.46','0.43','0.40','0.37','0.35','0.33','0.31','0.30')
        SpecialtiesMargin=DecArray @('0.23','0.23','0.225','0.22','0.215','0.21','0.205','0.20','0.20','0.20')
        CorporateEBITDA=DecArray @('-20','-20','-20','-20','-20','-20','-20','-20','-20','-20')
        DA=DecArray @('650','660','670','680','690','700','710','720','730','740')
        Capex=DecArray @('390','500','650','750','800','800','800','820','840','0')
        NwcRatio=DecArray @('0.1166','0.117','0.118','0.119','0.120','0.120','0.120','0.120','0.120','0.120')
        TaxRate=DecArray @('0.22','0.22','0.22','0.22','0.22','0.22','0.22','0.22','0.22','0.22')
        DebtRate=DecArray @('0.055','0.0575','0.060','0.060','0.060','0.060','0.060','0.060','0.060','0.060')
        NciSpecRate=D '0.045'; PrefDividend=D '41.683'; OtherReinvestment=DecArray @('0','0','0','0','0','0','0','0','0','0')
        TerminalRONIC=D '0.100'; Post2044Margin=D '0.240'; Post2044RONIC=D '0.0956'; ExplicitSalarTail=$true
    },
    [pscustomobject]@{
        ID='O2'; Name='Resource squeeze'; Probability=D '0.24'; G=$g
        Volume=DecArray @('255','275','297','321','345','369','390','407','420','424')
        Price=DecArray @('25.50','27.00','28.00','28.50','29.00','29.50','30.00','30.50','31.00','31.50')
        SpecialtiesRevenue=DecArray @('1550','1597','1645','1694','1745','1797','1851','1907','1964','2023')
        OtherRevenue=DecArray @('120','122','124','126','129','132','135','138','141','145')
        EnergyMargin=DecArray @('0.63','0.62','0.61','0.58','0.55','0.52','0.49','0.46','0.44','0.42')
        SpecialtiesMargin=DecArray @('0.24','0.24','0.235','0.23','0.225','0.22','0.215','0.21','0.21','0.21')
        CorporateEBITDA=DecArray @('-20','-20','-20','-20','-20','-20','-20','-20','-20','-20')
        DA=DecArray @('700','720','750','780','810','840','870','900','930','960')
        Capex=DecArray @('600','800','950','1100','1250','1350','1400','1350','1300','0')
        NwcRatio=DecArray @('0.130','0.132','0.134','0.136','0.138','0.140','0.140','0.140','0.140','0.140')
        TaxRate=DecArray @('0.23','0.23','0.23','0.23','0.23','0.23','0.23','0.23','0.23','0.23')
        DebtRate=DecArray @('0.055','0.0575','0.060','0.060','0.060','0.060','0.060','0.060','0.060','0.060')
        NciSpecRate=D '0.045'; PrefDividend=D '41.683'; OtherReinvestment=DecArray @('0','0','0','0','0','0','0','0','0','0')
        TerminalRONIC=D '0.115'; Post2044Margin=D '0.320'; Post2044RONIC=D '0.105'; ExplicitSalarTail=$true
    },
    [pscustomobject]@{
        ID='O3'; Name='Supply saturation'; Probability=D '0.21'; G=$g
        Volume=DecArray @('238','242','245','248','251','254','257','260','263','266')
        Price=DecArray @('11.00','10.50','10.70','10.90','11.10','11.30','11.50','11.70','11.90','12.10')
        SpecialtiesRevenue=DecArray @('1450','1472','1494','1516','1539','1562','1585','1609','1633','1657')
        OtherRevenue=DecArray @('100','100','101','102','103','104','105','106','107','108')
        EnergyMargin=DecArray @('0.28','0.25','0.23','0.22','0.21','0.20','0.20','0.20','0.20','0.20')
        SpecialtiesMargin=DecArray @('0.20','0.195','0.19','0.185','0.18','0.18','0.18','0.18','0.18','0.18')
        CorporateEBITDA=DecArray @('-20','-20','-20','-20','-20','-20','-20','-20','-20','-20')
        DA=DecArray @('650','640','620','600','580','560','550','540','530','520')
        Capex=DecArray @('300','350','400','450','500','520','530','540','550','0')
        NwcRatio=DecArray @('0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100')
        TaxRate=DecArray @('0.20','0.20','0.20','0.20','0.20','0.20','0.20','0.20','0.20','0.20')
        DebtRate=DecArray @('0.055','0.0575','0.060','0.060','0.060','0.060','0.060','0.060','0.060','0.060')
        NciSpecRate=D '0.045'; PrefDividend=D '41.683'; OtherReinvestment=DecArray @('0','0','0','0','0','0','0','0','0','0')
        TerminalRONIC=D '0.080'; Post2044Margin=D '0'; Post2044RONIC=D '0.080'; ExplicitSalarTail=$false
    },
    [pscustomobject]@{
        ID='O4'; Name='License erosion'; Probability=D '0.07'; G=D '0.020'
        Volume=DecArray @('240','248','180','184','188','192','196','200','204','208')
        Price=DecArray @('17.50','18.00','19.00','19.40','19.80','20.20','20.60','21.00','21.40','21.80')
        SpecialtiesRevenue=DecArray @('1450','1470','1100','1122','1144','1167','1190','1214','1238','1263')
        OtherRevenue=DecArray @('100','100','80','80','81','82','83','84','85','86')
        EnergyMargin=DecArray @('0.45','0.42','0.20','0.18','0.18','0.19','0.20','0.21','0.22','0.22')
        SpecialtiesMargin=DecArray @('0.23','0.22','0.12','0.14','0.15','0.16','0.17','0.17','0.17','0.17')
        CorporateEBITDA=DecArray @('-20','-20','-30','-30','-30','-30','-30','-30','-30','-30')
        DA=DecArray @('670','680','650','620','600','590','580','570','560','550')
        Capex=DecArray @('400','550','900','900','750','650','600','580','570','0')
        NwcRatio=DecArray @('0.120','0.120','0.120','0.120','0.120','0.120','0.120','0.120','0.120','0.120')
        TaxRate=DecArray @('0.20','0.20','0.18','0.18','0.18','0.18','0.18','0.18','0.18','0.18')
        DebtRate=DecArray @('0.055','0.0575','0.060','0.060','0.060','0.060','0.060','0.060','0.060','0.060')
        NciSpecRate=D '0.045'; PrefDividend=D '41.683'; OtherReinvestment=DecArray @('0','0','0','0','0','0','0','0','0','0')
        TerminalRONIC=D '0.070'; Post2044Margin=D '0'; Post2044RONIC=D '0.070'; ExplicitSalarTail=$false
    }
)

function Build-Scenario($s, [bool]$useNetBorrowing) {
    $rows = @()
    $debt = $openingDebt
    $nwc = $openingNWC
    $longLived = $openingLongLivedOperatingCapital

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $date = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
        $energyRevenue = $s.Volume[$i] * $s.Price[$i]
        $revenue = $energyRevenue + $s.SpecialtiesRevenue[$i] + $s.OtherRevenue[$i]
        $ebitda = ($energyRevenue * $s.EnergyMargin[$i]) + ($s.SpecialtiesRevenue[$i] * $s.SpecialtiesMargin[$i]) + $s.CorporateEBITDA[$i]
        $da = $s.DA[$i]
        $ebit = $ebitda - $da
        $interest = $debt * $s.DebtRate[$i]
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt (D '0')) { $pretax * $s.TaxRate[$i] } else { D '0' }
        $nci = $s.SpecialtiesRevenue[$i] * $s.NciSpecRate
        $pref = if ($period -eq 1) { $s.PrefDividend } else { D '0' }
        $niCommon = $pretax - $tax - $nci - $pref
        $closingNwc = $revenue * $s.NwcRatio[$i]
        $wcInvestment = $closingNwc - $nwc
        $otherReinvestment = $s.OtherReinvestment[$i]
        $nopat = $ebit * ((D '1') - $s.TaxRate[$i])

        if ($period -eq 10) {
            # Make the operating balance sheet itself grow at terminal g. This
            # keeps revenue, capital and debt growth mutually consistent.
            $openingIcForYear = $longLived + $nwc
            $targetNetInvestment = $openingIcForYear * $s.G
            $capex = $da + $targetNetInvestment - $wcInvestment - $otherReinvestment
        } else {
            $capex = $s.Capex[$i]
        }

        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($useNetBorrowing) { $L * $netInvestment } else { D '0' }
        $ownerCash = $niCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $longLived = $longLived + $capex - $da + $otherReinvestment
        $closingIC = $longLived + $closingNwc
        $closingDebt = $debt + $netBorrowing
        $operatingEquity = $closingIC - $closingDebt
        $discountFactor = DF $r $period
        $pv = $ownerCash / $discountFactor

        $rows += [pscustomobject]@{
            Period=$period; Date=$date; Volume=$s.Volume[$i]; Price=$s.Price[$i]
            EnergyRevenue=$energyRevenue; SpecialtiesRevenue=$s.SpecialtiesRevenue[$i]; OtherRevenue=$s.OtherRevenue[$i]; Revenue=$revenue
            EBITDA=$ebitda; EBITDAMargin=$ebitda/$revenue; DA=$da; EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; TaxRate=$s.TaxRate[$i]
            NCI=$nci; PreferredDividend=$pref; NICommon=$niCommon; Capex=$capex; NWC=$closingNwc; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            LongLivedCapital=$longLived; InvestedCapital=$closingIC; Debt=$closingDebt; OperatingEquity=$operatingEquity
            NOPAT=$nopat; DiscountFactor=$discountFactor; PV=$pv; NwcRatio=$s.NwcRatio[$i]; DebtRate=$s.DebtRate[$i]
        }
        $debt = $closingDebt
        $nwc = $closingNwc
    }
    return ,$rows
}

function Get-Terminal($s, $last, [bool]$useNetBorrowing, [decimal]$hurdle) {
    $debt = $last.Debt
    $ic = $last.InvestedCapital
    $revenue = $last.Revenue
    $nwc = $last.NWC
    $margin0 = $last.EBITDAMargin
    $daRatio = $last.DA / $last.Revenue
    $nciRatio = $last.NCI / $last.Revenue
    $terminalAtT10 = D '0'
    $lastTail = $null

    if ($s.ExplicitSalarTail) {
        # Eight annual receipts carry the January 2044 Salar expiry from the
        # period-10 date (2036-11-14) into the post-right steady state.
        for ($k = 1; $k -le 8; $k++) {
            $portion = (D "$k") / (D '8')
            $revenue = $revenue * ((D '1') + $s.G)
            $margin = $margin0 + (($s.Post2044Margin - $margin0) * $portion)
            $da = $revenue * $daRatio
            $ebitda = $revenue * $margin
            $ebit = $ebitda - $da
            $taxRate = $s.TaxRate[9]
            $nopat = $ebit * ((D '1') - $taxRate)
            $openingIcForYear = $ic
            $netInvestment = $openingIcForYear * $s.G
            $ronic = $nopat / $openingIcForYear
            $ic += $netInvestment
            $closingNwc = $revenue * $s.NwcRatio[9]
            $wcInvestment = $closingNwc - $nwc
            $capex = $da + $netInvestment - $wcInvestment
            $netBorrowing = if ($useNetBorrowing) { $L * $netInvestment } else { D '0' }
            $interest = $debt * $s.DebtRate[9]
            $pretax = $ebit - $interest
            $tax = if ($pretax -gt (D '0')) { $pretax * $taxRate } else { D '0' }
            $nci = $revenue * $nciRatio
            $niCommon = $pretax - $tax - $nci
            $ownerCash = $niCommon + $da - $capex - $wcInvestment + $netBorrowing
            $terminalAtT10 += $ownerCash / (DF $hurdle $k)
            $debt += $netBorrowing
            $nwc = $closingNwc
            $lastTail = [pscustomobject]@{ TailPeriod=$k; Date=$valuationDate.AddYears(10+$k).ToString('yyyy-MM-dd'); Revenue=$revenue; EBITDA=$ebitda; Margin=$margin; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NOPAT=$nopat; RONIC=$ronic; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Debt=$debt; InvestedCapital=$ic; AverageIC=($openingIcForYear+$ic)/(D '2') }
        }
        $perpetuityAtT18 = ($lastTail.OwnerCash * ((D '1') + $s.G)) / ($hurdle - $s.G)
        $terminalAtT10 += $perpetuityAtT18 / (DF $hurdle 8)
        return [pscustomobject]@{ ValueAtT10=$terminalAtT10; TerminalYear=$lastTail; PerpetuityAtTail=$perpetuityAtT18; ExplicitTail=$true }
    }

    $revenue = $revenue * ((D '1') + $s.G)
    $margin = $margin0
    $da = $revenue * $daRatio
    $ebitda = $revenue * $margin
    $ebit = $ebitda - $da
    $taxRate = $s.TaxRate[9]
    $nopat = $ebit * ((D '1') - $taxRate)
    $openingIcForYear = $ic
    $netInvestment = $openingIcForYear * $s.G
    $terminalRonic = $nopat / $openingIcForYear
    $ic += $netInvestment
    $closingNwc = $revenue * $s.NwcRatio[9]
    $wcInvestment = $closingNwc - $nwc
    $capex = $da + $netInvestment - $wcInvestment
    $netBorrowing = if ($useNetBorrowing) { $L * $netInvestment } else { D '0' }
    $interest = $debt * $s.DebtRate[9]
    $pretax = $ebit - $interest
    $tax = if ($pretax -gt (D '0')) { $pretax * $taxRate } else { D '0' }
    $nci = $revenue * $nciRatio
    $niCommon = $pretax - $tax - $nci
    $ownerCash = $niCommon + $da - $capex - $wcInvestment + $netBorrowing
    $terminalAtT10 = $ownerCash / ($hurdle - $s.G)
    $lastTail = [pscustomobject]@{ TailPeriod=1; Date=$valuationDate.AddYears(11).ToString('yyyy-MM-dd'); Revenue=$revenue; EBITDA=$ebitda; Margin=$margin; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NOPAT=$nopat; RONIC=$terminalRonic; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Debt=$debt+$netBorrowing; InvestedCapital=$ic; AverageIC=($openingIcForYear+$ic)/(D '2') }
    return [pscustomobject]@{ ValueAtT10=$terminalAtT10; TerminalYear=$lastTail; PerpetuityAtTail=$terminalAtT10; ExplicitTail=$false }
}

function Get-EquityValue($s, $rows, [bool]$useNetBorrowing, [decimal]$hurdle) {
    $pvAnnual = D '0'
    foreach ($row in $rows) { $pvAnnual += $row.OwnerCash / (DF $hurdle $row.Period) }
    $terminal = Get-Terminal $s $rows[-1] $useNetBorrowing $hurdle
    $pvTerminal = $terminal.ValueAtT10 / (DF $hurdle 10)
    $equity = $pvAnnual + $pvTerminal + $excessAssets
    return [pscustomobject]@{ PVAnnual=$pvAnnual; PVTerminal=$pvTerminal; Equity=$equity; PerShare=$equity/$shares; Terminal=$terminal }
}

function Build-PreFadeHold($s, $baseRows) {
    $rows = @()
    0..4 | ForEach-Object { $rows += $baseRows[$_] }
    $prev = $rows[-1]
    $growth = ($baseRows[4].Revenue / $baseRows[3].Revenue) - (D '1')
    $margin = $baseRows[4].EBITDAMargin
    $daRatio = $baseRows[4].DA / $baseRows[4].Revenue
    $capexRatio = $baseRows[4].Capex / $baseRows[4].Revenue
    $nwcRatio = $baseRows[4].NwcRatio
    $nciRatio = $baseRows[4].NCI / $baseRows[4].Revenue
    $taxRate = $baseRows[4].TaxRate
    $debt = $prev.Debt
    $longLived = $prev.LongLivedCapital
    $nwc = $prev.NWC

    for ($period = 6; $period -le 10; $period++) {
        $revenue = $prev.Revenue * ((D '1') + $growth)
        $ebitda = $revenue * $margin
        $da = $revenue * $daRatio
        $ebit = $ebitda - $da
        $interest = $debt * $s.DebtRate[$period-1]
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt (D '0')) { $pretax * $taxRate } else { D '0' }
        $nci = $revenue * $nciRatio
        $niCommon = $pretax - $tax - $nci
        $closingNwc = $revenue * $nwcRatio
        $wcInvestment = $closingNwc - $nwc
        $capex = $revenue * $capexRatio
        $netInvestment = $capex - $da + $wcInvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $niCommon + $da - $capex - $wcInvestment + $netBorrowing
        $longLived += $capex - $da
        $closingIC = $longLived + $closingNwc
        $debt += $netBorrowing
        $row = [pscustomobject]@{
            Period=$period; Date=$valuationDate.AddYears($period).ToString('yyyy-MM-dd'); Volume=D '0'; Price=D '0'; EnergyRevenue=D '0'; SpecialtiesRevenue=D '0'; OtherRevenue=D '0'; Revenue=$revenue
            EBITDA=$ebitda; EBITDAMargin=$margin; DA=$da; EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; TaxRate=$taxRate; NCI=$nci; PreferredDividend=D '0'; NICommon=$niCommon
            Capex=$capex; NWC=$closingNwc; WCInvestment=$wcInvestment; OtherReinvestment=D '0'; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            LongLivedCapital=$longLived; InvestedCapital=$closingIC; Debt=$debt; OperatingEquity=$closingIC-$debt; NOPAT=$ebit*((D '1')-$taxRate)
            DiscountFactor=DF $r $period; PV=$ownerCash/(DF $r $period); NwcRatio=$nwcRatio; DebtRate=$s.DebtRate[$period-1]
        }
        $rows += $row
        $prev = $row
        $nwc = $closingNwc
    }
    return ,$rows
}

$results = @{}
foreach ($s in $scenarios) {
    $mainRows = Build-Scenario $s $true
    $zeroRows = Build-Scenario $s $false
    $mainValue = Get-EquityValue $s $mainRows $true $r
    $zeroValue = Get-EquityValue $s $zeroRows $false $r
    $lowRateValue = Get-EquityValue $s $mainRows $true ($r - (D '0.01'))
    $highRateValue = Get-EquityValue $s $mainRows $true ($r + (D '0.01'))
    $holdRows = Build-PreFadeHold $s $mainRows
    $holdValue = Get-EquityValue $s $holdRows $true $r
    $results[$s.ID] = [pscustomobject]@{ Scenario=$s; Rows=$mainRows; ZeroRows=$zeroRows; Main=$mainValue; Zero=$zeroValue; LowRate=$lowRateValue; HighRate=$highRateValue; Hold=$holdValue; HoldRows=$holdRows }
}

# Period-1 construction. Forty-seven days of Q4 2026 remain after the
# valuation date, followed by 318 days of calendar 2027. The Q4 annualized
# inputs are outcome conditions; the full-2027 component is solved so the two
# pieces reproduce the period-1 schedule exactly.
$q3AnnualRevenue = (D '1553.097') * (D '4')
$q3AnnualEBITDA = ((D '658.535') - (D '13.025')) * (D '4')
$q3AnnualMargin = $q3AnnualEBITDA / $q3AnnualRevenue
$q3AnnualCapex = (D '80.374') * (D '4')
$q3AnnualDA = (D '168.404') * (D '4')
$q3CombinedTaxRate = ((D '21.900') + (D '85.403')) / ((D '645.510') - (D '168.404') - (D '27.803'))
$stubWeight = (D '47') / (D '365')
$futureWeight = (D '318') / (D '365')
function Solve-Calendar2027([decimal]$period1, [decimal]$q4Annualized) { return ($period1 - ($stubWeight*$q4Annualized)) / $futureWeight }

$period1Components = [ordered]@{
    O1=[pscustomobject]@{Q4Revenue=D '5400'; Q4Margin=D '0.38'; Q4Capex=$q3AnnualCapex; Q4DA=$q3AnnualDA; Q4Volume=D '224'}
    O2=[pscustomobject]@{Q4Revenue=D '8000'; Q4Margin=D '0.55'; Q4Capex=D '500'; Q4DA=D '700'; Q4Volume=D '224'}
    O3=[pscustomobject]@{Q4Revenue=D '4000'; Q4Margin=D '0.18'; Q4Capex=D '250'; Q4DA=D '640'; Q4Volume=D '224'}
    O4=[pscustomobject]@{Q4Revenue=D '5400'; Q4Margin=D '0.38'; Q4Capex=$q3AnnualCapex; Q4DA=$q3AnnualDA; Q4Volume=D '224'}
}

"`nPERIOD-1 COMPONENT CONSTRUCTION"
"Weights: 47/365 remaining Q4 2026 + 318/365 calendar 2027 = $(F ($stubWeight+$futureWeight) 6)"
"Q3 annualized benchmark: revenue $(F $q3AnnualRevenue 1); adjusted EBITDA margin $(P $q3AnnualMargin 2); capex $(F $q3AnnualCapex 1); D&A $(F $q3AnnualDA 1); reported ETR 16.4%; combined tax burden including proportionate Windfield tax $(P $q3CombinedTaxRate 2)"
"ID | Q4 annualized revenue | solved CY2027 revenue | Q4 EBITDA margin | solved CY2027 EBITDA margin | Q4 capex | solved CY2027 capex | Q4 D&A | solved CY2027 D&A | Q4 annualized volume | solved CY2027 volume | reproduced P1 revenue"
foreach ($id in @('O1','O2','O3','O4')) {
    $c = $period1Components[$id]
    $x = $results[$id].Rows[0]
    $cyRevenue = Solve-Calendar2027 $x.Revenue $c.Q4Revenue
    $cyEbitda = Solve-Calendar2027 $x.EBITDA ($c.Q4Revenue*$c.Q4Margin)
    $cyMargin = $cyEbitda/$cyRevenue
    $cyCapex = Solve-Calendar2027 $x.Capex $c.Q4Capex
    $cyDA = Solve-Calendar2027 $x.DA $c.Q4DA
    $cyVolume = Solve-Calendar2027 $x.Volume $c.Q4Volume
    $reproduced = ($stubWeight*$c.Q4Revenue)+($futureWeight*$cyRevenue)
    "{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11}" -f $id,(F $c.Q4Revenue 1),(F $cyRevenue 1),(P $c.Q4Margin 1),(P $cyMargin 1),(F $c.Q4Capex 1),(F $cyCapex 1),(F $c.Q4DA 1),(F $cyDA 1),(F $c.Q4Volume 1),(F $cyVolume 1),(F $reproduced 1)
}

foreach ($id in @('O1','O2','O3','O4')) {
    $res = $results[$id]
    $s = $res.Scenario
    "`n============================================================"
    "$($s.ID) $($s.Name.ToUpper())"
    "INCOME AND OWNER-CASH SCHEDULE (USDm except volume/price)"
    "P | end date | kt | $/kg | Energy rev | Spec rev | Total rev | EBITDA | EBITDA % | D&A | EBIT | interest | tax | NCI+pref | common NI | capex | WC inv | net borrow | owner cash | PV"
    foreach ($x in $res.Rows) {
        "{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15} | {16} | {17} | {18} | {19}" -f $x.Period,$x.Date,(F $x.Volume 1),(F $x.Price 2),(F $x.EnergyRevenue 1),(F $x.SpecialtiesRevenue 1),(F $x.Revenue 1),(F $x.EBITDA 1),(P $x.EBITDAMargin 1),(F $x.DA 1),(F $x.EBIT 1),(F $x.Interest 1),(F $x.Tax 1),(F ($x.NCI+$x.PreferredDividend) 1),(F $x.NICommon 1),(F $x.Capex 1),(F $x.WCInvestment 1),(F $x.NetBorrowing 1),(F $x.OwnerCash 1),(F $x.PV 1)
    }
    "OPERATING BALANCE-SHEET ROLL-FORWARD (USDm)"
    "P | NWC | long-lived operating capital | invested capital | debt | operating equity | debt / IC"
    foreach ($x in $res.Rows) {
        "{0} | {1} | {2} | {3} | {4} | {5} | {6}" -f $x.Period,(F $x.NWC 1),(F $x.LongLivedCapital 1),(F $x.InvestedCapital 1),(F $x.Debt 1),(F $x.OperatingEquity 1),(P ($x.Debt/$x.InvestedCapital) 1)
    }
    $t = $res.Main.Terminal.TerminalYear
    "TERMINAL: date $($t.Date); revenue $(F $t.Revenue 1); EBITDA margin $(P $t.Margin 1); D&A $(F $t.DA 1); capex $(F $t.Capex 1); WC investment $(F $t.WCInvestment 1); net investment $(F $t.NetInvestment 1); NOPAT $(F $t.NOPAT 1); reinvestment rate $(P ($t.NetInvestment/$t.NOPAT) 2); RONIC g/reinvestment $(P ($s.G/($t.NetInvestment/$t.NOPAT)) 2); net borrowing $(F $t.NetBorrowing 1); owner cash $(F $t.OwnerCash 1)"
    $last = $res.Rows[-1]
    $prior = $res.Rows[-2]
    $steadyDeltaNopat = $t.NOPAT * $s.G
    $steadyDeltaIc = $t.InvestedCapital * $s.G
    "BALANCE-SHEET RETURN CHECK: period-10 NOPAT / average IC = $(P ($last.NOPAT/(($last.InvestedCapital+$prior.InvestedCapital)/(D '2'))) 2); terminal NOPAT / average IC = $(P ($t.NOPAT/$t.AverageIC) 2); steady-state delta NOPAT / delta IC = $(P ($steadyDeltaNopat/$steadyDeltaIc) 2); r = $(P $r 2)"
    "VALUATION: PV annual $(F $res.Main.PVAnnual 1) + PV terminal $(F $res.Main.PVTerminal 1) + excess assets $(F $excessAssets 1) = equity $(F $res.Main.Equity 1); per share $(F $res.Main.PerShare 2)"
    "ZERO NET BORROWING: per share $(F $res.Zero.PerShare 2)"
    "RATE SENSITIVITY: r-100bp $(F $res.LowRate.PerShare 2); r $(F $res.Main.PerShare 2); r+100bp $(F $res.HighRate.PerShare 2)"
    "PRE-FADE HOLD: year-5 revenue growth $(P (($res.Rows[4].Revenue/$res.Rows[3].Revenue)-(D '1')) 2), EBITDA margin $(P $res.Rows[4].EBITDAMargin 2), D&A/revenue $(P ($res.Rows[4].DA/$res.Rows[4].Revenue) 2), capex/revenue $(P ($res.Rows[4].Capex/$res.Rows[4].Revenue) 2), NWC/revenue $(P $res.Rows[4].NwcRatio 2), held in periods 6-10; per share $(F $res.Hold.PerShare 2)"
}

# O5 is a restructuring mechanism, not a going-concern operating DCF. Excess
# assets are counted once at the valuation date; negative pre-event owner cash
# represents the owners' funding shortfall and common recovery is zero.
$o5Probability = D '0.01'
$o5Flows = @(
    [pscustomobject]@{Period=1; Date='2027-11-14'; Revenue=D '4000'; EBITDA=D '400'; NICommon=D '-720'; DA=D '480'; Capex=D '200'; WC=D '80'; Other=D '0'; NetBorrowing=D '0'},
    [pscustomobject]@{Period=2; Date='2028-11-14'; Revenue=D '3500'; EBITDA=D '175'; NICommon=D '-700'; DA=D '420'; Capex=D '210'; WC=D '70'; Other=D '50'; NetBorrowing=D '0'},
    [pscustomobject]@{Period=3; Date='2029-11-14'; Revenue=D '3000'; EBITDA=D '0'; NICommon=D '-600'; DA=D '360'; Capex=D '180'; WC=D '60'; Other=D '70'; NetBorrowing=D '0'}
)
$o5Pv = D '0'
$o5Cumulative = D '0'
foreach ($x in $o5Flows) {
    $x | Add-Member -NotePropertyName OwnerCash -NotePropertyValue ($x.NICommon+$x.DA-$x.Capex-$x.WC-$x.Other+$x.NetBorrowing)
    $x | Add-Member -NotePropertyName PV -NotePropertyValue ($x.OwnerCash/(DF $r $x.Period))
    $o5Pv += $x.PV
    $o5Cumulative += $x.OwnerCash
}
$o5Recovery = D '0'
$o5UnflooredEquity = $excessAssets + $o5Pv + $o5Recovery
$o5UnflooredPerShare = $o5UnflooredEquity/$shares
$o5PerShare = if ($o5UnflooredPerShare -lt (D '0')) { D '0' } else { $o5UnflooredPerShare }
function Get-O5PerShare([decimal]$hurdle) {
    $pv = D '0'
    foreach ($x in $o5Flows) { $pv += $x.OwnerCash/(DF $hurdle $x.Period) }
    $unfloored = ($excessAssets+$pv+$o5Recovery)/$shares
    if ($unfloored -lt (D '0')) { return D '0' }
    return $unfloored
}
$o5LowRatePerShare = Get-O5PerShare ($r-(D '0.01'))
$o5HighRatePerShare = Get-O5PerShare ($r+(D '0.01'))

"`n============================================================"
"O5 FUNDING BREAK"
"P | end date | revenue | EBITDA margin | common NI | D&A | capex | WC investment | other reinvestment | net borrowing | owner cash | PV"
foreach ($x in $o5Flows) {
    "{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11}" -f $x.Period,$x.Date,(F $x.Revenue 1),(P ($x.EBITDA/$x.Revenue) 1),(F $x.NICommon 1),(F $x.DA 1),(F $x.Capex 1),(F $x.WC 1),(F $x.Other 1),(F $x.NetBorrowing 1),(F $x.OwnerCash 1),(F $x.PV 1)
}
"Common recovery at restructuring: $(F $o5Recovery 1); cumulative owner funding: $(F $o5Cumulative 1); unfloored equity $(F $o5UnflooredEquity 1); unfloored per share $(F $o5UnflooredPerShare 2); reported per share after zero floor $(F $o5PerShare 2)"
"RATE SENSITIVITY after zero floor: r-100bp $(F $o5LowRatePerShare 2); r $(F $o5PerShare 2); r+100bp $(F $o5HighRatePerShare 2)"

$weightedValue = D '0'
$probabilitySum = $o5Probability
foreach ($id in @('O1','O2','O3','O4')) { $weightedValue += $results[$id].Scenario.Probability * $results[$id].Main.PerShare }
foreach ($id in @('O1','O2','O3','O4')) { $probabilitySum += $results[$id].Scenario.Probability }
$weightedValue += $o5Probability * $o5PerShare
$probabilityDifference = $probabilitySum - (D '1')
if ($probabilityDifference -lt (D '0')) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt (D '0.000000001')) { throw "Probability sum failed: $probabilitySum" }
"`nOUTCOME VALUES"
"ID | name | probability | per-share value | weighted contribution"
foreach ($id in @('O1','O2','O3','O4')) {
    $res=$results[$id]
    "{0} | {1} | {2} | {3} | {4}" -f $id,$res.Scenario.Name,(F $res.Scenario.Probability 2),(F $res.Main.PerShare 2),(F ($res.Scenario.Probability*$res.Main.PerShare) 2)
}
"O5 | Funding break | 0.01 | $(F $o5PerShare 2) | $(F ($o5Probability*$o5PerShare) 2)"
"Probability sum: $($probabilitySum.ToString('0.000000000')) PASS"
"Probability-weighted scenario value per share: $(F $weightedValue 2)"
