$ErrorActionPreference = 'Stop'

# CoreWeave (CRWV) scenario DCF. Currency is USD billions except per-share values.
# All arithmetic inputs are [decimal]. Discount factors are built by repeated
# decimal multiplication so the primary DCF does not depend on binary doubles.

function D([string]$x) { return [decimal]$x }
function DA([string[]]$xs) { return @($xs | ForEach-Object { [decimal]$_ }) }
function AbsD([decimal]$x) { if($x -lt 0){return -$x}else{return $x} }

# Required common equity hurdle.
$Treasury10Y = D '0.0488' # 2026-11-09 Daily Treasury Par Yield Curve Rates
$ImpliedERP  = D '0.0441' # 2026-11-01 Damodaran trailing-12-month adjusted-payout ERP
$R = $Treasury10Y + $ImpliedERP

# Research-stage constants.
$ValuationDate = [datetime]'2026-11-09'
$SharesBillions = D '0.616370916'
$ExcessAssets = D '3.539'

# 2026-06-30 operating balance sheet and financing share.
$ReportedAssets = D '77.070'
$ReportedDebt = D '35.068'
$OperatingNonDebtLiabilities = D '20.438'
$ReportedInvestedCapital = $ReportedAssets - $ExcessAssets - $OperatingNonDebtLiabilities
$L = $ReportedDebt / $ReportedInvestedCapital

# 2026-06-30 to valuation-date stub. This is not a future cash flow. Q3 uses
# guidance midpoints; the 40/92 Q4 stub uses FY guidance less H1 and Q3.
$Q3Revenue = D '3.525'
$H1Revenue = D '4.653'
$FY26RevenueMid = D '12.8'
$Q4Revenue = $FY26RevenueMid - $H1Revenue - $Q3Revenue
$StubRevenue = $Q3Revenue + ($Q4Revenue * (D '40') / (D '92'))
$Q3Capex = D '12.5'
$H1Capex = D '14.117'
$FY26CapexMid = D '37.0'
$Q4Capex = $FY26CapexMid - $H1Capex - $Q3Capex
$StubCapex = $Q3Capex + ($Q4Capex * (D '40') / (D '92'))
$StubDA = (D '1.8') + ((D '2.0') * (D '40') / (D '92'))
$StubWCInvestment = D '-1.4'
$StubOtherReinvestment = D '0.6'
$StubNetInvestment = $StubCapex - $StubDA + $StubWCInvestment + $StubOtherReinvestment

$JunePPE = D '46.736'
$JuneNWC = D '-6.832'
$JuneOtherOperatingCapital = $ReportedInvestedCapital - $JunePPE - $JuneNWC
$OpeningPPE = $JunePPE + $StubCapex - $StubDA
$OpeningNWC = $JuneNWC + $StubWCInvestment
$OpeningOtherOperatingCapital = $JuneOtherOperatingCapital + $StubOtherReinvestment
$OpeningInvestedCapital = $OpeningPPE + $OpeningNWC + $OpeningOtherOperatingCapital

# Known gross principal after June: $1.2bn DDTL, $1.2bn revolver and $4.2bn
# convertible, before any unreported repayments. Interest starts from this
# conservative pro-forma principal rather than treating pre-valuation financing
# as a future receipt.
$OpeningDebt = D '42.151'

# Period-1 comparison anchors from Q2 actuals and August guidance.
$LatestQuarterAnnualRevenue = (D '2.575') * (D '4')
$LatestQuarterGAAPOperatingMargin = (D '-.049') / (D '2.575')
$LatestQuarterAnnualCapex = (D '9.4') * (D '4')
$LatestQuarterAnnualDA = (D '1.393') * (D '4')
$LatestQuarterAnnualTaxProvision = (D '.062') * (D '4')
$Q3AdjustedOperatingMarginMid = (D '.230') / (D '3.525')
$ExitARRMid = D '19.0'

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$EndGW, [decimal[]]$UnitRevenue, [decimal[]]$PlatformRevenue,
        [decimal[]]$OperatingMargin, [decimal[]]$Capex, [decimal[]]$DA,
        [decimal[]]$WCInvestment, [decimal[]]$OtherReinvestment,
        [decimal[]]$InterestRate, [decimal[]]$TaxRate, [decimal[]]$SBCRate,
        [decimal[]]$FinancingShare, [int[]]$PlatformRepeat,
        [int[]]$RenewalAfterP3, [int[]]$OldFleetReusable,
        [decimal[]]$ContractLossPct, [int[]]$RestructureFlag,
        [decimal]$CoreGPMargin, [decimal]$PlatformGPMargin,
        [decimal]$TerminalGrowth, [decimal]$TerminalOperatingMargin,
        [decimal]$TerminalInterestRate, [decimal]$TerminalTaxRate,
        [int]$RestructurePeriod
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; EndGW=$EndGW;
        UnitRevenue=$UnitRevenue; PlatformRevenue=$PlatformRevenue;
        OperatingMargin=$OperatingMargin; Capex=$Capex; DA=$DA;
        WCInvestment=$WCInvestment; OtherReinvestment=$OtherReinvestment;
        InterestRate=$InterestRate; TaxRate=$TaxRate; SBCRate=$SBCRate;
        FinancingShare=$FinancingShare; PlatformRepeat=$PlatformRepeat;
        RenewalAfterP3=$RenewalAfterP3; OldFleetReusable=$OldFleetReusable;
        ContractLossPct=$ContractLossPct; RestructureFlag=$RestructureFlag;
        CoreGPMargin=$CoreGPMargin; PlatformGPMargin=$PlatformGPMargin;
        TerminalGrowth=$TerminalGrowth; TerminalOperatingMargin=$TerminalOperatingMargin;
        TerminalInterestRate=$TerminalInterestRate; TerminalTaxRate=$TerminalTaxRate;
        RestructurePeriod=$RestructurePeriod
    }
}

$O1 = New-Outcome -Id 'O1' -Name 'Platform breakout' -Probability (D '.15') `
 -EndGW (DA @('3.0','4.0','5.0','5.8','6.5','6.6','6.6','6.6','6.6','6.6')) `
 -UnitRevenue (DA @('8.8','9.0','9.1','9.1','9.0','8.9','8.8','8.7','8.6','8.5')) `
 -PlatformRevenue (DA @('3.0','5.5','8.5','12.0','16.0','20.0','23.5','26.5','29.0','31.0')) `
 -OperatingMargin (DA @('.03','.10','.15','.18','.20','.21','.18','.14','.10','.065')) `
 -Capex (DA @('35','30','25','20','15','12','10','9','8.5','8.2')) `
 -DA (DA @('10','15','19','22','23','22','20','18','16','14')) `
 -WCInvestment (DA @('-3','-2','-1','0','.5','.8','1','1','1','1')) `
 -OtherReinvestment (DA @('1','.8','.6','.5','.4','.3','.2','.2','.2','.2')) `
 -InterestRate (DA @('.085','.080','.075','.070','.068','.065','.063','.062','.061','.060')) `
 -TaxRate (DA @('0','.10','.18','.25','.25','.25','.25','.25','.25','.25')) `
 -SBCRate (DA @('.06','.05','.04','.03','.025','.02','.02','.02','.02','.02')) `
 -FinancingShare (DA @('.80','.80','.80','.80','.80','.80','.80','.80','.80','.80')) `
 -PlatformRepeat @(0,0,0,1,1,1,1,1,1,1) -RenewalAfterP3 @(0,0,0,1,1,1,1,1,1,1) `
 -OldFleetReusable @(1,1,1,1,1,1,1,1,1,1) `
 -ContractLossPct (DA @('0','0','0','0','0','0','0','0','0','0')) `
 -RestructureFlag @(0,0,0,0,0,0,0,0,0,0) `
 -CoreGPMargin (D '.35') -PlatformGPMargin (D '.65') `
 -TerminalGrowth (D '.025') -TerminalOperatingMargin (D '.065') `
 -TerminalInterestRate (D '.060') -TerminalTaxRate (D '.25') -RestructurePeriod 0

$O2 = New-Outcome -Id 'O2' -Name 'Capacity compounder' -Probability (D '.40') `
 -EndGW (DA @('3.1','4.5','6.3','8.0','9.2','10.2','11.0','11.6','12.0','12.3')) `
 -UnitRevenue (DA @('9.2','9.4','9.5','9.4','9.2','9.0','8.8','8.6','8.4','8.2')) `
 -PlatformRevenue (DA @('1.5','2.5','3.5','4.5','5.5','6.5','7.5','8.0','8.5','9.0')) `
 -OperatingMargin (DA @('.04','.10','.14','.16','.17','.16','.13','.10','.075','.05')) `
 -Capex (DA @('38','42','40','35','30','24','19','15','12','10')) `
 -DA (DA @('10','16','22','27','30','31','30','27','23','19')) `
 -WCInvestment (DA @('-3','-2','-1','0','.5','.8','1','1','1','1')) `
 -OtherReinvestment (DA @('1','.8','.7','.6','.5','.4','.3','.2','.2','.2')) `
 -InterestRate (DA @('.085','.082','.080','.078','.075','.073','.071','.070','.069','.068')) `
 -TaxRate (DA @('0','.10','.18','.25','.25','.25','.25','.25','.25','.25')) `
 -SBCRate (DA @('.06','.05','.04','.03','.025','.02','.02','.02','.02','.02')) `
 -FinancingShare (DA @('.80','.80','.80','.80','.80','.80','.80','.80','.80','.80')) `
 -PlatformRepeat @(0,0,0,0,0,0,0,0,0,0) -RenewalAfterP3 @(0,0,0,1,1,1,1,1,1,1) `
 -OldFleetReusable @(1,1,1,1,1,1,1,1,1,1) `
 -ContractLossPct (DA @('0','0','0','0','0','0','0','0','0','0')) `
 -RestructureFlag @(0,0,0,0,0,0,0,0,0,0) `
 -CoreGPMargin (D '.35') -PlatformGPMargin (D '.55') `
 -TerminalGrowth (D '.025') -TerminalOperatingMargin (D '.05') `
 -TerminalInterestRate (D '.068') -TerminalTaxRate (D '.25') -RestructurePeriod 0

$O3 = New-Outcome -Id 'O3' -Name 'Contract harvest' -Probability (D '.23') `
 -EndGW (DA @('2.7','3.0','3.1','3.0','2.7','2.3','1.9','1.6','1.4','1.3')) `
 -UnitRevenue (DA @('8.8','8.8','8.5','8.0','7.3','6.7','6.2','5.8','5.5','5.3')) `
 -PlatformRevenue (DA @('.8','1.0','1.2','1.3','1.2','1.0','.8','.6','.5','.4')) `
 -OperatingMargin (DA @('.03','.09','.12','.10','.07','.04','.01','-.02','-.04','-.05')) `
 -Capex (DA @('25','18','12','8','5','3','2','1.5','1.2','1.0')) `
 -DA (DA @('10','14','16','16','14','11','8','6','4','3')) `
 -WCInvestment (DA @('-2','-1','0','1','2','2','1.5','1','.5','.2')) `
 -OtherReinvestment (DA @('.5','.4','.3','.2','.1','.1','.1','.1','.1','.1')) `
 -InterestRate (DA @('.085','.087','.090','.092','.094','.095','.095','.095','.095','.095')) `
 -TaxRate (DA @('0','0','0','0','0','0','0','0','0','0')) `
 -SBCRate (DA @('.06','.05','.04','.03','.03','.03','.03','.03','.03','.03')) `
 -FinancingShare @($L,$L,$L,$L,$L,$L,$L,$L,$L,$L) `
 -PlatformRepeat @(0,0,0,0,0,0,0,0,0,0) -RenewalAfterP3 @(0,0,0,0,0,0,0,0,0,0) `
 -OldFleetReusable @(1,1,1,1,1,1,1,1,1,1) `
 -ContractLossPct (DA @('0','0','0','0','0','0','0','0','0','0')) `
 -RestructureFlag @(0,0,0,0,0,0,0,0,0,0) `
 -CoreGPMargin (D '.32') -PlatformGPMargin (D '.50') `
 -TerminalGrowth (D '-.02') -TerminalOperatingMargin (D '-.05') `
 -TerminalInterestRate (D '.095') -TerminalTaxRate (D '0') -RestructurePeriod 0

$O4 = New-Outcome -Id 'O4' -Name 'Contract impairment' -Probability (D '.14') `
 -EndGW (DA @('2.4','2.5','2.3','2.0','1.8','1.6','1.5','1.4','1.4','1.4')) `
 -UnitRevenue (DA @('7.5','7.0','6.5','6.0','5.8','5.7','5.6','5.5','5.4','5.3')) `
 -PlatformRevenue (DA @('.5','.6','.6','.5','.4','.3','.3','.2','.2','.2')) `
 -OperatingMargin (DA @('-.12','-.20','-.15','-.10','-.07','-.05','-.03','-.02','-.02','-.02')) `
 -Capex (DA @('22','12','6','4','3','2','1.5','1.2','1','1')) `
 -DA (DA @('10','13','13','11','9','7','5','4','3','2.5')) `
 -WCInvestment (DA @('1','3','3','2','1','.5','.2','0','0','0')) `
 -OtherReinvestment (DA @('.5','.5','.4','.3','.2','.1','.1','.1','.1','.1')) `
 -InterestRate (DA @('.10','.11','.12','.12','.12','.12','.12','.12','.12','.12')) `
 -TaxRate (DA @('0','0','0','0','0','0','0','0','0','0')) `
 -SBCRate (DA @('.07','.07','.06','.06','.05','.05','.05','.05','.05','.05')) `
 -FinancingShare @($L,(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
 -PlatformRepeat @(0,0,0,0,0,0,0,0,0,0) -RenewalAfterP3 @(0,0,0,0,0,0,0,0,0,0) `
 -OldFleetReusable @(1,0,0,0,0,0,0,0,0,0) `
 -ContractLossPct (DA @('0','.15','.12','.10','.08','.05','.03','.02','.02','.02')) `
 -RestructureFlag @(0,0,0,0,0,0,0,0,0,0) `
 -CoreGPMargin (D '.25') -PlatformGPMargin (D '.40') `
 -TerminalGrowth (D '0') -TerminalOperatingMargin (D '-.02') `
 -TerminalInterestRate (D '.12') -TerminalTaxRate (D '0') -RestructurePeriod 0

$O5 = New-Outcome -Id 'O5' -Name 'Capital restructuring' -Probability (D '.08') `
 -EndGW (DA @('2.2','1.8','0','0','0','0','0','0','0','0')) `
 -UnitRevenue (DA @('7.0','5.0','0','0','0','0','0','0','0','0')) `
 -PlatformRevenue (DA @('.5','.3','0','0','0','0','0','0','0','0')) `
 -OperatingMargin (DA @('-.20','-.40','0','0','0','0','0','0','0','0')) `
 -Capex (DA @('18','4','0','0','0','0','0','0','0','0')) `
 -DA (DA @('10','11','0','0','0','0','0','0','0','0')) `
 -WCInvestment (DA @('2','3','0','0','0','0','0','0','0','0')) `
 -OtherReinvestment (DA @('1','1','0','0','0','0','0','0','0','0')) `
 -InterestRate (DA @('.12','.15','0','0','0','0','0','0','0','0')) `
 -TaxRate (DA @('0','0','0','0','0','0','0','0','0','0')) `
 -SBCRate (DA @('.08','.08','0','0','0','0','0','0','0','0')) `
 -FinancingShare @($L,(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
 -PlatformRepeat @(0,0,0,0,0,0,0,0,0,0) -RenewalAfterP3 @(0,0,0,0,0,0,0,0,0,0) `
 -OldFleetReusable @(1,0,0,0,0,0,0,0,0,0) `
 -ContractLossPct (DA @('0','.20','0','0','0','0','0','0','0','0')) `
 -RestructureFlag @(0,1,1,1,1,1,1,1,1,1) `
 -CoreGPMargin (D '.20') -PlatformGPMargin (D '.35') `
 -TerminalGrowth (D '0') -TerminalOperatingMargin (D '0') `
 -TerminalInterestRate (D '0') -TerminalTaxRate (D '0') -RestructurePeriod 2

$Outcomes = @($O1,$O2,$O3,$O4,$O5)

function Get-Revenues($Cfg) {
    $revenues = @(); $core = @(); $avg = @(); $priorEnd = D '1.85'
    for ($i=0; $i -lt 10; $i++) {
        if ($Cfg.RestructurePeriod -gt 0 -and ($i+1) -gt $Cfg.RestructurePeriod) {
            $avg += D '0'; $core += D '0'; $revenues += D '0'; $priorEnd = D '0'; continue
        }
        $averageGW = ($priorEnd + $Cfg.EndGW[$i]) / (D '2')
        $coreRevenue = $averageGW * $Cfg.UnitRevenue[$i]
        $avg += $averageGW; $core += $coreRevenue
        $revenues += ($coreRevenue + $Cfg.PlatformRevenue[$i])
        $priorEnd = $Cfg.EndGW[$i]
    }
    return [pscustomobject]@{Revenue=$revenues; Core=$core; AvgGW=$avg}
}

function Get-P1Components($Cfg,$P1Row) {
    $labels=@('Q4 2026 remaining 52/92','Q1 2027','Q2 2027','Q3 2027','Q4 2027 first 40/91')
    $q4RevenueRemaining=$Q4Revenue*(D '52')/(D '92')
    switch($Cfg.Id){
        'O1' {$rev=DA @($q4RevenueRemaining.ToString(),'4.7','5.6','6.5',($P1Row.Revenue-$q4RevenueRemaining-(D '16.8')).ToString());$margins=DA @('-.02','0','.02','.04','0') ;$cx=DA @((($Q4Capex*(D '52')/(D '92')).ToString()),'8','8','8',($P1Row.Capex-($Q4Capex*(D '52')/(D '92'))-(D '24')).ToString())}
        'O2' {$rev=DA @($q4RevenueRemaining.ToString(),'4.6','5.6','6.6',($P1Row.Revenue-$q4RevenueRemaining-(D '16.8')).ToString());$margins=DA @('-.02','.01','.03','.05','0');$cx=DA @((($Q4Capex*(D '52')/(D '92')).ToString()),'9','9','8.5',($P1Row.Capex-($Q4Capex*(D '52')/(D '92'))-(D '26.5')).ToString())}
        'O3' {$rev=DA @($q4RevenueRemaining.ToString(),'4.5','4.8','5.0',($P1Row.Revenue-$q4RevenueRemaining-(D '14.3')).ToString());$margins=DA @('-.02','0','.02','.04','0');$cx=DA @((($Q4Capex*(D '52')/(D '92')).ToString()),'6','5','4.5',($P1Row.Capex-($Q4Capex*(D '52')/(D '92'))-(D '15.5')).ToString())}
        'O4' {$rev=DA @('2.2','3.8','3.8','3.8',($P1Row.Revenue-(D '13.6')).ToString());$margins=DA @('-.05','-.08','-.12','-.15','0');$cx=DA @('4','5','5','4.5','3.5')}
        'O5' {$rev=DA @('2.0','3.5','3.3','3.3',($P1Row.Revenue-(D '12.1')).ToString());$margins=DA @('-.08','-.12','-.20','-.25','0');$cx=DA @('3.5','4','4','3.5','3')}
    }
    $q4DARemaining=(D '2')*(D '52')/(D '92')
    $lastDA=$P1Row.DA-$q4DARemaining-(D '7.0')
    $da=DA @(($q4DARemaining.ToString()),'2.1','2.3','2.6',($lastDA.ToString()))
    $firstFourEBIT=D '0';for($i=0;$i -lt 4;$i++){$firstFourEBIT+=$rev[$i]*$margins[$i]}
    $margins[4]=(($P1Row.Revenue*$P1Row.OperatingMargin)-$firstFourEBIT)/$rev[4]
    $rows=@();for($i=0;$i -lt 5;$i++){$rows+=[pscustomobject]@{Component=$labels[$i];Revenue=$rev[$i];OperatingMargin=$margins[$i];EBIT=$rev[$i]*$margins[$i];Capex=$cx[$i];DA=$da[$i];Tax=(D '0')}}
    return $rows
}

function Build-Forecast($Cfg, [bool]$ZeroNetBorrowing=$false, [bool]$NoFade=$false) {
    $driver = Get-Revenues $Cfg
    $rows = @(); $debt = $OpeningDebt; $ppe = $OpeningPPE; $nwc = $OpeningNWC
    $otherCapital = $OpeningOtherOperatingCapital; $singlePlatformPasses = 0
    $platformResolved = 0; $impairmentEver = 0
    $capacityGrowthCount = 0; $priorEndGW = D '1.85'
    $preFadeIndex = 6

    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1; $revenue = $driver.Revenue[$i]; $coreRevenue = $driver.Core[$i]
        $platformRevenue = $Cfg.PlatformRevenue[$i]
        $opMargin = $Cfg.OperatingMargin[$i]; $capex = $Cfg.Capex[$i]; $da = $Cfg.DA[$i]
        $wcInv = $Cfg.WCInvestment[$i]; $otherReinv = $Cfg.OtherReinvestment[$i]
        $sbcRate = $Cfg.SBCRate[$i]

        if ($NoFade -and $i -ge 7 -and $revenue -ne 0) {
            $p7Revenue = $driver.Revenue[$preFadeIndex]
            $opMargin = $Cfg.OperatingMargin[$preFadeIndex]
            $capex = $revenue * ($Cfg.Capex[$preFadeIndex] / $p7Revenue)
            $da = $revenue * ($Cfg.DA[$preFadeIndex] / $p7Revenue)
            $wcInv = $revenue * ($Cfg.WCInvestment[$preFadeIndex] / $p7Revenue)
            $otherReinv = $revenue * ($Cfg.OtherReinvestment[$preFadeIndex] / $p7Revenue)
            $sbcRate = $Cfg.SBCRate[$preFadeIndex]
        }

        if ($Cfg.RestructurePeriod -gt 0 -and $p -gt $Cfg.RestructurePeriod) {
            $debt = D '0'; $ppe = D '0'; $nwc = D '0'; $otherCapital = D '0'
            $openingDebtForPeriod = D '0'
        } else { $openingDebtForPeriod = $debt }

        $ebit = $revenue * $opMargin
        $interest = $openingDebtForPeriod * $Cfg.InterestRate[$i]
        $pretax = $ebit - $interest
        if ($pretax -gt 0) { $tax = $pretax * $Cfg.TaxRate[$i] } else { $tax = D '0' }
        $netIncome = $pretax - $tax
        $sbc = $revenue * $sbcRate
        $netInvestment = $capex - $da + $wcInv + $otherReinv
        if ($ZeroNetBorrowing) { $netBorrowing = D '0' }
        else { $netBorrowing = $Cfg.FinancingShare[$i] * $netInvestment }
        if (($openingDebtForPeriod + $netBorrowing) -lt 0) { $netBorrowing = -$openingDebtForPeriod }
        $debtClose = $openingDebtForPeriod + $netBorrowing
        $ownerCash = $netIncome + $da - $capex - $wcInv - $otherReinv + $netBorrowing

        $ppeClose = $ppe + $capex - $da
        if ($ppeClose -lt 0) { $ppeClose = D '0' }
        $nwcClose = $nwc + $wcInv
        $otherCapitalClose = $otherCapital + $otherReinv
        $icClose = $ppeClose + $nwcClose + $otherCapitalClose
        $nopat = $ebit * ((D '1') - $Cfg.TaxRate[$i])

        if ($revenue -ne 0) {
            $platformRevenueShare = $platformRevenue / $revenue
            $gp = ($coreRevenue * $Cfg.CoreGPMargin) + ($platformRevenue * $Cfg.PlatformGPMargin)
            if ($gp -ne 0) { $platformGPShare = ($platformRevenue * $Cfg.PlatformGPMargin) / $gp }
            else { $platformGPShare = D '0' }
            $ownerCashMargin = $ownerCash / $revenue
        } else { $platformRevenueShare=D '0'; $platformGPShare=D '0'; $ownerCashMargin=D '0' }
        $platformScale = (($platformRevenueShare -ge (D '.15')) -or ($platformGPShare -ge (D '.20')))
        $singlePlatformPass = ($platformScale -and $Cfg.PlatformRepeat[$i] -eq 1 -and $ownerCashMargin -ge (D '.10') -and $netBorrowing -le 0)
        if ($singlePlatformPass) { $singlePlatformPasses++ } else { $singlePlatformPasses = 0 }
        $platformTwoPeriodPass = [int]($singlePlatformPasses -ge 2)
        if ($platformTwoPeriodPass -eq 1) { $platformResolved = 1 }

        $capacityGrowthFlag = [int]($Cfg.EndGW[$i] -gt $priorEndGW)
        if ($p -ge 6 -and $p -le 10 -and $capacityGrowthFlag -eq 1) { $capacityGrowthCount++ }
        $capacityByP5 = if ($p -ge 5) { [int]($Cfg.EndGW[4] -ge (D '3')) } else { 0 }
        $renewalObserved = if ($p -ge 4) { [int](($Cfg.RenewalAfterP3[3..$i] | Measure-Object -Sum).Sum -gt 0) } else { 0 }
        $capacityFullPass = [int]($p -eq 10 -and $capacityByP5 -eq 1 -and $renewalObserved -eq 1 -and $capacityGrowthCount -ge 3 -and $Cfg.OldFleetReusable[$i] -eq 1)
        $impairmentFlag = [int]($Cfg.ContractLossPct[$i] -ge (D '.10'))
        if ($impairmentFlag -eq 1) { $impairmentEver = 1 }
        $restructureFlag = $Cfg.RestructureFlag[$i]
        $residualPass = [int]($p -eq 10 -and $restructureFlag -eq 0 -and $impairmentEver -eq 0 -and $platformResolved -eq 0 -and $capacityFullPass -eq 0)

        $endDate = $ValuationDate.AddYears($p).ToString('yyyy-MM-dd')
        if ($i -eq 0 -or $driver.Revenue[($i - 1)] -eq 0) { $revenueGrowth = $null }
        else { $revenueGrowth = $revenue / $driver.Revenue[($i - 1)] - (D '1') }
        $rows += [pscustomobject]@{
            Period=$p; EndDate=$endDate; AvgActiveGW=$driver.AvgGW[$i]; EndActiveGW=$Cfg.EndGW[$i]
            UnitRevenue=$Cfg.UnitRevenue[$i]; CoreRevenue=$coreRevenue; PlatformRevenue=$platformRevenue
            Revenue=$revenue; RevenueGrowth=$revenueGrowth
            PlatformRevenueShare=$platformRevenueShare; PlatformGPShare=$platformGPShare
            OperatingMargin=$opMargin; EBIT=$ebit; SBC=$sbc; InterestRate=$Cfg.InterestRate[$i]
            OpeningDebt=$openingDebtForPeriod; Interest=$interest; Pretax=$pretax; TaxRate=$Cfg.TaxRate[$i]
            Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInv
            OtherReinvestment=$otherReinv; NetInvestment=$netInvestment; FinancingShare=$Cfg.FinancingShare[$i]
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin
            PPEClose=$ppeClose; NWCClose=$nwcClose; OtherCapitalClose=$otherCapitalClose
            ICClose=$icClose; DebtClose=$debtClose; NOPAT=$nopat
            RestructureFlag=$restructureFlag; ContractLossPct=$Cfg.ContractLossPct[$i]
            ImpairmentFlag=$impairmentFlag; PlatformRepeat=$Cfg.PlatformRepeat[$i]
            ImpairmentEver=$impairmentEver; PlatformSinglePass=[int]$singlePlatformPass
            PlatformTwoPeriodPass=$platformTwoPeriodPass; PlatformResolved=$platformResolved
            RenewalObserved=$renewalObserved; CapacityGrowthFlag=$capacityGrowthFlag
            CapacityGrowthCount=$capacityGrowthCount; CapacityByP5=$capacityByP5
            OldFleetReusable=$Cfg.OldFleetReusable[$i]; CapacityFullPass=$capacityFullPass
            ResidualPass=$residualPass
        }
        $debt=$debtClose; $ppe=$ppeClose; $nwc=$nwcClose; $otherCapital=$otherCapitalClose
        $priorEndGW=$Cfg.EndGW[$i]
    }

    $terminal = $null
    if ($Cfg.RestructurePeriod -eq 0) {
        $r10 = $rows[9]; $g=$Cfg.TerminalGrowth; $termRevenue=$r10.Revenue*((D '1')+$g)
        if ($NoFade) {
            $p7Revenue=$driver.Revenue[6]
            $termOpMargin=$Cfg.OperatingMargin[6]
            $termDA=$termRevenue*($Cfg.DA[6]/$p7Revenue)
            $termCapex=$termRevenue*($Cfg.Capex[6]/$p7Revenue)
            $termWC=$termRevenue*($Cfg.WCInvestment[6]/$p7Revenue)
            $termOther=$termRevenue*($Cfg.OtherReinvestment[6]/$p7Revenue)
            $termNetInvestment=$termCapex-$termDA+$termWC+$termOther
        } else {
            $termOpMargin=$Cfg.TerminalOperatingMargin
            $termDA=$termRevenue*($r10.DA/$r10.Revenue)
            $termWC=($termRevenue-$r10.Revenue)*($r10.WCInvestment/$r10.Revenue)
            $termOther=$termRevenue*($r10.OtherReinvestment/$r10.Revenue)
            $termNetInvestment=$g*$r10.ICClose
            $termCapex=$termDA+$termNetInvestment-$termWC-$termOther
        }
        $termEBIT=$termRevenue*$termOpMargin
        $termInterest=$r10.DebtClose*$Cfg.TerminalInterestRate
        $termPretax=$termEBIT-$termInterest
        if($termPretax -gt 0){$termTax=$termPretax*$Cfg.TerminalTaxRate}else{$termTax=D '0'}
        $termNI=$termPretax-$termTax
        if($ZeroNetBorrowing){$termNB=D '0'}else{$termNB=$Cfg.FinancingShare[9]*$termNetInvestment}
        if(($r10.DebtClose+$termNB)-lt 0){$termNB=-$r10.DebtClose}
        $termOwnerCash=$termNI+$termDA-$termCapex-$termWC-$termOther+$termNB
        $termNOPAT=$termEBIT*((D '1')-$Cfg.TerminalTaxRate)
        if($termNOPAT -ne 0){$reinvestmentRate=$termNetInvestment/$termNOPAT}else{$reinvestmentRate=$null}
        if($reinvestmentRate -ne $null -and $reinvestmentRate -ne 0){$impliedRONIC=$g/$reinvestmentRate}else{$impliedRONIC=$null}
        if(($r10.ICClose+$termNetInvestment)-ne 0){$balanceSheetROC=$termNOPAT/($r10.ICClose+$termNetInvestment)}else{$balanceSheetROC=$null}
        $terminal=[pscustomobject]@{
            Revenue=$termRevenue; Growth=$g; OperatingMargin=$termOpMargin; EBIT=$termEBIT
            Interest=$termInterest; Tax=$termTax; NetIncome=$termNI; DA=$termDA; Capex=$termCapex
            WCInvestment=$termWC; OtherReinvestment=$termOther; NetInvestment=$termNetInvestment
            FinancingShare=$Cfg.FinancingShare[9]; NetBorrowing=$termNB; OwnerCash=$termOwnerCash
            NOPAT=$termNOPAT; ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRONIC
            BalanceSheetROC=$balanceSheetROC
        }
    }
    return [pscustomobject]@{Rows=$rows; Terminal=$terminal}
}

function Value-Forecast($Forecast, [decimal]$Rate, [decimal]$Growth, [bool]$HasTerminal=$true) {
    $factor=D '1'; $pv=D '0'
    foreach($row in $Forecast.Rows){
        $factor=$factor*((D '1')+$Rate)
        $pv += $row.OwnerCash/$factor
    }
    $terminalValue=D '0'; $pvTerminal=D '0'
    if($HasTerminal){
        $terminalValue=$Forecast.Terminal.OwnerCash/($Rate-$Growth)
        $pvTerminal=$terminalValue/$factor
    }
    $unflooredEquity=$pv+$pvTerminal+$ExcessAssets
    $unflooredPerShare=$unflooredEquity/$SharesBillions
    if($unflooredEquity -lt 0){$equity=D '0'}else{$equity=$unflooredEquity}
    return [pscustomobject]@{
        PVExplicit=$pv; TerminalValueAtP10=$terminalValue; PVTerminal=$pvTerminal
        ExcessAssets=$ExcessAssets; UnflooredEquity=$unflooredEquity
        Equity=$equity; UnflooredPerShare=$unflooredPerShare; PerShare=$equity/$SharesBillions
    }
}

function F([decimal]$x,[int]$n=3){ return $x.ToString("N$n",[Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$x,[int]$n=1){ return ($x*(D '100')).ToString("N$n",[Globalization.CultureInfo]::InvariantCulture)+'%' }

Write-Output ('KNOWN_TEST 100/4=' + (F ((D '100')/(D '4')) 2))
Write-Output ('RATE treasury='+(Pct $Treasury10Y 2)+' erp='+(Pct $ImpliedERP 2)+' r='+(Pct $R 2))
Write-Output ('LEVERAGE debt='+(F $ReportedDebt)+' invested_capital='+(F $ReportedInvestedCapital)+' L='+(Pct $L 4))
Write-Output ('STUB revenue='+(F $StubRevenue)+' capex='+(F $StubCapex)+' da='+(F $StubDA)+' wc='+(F $StubWCInvestment)+' other='+(F $StubOtherReinvestment)+' net_investment='+(F $StubNetInvestment))
Write-Output ('VALUATION_OPEN ppe='+(F $OpeningPPE)+' nwc='+(F $OpeningNWC)+' other_cap='+(F $OpeningOtherOperatingCapital)+' ic='+(F $OpeningInvestedCapital)+' debt='+(F $OpeningDebt))

$Results=@{}
foreach($cfg in $Outcomes){
    $base=Build-Forecast $cfg $false $false
    $zero=Build-Forecast $cfg $true $false
    $nofade=Build-Forecast $cfg $false $true
    $hasTerminal=($cfg.RestructurePeriod -eq 0)
    $value=Value-Forecast $base $R $cfg.TerminalGrowth $hasTerminal
    $zeroValue=Value-Forecast $zero $R $cfg.TerminalGrowth $hasTerminal
    $lowRate=Value-Forecast $base ($R-(D '.01')) $cfg.TerminalGrowth $hasTerminal
    $highRate=Value-Forecast $base ($R+(D '.01')) $cfg.TerminalGrowth $hasTerminal
    $noFadeValue=Value-Forecast $nofade $R $cfg.TerminalGrowth $hasTerminal
    $Results[$cfg.Id]=[pscustomobject]@{Config=$cfg;Base=$base;Zero=$zero;Value=$value;ZeroValue=$zeroValue;LowRate=$lowRate;HighRate=$highRate;NoFade=$nofade;NoFadeValue=$noFadeValue}

    Write-Output ""
    Write-Output ('OUTCOME '+$cfg.Id+' '+$cfg.Name+' probability='+(Pct $cfg.Probability 0))
    Write-Output 'P|End|AvgGW|EndGW|UnitRevPerGW|CoreRev|PlatformRev|Revenue|Growth|OpMargin|EBIT|SBC|DebtOpen|IntRate|Interest|Pretax|TaxRate|Tax|NI|DA|Capex|WCInv|Other|NetInv|FinShare|NetBorrow|OwnerCash|OCMargin|PPEClose|NWCClose|OtherCapClose|ICClose|DebtClose'
    foreach($x in $base.Rows){
        $growth=if($x.RevenueGrowth -eq $null){'na'}else{Pct $x.RevenueGrowth 1}
        Write-Output (($x.Period,$x.EndDate,(F $x.AvgActiveGW),(F $x.EndActiveGW),(F $x.UnitRevenue),(F $x.CoreRevenue),(F $x.PlatformRevenue),(F $x.Revenue),$growth,(Pct $x.OperatingMargin),(F $x.EBIT),(F $x.SBC),(F $x.OpeningDebt),(Pct $x.InterestRate),(F $x.Interest),(F $x.Pretax),(Pct $x.TaxRate),(F $x.Tax),(F $x.NetIncome),(F $x.DA),(F $x.Capex),(F $x.WCInvestment),(F $x.OtherReinvestment),(F $x.NetInvestment),(Pct $x.FinancingShare),(F $x.NetBorrowing),(F $x.OwnerCash),(Pct $x.OwnerCashMargin),(F $x.PPEClose),(F $x.NWCClose),(F $x.OtherCapitalClose),(F $x.ICClose),(F $x.DebtClose)) -join '|')
    }
    Write-Output 'TEST P|O5|LossPct|O4Now|O4Ever|PlatRevShare|PlatGPShare|Repeat|OCMargin|NB<=0|O1Single|O1Two|O1Resolved|EndGW|CapByP5|Renew|CapGrow|GrowthCount|Reusable|O2Full|O3Residual'
    foreach($x in $base.Rows){
        Write-Output (($x.Period,$x.RestructureFlag,(Pct $x.ContractLossPct),$x.ImpairmentFlag,$x.ImpairmentEver,(Pct $x.PlatformRevenueShare),(Pct $x.PlatformGPShare),$x.PlatformRepeat,(Pct $x.OwnerCashMargin),([int]($x.NetBorrowing -le 0)),$x.PlatformSinglePass,$x.PlatformTwoPeriodPass,$x.PlatformResolved,(F $x.EndActiveGW),$x.CapacityByP5,$x.RenewalObserved,$x.CapacityGrowthFlag,$x.CapacityGrowthCount,$x.OldFleetReusable,$x.CapacityFullPass,$x.ResidualPass) -join '|')
    }
    if($hasTerminal){
        $t=$base.Terminal
        Write-Output ('TERMINAL rev='+(F $t.Revenue)+' growth='+(Pct $t.Growth 2)+' op_margin='+(Pct $t.OperatingMargin 1)+' ebit='+(F $t.EBIT)+' interest='+(F $t.Interest)+' tax='+(F $t.Tax)+' ni='+(F $t.NetIncome)+' da='+(F $t.DA)+' capex='+(F $t.Capex)+' wc='+(F $t.WCInvestment)+' other='+(F $t.OtherReinvestment)+' net_inv='+(F $t.NetInvestment)+' net_borrow='+(F $t.NetBorrowing)+' owner_cash='+(F $t.OwnerCash)+' nopat='+(F $t.NOPAT)+' reinvest_rate='+($(if($t.ReinvestmentRate -eq $null){'na'}else{Pct $t.ReinvestmentRate 2}))+' ronic='+($(if($t.ImpliedRONIC -eq $null){'na'}else{Pct $t.ImpliedRONIC 2}))+' bs_roc='+($(if($t.BalanceSheetROC -eq $null){'na'}else{Pct $t.BalanceSheetROC 2})))
    }
    Write-Output ('VALUE pv_explicit='+(F $value.PVExplicit)+' tv_p10='+(F $value.TerminalValueAtP10)+' pv_tv='+(F $value.PVTerminal)+' excess='+(F $value.ExcessAssets)+' unfloored_equity='+(F $value.UnflooredEquity)+' unfloored_ps='+(F $value.UnflooredPerShare 2)+' floored_ps='+(F $value.PerShare 2))
    Write-Output ('SENS zero_borrow_ps='+(F $zeroValue.PerShare 2)+' r_minus_100='+(F $lowRate.PerShare 2)+' r_plus_100='+(F $highRate.PerShare 2)+' no_fade_ps='+(F $noFadeValue.PerShare 2))
    if($base.Rows[6].Revenue -ne 0){
        $p7=$base.Rows[6]
        Write-Output ('NOFADE_P7_RATIOS op_margin='+(Pct $p7.OperatingMargin)+' da_rev='+(Pct ($p7.DA/$p7.Revenue))+' capex_rev='+(Pct ($p7.Capex/$p7.Revenue))+' wc_inv_rev='+(Pct ($p7.WCInvestment/$p7.Revenue))+' other_rev='+(Pct ($p7.OtherReinvestment/$p7.Revenue)))
    }
    $p1=$base.Rows[0]
    $p1RevVsGuide=($p1.Revenue/$FY26RevenueMid)-(D '1');$p1RevVsRun=($p1.Revenue/$LatestQuarterAnnualRevenue)-(D '1')
    $p1RevVsARR=($p1.Revenue/$ExitARRMid)-(D '1');$p1MarginDiff=($p1.OperatingMargin-$Q3AdjustedOperatingMarginMid)*(D '100')
    $p1CapexVsGuide=($p1.Capex/$FY26CapexMid)-(D '1');$p1CapexVsRun=($p1.Capex/$LatestQuarterAnnualCapex)-(D '1')
    $p1DAVsRun=($p1.DA/$LatestQuarterAnnualDA)-(D '1');$p1TaxVsRun=($p1.Tax/$LatestQuarterAnnualTaxProvision)-(D '1')
    Write-Output ('P1CHECK revenue='+(F $p1.Revenue)+' vs_fy26_mid='+(Pct $p1RevVsGuide)+' vs_q2_run='+(Pct $p1RevVsRun)+' vs_exit_arr='+(Pct $p1RevVsARR)+' op_margin='+(Pct $p1.OperatingMargin)+' vs_q3_adj_mid_pp='+(F $p1MarginDiff 1)+' capex='+(F $p1.Capex)+' vs_fy26_mid='+(Pct $p1CapexVsGuide)+' vs_q2_run='+(Pct $p1CapexVsRun)+' da='+(F $p1.DA)+' vs_q2_run='+(Pct $p1DAVsRun)+' tax='+(F $p1.Tax)+' vs_q2_run='+(Pct $p1TaxVsRun))
    Write-Output 'P1COMP Component|Revenue|OpMargin|EBIT|Capex|DA|Tax'
    foreach($c in (Get-P1Components $cfg $p1)){Write-Output (($c.Component,(F $c.Revenue),(Pct $c.OperatingMargin),(F $c.EBIT),(F $c.Capex),(F $c.DA),(F $c.Tax))-join '|')}
}

$probabilitySum=D '0'; $weighted=D '0'
foreach($cfg in $Outcomes){$probabilitySum+=$cfg.Probability;$weighted+=$cfg.Probability*$Results[$cfg.Id].Value.PerShare}
$weightedLow=D '0';$weightedHigh=D '0';$weightedZero=D '0';$weightedNoFade=D '0'
foreach($cfg in $Outcomes){
    $weightedLow+=$cfg.Probability*$Results[$cfg.Id].LowRate.PerShare
    $weightedHigh+=$cfg.Probability*$Results[$cfg.Id].HighRate.PerShare
    $weightedZero+=$cfg.Probability*$Results[$cfg.Id].ZeroValue.PerShare
    $weightedNoFade+=$cfg.Probability*$Results[$cfg.Id].NoFadeValue.PerShare
}
Write-Output ""
Write-Output ('TOTAL probability='+(F $probabilitySum 9)+' weighted_per_share='+(F $weighted 2))
Write-Output ('TOTAL_SENS zero_borrow='+(F $weightedZero 2)+' r_minus_100='+(F $weightedLow 2)+' r_plus_100='+(F $weightedHigh 2)+' no_fade='+(F $weightedNoFade 2))

# Exact accounting and partition checks (allowing only a tiny decimal tolerance).
$Tolerance=D '.000000001'
foreach($cfg in $Outcomes){
    $forecast=$Results[$cfg.Id].Base
    foreach($x in $forecast.Rows){
        if((AbsD (($x.CoreRevenue+$x.PlatformRevenue)-$x.Revenue)) -gt $Tolerance){throw "$($cfg.Id) P$($x.Period) revenue identity"}
        if((AbsD (($x.EBIT-$x.Interest-$x.Tax)-$x.NetIncome)) -gt $Tolerance){throw "$($cfg.Id) P$($x.Period) income identity"}
        if((AbsD (($x.NetIncome+$x.DA-$x.Capex-$x.WCInvestment-$x.OtherReinvestment+$x.NetBorrowing)-$x.OwnerCash)) -gt $Tolerance){throw "$($cfg.Id) P$($x.Period) owner cash identity"}
        if((AbsD (($x.PPEClose+$x.NWCClose+$x.OtherCapitalClose)-$x.ICClose)) -gt $Tolerance){throw "$($cfg.Id) P$($x.Period) balance sheet identity"}
        if((AbsD (($x.OpeningDebt+$x.NetBorrowing)-$x.DebtClose)) -gt $Tolerance){throw "$($cfg.Id) P$($x.Period) debt roll identity"}
    }
    if($cfg.RestructurePeriod -eq 0 -and $forecast.Terminal.BalanceSheetROC -ne $null -and $forecast.Terminal.BalanceSheetROC -gt $R){throw "$($cfg.Id) terminal ROC exceeds r"}
    $p1=$forecast.Rows[0];$components=Get-P1Components $cfg $p1
    $cr=D '0';$ce=D '0';$cc=D '0';$cd=D '0';$ct=D '0'
    foreach($c in $components){$cr+=$c.Revenue;$ce+=$c.EBIT;$cc+=$c.Capex;$cd+=$c.DA;$ct+=$c.Tax}
    if((AbsD ($cr-$p1.Revenue)) -gt $Tolerance -or (AbsD ($ce-$p1.EBIT)) -gt $Tolerance -or (AbsD ($cc-$p1.Capex)) -gt $Tolerance -or (AbsD ($cd-$p1.DA)) -gt $Tolerance -or (AbsD ($ct-$p1.Tax)) -gt $Tolerance){throw "$($cfg.Id) period-1 component bridge"}
}
if((AbsD ($probabilitySum-(D '1'))) -gt $Tolerance){throw 'probability sum'}
Write-Output 'CHECKS all accounting identities, terminal ROC ceilings, and probability sum passed'
