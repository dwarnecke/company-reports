# Alphabet (GOOGL) outcome DCF model at November 12, 2026.
# Units: USD millions except per-share values and rates.
# All arithmetic that affects valuation uses [decimal]. Discount factors are
# built by repeated decimal multiplication; [math]::Pow is not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function A([string[]]$Values) { return @($Values | ForEach-Object { D $_ }) }
function Assert-Close([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label) {
    [decimal]$difference = $Actual - $Expected
    if ($difference -lt (D '0')) { $difference = -$difference }
    if ($difference -gt $Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected tolerance=$Tolerance"
    }
}
function F([decimal]$Value, [int]$Places = 1) {
    return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture)
}
function P([decimal]$Value, [int]$Places = 1) {
    return ($Value * (D '100')).ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) + '%'
}

# Known arithmetic test required before model calculations.
Assert-Close ((D '2') + (D '3')) (D '5') (D '0') 'Known arithmetic test'

# Common constants.
$Treasury10Y = D '0.0510'             # Treasury, 11/12/2026, nominal 10-year par yield.
$ImpliedERP = D '0.0441'              # Damodaran, 11/01/2026, TTM adjusted-payout ERP.
$R = $Treasury10Y + $ImpliedERP
$ValuationDate = [datetime]'2026-11-12'
$Shares = D '12478.751'               # Point-date diluted economic shares, millions.
$ExcessAssets = D '370328'             # Research-stage gross separately valued assets.

# September 30, 2026 operating balance sheet.
$TotalAssets = D '1003312'
$TotalLiabilities = D '325763'
$FiledDebt = D '126118'                # Current + long-term carrying amount; excludes lease liabilities.
$OperatingAssets = $TotalAssets - $ExcessAssets
$OperatingLiabilities = $TotalLiabilities - $FiledDebt
$FiledInvestedCapital = $OperatingAssets - $OperatingLiabilities
$L = $FiledDebt / $FiledInvestedCapital

# October 8, 2026 Waymo loan occurred after the latest balance sheet but before
# valuation. Proceeds are treated as operating cash and debt, net zero at entry.
$WaymoLoan = D '5000'
$OpeningInvestedCapital = $FiledInvestedCapital + $WaymoLoan
$OpeningDebt = $FiledDebt + $WaymoLoan

# Latest-quarter annualized comparison figures.
$Q3RevenueAnnualized = (D '127577') * (D '4')
# Add back the separately disclosed $1.0bn Q3 DMA fine for the requested
# latest-quarter run rate excluding identified operating one-offs.
$Q3OperatingMargin = ((D '40576') + (D '1000')) / (D '127577')
$Q3CapexAnnualized = (D '51400') * (D '4')
$Q3DAAnnualized = ((D '21955') - (D '13586') + (D '375')) * (D '4')
$Q3TaxRate = (D '5887') / (D '32355')

# Common refinancing path. Q3 gross interest including capitalized interest was
# $1,372m; the path starts near that implied cost and converges to the current
# Treasury yield plus a 50bp strong-investment-grade spread.
$InterestRate = A @('0.050','0.051','0.052','0.053','0.054','0.055','0.0555','0.056','0.056','0.056')

# Each outcome contains period-1 segment revenue and years 2-10 segment growth,
# segment profitability, Alphabet-level shared costs, and reinvestment ratios.
# SBC is already expensed in segment/consolidated operating profit and is never
# added back. Other identified reinvestment is zero: forecast acquisitions are
# not separately forecast, while infrastructure, inventory, and contract cash
# needs are captured in capex, working capital, or operating expense.
$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Platform Flywheel'; Probability=D '0.25'; G=D '0.035'; Q4Forecast=D '140000'
        P1=@{Search=D '280000'; YouTube=D '50000'; Network=D '30000'; Subs=D '66000'; Cloud=D '180000'; Bets=D '2200'}
        SearchGrowth=A @('0','0.11','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04')
        YouTubeGrowth=A @('0','0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.05','0.045')
        NetworkGrowth=A @('0','0','0','0','0.01','0.01','0.02','0.02','0.025','0.03')
        SubsGrowth=A @('0','0.14','0.13','0.12','0.11','0.10','0.09','0.08','0.07','0.06')
        CloudGrowth=A @('0','0.32','0.25','0.20','0.16','0.13','0.10','0.08','0.06','0.05')
        BetsGrowth=A @('0','0.35','0.30','0.25','0.20','0.18','0.15','0.12','0.10','0.08')
        ServicesMargin=A @('0.420','0.425','0.430','0.435','0.440','0.440','0.435','0.430','0.425','0.420')
        CloudMargin=A @('0.250','0.300','0.340','0.370','0.390','0.400','0.400','0.390','0.380','0.370')
        BetsOI=A @('-7000','-6000','-4500','-2500','0','2500','5000','7000','9000','11000')
        AlphaCost=A @('0.055','0.050','0.045','0.040','0.035','0.030','0.0275','0.025','0.025','0.025')
        Capex=A @('0.370','0.340','0.300','0.260','0.230','0.200','0.180','0.170','0.160','0.150')
        DA=A @('0.075','0.085','0.095','0.100','0.105','0.105','0.100','0.095','0.090','0.090')
        WC=A @('0.030','0.025','0.020','0.016','0.013','0.011','0.010','0.009','0.008','0.008')
        Tax=A @('0.190','0.190','0.190','0.195','0.195','0.200','0.200','0.200','0.200','0.200')
    },
    [pscustomobject]@{
        ID='O2'; Name='Managed Migration'; Probability=D '0.35'; G=D '0.030'; Q4Forecast=D '136000'
        P1=@{Search=D '270000'; YouTube=D '48000'; Network=D '29000'; Subs=D '63000'; Cloud=D '165000'; Bets=D '2000'}
        SearchGrowth=A @('0','0.06','0.06','0.055','0.05','0.048','0.045','0.042','0.04','0.038')
        YouTubeGrowth=A @('0','0.08','0.08','0.075','0.07','0.065','0.06','0.055','0.05','0.045')
        NetworkGrowth=A @('0','-0.03','-0.02','-0.01','0','0.01','0.01','0.015','0.02','0.025')
        SubsGrowth=A @('0','0.11','0.10','0.09','0.08','0.07','0.06','0.055','0.05','0.045')
        CloudGrowth=A @('0','0.27','0.22','0.18','0.15','0.12','0.10','0.08','0.06','0.05')
        BetsGrowth=A @('0','0.20','0.18','0.15','0.12','0.10','0.08','0.06','0.05','0.04')
        ServicesMargin=A @('0.410','0.410','0.410','0.405','0.400','0.395','0.390','0.385','0.380','0.375')
        CloudMargin=A @('0.200','0.240','0.270','0.290','0.300','0.300','0.295','0.290','0.285','0.280')
        BetsOI=A @('-8000','-7000','-6000','-5000','-4000','-3000','-2000','-1000','0','1000')
        AlphaCost=A @('0.060','0.057','0.054','0.050','0.047','0.044','0.042','0.040','0.040','0.040')
        Capex=A @('0.390','0.360','0.320','0.290','0.260','0.230','0.210','0.190','0.180','0.170')
        DA=A @('0.075','0.090','0.105','0.115','0.120','0.115','0.110','0.105','0.100','0.095')
        WC=A @('0.035','0.030','0.025','0.020','0.017','0.015','0.013','0.012','0.011','0.010')
        Tax=A @('0.190','0.190','0.190','0.195','0.195','0.200','0.200','0.200','0.200','0.200')
    },
    [pscustomobject]@{
        ID='O3'; Name='Cloud Offset'; Probability=D '0.17'; G=D '0.030'; Q4Forecast=D '132000'
        P1=@{Search=D '245000'; YouTube=D '47000'; Network=D '26000'; Subs=D '62000'; Cloud=D '175000'; Bets=D '2000'}
        SearchGrowth=A @('0','-0.04','-0.03','-0.02','-0.01','0','0.01','0.015','0.02','0.025')
        YouTubeGrowth=A @('0','0.05','0.05','0.05','0.05','0.05','0.05','0.045','0.04','0.035')
        NetworkGrowth=A @('0','-0.10','-0.08','-0.06','-0.04','-0.02','0','0.01','0.02','0.025')
        SubsGrowth=A @('0','0.08','0.08','0.07','0.06','0.055','0.05','0.045','0.04','0.035')
        CloudGrowth=A @('0','0.30','0.25','0.21','0.18','0.15','0.12','0.09','0.07','0.05')
        BetsGrowth=A @('0','0.20','0.20','0.18','0.15','0.12','0.10','0.08','0.06','0.05')
        ServicesMargin=A @('0.340','0.330','0.320','0.310','0.300','0.295','0.290','0.285','0.280','0.280')
        CloudMargin=A @('0.240','0.280','0.310','0.330','0.340','0.350','0.350','0.345','0.340','0.335')
        BetsOI=A @('-8000','-7000','-6000','-5000','-4000','-3000','-2000','-1000','0','1000')
        AlphaCost=A @('0.065','0.060','0.055','0.050','0.046','0.043','0.040','0.038','0.037','0.036')
        Capex=A @('0.380','0.350','0.320','0.290','0.260','0.230','0.210','0.200','0.190','0.180')
        DA=A @('0.080','0.095','0.110','0.120','0.125','0.125','0.120','0.115','0.105','0.100')
        WC=A @('0.040','0.035','0.030','0.025','0.020','0.018','0.016','0.015','0.015','0.015')
        Tax=A @('0.190','0.190','0.195','0.195','0.200','0.200','0.200','0.205','0.205','0.205')
    },
    [pscustomobject]@{
        ID='O4'; Name='Search Subsidy'; Probability=D '0.15'; G=D '0.025'; Q4Forecast=D '134000'
        P1=@{Search=D '275000'; YouTube=D '49000'; Network=D '29000'; Subs=D '61000'; Cloud=D '150000'; Bets=D '1800'}
        SearchGrowth=A @('0','0.08','0.07','0.06','0.05','0.045','0.04','0.035','0.032','0.03')
        YouTubeGrowth=A @('0','0.09','0.08','0.07','0.06','0.055','0.05','0.045','0.04','0.035')
        NetworkGrowth=A @('0','-0.03','-0.02','-0.01','0','0.01','0.01','0.01','0.015','0.02')
        SubsGrowth=A @('0','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.035','0.03')
        CloudGrowth=A @('0','0.18','0.15','0.12','0.10','0.08','0.07','0.06','0.05','0.04')
        BetsGrowth=A @('0','0.10','0.10','0.08','0.07','0.06','0.05','0.04','0.03','0.03')
        ServicesMargin=A @('0.410','0.410','0.405','0.400','0.395','0.390','0.385','0.380','0.375','0.370')
        CloudMargin=A @('0.120','0.130','0.140','0.150','0.160','0.170','0.180','0.190','0.200','0.210')
        BetsOI=A @('-8000','-7000','-6000','-5000','-4000','-3000','-2000','-1000','0','1000')
        AlphaCost=A @('0.055','0.052','0.050','0.047','0.045','0.043','0.041','0.040','0.040','0.040')
        Capex=A @('0.420','0.400','0.370','0.340','0.310','0.280','0.260','0.240','0.230','0.220')
        DA=A @('0.080','0.100','0.120','0.135','0.145','0.150','0.140','0.130','0.115','0.100')
        WC=A @('0.050','0.045','0.040','0.035','0.030','0.025','0.020','0.018','0.015','0.012')
        Tax=A @('0.190','0.190','0.190','0.195','0.195','0.200','0.200','0.200','0.200','0.200')
    },
    [pscustomobject]@{
        ID='O5'; Name='Dual Erosion'; Probability=D '0.08'; G=D '0.020'; Q4Forecast=D '120000'
        P1=@{Search=D '225000'; YouTube=D '43000'; Network=D '23000'; Subs=D '55000'; Cloud=D '135000'; Bets=D '1300'}
        SearchGrowth=A @('0','-0.12','-0.08','-0.05','-0.02','0','0.01','0.015','0.02','0.02')
        YouTubeGrowth=A @('0','-0.05','-0.03','-0.01','0.01','0.02','0.03','0.03','0.03','0.03')
        NetworkGrowth=A @('0','-0.15','-0.10','-0.07','-0.05','-0.03','-0.01','0','0.01','0.01')
        SubsGrowth=A @('0','-0.03','-0.02','0','0.02','0.03','0.03','0.03','0.03','0.03')
        CloudGrowth=A @('0','-0.05','0','0.05','0.08','0.08','0.07','0.06','0.04','0.03')
        BetsGrowth=A @('0','-0.20','-0.10','0','0.05','0.06','0.05','0.04','0.03','0.02')
        ServicesMargin=A @('0.280','0.230','0.220','0.230','0.250','0.270','0.280','0.290','0.300','0.300')
        CloudMargin=A @('0.050','0','0.020','0.050','0.080','0.100','0.120','0.140','0.150','0.160')
        BetsOI=A @('-9000','-10000','-9000','-8000','-7000','-6000','-5000','-4000','-3000','-2000')
        AlphaCost=A @('0.070','0.070','0.065','0.060','0.055','0.050','0.047','0.045','0.043','0.040')
        Capex=A @('0.400','0.360','0.320','0.280','0.250','0.230','0.210','0.200','0.190','0.190')
        DA=A @('0.085','0.105','0.125','0.140','0.150','0.150','0.140','0.130','0.120','0.110')
        WC=A @('0.060','0.050','0.040','0.030','0.025','0.020','0.018','0.016','0.015','0.015')
        Tax=A @('0.190','0.190','0.190','0.195','0.195','0.200','0.200','0.200','0.200','0.200')
    }
)

function Get-Index([int]$T, [bool]$NoFade) {
    # Pre-fade year is period 6. In sensitivity, periods 7-10 retain period-6 ratios.
    if ($NoFade -and $T -ge 6) { return 5 }
    return $T
}

function Invoke-Outcome {
    param(
        [Parameter(Mandatory)]$O,
        [decimal]$DiscountRate = $R,
        [bool]$ZeroNetBorrowing = $false,
        [bool]$NoFade = $false
    )

    $Rows = @()
    $search = D '0'; $youtube = D '0'; $network = D '0'; $subs = D '0'; $cloud = D '0'; $bets = D '0'
    $openingIC = $OpeningInvestedCapital
    $openingDebtLocal = $OpeningDebt
    $pvExplicit = D '0'
    $factor = D '1'

    for ($t = 0; $t -lt 10; $t++) {
        $idx = Get-Index $t $NoFade
        if ($t -eq 0) {
            $search=$O.P1.Search; $youtube=$O.P1.YouTube; $network=$O.P1.Network
            $subs=$O.P1.Subs; $cloud=$O.P1.Cloud; $bets=$O.P1.Bets
        } else {
            $search *= ((D '1') + $O.SearchGrowth[$idx])
            $youtube *= ((D '1') + $O.YouTubeGrowth[$idx])
            $network *= ((D '1') + $O.NetworkGrowth[$idx])
            $subs *= ((D '1') + $O.SubsGrowth[$idx])
            $cloud *= ((D '1') + $O.CloudGrowth[$idx])
            $bets *= ((D '1') + $O.BetsGrowth[$idx])
        }
        $services = $search + $youtube + $network + $subs
        $revenue = $services + $cloud + $bets
        $servicesOI = $services * $O.ServicesMargin[$idx]
        $cloudOI = $cloud * $O.CloudMargin[$idx]
        $betsOI = $O.BetsOI[$idx]
        $alphabetCost = $revenue * $O.AlphaCost[$idx]
        $operatingIncome = $servicesOI + $cloudOI + $betsOI - $alphabetCost
        $interest = $openingDebtLocal * $InterestRate[$t]
        $preTax = $operatingIncome - $interest
        $tax = if ($preTax -gt (D '0')) { $preTax * $O.Tax[$idx] } else { D '0' }
        $netIncome = $preTax - $tax
        $da = $revenue * $O.DA[$idx]
        $capex = $revenue * $O.Capex[$idx]
        $wc = $revenue * $O.WC[$idx]
        $other = D '0'
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = if ($ZeroNetBorrowing) { D '0' } else { $L * $netInvestment }
        $ownerCash = $netIncome + $da - $capex - $wc - $other + $netBorrowing
        $closingIC = $openingIC + $netInvestment
        $closingDebt = $openingDebtLocal + $netBorrowing
        $factor *= ((D '1') + $DiscountRate)
        $pv = $ownerCash / $factor
        $pvExplicit += $pv
        $endDate = $ValuationDate.AddYears($t + 1).ToString('yyyy-MM-dd')
        $Rows += [pscustomobject]@{
            Period=$t+1; EndDate=$endDate; Search=$search; YouTube=$youtube; Network=$network; Subs=$subs
            Services=$services; Cloud=$cloud; Bets=$bets; Revenue=$revenue
            ServicesOI=$servicesOI; CloudOI=$cloudOI; BetsOI=$betsOI; AlphabetCost=$alphabetCost
            OperatingIncome=$operatingIncome; OperatingMargin=$operatingIncome/$revenue
            OpeningDebt=$openingDebtLocal; InterestRate=$InterestRate[$t]; Interest=$interest; PreTax=$preTax
            TaxRate=$O.Tax[$idx]; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; WC=$wc; Other=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OpeningIC=$openingIC; ClosingIC=$closingIC; ClosingDebt=$closingDebt; OwnerCapital=$closingIC-$closingDebt
            DiscountFactor=(D '1')/$factor; PV=$pv
        }
        $openingIC = $closingIC
        $openingDebtLocal = $closingDebt
    }

    # Terminal year is period 11, grown from period 10 at the outcome's stable rate.
    $last = $Rows[-1]
    $terminalIdx = if ($NoFade) { 5 } else { 9 }
    $termSearch=$last.Search*((D '1')+$O.G); $termYouTube=$last.YouTube*((D '1')+$O.G)
    $termNetwork=$last.Network*((D '1')+$O.G); $termSubs=$last.Subs*((D '1')+$O.G)
    $termCloud=$last.Cloud*((D '1')+$O.G); $termBets=$last.Bets*((D '1')+$O.G)
    $termServices=$termSearch+$termYouTube+$termNetwork+$termSubs
    $termRevenue=$termServices+$termCloud+$termBets
    $termServicesOI=$termServices*$O.ServicesMargin[$terminalIdx]
    $termCloudOI=$termCloud*$O.CloudMargin[$terminalIdx]
    # Carry Other Bets economics as a revenue-scaled period-10 (or period-6) amount.
    $baseRevenueForBets = if ($NoFade) { $Rows[5].Revenue } else { $last.Revenue }
    $termBetsOI=$O.BetsOI[$terminalIdx]*($termRevenue/$baseRevenueForBets)
    $termAlphaCost=$termRevenue*$O.AlphaCost[$terminalIdx]
    $termOperatingIncome=$termServicesOI+$termCloudOI+$termBetsOI-$termAlphaCost
    $termInterest=$openingDebtLocal*$InterestRate[9]
    $termPreTax=$termOperatingIncome-$termInterest
    $termTax=if($termPreTax -gt (D '0')){$termPreTax*$O.Tax[$terminalIdx]}else{D '0'}
    $termNI=$termPreTax-$termTax
    $termDA=$termRevenue*$O.DA[$terminalIdx]
    $termCapex=$termRevenue*$O.Capex[$terminalIdx]
    $termWC=$termRevenue*$O.WC[$terminalIdx]
    $termOther=D '0'
    $termNetInvestment=$termCapex-$termDA+$termWC+$termOther
    $termNetBorrowing=if($ZeroNetBorrowing){D '0'}else{$L*$termNetInvestment}
    $termOwnerCash=$termNI+$termDA-$termCapex-$termWC-$termOther+$termNetBorrowing
    $terminalValue=$termOwnerCash/($DiscountRate-$O.G)
    $pvTerminal=$terminalValue/$factor
    $equityValueUnfloored=$pvExplicit+$pvTerminal+$ExcessAssets
    $equityValue=if($equityValueUnfloored -lt (D '0')){D '0'}else{$equityValueUnfloored}
    $perShare=$equityValue/$Shares
    $nopat=$termOperatingIncome*((D '1')-$O.Tax[$terminalIdx])
    $reinvestmentRate=if($nopat -ne (D '0')){$termNetInvestment/$nopat}else{D '0'}
    $impliedRONIC=if($reinvestmentRate -ne (D '0')){$O.G/$reinvestmentRate}else{D '0'}
    $balanceSheetROIC=if($last.ClosingIC -ne (D '0')){$nopat/$last.ClosingIC}else{D '0'}

    return [pscustomobject]@{
        Outcome=$O; Rows=$Rows; ExplicitPV=$pvExplicit; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        EquityValueUnfloored=$equityValueUnfloored; EquityValue=$equityValue; PerShare=$perShare
        Terminal=[pscustomobject]@{Revenue=$termRevenue; OperatingIncome=$termOperatingIncome; OperatingMargin=$termOperatingIncome/$termRevenue
            DA=$termDA; Capex=$termCapex; WC=$termWC; Other=$termOther; NetInvestment=$termNetInvestment
            NetBorrowing=$termNetBorrowing; OwnerCash=$termOwnerCash; NOPAT=$nopat; ReinvestmentRate=$reinvestmentRate
            ImpliedRONIC=$impliedRONIC; BalanceSheetROIC=$balanceSheetROIC; G=$O.G}
    }
}

# Run base, no-borrowing, no-fade, and rate sensitivities.
$Results = @()
foreach($o in $Outcomes) {
    $base=Invoke-Outcome -O $o
    $zero=Invoke-Outcome -O $o -ZeroNetBorrowing $true
    $noFade=Invoke-Outcome -O $o -NoFade $true
    $lowRate=Invoke-Outcome -O $o -DiscountRate ($R-(D '0.01'))
    $highRate=Invoke-Outcome -O $o -DiscountRate ($R+(D '0.01'))
    $Results += [pscustomobject]@{Base=$base; ZeroBorrow=$zero; NoFade=$noFade; LowRate=$lowRate; HighRate=$highRate}
}

# Model integrity checks.
Assert-Close $R (D '0.0951') (D '0') 'Hurdle rate'
Assert-Close $FiledInvestedCapital (D '433339') (D '0') 'Filed invested capital'
$probabilityTotal=D '0'; foreach($o in $Outcomes){$probabilityTotal+=$o.Probability}
Assert-Close $probabilityTotal (D '1') (D '0.000000001') 'Outcome probabilities'
foreach($result in $Results) {
    foreach($row in $result.Base.Rows) {
        Assert-Close ($row.NetBorrowing) ($L*$row.NetInvestment) (D '0.0000001') ($result.Base.Outcome.ID+' borrowing')
        Assert-Close ($row.ClosingIC) ($row.OpeningIC+$row.NetInvestment) (D '0.0000001') ($result.Base.Outcome.ID+' capital roll')
        Assert-Close ($row.ClosingDebt) ($row.OpeningDebt+$row.NetBorrowing) (D '0.0000001') ($result.Base.Outcome.ID+' debt roll')
        Assert-Close ($row.OwnerCash) ($row.NetIncome+$row.DA-$row.Capex-$row.WC-$row.Other+$row.NetBorrowing) (D '0.0000001') ($result.Base.Outcome.ID+' owner cash')
    }
}

# Concise, fully reproducible console report.
"KNOWN TEST: 2 + 3 = 5"
"CONSTANTS: rf=$(P $Treasury10Y 2); ERP=$(P $ImpliedERP 2); r=$(P $R 2); shares=$(F $Shares 3)m; excess=$(F $ExcessAssets 0); filed IC=$(F $FiledInvestedCapital 0); L=$(P $L 6); valuation IC=$(F $OpeningInvestedCapital 0); valuation debt=$(F $OpeningDebt 0)"
"Q3 RUN RATE: revenue=$(F $Q3RevenueAnnualized 0); margin=$(P $Q3OperatingMargin 2); capex=$(F $Q3CapexAnnualized 0); D&A=$(F $Q3DAAnnualized 0); tax=$(P $Q3TaxRate 2)"

$weighted=D '0'
foreach($result in $Results) {
    $b=$result.Base; $o=$b.Outcome; $weighted += $o.Probability*$b.PerShare
    "`n$($o.ID) $($o.Name): P=$(P $o.Probability 0); g=$(P $o.G 1); value=$(F $b.PerShare 2); zero-borrow=$(F $result.ZeroBorrow.PerShare 2); no-fade=$(F $result.NoFade.PerShare 2); r-100bp=$(F $result.LowRate.PerShare 2); r+100bp=$(F $result.HighRate.PerShare 2)"
    "P1 BUILD: Q4 full=$(F $o.Q4Forecast 0); future 49/92=$(F ($o.Q4Forecast*(D '49')/(D '92')) 0); 2027 annualized=$(F (($b.Rows[0].Revenue-$o.Q4Forecast*(D '49')/(D '92'))*(D '365')/(D '316')) 0); future 316/365=$(F ($b.Rows[0].Revenue-$o.Q4Forecast*(D '49')/(D '92')) 0)"
    "INCOME SCHEDULE"
    $b.Rows | ForEach-Object {
        "P$($_.Period) $($_.EndDate) Search=$(F $_.Search 0) YT=$(F $_.YouTube 0) Network=$(F $_.Network 0) Subs=$(F $_.Subs 0) Services=$(F $_.Services 0) Cloud=$(F $_.Cloud 0) Bets=$(F $_.Bets 0) Rev=$(F $_.Revenue 0) OpM=$(P $_.OperatingMargin 2) OpI=$(F $_.OperatingIncome 0) Interest=$(F $_.Interest 0) Tax=$(F $_.Tax 0) NI=$(F $_.NetIncome 0)"
    }
    "OWNER CASH AND BALANCE SHEET"
    $b.Rows | ForEach-Object {
        "P$($_.Period) NI=$(F $_.NetIncome 0) +DA=$(F $_.DA 0) -Capex=$(F $_.Capex 0) -WC=$(F $_.WC 0) -Other=$(F $_.Other 0) +NB=$(F $_.NetBorrowing 0) OCF=$(F $_.OwnerCash 0) DF=$(F $_.DiscountFactor 6) PV=$(F $_.PV 0) OpenIC=$(F $_.OpeningIC 0) NetInv=$(F $_.NetInvestment 0) CloseIC=$(F $_.ClosingIC 0) OpenDebt=$(F $_.OpeningDebt 0) CloseDebt=$(F $_.ClosingDebt 0) OwnerCapital=$(F $_.OwnerCapital 0)"
    }
    $t=$b.Terminal
    "TERMINAL: Rev=$(F $t.Revenue 0) OpM=$(P $t.OperatingMargin 2) DA=$(F $t.DA 0) Capex=$(F $t.Capex 0) WC=$(F $t.WC 0) Other=$(F $t.Other 0) NetInv=$(F $t.NetInvestment 0) NB=$(F $t.NetBorrowing 0) OCF=$(F $t.OwnerCash 0) NOPAT=$(F $t.NOPAT 0) RI=$(P $t.ReinvestmentRate 2) RONIC=$(P $t.ImpliedRONIC 2) BSROIC=$(P $t.BalanceSheetROIC 2) PVexplicit=$(F $b.ExplicitPV 0) PVterminal=$(F $b.PVTerminal 0) Excess=$(F $ExcessAssets 0) Equity=$(F $b.EquityValue 0)"
}
"`nWEIGHTED VALUE=$(F $weighted 2); PROBABILITY TOTAL=$(F $probabilityTotal 9)"
