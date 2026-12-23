param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# Filed segment sales and cost lines in USD bn. Year-end and first-nine-month
# comparisons are Berkshire FY25 Note 26 and Sep26 Note 24, except as noted.
# Model judgments are the forward adjustment, cost mix and historical-cycle overlays.
$Groups = @(
    @{Name='GEICO'; FY25=44.481; Nine25=33.080; Nine26=33.882; Quarter26=11.405; Direct26=25.654; Overhead26=4.836; DA26=.145; FY27Change=.04; Price=.029; Units=.010; FixedShare=.25; AnnualDA=.185; Cap=.18; WC=0.; MatureMargin=.074; Cycle='Auto'}
    @{Name='Primary'; FY25=18.713; Nine25=13.965; Nine26=13.886; Quarter26=4.622; Direct26=8.888; Overhead26=4.130; DA26=.097; FY27Change=.015; Price=.025; Units=.005; FixedShare=.39; AnnualDA=.13; Cap=.13; WC=0.; MatureMargin=.046; Cycle='None'}
    @{Name='Reinsurance'; FY25=25.708; Nine25=19.399; Nine26=19.147; Quarter26=6.408; Direct26=12.152; Overhead26=5.127; DA26=.074; FY27Change=.022; Price=.024; Units=.008; FixedShare=.18; AnnualDA=.10; Cap=.09; WC=0.; MatureMargin=.062; Cycle='None'}
    @{Name='Rail'; FY25=23.533; Nine25=17.528; Nine26=19.512; Quarter26=6.917; Direct26=6.265; Overhead26=4.183; DA26=2.091; FY27Change=.016; Price=.024; Units=.010; FixedShare=.63; AnnualDA=2.79; Cap=3.87; WC=.07; MatureMargin=.336; Cycle='Rail'}
    @{Name='Energy'; FY25=26.297; Nine25=20.078; Nine26=21.166; Quarter26=7.770; Direct26=8.261; Overhead26=5.093; DA26=3.188; FY27Change=.045; Price=.034; Units=.012; FixedShare=.69; AnnualDA=4.45; Cap=12.10; WC=.07; MatureMargin=.190; Cycle='None'}
    @{Name='Industry'; FY25=78.487; Nine25=58.782; Nine26=67.241; Quarter26=24.001; Direct26=45.187; Overhead26=9.983; DA26=2.405; FY27Change=.035; Price=.024; Units=.014; FixedShare=.53; AnnualDA=3.42; Cap=4.15; WC=.23; MatureMargin=.160; Cycle='Factory'}
    @{Name='Services'; FY25=42.647; Nine25=31.418; Nine26=34.852; Quarter26=11.979; Direct26=26.372; Overhead26=4.909; DA26=1.235; FY27Change=.067; Price=.025; Units=.017; FixedShare=.63; AnnualDA=1.89; Cap=2.68; WC=.10; MatureMargin=.105; Cycle='Services'}
    @{Name='McLane'; FY25=50.998; Nine25=37.967; Nine26=36.381; Quarter26=12.327; Direct26=33.186; Overhead26=2.595; DA26=.148; Q4Override=12.48; FY27Change=.014; Price=.022; Units=.003; FixedShare=.55; AnnualDA=.21; Cap=.25; WC=.024; MatureMargin=.014; Cycle='Staples'}
    @{Name='Pilot'; FY25=42.198; Nine25=31.421; Nine26=42.322; Quarter26=16.145; Direct26=38.627; Overhead26=2.422; DA26=.850; InterestInCosts=.097; Q4Override=13.35; FY27Change=-.105; Price=.021; Units=.002; FixedShare=.65; AnnualDA=1.16; Cap=1.13; WC=.02; MatureMargin=.014; Cycle='Pilot'}
)
$Inputs = @{
    Discount=.096; Growth=.0275; MarginalReturn=.096; Shares=2.124519594; BookTax=.23
    GrossCash=377.435; SecuritiesTradePayable=20.489; BondAssets=17.082; EquityMarks=335.515; EquityTaxBasis=108.462
    EquityMethodMark=22.515; SecuritiesTax=.211; ExtraTax=.45; CapitalRetained=160.; Float=178.5
    GroupAssets=1303.907; GroupLiabs=540.279; GrossDebt=130.783; MortgageWarehouse=.083; OtherInvestmentTax=51.49
    YenDebt=182.3; YenRate=161.74; ElapsedCash=(13.-6.5)*82/92; Repurchases=.652+1.9
    RemainingQ4=10./92; PortionFY27=355./365; NciEarnings=.33
    BSpend=@(0.,4.,7.5,7.5,10.9,8.5,7.5,5.5,0.,0.); BSales=@(0.,3.,9.,15.,24.,31.,37.,42.,43.2,44.4)
    GSpend=@(0.,36.,0.,0.,0.,-5.,0.,0.,0.,0.); GSales=@(0.,2.,11.,13.,13.5,9.,9.15,9.35,9.59,9.85)
    CSpend=@(0.,.35,1.05,1.55,1.5,1.1,.8,.55,.35,.2); CSales=@(0.,.12,.38,.80,1.45,2.10,2.65,3.05,3.4,3.65)
    RailDip=@(1.,1.,.846,.919,.98,1.,1.,1.,1.,1.); IndustryDip=@(1.,1.,.902,.962,.993,1.,1.,1.,1.,1.)
    ServicesDip=@(1.,1.,.936,.976,1.,1.,1.,1.,1.,1.); PilotPrice=@(1.,.946,.920,.931,.943,.954,.965,.976,.988,1.)
    AutoLoss=@(0.,0.,.037,.122,.045,.009,0.,0.,0.,0.)
    Wildfire=@(0.,1.25,2.,1.65,1.1,0.,0.,0.,0.,0.)
    # Newly tested casualty reset, with separately tracked incremental claim payments.
    CasualtyExpense=@(0.,3.,2.5,1.5,0.,0.,0.,0.,0.,0.)
    CasualtyPayments=@(0.,.6,.95,1.8,2.,1.25,.4,0.,0.,0.)
    ExtraSurplus=@(0.,4.,9.,13.,15.,13.,11.,9.,7.,5.)
    PrimaryContraction=@(0.,.04,.08,.12,.12,.12,.11,.10,.09,.08)
    TreatyContraction=@(0.,.05,.11,.16,.16,.16,.15,.14,.13,.12)
    PrimaryLoss=@(0.,.02,.035,.04,.033,.026,.021,.017,.014,.012)
    TreatyLoss=@(0.,.026,.046,.05,.044,.035,.028,.023,.018,.014)
}
$grossOperatingDebt = $Inputs.GrossDebt-$Inputs.MortgageWarehouse
$raise = $Inputs.YenDebt/$Inputs.YenRate
$investmentSet = $Inputs.GrossCash-$Inputs.SecuritiesTradePayable+$Inputs.BondAssets+$Inputs.EquityMarks
$retained = $Inputs.Float+$Inputs.CapitalRetained
$bookCapital = ($Inputs.GroupAssets-$Inputs.GroupLiabs)+$grossOperatingDebt-($investmentSet+20.650-$retained-$Inputs.OtherInvestmentTax)+.652
$lev = $grossOperatingDebt/$bookCapital
$openingExcess = $investmentSet+$Inputs.EquityMethodMark-$retained-($Inputs.EquityMarks-$Inputs.EquityTaxBasis)*$Inputs.SecuritiesTax-$Inputs.ExtraTax+$raise+$Inputs.ElapsedCash-$Inputs.Repurchases

function Interpolate-Value($From,$To,$Weight) { $From*(1.-$Weight)+$To*$Weight }
function Get-Paths($Case) {
    $lastRevenue = @{}
    $totalRows = [System.Collections.Generic.List[object]]::new()
    $allSegments = [System.Collections.Generic.List[object]]::new()
    $debt = $grossOperatingDebt+$raise
    $float = $Inputs.Float
    $buffer = 135.
    $requiredCash = 25.
    $energyAdditions = 0.
    $pv = 0.
    $y = 0
    $actualBasis = @{}
    $forecastBasis = @{}
    foreach ($row in $Groups) {
        $q4 = if ($row.ContainsKey('Q4Override')) { $row.Q4Override } else {
            .60*($row.FY25-$row.Nine25)+.40*$row.Quarter26
        }
        $actualBasis[$row.Name] = $row.Nine26+$q4
        $p1Fiscal = $actualBasis[$row.Name]*(1+$row.FY27Change)
        if ($row.Name -eq 'Industry') {
            # Additional months of Taylor. The $1.1bn Q3 amount was a partial quarter.
            $p1Fiscal += 4.7
        }
        if ($row.Name -eq 'Energy') { $p1Fiscal -= .315 }
        $forecastBasis[$row.Name] = $p1Fiscal
        $lastRevenue[$row.Name] = $actualBasis[$row.Name]
    }
    foreach ($period in 1..10) {
        $y=$period-1
        $ramp=[math]::Min(1.,[math]::Max(0.,($period-2.)/4.))
        $fade=$y/9.
        $sales=0.; $earnings=0.; $capex=0.; $depreciation=0.; $working=0.; $netOther=0.; $premium=0.
        foreach ($row in $Groups) {
            $name=$row.Name
            if ($period -gt 1) {
                $price=Interpolate-Value $row.Price .021 $fade
                $units=Interpolate-Value $row.Units (($Inputs.Growth-.021)/1.021) $fade
                $forecastBasis[$name] *= (1+$price)*(1+$units)
            }
            $businessCycle = switch ($row.Cycle) {
                'Rail' { $Inputs.RailDip[$y] }
                'Factory' { $Inputs.IndustryDip[$y] }
                'Services' { $Inputs.ServicesDip[$y] }
                'Staples' { 1.-.30*(1.-$Inputs.ServicesDip[$y]) }
                'Pilot' { $Inputs.PilotPrice[$y]*$Inputs.ServicesDip[$y] }
                default { 1. }
            }
            $relativeVolume = 1.
            $marginPressure = 0.
            if ($Case -eq 'D' -and $name -eq 'Rail') { $relativeVolume -= .085*$ramp; $marginPressure += .021*$ramp }
            if ($Case -eq 'E' -and $name -eq 'Energy') { $relativeVolume -= .067*$ramp; $marginPressure += .021*$ramp }
            if ($Case -eq 'F' -and $name -eq 'Reinsurance') { $relativeVolume -= .28*$ramp; $marginPressure += .022*$ramp }
            if ($Case -eq 'I' -and $name -eq 'Primary') { $relativeVolume-=$Inputs.PrimaryContraction[$y]; $marginPressure+=$Inputs.PrimaryLoss[$y] }
            if ($Case -eq 'I' -and $name -eq 'Reinsurance') { $relativeVolume-=$Inputs.TreatyContraction[$y]; $marginPressure+=$Inputs.TreatyLoss[$y] }
            $annualSales = $forecastBasis[$name]*$relativeVolume*$businessCycle
            $actualExpense = $row.Direct26+$row.Overhead26
            if ($name -in @('Rail','Energy','Pilot','McLane')) { $actualExpense += $row.DA26 }
            if ($row.ContainsKey('InterestInCosts')) { $actualExpense -= $row.InterestInCosts }
            $startMargin = 1.-$actualExpense/$row.Nine26
            if ($name -eq 'GEICO') { $startMargin -= .024 }
            if ($name -eq 'Primary') { $startMargin -= .017 }
            if ($name -eq 'Reinsurance') { $startMargin -= .028 }
            if ($name -eq 'Pilot') { $startMargin += .004 }
            $normalMargin = Interpolate-Value $startMargin $row.MatureMargin $fade
            $annualDa = $row.AnnualDA * ($forecastBasis[$name]/$actualBasis[$name]) * (1.-.28*(1.-$businessCycle))*$relativeVolume
            $cashOps = (1.-$normalMargin)*$forecastBasis[$name]*$relativeVolume-$annualDa
            $fixedCosts = $cashOps*$row.FixedShare
            $directCosts = $cashOps*(1.-$row.FixedShare)
            $annualEbit = $annualSales - $fixedCosts*(.20+.80*$businessCycle) - $directCosts*$businessCycle - $annualDa
            if ($name -eq 'GEICO') { $marginPressure += $Inputs.AutoLoss[$y] }
            if ($name -eq 'Rail' -and $period -in 3..5) {
                # Match an observed 2.5-point trough rather than extrapolate fixed-cost rigidity.
                $annualEbit = $annualSales*($normalMargin-@(0.,0.,.025,.013,.004)[$y])
                $fixedCosts = $annualSales-$annualDa-$annualEbit-$directCosts*$businessCycle
            } else {
                $fixedCosts *= (.20+.80*$businessCycle)
            }
            $annualEbit -= $annualSales*$marginPressure
            $annualCapex = $row.Cap * ($forecastBasis[$name]/$actualBasis[$name]) * (1.-.45*(1.-$businessCycle))*$relativeVolume
            if ($name -eq 'Energy') { $annualCapex = @(12.10,10.,9.40,9.35,9.38,9.55,9.73,10.0,10.3,10.6)[$y]*$relativeVolume }
            if ($period -eq 1) {
                $q4Sales=$actualBasis[$name]-$row.Nine26
                $q4Da=$row.DA26/3.
                $q4Cap=$row.Cap/4.
                if ($name -eq 'Rail') { $q4Cap=.95 }
                if ($name -eq 'Energy') { $q4Cap=3.75 }
                $annualSales=$Inputs.PortionFY27*$annualSales+$Inputs.RemainingQ4*$q4Sales
                $annualEbit=$Inputs.PortionFY27*$annualEbit+$Inputs.RemainingQ4*$q4Sales*$startMargin
                $annualDa=$Inputs.PortionFY27*$annualDa+$Inputs.RemainingQ4*$q4Da
                $annualCapex=$Inputs.PortionFY27*$annualCapex+$Inputs.RemainingQ4*$q4Cap
                $directCosts=$Inputs.PortionFY27*$directCosts+$Inputs.RemainingQ4*$q4Sales*($row.Direct26/$row.Nine26)
                $fixedCosts=$annualSales-$annualEbit-$annualDa-$directCosts
            }
            $annualWC=($annualSales-$lastRevenue[$name])*$row.WC
            $lastRevenue[$name]=$annualSales
            $sales+=$annualSales; $earnings+=$annualEbit; $capex+=$annualCapex; $depreciation+=$annualDa; $working+=$annualWC
            if ($name -in @('GEICO','Primary','Reinsurance')) { $premium += $annualSales }
            $allSegments.Add([pscustomobject]@{Id=$Case; P=$period; Name=$name; Sales=$annualSales; Direct=$directCosts*$businessCycle; Fixed=$fixedCosts; DA=$annualDa; EBIT=$annualEbit; Capex=$annualCapex; WC=$annualWC})
        }
        if ($Case -eq 'C') {
            $extra = $Inputs.CSales[$y]
            $sales += $extra; $earnings += .27*$extra
            $capex += $Inputs.CSpend[$y]; $netOther -= .25*$Inputs.CSpend[$y]
            $depreciation += .032*$energyAdditions
            $energyAdditions += $Inputs.CSpend[$y]
        }
        if ($Case -in @('B','G')) {
            $extra = if ($Case -eq 'B') { $Inputs.BSales[$y] } else { $Inputs.GSales[$y] }
            $purchase = if ($Case -eq 'B') { $Inputs.BSpend[$y] } else { $Inputs.GSpend[$y] }
            $acquiredMargin = if ($Case -eq 'B') { .127+.020*$fade } else { .051+.017*$fade }
            $sales+=$extra; $earnings+=$extra*$acquiredMargin; $capex+=.039*$extra; $depreciation+=.032*$extra; $netOther+=$purchase
        }
        $ordinaryAcquisitions=.35*($period-.5)
        $sales+=$ordinaryAcquisitions; $earnings+=.125*$ordinaryAcquisitions
        $netOther+=.42
        $nextBuffer=135.+.68*($premium-89.9)
        if ($Case -eq 'I') {
            $nextBuffer+=$Inputs.ExtraSurplus[$y]
            $netOther+=$Inputs.CasualtyPayments[$y]-$Inputs.CasualtyExpense[$y]
            $earnings-=$Inputs.CasualtyExpense[$y]
        }
        $nextFloat=178.5+1.65*($premium-89.9)-.5*$period
        $nextCash=25.*[math]::Pow(1+$Inputs.Growth,$period)
        $netOther+=($nextBuffer-$buffer)+($nextCash-$requiredCash)
        if ($period -eq 1) { $netOther+=1.161-1.30 }
        if ($period -eq 2) { $netOther+=.06 }
        $earnings+=($float+$buffer)*(Interpolate-Value .038 .034 $fade)-.62*[math]::Pow(1+$Inputs.Growth,$y)
        if ($Case -eq 'E') { $earnings -= $Inputs.Wildfire[$y] }
        $interestRate=Interpolate-Value .041 .050 $fade
        if ($Case -eq 'E' -and $period -in 2..6) { $interestRate+=.0025 }
        $interest=$debt*$interestRate
        $credits=Interpolate-Value 1.85 .95 $fade
        if ($Case -eq 'C') { $credits+=.07*[math]::Min($y,5) }
        $tax=($earnings-$interest)*$Inputs.BookTax-$credits
        $common=$earnings-$interest-$tax-$Inputs.NciEarnings*[math]::Pow(1+$Inputs.Growth,$y)
        $investment=$capex-$depreciation+$working+$netOther
        $debtShare=$lev
        if ($Case -eq 'B' -and $Inputs.BSpend[$y] -gt 0) { $debtShare-=.035 }
        if ($Case -eq 'E' -and $period -in 2..5) { $debtShare*=.65 }
        if ($Case -eq 'G' -and $period -eq 2) { $debtShare=.12 }
        $borrowing=$debtShare*$investment
        $debt+=$borrowing
        $ownerCash=$common-$investment+$borrowing
        $pv += $ownerCash/[math]::Pow(1+$Inputs.Discount,$period)
        $totalRows.Add([pscustomobject]@{Id=$Case;P=$period;Sales=$sales; EBIT=$earnings; Interest=$interest; Tax=$tax; NI=$common; Capex=$capex; DA=$depreciation; WC=$working; Other=$netOther; Debt=$debt; OCF=$ownerCash})
        $float=$nextFloat; $buffer=$nextBuffer; $requiredCash=$nextCash
    }
    $termNopat=($earnings*(1-$Inputs.BookTax)+$credits)*(1+$Inputs.Growth)
    $termNI=$termNopat-$debt*$interestRate*(1-$Inputs.BookTax)-$Inputs.NciEarnings*[math]::Pow(1+$Inputs.Growth,10)
    $termNet=$termNopat*$Inputs.Growth/$Inputs.MarginalReturn
    $termPv=($termNI-$termNet*(1-$lev))/($Inputs.Discount-$Inputs.Growth)/[math]::Pow(1+$Inputs.Discount,10)
    [pscustomobject]@{Id=$Case;Value=($pv+$termPv+$openingExcess)/$Inputs.Shares;Annual=$totalRows;Segments=$allSegments; P5=$totalRows[4].Sales;P10=$totalRows[9].Sales}
}

# Operating subsidiaries benchmark their returns using book debt and equity before idle cash adjustments.
$railReturn=(8.055*(1-.23))/((51.634+24.062+50.641+23.497)/2)
$energyReturn=(4.845*(1-.23)+1.85)/((55.309+59.256+51.289+56.380)/2)
$combinedReturn=(8.055*(1-.23)+4.845*(1-.23)+1.85)/((51.634+24.062+50.641+23.497+55.309+59.256+51.289+56.380)/2)
$computed=@(foreach ($id in 'A','B','C','D','E','F','G','I') { Get-Paths $id })
$defaultRecovery=75.+17.082+(335.515+22.515)*.34+246.343*.90+(364.016-246.343)*.40+94.514*.65+60.15*.25-
    (178.5+185.+83.071+$grossOperatingDebt+$raise+8.+23.+2.26+46.)
$defaultShare=[math]::Max(0.,$defaultRecovery/[math]::Pow(1+$Inputs.Discount,4)/$Inputs.Shares)
$result=@($computed | Select-Object Id,Value,P5,P10)+[pscustomobject]@{Id='H';Value=$defaultShare;P5=$null;P10=$null}
$result | Format-Table
$computed[0].Annual[0] | Format-List
[pscustomobject]@{OpeningExcess=$openingExcess; L=$lev; RailROIC=$railReturn; Bheroic=$energyReturn; CombinedROIC=$combinedReturn; HUnfloored=$defaultRecovery} | Format-List
if ($WriteTables) {
    $result | Export-Csv (Join-Path $PSScriptRoot '03-refute-independent-values.csv') -NoTypeInformation
    $computed | ForEach-Object { $_.Annual } | Export-Csv (Join-Path $PSScriptRoot '03-refute-independent-annual.csv') -NoTypeInformation
    $computed | ForEach-Object { $_.Segments } | Export-Csv (Join-Path $PSScriptRoot '03-refute-independent-segments.csv') -NoTypeInformation
}
