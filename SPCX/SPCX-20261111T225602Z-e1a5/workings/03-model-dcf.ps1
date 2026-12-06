$ErrorActionPreference = 'Stop'

# SPCX stage 3 DCF. Units are USD billions except per-share values and operating drivers.
# All valuation arithmetic uses [decimal]. [math] is not used.

# Required decimal arithmetic control.
$decimalTest = [decimal]10 / [decimal]4
if ($decimalTest -ne [decimal]2.5) { throw 'Decimal arithmetic control failed.' }
Write-Output ("Decimal control: 10 / 4 = {0}" -f $decimalTest)

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function DA([string[]]$values) { return @($values | ForEach-Object { D $_ }) }

# Common valuation constants.
$treasury10y = D '0.0498'       # U.S. Treasury, 2026-11-10 nominal 10-year par yield
$impliedErp = D '0.0441'        # Damodaran, 2026-11-01 trailing-12-month adjusted-payout ERP
$r = $treasury10y + $impliedErp
$g = D '0.035'                  # terminal nominal growth judgment
$shares = D '14.114063709'      # billion diluted shares
$excessAssets = D '67.378'      # 65.152 liquid + 1.573 Bitcoin + 0.653 affiliates

# Latest operating balance sheet, 2026-09-30.
$grossOperatingLongLivedAssets = (D '89.483') + (D '1.040') + (D '6.354') + (D '48.423')
$operatingCurrentAndOtherAssets = (D '4.772') + (D '2.891') + (D '3.457') + (D '3.064')
$operatingLiabilities = (D '13.259') + (D '10.784') + (D '6.736') + (D '5.997') + (D '1.657')
$openingInvestedCapital = $grossOperatingLongLivedAssets + $operatingCurrentAndOtherAssets - $operatingLiabilities
$openingDebt = (D '38.006') + (D '0.983')
$L = $openingDebt / $openingInvestedCapital

$probabilities = [ordered]@{ O1=(D '0.28'); O2=(D '0.17'); O3=(D '0.30'); O4=(D '0.20'); O5=(D '0.05') }
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ($probabilitySum -ne (D '1')) { throw "Probability sum is $probabilitySum, not 1." }

function New-Outcome {
    param(
        [string]$Id, [string]$Name,
        [decimal[]]$Launches, [decimal[]]$RevenuePerLaunch, [decimal[]]$OtherSpace,
        [decimal[]]$Subscribers, [decimal[]]$Arpu, [decimal[]]$EnterpriseConnectivity,
        [decimal[]]$AverageGw, [decimal[]]$RevenuePerGw, [decimal[]]$Applications,
        [decimal[]]$SpaceMargin, [decimal[]]$ConnectivityMargin, [decimal[]]$SiMargin,
        [decimal[]]$CapexRatio, [decimal[]]$DaRatio, [decimal[]]$WcRatio,
        [decimal[]]$OtherReinvestment, [decimal[]]$SbcRatio, [decimal[]]$TaxRate, [decimal[]]$InterestRate,
        [int]$EventPeriod = 0
    )
    $arrays = @($Launches,$RevenuePerLaunch,$OtherSpace,$Subscribers,$Arpu,$EnterpriseConnectivity,
        $AverageGw,$RevenuePerGw,$Applications,$SpaceMargin,$ConnectivityMargin,$SiMargin,
        $CapexRatio,$DaRatio,$WcRatio,$OtherReinvestment,$SbcRatio,$TaxRate,$InterestRate)
    foreach ($array in $arrays) {
        if ($array.Count -ne 10) { throw "$Id has an input array with $($array.Count) values; 10 required." }
    }
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Launches=$Launches; RevenuePerLaunch=$RevenuePerLaunch; OtherSpace=$OtherSpace
        Subscribers=$Subscribers; Arpu=$Arpu; EnterpriseConnectivity=$EnterpriseConnectivity
        AverageGw=$AverageGw; RevenuePerGw=$RevenuePerGw; Applications=$Applications
        SpaceMargin=$SpaceMargin; ConnectivityMargin=$ConnectivityMargin; SiMargin=$SiMargin
        CapexRatio=$CapexRatio; DaRatio=$DaRatio; WcRatio=$WcRatio
        OtherReinvestment=$OtherReinvestment; SbcRatio=$SbcRatio; TaxRate=$TaxRate; InterestRate=$InterestRate
        EventPeriod=$EventPeriod
    }
}

$outcomes = @(
    New-Outcome -Id 'O1' -Name 'Integrated flywheel' `
        -Launches (DA '45','50','55','60','65','70','74','77','79','80') `
        -RevenuePerLaunch (DA '0.080','0.082','0.084','0.086','0.088','0.090','0.090','0.090','0.090','0.090') `
        -OtherSpace (DA '2.0','2.8','3.6','4.4','5.2','6.0','6.34','6.87','7.19','7.8') `
        -Subscribers (DA '18','27','38','50','62','73','82','89','95','100') `
        -Arpu (DA '65','63','61','59','58','57','56','55','55','55') `
        -EnterpriseConnectivity (DA '14','22','32','43','51.848','60.068','66.896','73.260','77.300','84') `
        -AverageGw (DA '6.2','13','20','27','33','38','42','45','48','50') `
        -RevenuePerGw (DA '25','20','16','13','11','9.5','8.5','8','7.5','7.5') `
        -Applications (DA '10','20','30','40','31','31.7','36','34.2','32.7','25') `
        -SpaceMargin (DA '-0.15','-0.10','0','0.05','0.10','0.14','0.17','0.19','0.20','0.20') `
        -ConnectivityMargin (DA '0.40','0.40','0.41','0.42','0.43','0.44','0.44','0.44','0.44','0.44') `
        -SiMargin (DA '0.08','0.17','0.20','0.22','0.23','0.235','0.237','0.237','0.237','0.237') `
        -CapexRatio (DA '0.60','0.45','0.32','0.25','0.21','0.19','0.175','0.165','0.155','0.15') `
        -DaRatio (DA '0.25','0.28','0.27','0.24','0.21','0.18','0.16','0.14','0.13','0.12') `
        -WcRatio (DA '-0.05','-0.03','-0.01','0','0.005','0.007','0.008','0.009','0.01','0.01') `
        -OtherReinvestment (DA '2','8','3','1','0.5','0.2','0','0','0','0') `
        -SbcRatio (DA '0.06','0.045','0.035','0.03','0.025','0.022','0.02','0.02','0.02','0.02') `
        -TaxRate (DA '0','0.05','0.10','0.15','0.18','0.20','0.21','0.21','0.21','0.21') `
        -InterestRate (DA '0.0675','0.065','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625')

    New-Outcome -Id 'O2' -Name 'Compute pivot' `
        -Launches (DA '45','48','50','52','54','56','57','58','59','60') `
        -RevenuePerLaunch (DA '0.080','0.081','0.082','0.083','0.084','0.085','0.085','0.085','0.085','0.085') `
        -OtherSpace (DA '1.6','1.9','2.1','2.25','2.4','2.5','2.6','2.7','2.8','2.9') `
        -Subscribers (DA '17.5','23','30','37','43','48','52','55','58','60') `
        -Arpu (DA '64','61','59','57','55','54','53','52','51','50') `
        -EnterpriseConnectivity (DA '13','17','23','29','34','38','40','42','43','44') `
        -AverageGw (DA '5.6','12','18','24','29','33','36','38','39','40') `
        -RevenuePerGw (DA '25','19','15','12','10','8.5','7.5','7','6.7','6.5') `
        -Applications (DA '10','18','25','30','11','8.636','17.483','22.050','27.389','40') `
        -SpaceMargin (DA '-0.18','-0.15','-0.10','-0.05','0','0','0','0','0','0') `
        -ConnectivityMargin (DA '0.39','0.39','0.39','0.38','0.37','0.36','0.34','0.32','0.31','0.30') `
        -SiMargin (DA '0.08','0.16','0.19','0.21','0.225','0.23','0.232','0.233','0.234','0.234') `
        -CapexRatio (DA '0.58','0.44','0.32','0.25','0.21','0.18','0.16','0.15','0.145','0.14') `
        -DaRatio (DA '0.25','0.27','0.26','0.23','0.20','0.17','0.15','0.13','0.12','0.11') `
        -WcRatio (DA '-0.05','-0.03','-0.01','0','0.005','0.007','0.008','0.009','0.01','0.01') `
        -OtherReinvestment (DA '2','7','2','0.5','0.2','0','0','0','0','0') `
        -SbcRatio (DA '0.06','0.045','0.035','0.03','0.025','0.022','0.02','0.02','0.02','0.02') `
        -TaxRate (DA '0','0.05','0.10','0.15','0.18','0.20','0.21','0.21','0.21','0.21') `
        -InterestRate (DA '0.0675','0.065','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625')

    New-Outcome -Id 'O3' -Name 'Connectivity anchor' `
        -Launches (DA '45','48','52','56','60','63','65','67','69','70') `
        -RevenuePerLaunch (DA '0.080','0.082','0.084','0.086','0.088','0.090','0.090','0.090','0.090','0.090') `
        -OtherSpace (DA '1.9','2.4','2.9','3.4','3.9','4.4','4.8','5.1','5.4','5.7') `
        -Subscribers (DA '18','27','38','48','57','64','69','72','74','75') `
        -Arpu (DA '65','63','61','59','58','57','56','55','55','55') `
        -EnterpriseConnectivity (DA '13','22','32','42','50','57','62','66','68','70.5') `
        -AverageGw (DA '3','4','5','6','7','7.5','8','8','8','8') `
        -RevenuePerGw (DA '22','12','7','4.5','3.5','3.2','3','3','3','3') `
        -Applications (DA '9','10','10','10','10','10','11','11','11','11') `
        -SpaceMargin (DA '-0.20','-0.15','-0.10','-0.05','0','0.03','0.05','0.07','0.09','0.10') `
        -ConnectivityMargin (DA '0.38','0.39','0.40','0.40','0.39','0.38','0.36','0.34','0.32','0.302') `
        -SiMargin (DA '-0.05','-0.10','-0.05','0','0','0','0','0','0','0') `
        -CapexRatio (DA '0.70','0.40','0.25','0.18','0.14','0.12','0.115','0.115','0.12','0.12') `
        -DaRatio (DA '0.25','0.30','0.28','0.24','0.19','0.15','0.12','0.10','0.09','0.09') `
        -WcRatio (DA '-0.03','0','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01') `
        -OtherReinvestment (DA '2','6','1','0','0','0','0','0','0','0') `
        -SbcRatio (DA '0.08','0.07','0.05','0.04','0.03','0.025','0.02','0.02','0.02','0.02') `
        -TaxRate (DA '0','0','0.05','0.10','0.15','0.18','0.21','0.21','0.21','0.21') `
        -InterestRate (DA '0.0675','0.065','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625')

    New-Outcome -Id 'O4' -Name 'Capital overbuild' `
        -Launches (DA '45','47','49','51','53','55','56','57','59','60') `
        -RevenuePerLaunch (DA '0.080','0.081','0.082','0.083','0.084','0.085','0.085','0.085','0.085','0.085') `
        -OtherSpace (DA '1.6','1.8','2.0','2.2','2.35','2.45','2.55','2.65','2.75','2.9') `
        -Subscribers (DA '17.5','22','28','34','39','43','46','48','49','50') `
        -Arpu (DA '64','61','58','56','54','53','52','51','50','50') `
        -EnterpriseConnectivity (DA '12.56','16','21','26','30','33','35','37','39','40') `
        -AverageGw (DA '4','7','10','13','16','18','19','20','20','20') `
        -RevenuePerGw (DA '20','15','11','8','6','5.5','5','4.5','4.2','4') `
        -Applications (DA '10','15','20','20','6.928','0','1','5.129','11.815','20') `
        -SpaceMargin (DA '-0.20','-0.20','-0.18','-0.15','-0.12','-0.10','-0.10','-0.10','-0.10','-0.10') `
        -ConnectivityMargin (DA '0.36','0.34','0.32','0.29','0.26','0.24','0.22','0.21','0.20','0.20') `
        -SiMargin (DA '0','0.02','0.03','0.03','0.02','0','-0.01','-0.02','-0.02','-0.02') `
        -CapexRatio (DA '0.90','0.60','0.45','0.35','0.28','0.24','0.21','0.19','0.18','0.18') `
        -DaRatio (DA '0.25','0.30','0.32','0.28','0.24','0.21','0.18','0.16','0.15','0.15') `
        -WcRatio (DA '-0.04','-0.02','0','0.005','0.01','0.01','0.01','0.01','0.01','0.01') `
        -OtherReinvestment (DA '3','8','6','5','4','3','2.5','2','1.8','1.78') `
        -SbcRatio (DA '0.07','0.06','0.05','0.04','0.03','0.025','0.02','0.02','0.02','0.02') `
        -TaxRate (DA '0','0','0','0.05','0.10','0.15','0.18','0.20','0.21','0.21') `
        -InterestRate (DA '0.0675','0.065','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625')

    New-Outcome -Id 'O5' -Name 'Balance-sheet break' `
        -Launches (DA '42','38','30','0','0','0','0','0','0','0') `
        -RevenuePerLaunch (DA '0.080','0.075','0.070','0','0','0','0','0','0','0') `
        -OtherSpace (DA '1.64','1.65','1.90','0','0','0','0','0','0','0') `
        -Subscribers (DA '16','18','18','0','0','0','0','0','0','0') `
        -Arpu (DA '62','58','55','0','0','0','0','0','0','0') `
        -EnterpriseConnectivity (DA '13.096','15.472','18.12','0','0','0','0','0','0','0') `
        -AverageGw (DA '3','4','4','0','0','0','0','0','0','0') `
        -RevenuePerGw (DA '16','11','7','0','0','0','0','0','0','0') `
        -Applications (DA '10','11','12','0','0','0','0','0','0','0') `
        -SpaceMargin (DA '-0.30','-0.40','-0.50','0','0','0','0','0','0','0') `
        -ConnectivityMargin (DA '0.30','0.25','0.18','0','0','0','0','0','0','0') `
        -SiMargin (DA '-0.25','-0.35','-0.50','0','0','0','0','0','0','0') `
        -CapexRatio (DA '0.966','0.80','0.54','0','0','0','0','0','0','0') `
        -DaRatio (DA '0.25','0.28','0.30','0','0','0','0','0','0','0') `
        -WcRatio (DA '-0.02','0','0.03','0','0','0','0','0','0','0') `
        -OtherReinvestment (DA '2','5','3','0','0','0','0','0','0','0') `
        -SbcRatio (DA '0.08','0.07','0.05','0','0','0','0','0','0','0') `
        -TaxRate (DA '0','0','0','0','0','0','0','0','0','0') `
        -InterestRate (DA '0.0675','0.09','0.12','0','0','0','0','0','0','0') `
        -EventPeriod 3
)

function Get-DriverRevenue($outcome, [int]$i) {
    $space = $outcome.Launches[$i] * $outcome.RevenuePerLaunch[$i] + $outcome.OtherSpace[$i]
    $connectivity = $outcome.Subscribers[$i] * $outcome.Arpu[$i] * (D '12') / (D '1000') + $outcome.EnterpriseConnectivity[$i]
    $si = $outcome.AverageGw[$i] * $outcome.RevenuePerGw[$i] + $outcome.Applications[$i]
    return [pscustomobject]@{ Space=$space; Connectivity=$connectivity; SI=$si; Total=$space+$connectivity+$si }
}

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($j=1; $j -le $period; $j++) { $factor = $factor * ((D '1') + $rate) }
    return $factor
}

function Compute-Outcome {
    param($Outcome, [bool]$Borrowing = $true, [bool]$HoldPreFade = $false, [decimal]$DiscountRate = $r)
    $rows = @()
    $investedCapital = $openingInvestedCapital
    $debt = $openingDebt
    $priorRevenue = [decimal]0
    $p6Growth = [decimal]0
    $p6Mix = $null
    $periodLimit = if ($Outcome.EventPeriod -gt 0) { $Outcome.EventPeriod } else { 10 }
    for ($i=0; $i -lt $periodLimit; $i++) {
        $driver = Get-DriverRevenue $Outcome $i
        $space = $driver.Space; $connectivity = $driver.Connectivity; $si = $driver.SI; $revenue = $driver.Total
        $spaceMargin=$Outcome.SpaceMargin[$i]; $connectivityMargin=$Outcome.ConnectivityMargin[$i]; $siMargin=$Outcome.SiMargin[$i]
        $capexRatio=$Outcome.CapexRatio[$i]; $daRatio=$Outcome.DaRatio[$i]; $wcRatio=$Outcome.WcRatio[$i]
        $other=$Outcome.OtherReinvestment[$i]; $sbcRatio=$Outcome.SbcRatio[$i]
        if ($i -eq 5) {
            $p6Growth = $revenue / $priorRevenue - (D '1')
            $p6Mix = [pscustomobject]@{ Space=$space/$revenue; Connectivity=$connectivity/$revenue; SI=$si/$revenue }
        }
        if ($HoldPreFade -and $i -ge 6) {
            $revenue = $priorRevenue * ((D '1') + $p6Growth)
            $space = $revenue * $p6Mix.Space; $connectivity = $revenue * $p6Mix.Connectivity; $si = $revenue * $p6Mix.SI
            $spaceMargin=$Outcome.SpaceMargin[5]; $connectivityMargin=$Outcome.ConnectivityMargin[5]; $siMargin=$Outcome.SiMargin[5]
            $capexRatio=$Outcome.CapexRatio[5]; $daRatio=$Outcome.DaRatio[5]; $wcRatio=$Outcome.WcRatio[5]
            $sbcRatio=$Outcome.SbcRatio[5]
            $other = $revenue * ($Outcome.OtherReinvestment[5] / (Get-DriverRevenue $Outcome 5).Total)
        }
        $spaceOp=$space*$spaceMargin; $connectivityOp=$connectivity*$connectivityMargin; $siOp=$si*$siMargin
        $operatingIncome=$spaceOp+$connectivityOp+$siOp
        $interest=$debt*$Outcome.InterestRate[$i]
        $pretax=$operatingIncome-$interest
        $tax = if ($pretax -gt 0) { $pretax*$Outcome.TaxRate[$i] } else { [decimal]0 }
        $netIncome=$pretax-$tax; $sbc=$revenue*$sbcRatio
        $da=$revenue*$daRatio; $capex=$revenue*$capexRatio; $wc=$revenue*$wcRatio
        $netInvestment=$capex-$da+$wc+$other
        $lenderShare = if ($Outcome.Id -eq 'O5' -and $i -ge 2) { [decimal]0 } else { $L }
        $netBorrowing = if ($Borrowing) { $lenderShare*$netInvestment } else { [decimal]0 }
        $ownerCash=$netIncome+$da-$capex-$wc-$other+$netBorrowing
        $discountFactor=Get-DiscountFactor $DiscountRate ($i+1)
        $openingIc=$investedCapital; $openingDebtForPeriod=$debt
        $investedCapital += $netInvestment; $debt += $netBorrowing
        $rows += [pscustomobject]@{
            Period=$i+1; Date=(Get-Date '2026-11-11').AddYears($i+1).ToString('yyyy-MM-dd')
            Launches=$Outcome.Launches[$i]; RevenuePerLaunch=$Outcome.RevenuePerLaunch[$i]
            Subscribers=$Outcome.Subscribers[$i]; Arpu=$Outcome.Arpu[$i]
            AverageGw=$Outcome.AverageGw[$i]; RevenuePerGw=$Outcome.RevenuePerGw[$i]
            SpaceRevenue=$space; ConnectivityRevenue=$connectivity; SiRevenue=$si; Revenue=$revenue
            SpaceOp=$spaceOp; ConnectivityOp=$connectivityOp; SiOp=$siOp; OperatingIncome=$operatingIncome
            OperatingMargin=$operatingIncome/$revenue; Interest=$interest; Pretax=$pretax; Tax=$tax; TaxRate=$Outcome.TaxRate[$i]; NetIncome=$netIncome; Sbc=$sbc
            Da=$da; Capex=$capex; WcInvestment=$wc; OtherReinvestment=$other; NetInvestment=$netInvestment
            LenderShare=$lenderShare; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OpeningIc=$openingIc; ClosingIc=$investedCapital; OpeningDebt=$openingDebtForPeriod; ClosingDebt=$debt
            EquityIc=$investedCapital-$debt; DiscountFactor=$discountFactor; PvOwnerCash=$ownerCash/$discountFactor
            CapexRatio=$capexRatio; DaRatio=$daRatio; WcRatio=$wcRatio
        }
        $priorRevenue=$revenue
    }
    $pvFlows=[decimal]0
    foreach ($row in $rows) { $pvFlows += $row.PvOwnerCash }
    $terminal=$null; $pvTerminal=[decimal]0
    if ($Outcome.EventPeriod -eq 0) {
        $last=$rows[-1]
        $terminalRevenue=$last.Revenue*((D '1')+$g)
        $spaceShare=$last.SpaceRevenue/$last.Revenue; $connectivityShare=$last.ConnectivityRevenue/$last.Revenue; $siShare=$last.SiRevenue/$last.Revenue
        $terminalOperatingMargin=$last.OperatingMargin
        $terminalOperatingIncome=$terminalRevenue*$terminalOperatingMargin
        $terminalInterest=$last.ClosingDebt*$Outcome.InterestRate[9]
        $terminalPretax=$terminalOperatingIncome-$terminalInterest
        $terminalTax=if($terminalPretax -gt 0){$terminalPretax*(D '0.21')}else{[decimal]0}
        $terminalNetIncome=$terminalPretax-$terminalTax
        $terminalDa=$terminalRevenue*$last.DaRatio; $terminalCapex=$terminalRevenue*$last.CapexRatio; $terminalWc=$terminalRevenue*$last.WcRatio
        $terminalOther=$terminalRevenue*($last.OtherReinvestment/$last.Revenue)
        $terminalNetInvestment=$terminalCapex-$terminalDa+$terminalWc+$terminalOther
        $terminalBorrowing=if($Borrowing){$L*$terminalNetInvestment}else{[decimal]0}
        $terminalOwnerCash=$terminalNetIncome+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalBorrowing
        $terminalValue=$terminalOwnerCash/($DiscountRate-$g)
        $pvTerminal=$terminalValue/$last.DiscountFactor
        $reinvestmentRate=if($terminalNetIncome -ne 0){$terminalNetInvestment/$terminalNetIncome}else{[decimal]0}
        $incrementalReturn=if($reinvestmentRate -ne 0){$g/$reinvestmentRate}else{[decimal]0}
        $balanceSheetReturn=if($terminalNetInvestment -ne 0){($terminalOperatingIncome-$last.OperatingIncome)/$terminalNetInvestment}else{[decimal]0}
        $terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; SpaceRevenue=$terminalRevenue*$spaceShare; ConnectivityRevenue=$terminalRevenue*$connectivityShare; SiRevenue=$terminalRevenue*$siShare
            OperatingMargin=$terminalOperatingMargin; OperatingIncome=$terminalOperatingIncome; Interest=$terminalInterest; Tax=$terminalTax; NetIncome=$terminalNetIncome
            Da=$terminalDa; Capex=$terminalCapex; WcInvestment=$terminalWc; OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestment
            NetBorrowing=$terminalBorrowing; OwnerCash=$terminalOwnerCash; ReinvestmentRate=$reinvestmentRate
            IncrementalReturn=$incrementalReturn; BalanceSheetReturn=$balanceSheetReturn; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        }
    }
    $unflooredEquity=$pvFlows+$pvTerminal+$excessAssets
    $equity=if($unflooredEquity -gt 0){$unflooredEquity}else{[decimal]0}
    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; Terminal=$terminal; PvFlows=$pvFlows; PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$equity/$shares
    }
}

$results=[ordered]@{}
$zeroBorrowResults=[ordered]@{}
$preFadeResults=[ordered]@{}
$lowRateResults=[ordered]@{}
$highRateResults=[ordered]@{}
foreach($outcome in $outcomes){
    $results[$outcome.Id]=Compute-Outcome $outcome $true $false $r
    $zeroBorrowResults[$outcome.Id]=Compute-Outcome $outcome $false $false $r
    if($outcome.EventPeriod -eq 0){
        $preFadeResults[$outcome.Id]=Compute-Outcome $outcome $true $true $r
        $lowRateResults[$outcome.Id]=Compute-Outcome $outcome $true $false ($r-(D '0.01'))
        $highRateResults[$outcome.Id]=Compute-Outcome $outcome $true $false ($r+(D '0.01'))
    }
}

Write-Output ''
Write-Output ('CONSTANTS: Treasury={0}; ERP={1}; r={2}; g={3}; shares={4}; excess assets={5}' -f $treasury10y,$impliedErp,$r,$g,$shares,$excessAssets)
Write-Output ('OPERATING IC: long-lived {0} + current/other operating assets {1} - operating liabilities {2} = {3}; debt {4}; L={5}' -f $grossOperatingLongLivedAssets,$operatingCurrentAndOtherAssets,$operatingLiabilities,$openingInvestedCapital,$openingDebt,$L)
Write-Output ('PROBABILITY SUM: {0}' -f $probabilitySum)

foreach($outcome in $outcomes){
    $result=$results[$outcome.Id]
    Write-Output ''
    Write-Output ("=== {0} {1} ===" -f $outcome.Id,$outcome.Name)
    Write-Output 'P|Date|Launches|$/launch|Subs(m)|ARPU|AvgGW|$/GW|SpaceRev|ConnRev|SIRev|Revenue|OpMargin|OpIncome|Interest|Pretax|Tax|NI|SBC memo|D&A|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OwnerCash'
    foreach($row in $result.Rows){
        Write-Output ('{0}|{1}|{2:N1}|{3:N3}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N3}|{9:N3}|{10:N3}|{11:N3}|{12:P2}|{13:N3}|{14:N3}|{15:N3}|{16:N3}|{17:N3}|{18:N3}|{19:N3}|{20:N3}|{21:N3}|{22:N3}|{23:N3}|{24:N3}|{25:N3}' -f $row.Period,$row.Date,$row.Launches,$row.RevenuePerLaunch,$row.Subscribers,$row.Arpu,$row.AverageGw,$row.RevenuePerGw,$row.SpaceRevenue,$row.ConnectivityRevenue,$row.SiRevenue,$row.Revenue,$row.OperatingMargin,$row.OperatingIncome,$row.Interest,$row.Pretax,$row.Tax,$row.NetIncome,$row.Sbc,$row.Da,$row.Capex,$row.WcInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCash)
    }
    Write-Output 'P|OpeningIC|NetInvestment|ClosingIC|OpeningDebt|NetBorrowing|ClosingDebt|ClosingEquityIC|DiscountFactor|PV OwnerCash'
    foreach($row in $result.Rows){
        Write-Output ('{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N6}|{9:N3}' -f $row.Period,$row.OpeningIc,$row.NetInvestment,$row.ClosingIc,$row.OpeningDebt,$row.NetBorrowing,$row.ClosingDebt,$row.EquityIc,$row.DiscountFactor,$row.PvOwnerCash)
    }
    if($result.Terminal){
        $t=$result.Terminal
        Write-Output ('TERMINAL: Rev={0:N3}; OpMargin={1:P2}; NI={2:N3}; DA={3:N3}; Capex={4:N3}; WC={5:N3}; Other={6:N3}; NetInv={7:N3}; NetBorrow={8:N3}; OwnerCash={9:N3}; ReinvestmentRate={10:P2}; g/reinvestment={11:P2}; BS incremental return={12:P2}; TV={13:N3}' -f $t.Revenue,$t.OperatingMargin,$t.NetIncome,$t.Da,$t.Capex,$t.WcInvestment,$t.OtherReinvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,$t.ReinvestmentRate,$t.IncrementalReturn,$t.BalanceSheetReturn,$t.TerminalValue)
    }
    Write-Output ('VALUE: PV flows={0:N3}; PV terminal={1:N3}; excess={2:N3}; unfloored equity={3:N3}; per share={4:N2}; zero-net-borrow per share={5:N2}' -f $result.PvFlows,$result.PvTerminal,$excessAssets,$result.UnflooredEquity,$result.PerShare,$zeroBorrowResults[$outcome.Id].PerShare)
    if($outcome.EventPeriod -eq 0){
        Write-Output ('SENSITIVITY: r-100bp={0:N2}; r+100bp={1:N2}; P6 growth/margins/reinvestment ratios held={2:N2}' -f $lowRateResults[$outcome.Id].PerShare,$highRateResults[$outcome.Id].PerShare,$preFadeResults[$outcome.Id].PerShare)
    }
}

$weighted=[decimal]0
foreach($outcome in $outcomes){$weighted += $probabilities[$outcome.Id]*$results[$outcome.Id].PerShare}
Write-Output ''
Write-Output ('WEIGHTED SCENARIO VALUE PER SHARE: {0:N2}' -f $weighted)
foreach($outcome in $outcomes){Write-Output ('{0}|{1}|{2}|{3:N2}|{4:N2}' -f $outcome.Id,$outcome.Name,$probabilities[$outcome.Id],$results[$outcome.Id].PerShare,($probabilities[$outcome.Id]*$results[$outcome.Id].PerShare))}

# Period-1 component and comparison calculations.
$q4RemainingFraction=(D '50')/(D '92') # 2026-11-12 through 2026-12-31 / calendar Q4
$q4CapexMid=(D '37.5')
$remainingQ4Capex=$q4CapexMid*$q4RemainingFraction
$remainingQ4Da=(D '3.644')*$q4RemainingFraction
$q3AnnualRevenue=(D '14.575')*(D '4')
$q3AnnualCapex=(D '19.593')*(D '4')
$q3AnnualDa=(D '3.644')*(D '4')
$q3NormalizedOperatingIncome=(D '2.791')+(D '1.217')+(D '0.008')
$q3NormalizedOperatingMargin=$q3NormalizedOperatingIncome/(D '14.575')
$q3NormalizedTaxProvision=(D '0.059') # reported -0.390 benefit + 0.449 provisional benefit removed
$q3NormalizedPretax=$q3NormalizedOperatingIncome-(D '0.675') # investment income removed with excess assets
$q3NormalizedTaxRate=$q3NormalizedTaxProvision/$q3NormalizedPretax
$remainingQ4Revenue=[ordered]@{ O1=(D '10.6');O2=(D '10.6');O3=(D '10.6');O4=(D '10.6');O5=(D '9.0') }
$q1Revenue=[ordered]@{ O1=(D '35');O2=(D '35');O3=(D '33');O4=(D '33');O5=(D '30') }
Write-Output ''
Write-Output ('Q3 RUN RATE: revenue={0:N3}; normalized op income={1:N3}; normalized op margin={2:P2}; capex={3:N3}; DA={4:N3}; normalized tax rate={5:P2}' -f $q3AnnualRevenue,($q3NormalizedOperatingIncome*(D '4')),$q3NormalizedOperatingMargin,$q3AnnualCapex,$q3AnnualDa,$q3NormalizedTaxRate)
Write-Output ('Q4 remaining fraction={0}; capex midpoint component={1:N3}; DA run-rate component={2:N3}' -f $q4RemainingFraction,$remainingQ4Capex,$remainingQ4Da)
Write-Output 'ID|P1Revenue|RemainingQ4Revenue|Q1Revenue|Apr1-Nov11Revenue|P1Capex|RemainingQ4Capex|2027Capex|P1DA|RemainingQ4DA|2027DA'
foreach($outcome in $outcomes){
    $p1=$results[$outcome.Id].Rows[0]
    $restRevenue=$p1.Revenue-$remainingQ4Revenue[$outcome.Id]-$q1Revenue[$outcome.Id]
    $restCapex=$p1.Capex-$remainingQ4Capex
    $restDa=$p1.Da-$remainingQ4Da
    Write-Output ('{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}' -f $outcome.Id,$p1.Revenue,$remainingQ4Revenue[$outcome.Id],$q1Revenue[$outcome.Id],$restRevenue,$p1.Capex,$remainingQ4Capex,$restCapex,$p1.Da,$remainingQ4Da,$restDa)
}

Write-Output ''
Write-Output 'UNFLOORED CHECKS'
foreach($outcome in $outcomes){
    Write-Output ('{0}|base unfloored equity {1:N3}|base unfloored/share {2:N2}|zero-borrow unfloored/share {3:N2}' -f $outcome.Id,$results[$outcome.Id].UnflooredEquity,($results[$outcome.Id].UnflooredEquity/$shares),($zeroBorrowResults[$outcome.Id].UnflooredEquity/$shares))
}
