param([switch]$Export, [switch]$Original, [switch]$FiledAssetMarks, [decimal]$TreasuryYield = 0.0493)
$ErrorActionPreference = 'Stop'

# Read the original set of forecast driver anchors only. No functions, calculated schedules,
# opening balances, terminal values or scenario values are imported from the model engine.
$raw = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-inputs.ps1') -Raw
$anchorText = [regex]::Match($raw, '(?s)\$driverCsv = @''\r?\n(.*?)\r?\n''@').Groups[1].Value
if (-not $anchorText) { throw 'Forecast anchors could not be read' }
$allAnchors = $anchorText | ConvertFrom-Csv
$names = [ordered]@{A='Industrial Expansion'; B='Grid Integration'; C='Robotaxi Network'; D='Industrial Robotics'; E='Vehicle Displacement'; F='Creditor Restructuring'}
$weights = @{A=0.45d; B=0.10d; C=0.20d; D=0.08d; E=0.15d; F=0.02d}
$horizon = @{A=10; B=10; C=20; D=20; E=10}
$preFade = @{A=8; B=8; C=16; D=16; E=8}
$paidMileageAddition = 0.04d
$recoveryBeforeClaims = 35.2d
$recoverySeniorClaims = 50d
$riskPremium = 0.0462d
$growth = 0.0325d
$baseOperatingFadeRate = 0.0955d
$shareCount = (3952757946d - 423743904d - 286428773d + 301000000d)/1000000000d
$date = [datetime]'2026-12-11'
$filedSpaceXMark = 2.865d
$filedCryptoMark = .962d
$spaceXShares = 18990195d
$spaceXClose = 144.76d
$bitcoinUnits = 11509d
$septemberBitcoinClose = 83553.85d
$decemberBitcoinSpot = 46622.27d
$qStart = [datetime]'2026-09-30'
$qEnd = [datetime]'2026-12-31'
$elapsed = [decimal]($date-$qStart).Days/($qEnd-$qStart).Days
$stub = [decimal]($qEnd-$date).Days/($qEnd-$qStart).Days
$nextSlice = [decimal]($date.AddYears(1)-$qEnd).Days/365d
$creditsByPeriod = @(0d, .65d, .47d, .34d, .23d, .14d, .08d, .04d)
$taxAttributes = @(.29d, .23d, .17d, .13d, .10d, .07d, .04d)
$relativeRevenue = @(1d,1d,.82d,.6303d,.77d,.90d,1d,1d)
$relativePrice = @(1d,1d,.98d,.955d,.975d,.99d,1d,1d)
$workingStress = @{2=.009d;3=.022d;4=.010d}
$cashRestructure = @{1=.25d;2=.55d;3=.90d;4=.50d}
$equipmentRetirement = @{3=5d;4=4d;5=3d;6=2d}
$balanceQ3 = @{
    Cash=6d; AR=4.636d; Inv=14.092d; Prep=6.227d; Core=50.591d+4.047d+4.453d; Taxi=0d; Bot=0d;
    ROU=6.555d; OtherAsset=12.599d-2.865d; AP=17.239d; Accr=17.205d-1.075d; Def=4.661d;
    OpLease=1.075d+5.847d; LongDef=4.126d; Warranty=7.414d; OtherLiability=1.613d;
    ABS=1.241d+1.414d+.070d+.574d; Debt=(1.387d+8.136d)-(1.241d+1.414d+.070d+.574d);
    Equity=89.289d-(17.853d+27.594d)-.962d-2.865d-7.908d+6d; Minority=.546d+.054d
}

function Total-Decimal($Numbers) {
    $total = 0d
    foreach ($n in $Numbers) { $total += [decimal]$n }
    $total
}

function Check([decimal]$Residual, [string]$Label) {
    if ([math]::Abs($Residual) -gt 0.000000001d) { throw "$Label failed with a residual of $Residual" }
}

function Balance-Totals($B) {
    $wc = ($B.AR+$B.Inv+$B.Prep)-($B.AP+$B.Accr+$B.Def)
    $other = ($B.Cash+$B.ROU+$B.OtherAsset)-($B.OpLease+$B.LongDef+$B.Warranty+$B.OtherLiability+$B.ABS)
    $asset = $B.Cash+$B.AR+$B.Inv+$B.Prep+$B.Core+$B.Taxi+$B.Bot+$B.ROU+$B.OtherAsset
    $liability = $B.AP+$B.Accr+$B.Def+$B.OpLease+$B.LongDef+$B.Warranty+$B.OtherLiability+$B.ABS
    @{Nwc=$wc; Other=$other; Asset=$asset; OperatingLiability=$liability; Difference=($asset-$liability-$B.Debt-$B.Equity-$B.Minority)}
}

function Get-AnchoredDrivers($Anchors, [int]$Period) {
    $a = @($Anchors | Where-Object { [int]$_.Year -le $Period })[-1]
    $b = @($Anchors | Where-Object { [int]$_.Year -ge $Period })[0]
    $d = @{}
    $denominator = [int]$b.Year-[int]$a.Year
    $weight = 0d
    if ($denominator) { $weight=[decimal]($Period-[int]$a.Year)/$denominator }
    foreach ($property in $a.PSObject.Properties) {
        if ($property.Name -notin @('ID','Year')) { $d[$property.Name]=(1-$weight)*[decimal]$property.Value+$weight*[decimal]$b.($property.Name) }
    }
    if ($Period -in 2..7) {
        $unitNormalization = @{1=1d;5=.90909090909090909091d;8=1d}
        $priceNormalization = @{1=1d;5=.99d;8=1d}
        $priceIndex=$relativePrice[$Period]
        $d.ASP=((1-$weight)*[decimal]$a.ASP/$priceNormalization[[int]$a.Year]+$weight*[decimal]$b.ASP/$priceNormalization[[int]$b.Year])*$priceIndex
        $trendUnits=(1-$weight)*[decimal]$a.Units/$unitNormalization[[int]$a.Year]+$weight*[decimal]$b.Units/$unitNormalization[[int]$b.Year]
        $d.Units=$trendUnits*$relativeRevenue[$Period]/$priceIndex
        $d.AutoCost *= .8d+.2d*$trendUnits/$d.Units
    }
    if ($d.Fleet -gt 0) { $d.TaxiCost += $paidMileageAddition*[math]::Min(([decimal]($Period-1)/6d),1d) }
    $d
}

function Earnings-Components($D,[decimal]$RelevantParc,[decimal]$ReferenceParc,[decimal]$Credits,[decimal]$AssetBacked,[int]$Period) {
    $auto=$D.Units*$D.ASP+$Credits
    $fsd=$D.FsdUnits*$D.FsdYield
    $service=$D.Services*$RelevantParc/$ReferenceParc
    $energy=$D.GWh*$D.EnergyPrice/1000d+$D.EnergyOther
    $taxi=$D.Fleet*$D.Miles*$D.Fare
    $bot=$D.Bots*$D.BotPrice+$D.BotService
    $sales=$auto+$fsd+$service+$energy+$taxi+$bot
    $direct=$D.Units*$D.AutoCost+$AssetBacked*.052d+$fsd*.28d+$service*$D.ServiceCost+$D.GWh*$D.EnergyCost/1000d+$D.EnergyOther*.73d+$D.Fleet*$D.Miles*$D.TaxiCost+$D.Bots*$D.BotCost+$D.BotService*.58d
    $ordinarySbc=$sales*(.032d-.008d*[math]::Min(1d,[math]::Max(0d,[decimal]($Period-1)/9d)))
    @{Sales=$sales; Auto=$auto; FSD=$fsd; Service=$service; Energy=$energy; Taxi=$taxi; Bot=$bot;
      COGS=$direct+.17d*$ordinarySbc; RD=$D.RD; SGA=$D.SGA; SBC=$ordinarySbc+$D.CEO; CEO=$D.CEO; GrossSBC=.17d*$ordinarySbc}
}

function Mix-Quarter($Annual,$Quarter) {
    $mixed=@{}
    foreach ($item in $Annual.Keys) { $mixed[$item]=$Annual[$item]*$nextSlice+$Quarter[$item]*$stub }
    $mixed
}

function Cash-Tax([decimal]$Ebt,[decimal]$Revenue,[decimal]$Nondeductible,[decimal]$Credit) {
    [math]::Max(.002d*$Revenue,.24d*($Ebt+$Nondeductible)-$Credit)
}

function Raise-Factor([decimal]$Rate,[int]$Years) {
    $f=1d
    for ($j=0;$j -lt $Years;$j++) { $f *= (1+$Rate) }
    $f
}

function Run-Scenario([string]$Id,[decimal]$R,[switch]$NoBuildDebt,[switch]$HoldRatios) {
    if ($Id -eq 'F') {
        $residual=($recoveryBeforeClaims-$recoverySeniorClaims)/(Raise-Factor $R 4)/$shareCount
        return @{Id=$Id; Raw=$residual; Value=[math]::Max(0d,$residual); Rows=@()}
    }
    $prior=$openingBalance.Clone()
    $priorUnits=1.78d; $priorGWh=51.5d; $priorFleet=.002d; $priorBot=0d
    $parc=9d
    $leverageUsed=$leverage
    if ($NoBuildDebt) { $leverageUsed=0d }
    $rows=[System.Collections.Generic.List[object]]::new()
    $pv=0d; $discount=1d; $keep=$null
    $anchors=@($allAnchors | Where-Object {$_.ID -eq $Id})
    for ($p=1;$p -le $horizon[$Id];$p++) {
        $d=Get-AnchoredDrivers $anchors $p
        $nextParc=.953d*$parc+$d.Units
        $reference=[math]::Min(20d,9.8d+10.2d*($p-1)/9d)
        if ($p -gt 10) { $reference=20d+.95d*($p-10) }
        if ($Id -eq 'E') { $reference=9.7d+5.7d*($p-1)/9d }
        $credit=0d
        if ($p -lt $creditsByPeriod.Count) { $credit=$creditsByPeriod[$p] }
        $inc=Earnings-Components $d (($nextParc+$parc)/2d) $reference $credit $prior.ABS $p
        $parc=$nextParc
        if ($p -eq 1){ $inc=Mix-Quarter $inc $qEarnings }
        $sales=$inc.Sales
        $restructure=0d; $impairment=0d
        if ($Id -eq 'E') { $restructure=[decimal]$cashRestructure[$p];$impairment=[decimal]$equipmentRetirement[$p] }
        $profit=$sales-$inc.COGS-$inc.RD-$inc.SGA-($inc.SBC-$inc.GrossSBC)-$restructure
        if ($keep) { $profit=$sales*$keep.Margin }
        $taxRate=.24d
        $transition=[math]::Min(1d,[decimal]$p/6d)
        $stress=[decimal]$workingStress[$p]
        $b=@{
            Cash=[math]::Max(6d,.04d*$sales); AR=$sales*(.044d+.6d*$stress);
            Inv=$inc.COGS*(.16d+$stress)+.004d*$d.GWh+.35d*$d.Bots;
            Prep=$sales*(.059d-.014d*$transition); ROU=.063d*$sales+.029d*$inc.Taxi;
            AP=$inc.COGS*(.191d-.44d*$stress); Accr=$sales*(.151d-.02d*$transition);
            Def=.04d*$sales+.17d*$inc.FSD+.036d*$inc.Energy;
            OtherAsset=.085d*$sales+.020d*$inc.Taxi+.023d*$inc.Bot;
            LongDef=.035d*$sales+.14d*$inc.FSD; Warranty=.078d*($inc.Auto+$inc.Energy)+.044d*$inc.Bot;
            OtherLiability=.014d*$sales; ABS=.036d*$inc.Auto+.050d*$inc.Energy;
            Core=0d; Taxi=0d; Bot=0d; Debt=0d; Equity=0d; Minority=$prior.Minority
        }
        $b.OpLease=1.055d*$b.ROU
        if ($keep) { $b.Accr=(Balance-Totals $b).Nwc+$b.Accr-$keep.NwcRatio*$sales }
        $closing=Balance-Totals $b
        $beginning=Balance-Totals $prior
        $wcInvestment=$closing.Nwc-$beginning.Nwc
        $otherInvestment=$closing.Other-$beginning.Other
        $depCore=.112d*$prior.Core; $depTaxi=$prior.Taxi/4.8d; $depBot=$prior.Bot/7.5d
        $dep=$depCore+$depTaxi+$depBot
        $vehicleFleetCost=[math]::Max(19d,27d-8d*$p/13d)
        $fleetCapex=$vehicleFleetCost*($priorFleet/5.3d+[math]::Max(0d,($d.Fleet-$priorFleet)))
        $botCapex=$depBot+3.7d*[math]::Max(0d,($d.Bots-$priorBot))
        $capex=.78d*$depCore+.041d*$inc.Service+4.8d*[math]::Max(0d,($d.Units-$priorUnits))+.043d*[math]::Max(0d,($d.GWh-$priorGWh))+$d.Compute+$fleetCapex+$botCapex
        if ($p -gt $preFade[$Id]) {
            $remaining=[decimal]($horizon[$Id]-$p)/($horizon[$Id]-$preFade[$Id]);
            $economicTarget=$dep+$growth*((1-$taxRate)*[math]::Max(0d,$profit)/$baseOperatingFadeRate-$closing.Nwc-$closing.Other)
            $capex=[math]::Max(($remaining*$capex+(1-$remaining)*$economicTarget),($fleetCapex+$botCapex+.72d*$depCore))
        }
        if ($keep) { $capex=$keep.CapexRatio*$sales; $dep=$keep.DepRatio*$sales }
        if ($p -eq 1) { $capex=$nextSlice*$capex+$stub*7.8d; $dep=$nextSlice*$dep+$stub*1.83d }
        $profit-=$impairment
        $dep+=$impairment
        $b.Taxi=[math]::Max(0d,($prior.Taxi+$fleetCapex-$depTaxi))
        $b.Bot=[math]::Max(0d,($prior.Bot+$botCapex-$depBot))
        $b.Core=$prior.Core+$prior.Taxi+$prior.Bot+$capex-$dep-$b.Taxi-$b.Bot
        $financingRate=.047d
        if ($p -eq 1) { $financingRate=.022d }
        if ($p -eq 2) { $financingRate=.034d }
        $interest=$prior.Debt*$financingRate
        $taxCredit=0d
        if ($p -le $taxAttributes.Count) { $taxCredit=$taxAttributes[$p-1] }
        $tax=Cash-Tax ($profit-$interest) $sales ($inc.CEO+$impairment) $taxCredit
        $common=$profit-$interest-$tax-.00053d*$sales
        $bookInvestment=$capex-$dep+$wcInvestment+$otherInvestment
        $normalizedIncome=$common
        $depreciationForCash=$dep
        if (-not $Original) { $normalizedIncome+=$impairment; $depreciationForCash-=$impairment }
        $netInvestment=$capex-$depreciationForCash+$wcInvestment+$otherInvestment
        $borrowing=[math]::Max(-$prior.Debt,($leverageUsed*$netInvestment))
        $owner=$normalizedIncome-$netInvestment+$borrowing
        Check ($owner-($common-$bookInvestment+$borrowing)) "$Id $p normalized/book cash bridge"
        $b.Debt=$prior.Debt+$borrowing
        $b.Equity=$prior.Equity+$bookInvestment-$borrowing
        $closing=Balance-Totals $b
        Check $closing.Difference "$Id $p balance"
        Check (($inc.Auto+$inc.FSD+$inc.Service+$inc.Energy+$inc.Taxi+$inc.Bot)-$sales) "$Id $p sales"
        $discount*=1+$R
        $pv+=$owner/$discount
        $row=[pscustomobject][ordered]@{ID=$Id; P=$p; Revenue=$sales; COGS=$inc.COGS; RnD=$inc.RD; SGA=$inc.SGA; SBC=$inc.SBC; EBIT=$profit; Margin=($profit/$sales); Interest=$interest; Tax=$tax; NI=$common; NormalizedNI=$normalizedIncome; Impairment=$impairment; DA=$dep; DepreciationForCash=$depreciationForCash; Capex=$capex; WCInvestment=$wcInvestment; Other=$otherInvestment; Investment=$netInvestment; Borrowing=$borrowing; OwnerCF=$owner; PV=($owner/$discount); Assets=$closing.Asset; OperatingLiabilities=$closing.OperatingLiability; Debt=$b.Debt; CommonEquity=$b.Equity; NCI=$b.Minority; BalanceCheck=$closing.Difference; NwcRatio=($closing.Nwc/$sales); DepRatio=($depreciationForCash/$sales); CapexRatio=($capex/$sales)}
        if ($HoldRatios -and $p -eq $preFade[$Id]) { $keep=$row }
        $rows.Add($row)
        $prior=$b; $priorUnits=$d.Units; $priorGWh=$d.GWh; $priorFleet=$d.Fleet; $priorBot=$d.Bots
    }
    $last=$rows[$rows.Count-1]
    $termSales=$last.Revenue*(1+$growth)
    $termEBIT=$last.EBIT*(1+$growth)
    $termNOPAT=$termEBIT*.76d
    $termEBT=$termEBIT-.047d*$prior.Debt
    $termNI=$termEBT-(Cash-Tax $termEBT $termSales 0d 0d)-.00053d*$termSales
    $termInv=$termNOPAT*$growth/$R
    $termDebt=$termInv*$leverageUsed
    $termOwner=$termNI-$termInv+$termDebt
    $termPV=$termOwner/($R-$growth)/$discount
    $rawValue=($pv+$termPV+$availableAssets)/$shareCount
    @{ID=$Id; Raw=$rawValue; Value=[math]::Max(0d,$rawValue); Rows=$rows.ToArray(); ExplicitPV=$pv; TerminalPV=$termPV; NOPAT=$termNOPAT; TerminalInvestment=$termInv; TerminalNetCommon=$termNI; TerminalCF=$termOwner}
}

Check (121d/(1.1d*1.1d)-100d) 'decimal control'
Check ((Total-Decimal $weights.Values)-1d) 'probability total'
$opening=Balance-Totals $balanceQ3
Check $opening.Difference 'filed operating balance reclassification'
$leverage=$balanceQ3.Debt/($opening.Asset-$opening.OperatingLiability)
$qDrivers=@{Units=.505d; ASP=41d; AutoCost=34.4d; FsdUnits=1.65d; FsdYield=.22d; Services=4.65d; ServiceCost=.875d; GWh=15.5d; EnergyPrice=218d; EnergyCost=167d; EnergyOther=.45d; Fleet=.002d; Miles=7d; Fare=1.6d; TaxiCost=1.8d; Bots=0d; BotPrice=0d; BotCost=0d; BotService=0d; RD=2.14d; SGA=1.71d; CEO=.30d}
$qEarnings=Earnings-Components $qDrivers 8.9d 8.9d .18d ($balanceQ3.ABS/4d) 0
$qEbit=$qEarnings.Sales-$qEarnings.COGS-$qEarnings.RD-$qEarnings.SGA-($qEarnings.SBC-$qEarnings.GrossSBC)
$qEbt=$qEbit-$balanceQ3.Debt*.022d/4d
$qNI=$qEbt-(Cash-Tax $qEbt $qEarnings.Sales .30d .075d)-.015d
$liquidAtDate=17.853d+27.594d+$elapsed*($qNI+1.83d-7.8d-.30d-.05d+$qEarnings.SBC+.42d*.76d)
$spaceXMark=$filedSpaceXMark
$cryptoMark=$filedCryptoMark
if (!$Original -and !$FiledAssetMarks) {
    $spaceXMark=$spaceXShares*$spaceXClose/1000000000d
    $otherCrypto=([math]::Max(0d,($filedCryptoMark-$bitcoinUnits*$septemberBitcoinClose/1000000000d)))
    $cryptoMark=$bitcoinUnits*$decemberBitcoinSpot/1000000000d+$otherCrypto
}
$availableAssets=$liquidAtDate-6d-5.97d+$spaceXMark+$cryptoMark
$openingBalance=$balanceQ3.Clone()
$openingBalance.Inv+=.30d*$elapsed
$openingBalance.OtherAsset+=.05d*$elapsed
$openingBalance.Core+=(7.8d-1.83d)*$elapsed
$openingBalance.Equity+=(7.8d-1.83d+.30d+.05d)*$elapsed
Check (Balance-Totals $openingBalance).Difference 'valuation date capital roll'
$r=$TreasuryYield+$riskPremium
$weighted=0d
$weightedPrinted=0d
$main=@{}
$summary=foreach ($id in $names.Keys) {
    $case=Run-Scenario $id $r
    $main[$id]=$case
    $below=Run-Scenario $id ($r-.01d)
    $above=Run-Scenario $id ($r+.01d)
    $noDraw=Run-Scenario $id $r -NoBuildDebt
    $held=Run-Scenario $id $r -HoldRatios
    $weighted+=$weights[$id]*$case.Value
    $weightedPrinted+=$weights[$id]*[decimal]::Round($case.Value,2)
    [pscustomobject]@{ID=$id; Name=$names[$id]; Probability=$weights[$id]; Value=$case.Value; Raw=$case.Raw; P1Revenue=$case.Rows[0].Revenue; P1NI=$case.Rows[0].NI; P2Revenue=$case.Rows[1].Revenue; P2NI=$case.Rows[1].NI; P5Revenue=$case.Rows[4].Revenue; P10Revenue=$case.Rows[9].Revenue; ExplicitPV=$case.ExplicitPV; TerminalPV=$case.TerminalPV; TerminalNOPAT=$case.NOPAT; TerminalInvestment=$case.TerminalInvestment; Minus100=$below.Value; Plus100=$above.Value; NoNewDebt=$noDraw.Value; HoldRatios=$held.Value}
}
if ($Export) {
    $tag='corrected'
    if ($FiledAssetMarks) { $tag='impairment-only' }
    if ($Original) { $tag='original' }
    $summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$tag-values.csv") -NoTypeInformation
    foreach ($id in @('A','B','C','D','E')) { $main[$id].Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$tag-$id.csv") -NoTypeInformation }
}
'R={0}; q4 revenue={1:N6}; EBIT={2:N6}; cash capex={3:N3}; q4 common NI={4:N6}; available assets={5:N6}; starting L={6}; shares={7}' -f $r,$qEarnings.Sales,$qEbit,7.8d,$qNI,$availableAssets,$leverage,$shareCount
'Liquid assets: {0:N9}, SpaceX: {1:N9}, digital assets: {2:N9}' -f $liquidAtDate,$spaceXMark,$cryptoMark
$summary | Format-Table ID,@{n='Per Share';e={'{0:N6}' -f $_.Value}},@{n='P1 rev';e={'{0:N4}' -f $_.P1Revenue}},@{n='P2 rev';e={'{0:N4}' -f $_.P2Revenue}},@{n='P5 rev';e={'{0:N4}' -f $_.P5Revenue}},@{n='P10 rev';e={'{0:N4}' -f $_.P10Revenue}},@{n='Hold';e={'{0:N6}' -f $_.HoldRatios}} -AutoSize
'Weighted full precision {0:N8}; using values as printed {1:N8}' -f $weighted,$weightedPrinted
