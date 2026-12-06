Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# SPCX model-stage DCF. All monetary inputs and outputs are USD millions except per-share values.
# Valuation date and forecast dates
$valuationDate = [datetime]'2026-11-09'
$periodEnds = 1..10 | ForEach-Object { $valuationDate.AddYears($_).ToString('yyyy-MM-dd') }

# Common valuation inputs
$treasury10y = [decimal]'0.0488'       # U.S. Treasury, 2026-11-09 nominal 10-year par yield
$impliedErp = [decimal]'0.0441'        # Damodaran, 2026-11-01 TTM adjusted-payout implied ERP
$r = $treasury10y + $impliedErp
$taxRate = [decimal]'0.21'
$shares = [decimal]'14231.063709'      # millions of diluted shares
$excessAssets = [decimal]'67378'       # USD millions
$openingDebt = [decimal]'38844'        # carrying debt and finance leases, 2026-09-30
$totalAssets = [decimal]'254045'
$operatingLiabilities = [decimal]'38433' # total liabilities 77,277 less debt/finance leases 38,844
$openingInvestedCapital = $totalAssets - $excessAssets - $operatingLiabilities
$L = $openingDebt / $openingInvestedCapital
$interestRates = @([decimal]'0.0630',[decimal]'0.0630',[decimal]'0.0625',[decimal]'0.0625',[decimal]'0.0620',[decimal]'0.0620',[decimal]'0.0610',[decimal]'0.0610',[decimal]'0.0610',[decimal]'0.0610')
$cboNominalGdp2035 = [decimal]'45431'
$cboNominalGdp2036 = [decimal]'47147'
$cboTerminalGrowth = $cboNominalGdp2036 / $cboNominalGdp2035 - [decimal]1
$q3RevenueAnnualized = [decimal]'14575' * [decimal]4
$q3TariffRefundEstimate = [decimal]'5248' * [decimal]'0.03'
$q3AdjustedOperatingMargin = ([decimal]'2791' - $q3TariffRefundEstimate) / [decimal]'14575'
$q3CapexAnnualized = [decimal]'19593' * [decimal]4
$q3DaAnnualized = ([decimal]'185' + [decimal]'986' + [decimal]'2473') * [decimal]4
$ttmEbit = [decimal]'-668'
$ttmOperatingReturnOnLatestIc = $ttmEbit / $openingInvestedCapital

# Required decimal-arithmetic sanity test.
$sanity = [decimal]10 / [decimal]4
if ($sanity -ne [decimal]'2.5') { throw "Decimal arithmetic sanity test failed" }

function DecArray([string[]]$Values) { return @($Values | ForEach-Object { [decimal]$_ }) }

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$Launches, [decimal[]]$RevenuePerLaunch, [decimal[]]$SpaceDevelopment,
        [decimal[]]$Subscribers, [decimal[]]$Arpu, [decimal[]]$EnterpriseRevenue,
        [decimal[]]$AverageGw, [decimal[]]$RevenuePerGw, [decimal[]]$SiApplications, [decimal[]]$OrbitalRevenue,
        [decimal[]]$SpaceMargin, [decimal[]]$ConnectivityMargin, [decimal[]]$SiMargin, [decimal[]]$OrbitalMargin,
        [decimal[]]$Capex, [decimal[]]$Da, [decimal[]]$WcInvestment, [decimal[]]$OtherReinvestment, [decimal[]]$SbcRate,
        [decimal[]]$SpaceCapexShare, [decimal[]]$ConnectivityCapexShare, [decimal[]]$OrbitalCapexShare,
        [decimal[]]$SpaceDaShare, [decimal[]]$ConnectivityDaShare, [decimal[]]$OrbitalDaShare,
        [decimal[]]$ReuseMissions, [decimal[]]$OrbitalCustomers, [decimal[]]$SiCustomers, [decimal[]]$MaxCustomerShare,
        [decimal]$TerminalGrowth, [decimal]$TerminalRonic, [decimal]$TerminalWcRate, [int]$EventPeriod
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        Launches=$Launches; RevenuePerLaunch=$RevenuePerLaunch; SpaceDevelopment=$SpaceDevelopment
        Subscribers=$Subscribers; Arpu=$Arpu; EnterpriseRevenue=$EnterpriseRevenue
        AverageGw=$AverageGw; RevenuePerGw=$RevenuePerGw; SiApplications=$SiApplications; OrbitalRevenue=$OrbitalRevenue
        SpaceMargin=$SpaceMargin; ConnectivityMargin=$ConnectivityMargin; SiMargin=$SiMargin; OrbitalMargin=$OrbitalMargin
        Capex=$Capex; Da=$Da; WcInvestment=$WcInvestment; OtherReinvestment=$OtherReinvestment; SbcRate=$SbcRate
        SpaceCapexShare=$SpaceCapexShare; ConnectivityCapexShare=$ConnectivityCapexShare; OrbitalCapexShare=$OrbitalCapexShare
        SpaceDaShare=$SpaceDaShare; ConnectivityDaShare=$ConnectivityDaShare; OrbitalDaShare=$OrbitalDaShare
        ReuseMissions=$ReuseMissions; OrbitalCustomers=$OrbitalCustomers; SiCustomers=$SiCustomers; MaxCustomerShare=$MaxCustomerShare
        TerminalGrowth=$TerminalGrowth; TerminalRonic=$TerminalRonic; TerminalWcRate=$TerminalWcRate; EventPeriod=$EventPeriod
    }
}

$z = DecArray @('0','0','0','0','0','0','0','0','0','0')
$sbcWinner = DecArray @('0.12','0.08','0.06','0.05','0.04','0.035','0.03','0.025','0.025','0.025')
$outcomes = @()

$outcomes += New-Outcome -Id 'O1' -Name 'Orbital platform' -Probability ([decimal]'0.18') `
 -Launches (DecArray @('48','55','65','78','92','110','130','150','170','185')) -RevenuePerLaunch (DecArray @('135','140','145','150','155','160','165','170','175','180')) -SpaceDevelopment (DecArray @('1020','2300','4575','8300','13740','20400','28550','39500','52250','61700')) `
 -Subscribers (DecArray @('18','21','24','27','30','32','34','35','35','30')) -Arpu (DecArray @('70','69','68','67','66','66','65','65','65','65')) -EnterpriseRevenue (DecArray @('12880','24612','40416','63292','91240','124656','163480','202700','242700','276600')) `
 -AverageGw (DecArray @('5','12','20','28','35','39','42','44','46','48')) -RevenuePerGw (DecArray @('15','13','12','11','10','9.5','9.5','9.5','9.5','9.5')) -SiApplications (DecArray @('25000','32000','46000','97000','150000','129500','121000','132000','143000','164000')) -OrbitalRevenue (DecArray @('0','0','10000','50000','117000','162000','290000','435000','543000','530000')) `
 -SpaceMargin (DecArray @('-0.05','0','0.05','0.10','0.15','0.18','0.20','0.22','0.23','0.24')) -ConnectivityMargin (DecArray @('0.35','0.38','0.40','0.42','0.43','0.44','0.45','0.45','0.44','0.44')) -SiMargin (DecArray @('0.10','0.15','0.18','0.22','0.25','0.27','0.28','0.29','0.28','0.27')) -OrbitalMargin (DecArray @('0','0','-1.00','-0.50','-0.20','0.05','0.15','0.25','0.30','0.35')) `
 -Capex (DecArray @('145000','190000','230000','260000','250000','230000','220000','215000','230000','250000')) -Da (DecArray @('22000','45000','75000','105000','130000','150000','165000','175000','180000','180000')) -WcInvestment (DecArray @('-6000','-2000','-1300','1900','2000','900','2000','2300','1700','750')) -OtherReinvestment (DecArray @('2000','20500','5000','10000','15000','20000','25000','30000','30000','30000')) -SbcRate $sbcWinner `
 -SpaceCapexShare (DecArray @('0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10')) -ConnectivityCapexShare (DecArray @('0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10')) -OrbitalCapexShare (DecArray @('0','0','0.10','0.20','0.30','0.35','0.40','0.45','0.45','0.45')) `
 -SpaceDaShare (DecArray @('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05')) -ConnectivityDaShare (DecArray @('0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25')) -OrbitalDaShare (DecArray @('0','0','0.05','0.10','0.20','0.25','0.30','0.30','0.30','0.30')) `
 -ReuseMissions (DecArray @('0','0','0','1','2','3','5','8','12','16')) -OrbitalCustomers (DecArray @('0','0','1','1','2','2','3','4','5','6')) -SiCustomers (DecArray @('2','3','4','5','6','7','8','9','10','11')) -MaxCustomerShare (DecArray @('0.35','0.30','0.25','0.22','0.20','0.18','0.16','0.15','0.14','0.13')) `
 -TerminalGrowth ([decimal]'0.037') -TerminalRonic ([decimal]'0.14') -TerminalWcRate ([decimal]'0.01') -EventPeriod 0

$outcomes += New-Outcome -Id 'O2' -Name 'Terrestrial platform' -Probability ([decimal]'0.37') `
 -Launches (DecArray @('48','52','58','65','72','80','88','95','102','108')) -RevenuePerLaunch (DecArray @('135','140','145','150','155','160','165','170','175','180')) -SpaceDevelopment (DecArray @('1020','1720','2590','4250','5840','7200','8480','9850','11150','12560')) `
 -Subscribers (DecArray @('18','20','22','24','26','27','28','28','28','28')) -Arpu (DecArray @('70','69','68','67','66','66','65','65','65','65')) -EnterpriseRevenue (DecArray @('12880','23440','37048','52704','69408','88616','108160','126160','140160','153160')) `
 -AverageGw (DecArray @('5','11','18','25','31','36','40','42','44','45')) -RevenuePerGw (DecArray @('15','13','11.5','10.5','10','9.8','9.7','9.6','9.5','9.5')) -SiApplications (DecArray @('25000','33000','42000','61500','83000','102200','119000','147800','161000','175500')) -OrbitalRevenue $z `
 -SpaceMargin (DecArray @('-0.05','0','0.05','0.10','0.13','0.15','0.17','0.18','0.19','0.20')) -ConnectivityMargin (DecArray @('0.35','0.38','0.40','0.42','0.43','0.44','0.44','0.43','0.42','0.42')) -SiMargin (DecArray @('0.10','0.15','0.18','0.22','0.25','0.27','0.29','0.30','0.29','0.28')) -OrbitalMargin $z `
 -Capex (DecArray @('145000','165000','175000','175000','165000','150000','155000','165000','175000','185000')) -Da (DecArray @('22000','45000','70000','92000','110000','120000','125000','130000','135000','140000')) -WcInvestment (DecArray @('-6000','-1800','-900','950','900','850','750','650','450','400')) -OtherReinvestment (DecArray @('2000','20500','5000','5000','5000','10000','12000','15000','18000','22000')) -SbcRate $sbcWinner `
 -SpaceCapexShare (DecArray @('0.10','0.08','0.08','0.08','0.08','0.08','0.08','0.08','0.08','0.08')) -ConnectivityCapexShare (DecArray @('0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10')) -OrbitalCapexShare $z `
 -SpaceDaShare (DecArray @('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05')) -ConnectivityDaShare (DecArray @('0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25')) -OrbitalDaShare $z `
 -ReuseMissions $z -OrbitalCustomers $z -SiCustomers (DecArray @('2','3','4','5','6','7','8','9','10','11')) -MaxCustomerShare (DecArray @('0.35','0.28','0.24','0.22','0.20','0.18','0.17','0.16','0.15','0.14')) `
 -TerminalGrowth ([decimal]'0.037') -TerminalRonic $r -TerminalWcRate ([decimal]'0.01') -EventPeriod 0

$outcomes += New-Outcome -Id 'O3' -Name 'Connectivity core' -Probability ([decimal]'0.26') `
 -Launches (DecArray @('48','52','58','65','72','80','88','95','102','108')) -RevenuePerLaunch (DecArray @('135','140','145','150','155','160','165','170','175','180')) -SpaceDevelopment (DecArray @('1020','1720','2590','4250','5840','7200','8480','9850','11150','12560')) `
 -Subscribers (DecArray @('18','21','24','27','30','31','31','30','28','27')) -Arpu (DecArray @('70','69','68','67','66','65','64','63','62','62')) -EnterpriseRevenue (DecArray @('12880','24612','40416','60292','81240','103820','126192','145320','157168','168912')) `
 -AverageGw (DecArray @('4','6','7','8','8','8','8','8','8','8')) -RevenuePerGw (DecArray @('14','13','12','11','10.5','10.5','10.5','10.5','10.25','10')) -SiApplications (DecArray @('18500','11000','15000','21000','34000','43000','48000','52000','58000','63000')) -OrbitalRevenue $z `
 -SpaceMargin (DecArray @('-0.05','0','0.04','0.08','0.12','0.14','0.15','0.16','0.17','0.18')) -ConnectivityMargin (DecArray @('0.35','0.38','0.40','0.42','0.43','0.44','0.44','0.43','0.42','0.42')) -SiMargin (DecArray @('0','-0.05','-0.02','0.02','0.05','0.08','0.10','0.12','0.12','0.12')) -OrbitalMargin $z `
 -Capex (DecArray @('90000','85000','70000','60000','55000','50000','50000','55000','60000','72000')) -Da (DecArray @('18000','32000','42000','48000','52000','54000','54000','53000','52000','50000')) -WcInvestment (DecArray @('-4000','-1000','-500','350','350','350','300','250','170','170')) -OtherReinvestment (DecArray @('2000','20500','3000','3000','3000','4000','4000','4000','5000','5000')) -SbcRate $sbcWinner `
 -SpaceCapexShare (DecArray @('0.14','0.15','0.16','0.18','0.20','0.22','0.24','0.25','0.25','0.25')) -ConnectivityCapexShare (DecArray @('0.16','0.20','0.25','0.32','0.40','0.45','0.50','0.52','0.55','0.55')) -OrbitalCapexShare $z `
 -SpaceDaShare (DecArray @('0.06','0.07','0.08','0.09','0.10','0.10','0.10','0.10','0.10','0.10')) -ConnectivityDaShare (DecArray @('0.27','0.30','0.35','0.40','0.45','0.50','0.52','0.55','0.58','0.60')) -OrbitalDaShare $z `
 -ReuseMissions (DecArray @('0','0','0','1','2','2','3','4','5','6')) -OrbitalCustomers $z -SiCustomers (DecArray @('2','2','2','2','2','2','2','2','2','2')) -MaxCustomerShare (DecArray @('0.35','0.34','0.34','0.33','0.32','0.32','0.31','0.31','0.30','0.30')) `
 -TerminalGrowth ([decimal]'0.037') -TerminalRonic ([decimal]'0.11') -TerminalWcRate ([decimal]'0.01') -EventPeriod 0

$outcomes += New-Outcome -Id 'O4' -Name 'Capital trap' -Probability ([decimal]'0.15') `
 -Launches (DecArray @('48','50','52','55','58','62','66','70','74','78')) -RevenuePerLaunch (DecArray @('135','138','140','142','145','148','150','152','155','158')) -SpaceDevelopment (DecArray @('1020','2100','3720','5190','6590','7824','9100','10360','11530','12676')) `
 -Subscribers (DecArray @('18','20','22','23','24','24','23','22','20','18')) -Arpu (DecArray @('70','67','64','62','60','59','58','57','56','55')) -EnterpriseRevenue (DecArray @('12880','23920','35104','46888','56720','65008','71992','76952','80560','84120')) `
 -AverageGw (DecArray @('5','10','16','21','25','28','30','31','31','30')) -RevenuePerGw (DecArray @('14','11','8.5','7','6.5','6','5.5','5.2','5.1','5')) -SiApplications (DecArray @('24500','31000','46000','66000','73500','83000','93000','100800','106900','116000')) -OrbitalRevenue $z `
 -SpaceMargin (DecArray @('-0.10','-0.08','-0.05','-0.02','0','0.02','0.03','0.04','0.05','0.05')) -ConnectivityMargin (DecArray @('0.35','0.34','0.33','0.32','0.31','0.30','0.28','0.27','0.26','0.25')) -SiMargin (DecArray @('0.05','0.08','0.05','0.02','0','-0.02','-0.03','-0.04','-0.05','-0.05')) -OrbitalMargin $z `
 -Capex (DecArray @('160000','165000','150000','135000','120000','110000','100000','92000','85000','76000')) -Da (DecArray @('22000','45000','65000','78000','88000','95000','98000','96000','90000','80000')) -WcInvestment (DecArray @('-5000','-1500','-500','450','350','250','150','100','70','50')) -OtherReinvestment (DecArray @('2000','20500','10000','15000','20000','20000','15000','12000','9000','7000')) -SbcRate (DecArray @('0.12','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.04')) `
 -SpaceCapexShare (DecArray @('0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10')) -ConnectivityCapexShare (DecArray @('0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10','0.10')) -OrbitalCapexShare $z `
 -SpaceDaShare (DecArray @('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05')) -ConnectivityDaShare (DecArray @('0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25')) -OrbitalDaShare $z `
 -ReuseMissions (DecArray @('0','0','0','0','1','1','2','2','2','2')) -OrbitalCustomers $z -SiCustomers (DecArray @('2','2','2','2','2','2','2','2','2','2')) -MaxCustomerShare (DecArray @('0.35','0.36','0.38','0.40','0.40','0.42','0.42','0.43','0.43','0.44')) `
 -TerminalGrowth ([decimal]'0.01') -TerminalRonic ([decimal]'0.05') -TerminalWcRate ([decimal]'0.01') -EventPeriod 0

$outcomes += New-Outcome -Id 'O5' -Name 'Restructuring' -Probability ([decimal]'0.04') `
 -Launches (DecArray @('48','45','20','0','0','0','0','0','0','0')) -RevenuePerLaunch (DecArray @('135','130','120','0','0','0','0','0','0','0')) -SpaceDevelopment (DecArray @('1020','2150','1600','0','0','0','0','0','0','0')) `
 -Subscribers (DecArray @('18','18','9','0','0','0','0','0','0','0')) -Arpu (DecArray @('70','60','55','0','0','0','0','0','0','0')) -EnterpriseRevenue (DecArray @('12880','18560','12060','0','0','0','0','0','0','0')) `
 -AverageGw (DecArray @('5','10','5','0','0','0','0','0','0','0')) -RevenuePerGw (DecArray @('13','9','5','0','0','0','0','0','0','0')) -SiApplications (DecArray @('18500','24000','12500','0','0','0','0','0','0','0')) -OrbitalRevenue $z `
 -SpaceMargin (DecArray @('-0.15','-0.20','-0.30','0','0','0','0','0','0','0')) -ConnectivityMargin (DecArray @('0.30','0.20','0.10','0','0','0','0','0','0','0')) -SiMargin (DecArray @('-0.10','-0.20','-0.40','0','0','0','0','0','0','0')) -OrbitalMargin $z `
 -Capex (DecArray @('170000','160000','80000','0','0','0','0','0','0','0')) -Da (DecArray @('22000','45000','30000','0','0','0','0','0','0','0')) -WcInvestment (DecArray @('-4000','2000','1000','0','0','0','0','0','0','0')) -OtherReinvestment (DecArray @('2000','20500','10000','0','0','0','0','0','0','0')) -SbcRate (DecArray @('0.12','0.12','0.10','0','0','0','0','0','0','0')) `
 -SpaceCapexShare (DecArray @('0.10','0.10','0.10','0','0','0','0','0','0','0')) -ConnectivityCapexShare (DecArray @('0.10','0.10','0.10','0','0','0','0','0','0','0')) -OrbitalCapexShare $z `
 -SpaceDaShare (DecArray @('0.05','0.05','0.05','0','0','0','0','0','0','0')) -ConnectivityDaShare (DecArray @('0.25','0.25','0.25','0','0','0','0','0','0','0')) -OrbitalDaShare $z `
 -ReuseMissions $z -OrbitalCustomers $z -SiCustomers (DecArray @('2','2','1','0','0','0','0','0','0','0')) -MaxCustomerShare (DecArray @('0.35','0.45','0.60','0','0','0','0','0','0','0')) `
 -TerminalGrowth ([decimal]'0') -TerminalRonic ([decimal]'0') -TerminalWcRate ([decimal]'0') -EventPeriod 3

function Invoke-OutcomeModel {
    param([pscustomobject]$Outcome, [decimal]$DebtShare, [decimal]$DiscountRate)
    $rows = @()
    $debt = $openingDebt
    $ic = $openingInvestedCapital
    $factor = [decimal]1
    $pvFlows = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $factor = $factor * ([decimal]1 + $DiscountRate)
        $spaceRevenue = $Outcome.Launches[$i] * $Outcome.RevenuePerLaunch[$i] + $Outcome.SpaceDevelopment[$i]
        $consumerRevenue = $Outcome.Subscribers[$i] * $Outcome.Arpu[$i] * [decimal]12
        $connectivityRevenue = $consumerRevenue + $Outcome.EnterpriseRevenue[$i]
        $siRevenue = $Outcome.AverageGw[$i] * $Outcome.RevenuePerGw[$i] * [decimal]1000 + $Outcome.SiApplications[$i]
        $orbitalRevenue = $Outcome.OrbitalRevenue[$i]
        $revenue = $spaceRevenue + $connectivityRevenue + $siRevenue + $orbitalRevenue
        $spaceEbit = $spaceRevenue * $Outcome.SpaceMargin[$i]
        $connectivityEbit = $connectivityRevenue * $Outcome.ConnectivityMargin[$i]
        $siEbit = $siRevenue * $Outcome.SiMargin[$i]
        $orbitalEbit = $orbitalRevenue * $Outcome.OrbitalMargin[$i]
        $ebit = $spaceEbit + $connectivityEbit + $siEbit + $orbitalEbit
        $interest = $debt * $interestRates[$i]
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $netInvestment = $Outcome.Capex[$i] - $Outcome.Da[$i] + $Outcome.WcInvestment[$i] + $Outcome.OtherReinvestment[$i]
        $netBorrowing = $DebtShare * $netInvestment
        $ownerCashPreBorrowing = $netIncome + $Outcome.Da[$i] - $Outcome.Capex[$i] - $Outcome.WcInvestment[$i] - $Outcome.OtherReinvestment[$i]
        $ownerCash = $ownerCashPreBorrowing + $netBorrowing
        if (($Outcome.EventPeriod -gt 0) -and (($i+1) -ge $Outcome.EventPeriod)) {
            # At and after the qualifying creditor-control event, common recovery is the modeled zero.
            if (($i+1) -gt $Outcome.EventPeriod) { $ownerCash = [decimal]0; $ownerCashPreBorrowing = [decimal]0; $netBorrowing = [decimal]0 }
        }
        $pv = $ownerCash / $factor
        $pvFlows += $pv
        $spaceCapex = $Outcome.Capex[$i] * $Outcome.SpaceCapexShare[$i]
        $connectivityCapex = $Outcome.Capex[$i] * $Outcome.ConnectivityCapexShare[$i]
        $orbitalCapex = $Outcome.Capex[$i] * $Outcome.OrbitalCapexShare[$i]
        $siCapex = $Outcome.Capex[$i] - $spaceCapex - $connectivityCapex - $orbitalCapex
        $spaceDa = $Outcome.Da[$i] * $Outcome.SpaceDaShare[$i]
        $connectivityDa = $Outcome.Da[$i] * $Outcome.ConnectivityDaShare[$i]
        $orbitalDa = $Outcome.Da[$i] * $Outcome.OrbitalDaShare[$i]
        $siDa = $Outcome.Da[$i] - $spaceDa - $connectivityDa - $orbitalDa
        $spaceProxy = $spaceEbit + $spaceDa - $spaceCapex
        $connectivityProxy = $connectivityEbit + $connectivityDa - $connectivityCapex
        $siProxy = $siEbit + $siDa - $siCapex
        $orbitalProxy = $orbitalEbit + $orbitalDa - $orbitalCapex
        $closingDebt = $debt + $netBorrowing
        $closingIc = $ic + $netInvestment
        $rows += [pscustomobject]@{
            Period=$i+1; End=$periodEnds[$i]; Launches=$Outcome.Launches[$i]; RevenuePerLaunch=$Outcome.RevenuePerLaunch[$i]
            SpaceRevenue=$spaceRevenue; Subscribers=$Outcome.Subscribers[$i]; Arpu=$Outcome.Arpu[$i]; ConsumerRevenue=$consumerRevenue
            EnterpriseRevenue=$Outcome.EnterpriseRevenue[$i]; ConnectivityRevenue=$connectivityRevenue; AverageGw=$Outcome.AverageGw[$i]
            RevenuePerGw=$Outcome.RevenuePerGw[$i]; SiRevenue=$siRevenue; OrbitalRevenue=$orbitalRevenue; Revenue=$revenue
            OperatingMargin=if($revenue -ne 0){$ebit/$revenue}else{[decimal]0}; Ebit=$ebit; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            Sbc=$revenue*$Outcome.SbcRate[$i]; Da=$Outcome.Da[$i]; Capex=$Outcome.Capex[$i]; WcInvestment=$Outcome.WcInvestment[$i]
            OtherReinvestment=$Outcome.OtherReinvestment[$i]; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashPreBorrowing=$ownerCashPreBorrowing; OwnerCash=$ownerCash; OpeningInvestedCapital=$ic; ClosingInvestedCapital=$closingIc
            OpeningDebt=$debt; ClosingDebt=$closingDebt; DiscountFactor=$factor; Pv=$pv
            SpaceProxy=$spaceProxy; ConnectivityProxy=$connectivityProxy; SiProxy=$siProxy; OrbitalProxy=$orbitalProxy
            ReuseMissions=$Outcome.ReuseMissions[$i]; OrbitalCustomers=$Outcome.OrbitalCustomers[$i]
            SiCustomers=$Outcome.SiCustomers[$i]; MaxCustomerShare=$Outcome.MaxCustomerShare[$i]
        }
        $debt = $closingDebt
        $ic = $closingIc
    }

    $terminal = $null
    $pvTerminal = [decimal]0
    $preFadeEquity = [decimal]0
    if ($Outcome.EventPeriod -eq 0) {
        $last = $rows[9]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $Outcome.TerminalGrowth)
        $terminalMargin = $last.OperatingMargin
        $terminalEbit = $terminalRevenue * $terminalMargin
        $terminalNopat = $terminalEbit * ([decimal]1 - $taxRate)
        $terminalNetInvestment = $terminalNopat * $Outcome.TerminalGrowth / $Outcome.TerminalRonic
        $terminalDa = $last.Da * ([decimal]1 + $Outcome.TerminalGrowth)
        $terminalWc = ($terminalRevenue - $last.Revenue) * $Outcome.TerminalWcRate
        $terminalOther = $last.OtherReinvestment * ([decimal]1 + $Outcome.TerminalGrowth)
        $terminalCapex = $terminalNetInvestment + $terminalDa - $terminalWc - $terminalOther
        $terminalInterest = $last.ClosingDebt * $interestRates[9]
        $terminalPretax = $terminalEbit - $terminalInterest
        $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { [decimal]0 }
        $terminalNi = $terminalPretax - $terminalTax
        $terminalBorrowing = $DebtShare * $terminalNetInvestment
        $terminalOwnerCashPreBorrowing = $terminalNi - $terminalNetInvestment
        $terminalOwnerCash = $terminalOwnerCashPreBorrowing + $terminalBorrowing
        $tv = $terminalOwnerCash / ($DiscountRate - $Outcome.TerminalGrowth)
        $pvTerminal = $tv / $last.DiscountFactor
        $terminalClosingIc = $last.ClosingInvestedCapital + $terminalNetInvestment
        $balanceSheetRoic = if ($terminalClosingIc -ne 0) { $terminalNopat / $terminalClosingIc } else { [decimal]0 }
        $reinvestmentRate = if ($terminalNopat -ne 0) { $terminalNetInvestment / $terminalNopat } else { [decimal]0 }
        $impliedRonic = if ($reinvestmentRate -ne 0) { $Outcome.TerminalGrowth / $reinvestmentRate } else { [decimal]0 }
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; OperatingMargin=$terminalMargin; Ebit=$terminalEbit; Nopat=$terminalNopat
            Interest=$terminalInterest; Tax=$terminalTax; NetIncome=$terminalNi; Da=$terminalDa; Capex=$terminalCapex
            WcInvestment=$terminalWc; OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestment
            NetBorrowing=$terminalBorrowing; OwnerCashPreBorrowing=$terminalOwnerCashPreBorrowing; OwnerCash=$terminalOwnerCash
            ReinvestmentRate=$reinvestmentRate; ImpliedRonic=$impliedRonic; BalanceSheetRoic=$balanceSheetRoic
            ClosingInvestedCapital=$terminalClosingIc; Tv=$tv; Pv=$pvTerminal
        }

        # Sensitivity with P7 (last pre-fade year) operating, D&A, capex and other-reinvestment ratios held in perpetuity.
        $pre = $rows[6]
        $pfEbit = $terminalRevenue * $pre.OperatingMargin
        $pfInterest = $last.ClosingDebt * $interestRates[9]
        $pfPretax = $pfEbit - $pfInterest
        $pfTax = if($pfPretax -gt 0){$pfPretax*$taxRate}else{[decimal]0}
        $pfNi = $pfPretax - $pfTax
        $pfDa = $terminalRevenue * ($pre.Da/$pre.Revenue)
        $pfCapex = $terminalRevenue * ($pre.Capex/$pre.Revenue)
        $pfOther = $terminalRevenue * ($pre.OtherReinvestment/$pre.Revenue)
        $pfWc = ($terminalRevenue-$last.Revenue)*$Outcome.TerminalWcRate
        $pfNetInv = $pfCapex-$pfDa+$pfWc+$pfOther
        $pfBorrow = $DebtShare*$pfNetInv
        $pfOcf = $pfNi-$pfNetInv+$pfBorrow
        $pfTv = $pfOcf/($DiscountRate-$Outcome.TerminalGrowth)
        $preFadeEquity = $pvFlows + ($pfTv/$last.DiscountFactor) + $excessAssets
    }
    $unflooredEquity = $pvFlows + $pvTerminal + $excessAssets
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; Terminal=$terminal; PvFlows=$pvFlows; PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$equity/$shares
        UnflooredPerShare=$unflooredEquity/$shares; PreFadePerShare=if($preFadeEquity -gt 0){$preFadeEquity/$shares}else{[decimal]0}
    }
}

function Invoke-RateValue([pscustomobject]$Outcome, [decimal]$DebtShare, [decimal]$Rate) {
    (Invoke-OutcomeModel -Outcome $Outcome -DebtShare $DebtShare -DiscountRate $Rate).PerShare
}

$models = @()
foreach($outcome in $outcomes) {
    $model = Invoke-OutcomeModel -Outcome $outcome -DebtShare $L -DiscountRate $r
    $noBorrow = Invoke-OutcomeModel -Outcome $outcome -DebtShare ([decimal]0) -DiscountRate $r
    $model | Add-Member -NotePropertyName NoBorrowPerShare -NotePropertyValue $noBorrow.PerShare
    $model | Add-Member -NotePropertyName RateMinus100PerShare -NotePropertyValue (Invoke-RateValue -Outcome $outcome -DebtShare $L -Rate ($r-[decimal]'0.01'))
    $model | Add-Member -NotePropertyName RatePlus100PerShare -NotePropertyValue (Invoke-RateValue -Outcome $outcome -DebtShare $L -Rate ($r+[decimal]'0.01'))
    $models += $model
}

$probabilitySum = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum
$weightedValue = [decimal]0
foreach($model in $models) { $weightedValue += $model.Outcome.Probability * $model.PerShare }

Write-Output ("SANITY|10/4={0}" -f $sanity)
Write-Output ("CONSTANTS|Treasury={0:P4}|ERP={1:P4}|r={2:P4}|OpeningIC={3:N3}|OpeningDebt={4:N3}|L={5:P6}|Shares={6:N6}|Excess={7:N3}|ProbSum={8:N12}" -f $treasury10y,$impliedErp,$r,$openingInvestedCapital,$openingDebt,$L,$shares,$excessAssets,$probabilitySum)
Write-Output ("CHECKS|CBO2035={0:N0}|CBO2036={1:N0}|CBOgrowth={2:P6}|Q3RevAnnual={3:N1}|TariffRefundEst={4:N2}|Q3AdjOpMargin={5:P6}|Q3CapexAnnual={6:N1}|Q3DAAnnual={7:N1}|TTMEBIT={8:N1}|TTMReturnLatestIC={9:P6}" -f $cboNominalGdp2035,$cboNominalGdp2036,$cboTerminalGrowth,$q3RevenueAnnualized,$q3TariffRefundEstimate,$q3AdjustedOperatingMargin,$q3CapexAnnualized,$q3DaAnnualized,$ttmEbit,$ttmOperatingReturnOnLatestIc)
foreach($model in $models) {
    $o=$model.Outcome
    Write-Output ("OUTCOME|{0}|{1}|Prob={2:P2}|PerShare={3:N4}|Unfloored={4:N4}|NoBorrow={5:N4}|r-100={6:N4}|r+100={7:N4}|PreFade={8:N4}|PVFlows={9:N1}|PVTerminal={10:N1}" -f $o.Id,$o.Name,$o.Probability,$model.PerShare,$model.UnflooredPerShare,$model.NoBorrowPerShare,$model.RateMinus100PerShare,$model.RatePlus100PerShare,$model.PreFadePerShare,$model.PvFlows,$model.PvTerminal)
    Write-Output 'DRIVERS|P|End|Launches|SpaceRev|SubsM|ARPU|ConnRev|AvgGW|SIRev|OrbRev|TotalRev'
    foreach($x in $model.Rows){Write-Output ("D|{0}|{1}|{2:N0}|{3:N1}|{4:N1}|{5:N2}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}" -f $x.Period,$x.End,$x.Launches,$x.SpaceRevenue,$x.Subscribers,$x.Arpu,$x.ConnectivityRevenue,$x.AverageGw,$x.SiRevenue,$x.OrbitalRevenue,$x.Revenue)}
    Write-Output 'FINANCIALS|P|Rev|OpMargin|EBIT|Interest|Tax|NI|SBC|DA|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OCFpreNB|OCF|CloseIC|CloseDebt|DF|PV'
    foreach($x in $model.Rows){Write-Output ("F|{0}|{1:N1}|{2:P2}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N6}|{19:N1}" -f $x.Period,$x.Revenue,$x.OperatingMargin,$x.Ebit,$x.Interest,$x.Tax,$x.NetIncome,$x.Sbc,$x.Da,$x.Capex,$x.WcInvestment,$x.OtherReinvestment,$x.NetInvestment,$x.NetBorrowing,$x.OwnerCashPreBorrowing,$x.OwnerCash,$x.ClosingInvestedCapital,$x.ClosingDebt,$x.DiscountFactor,$x.Pv)}
    Write-Output 'TESTS|P|Default|Reuse|OrbCust|OrbProxy|OrbTechPass|OrbCash2Pass|SICust|MaxCust|SIProxy|SICash2Pass|OCFpreNB|OCF2Pass|ConnProxy|CoreMajorityPass|OutcomePass'
    for($j=0;$j -lt 10;$j++){
        $x=$model.Rows[$j]
        $default=if(($o.EventPeriod -gt 0)-and($x.Period-ge$o.EventPeriod)){1}else{0}
        $orbTech=if(($x.ReuseMissions-ge3)-and($x.OrbitalCustomers-ge2)-and($x.Period-le10)){1}else{0}
        $orbCash2=if(($j-ge1)-and($model.Rows[$j-1].OrbitalProxy-gt0)-and($x.OrbitalProxy-gt0)){1}else{0}
        $siCash2=if(($j-ge1)-and($model.Rows[$j-1].SiProxy-gt0)-and($x.SiProxy-gt0)){1}else{0}
        $ocfCash2=if(($j-ge1)-and($model.Rows[$j-1].OwnerCashPreBorrowing-gt0)-and($x.OwnerCashPreBorrowing-gt0)){1}else{0}
        $positiveSegmentCash=([decimal]0)
        if($x.SpaceProxy-gt0){$positiveSegmentCash+=$x.SpaceProxy};if($x.ConnectivityProxy-gt0){$positiveSegmentCash+=$x.ConnectivityProxy};if($x.SiProxy-gt0){$positiveSegmentCash+=$x.SiProxy};if($x.OrbitalProxy-gt0){$positiveSegmentCash+=$x.OrbitalProxy}
        $positiveSpace=if($x.SpaceProxy-gt0){$x.SpaceProxy}else{[decimal]0}
        $coreMajority=if(($x.ConnectivityProxy-gt0)-and(($x.ConnectivityProxy+$positiveSpace)-gt($positiveSegmentCash/[decimal]2))){1}else{0}
        $outcomePass=0
        if($o.Id-eq'O1'){$outcomePass=if(($x.Period-eq10)-and($orbTech-eq1)-and($orbCash2-eq1)){1}else{0}}
        elseif($o.Id-eq'O2'){$outcomePass=if(($x.Period-ge3)-and($x.SiCustomers-ge3)-and($x.MaxCustomerShare-le[decimal]'0.25')-and($siCash2-eq1)-and($ocfCash2-eq1)){1}else{0}}
        elseif($o.Id-eq'O3'){$outcomePass=if(($x.Period-ge3)-and($ocfCash2-eq1)-and($coreMajority-eq1)){1}else{0}}
        elseif($o.Id-eq'O4'){$outcomePass=if($x.Period-eq10){1}else{0}}
        elseif($o.Id-eq'O5'){$outcomePass=$default}
        Write-Output ("T|{0}|{1}|{2:N0}|{3:N0}|{4:N1}|{5}|{6}|{7:N0}|{8:P1}|{9:N1}|{10}|{11:N1}|{12}|{13:N1}|{14}|{15}" -f $x.Period,$default,$x.ReuseMissions,$x.OrbitalCustomers,$x.OrbitalProxy,$orbTech,$orbCash2,$x.SiCustomers,$x.MaxCustomerShare,$x.SiProxy,$siCash2,$x.OwnerCashPreBorrowing,$ocfCash2,$x.ConnectivityProxy,$coreMajority,$outcomePass)
    }
    if($null -ne $model.Terminal){$t=$model.Terminal;Write-Output ("TERMINAL|Revenue={0:N1}|Margin={1:P2}|DA={2:N1}|Capex={3:N1}|WC={4:N1}|Other={5:N1}|NetInv={6:N1}|NetBorrow={7:N1}|OCF={8:N1}|ReinvRate={9:P3}|RONIC={10:P3}|BSROIC={11:P3}|TV={12:N1}" -f $t.Revenue,$t.OperatingMargin,$t.Da,$t.Capex,$t.WcInvestment,$t.OtherReinvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,$t.ReinvestmentRate,$t.ImpliedRonic,$t.BalanceSheetRoic,$t.Tv)}
}
Write-Output ("WEIGHTED|PerShare={0:N4}" -f $weightedValue)
