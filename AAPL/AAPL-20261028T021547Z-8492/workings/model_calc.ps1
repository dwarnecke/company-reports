param([string]$Only = "ALL")

$ErrorActionPreference = "Stop"

# All monetary amounts are USD millions. All calculations use System.Decimal.
[decimal]$R = 0.0919
[decimal]$ExcessAssets = 116517
[decimal]$Shares = 14652.746
[decimal]$Debt = 84344
[decimal]$OperatingCash = 30000
[decimal]$StartNwc = -48903
[decimal]$StartPpe = 51431
[decimal]$StartOtherOperatingAssets = 47894
[decimal]$PpeDepShare = [decimal]8000/[decimal]11698

$Dates = @("2027-10-27","2028-10-27","2029-10-27","2030-10-27","2031-10-27","2032-10-27","2033-10-27","2034-10-27","2035-10-27","2036-10-27")
$Base = @{
    iPhone = [decimal]245540
    Mac = [decimal]35863
    iPad = [decimal]28652
    Wear = [decimal]36290
    Services = [decimal]120478
}
$StartRegionShare = @([decimal]0.4147075015584065052493129087,[decimal]0.2662658009566795123633582750,[decimal]0.1699402128858261053975489640,[decimal]0.0664148938676971785880301528,[decimal]0.0826715907313906984017496996)

function D([string]$v) { return [decimal]$v }
function F1([decimal]$v) { return ("{0:F1}" -f $v) }
function F2([decimal]$v) { return ("{0:F2}" -f $v) }
function P1([decimal]$v) { return ("{0:F1}%" -f ($v * [decimal]100)) }

function New-Config(
    [string]$Id, [string]$Name, [decimal]$Probability, [decimal]$G,
    $IPhoneG, $MacG, $IPadG, $WearG, $ServicesG,
    $ProductGm, $ServicesGm, $Rd, $Sga, $Tax, $Da, $Capex, $Other, $Sbc,
    [decimal]$WcIntensity, $InterestRate, $ActiveDeviceG, $RegionEndShare
) {
    return @{
        Id=$Id; Name=$Name; Probability=$Probability; G=$G
        iPhoneG=$IPhoneG; MacG=$MacG; iPadG=$IPadG; WearG=$WearG; ServicesG=$ServicesG
        ProductGm=$ProductGm; ServicesGm=$ServicesGm; Rd=$Rd; Sga=$Sga; Tax=$Tax
        Da=$Da; Capex=$Capex; Other=$Other; Sbc=$Sbc; WcIntensity=$WcIntensity
        InterestRate=$InterestRate; ActiveDeviceG=$ActiveDeviceG; RegionEndShare=$RegionEndShare
    }
}

$Interest = @((D "0.030"),(D "0.031"),(D "0.032"),(D "0.033"),(D "0.034"),(D "0.035"),(D "0.036"),(D "0.037"),(D "0.038"),(D "0.040"))

$Configs = @()
$Configs += New-Config "O1" "Platform renewal" (D "0.300") (D "0.030") `
    @((D ".080"),(D ".085"),(D ".080"),(D ".070"),(D ".060"),(D ".055"),(D ".050"),(D ".045"),(D ".040"),(D ".035")) `
    @((D ".060"),(D ".070"),(D ".065"),(D ".055"),(D ".045"),(D ".040"),(D ".035"),(D ".030"),(D ".030"),(D ".030")) `
    @((D ".040"),(D ".050"),(D ".050"),(D ".045"),(D ".040"),(D ".035"),(D ".030"),(D ".030"),(D ".030"),(D ".025")) `
    @((D ".060"),(D ".070"),(D ".065"),(D ".060"),(D ".055"),(D ".050"),(D ".045"),(D ".040"),(D ".035"),(D ".030")) `
    @((D ".120"),(D ".120"),(D ".115"),(D ".100"),(D ".090"),(D ".080"),(D ".070"),(D ".060"),(D ".055"),(D ".050")) `
    @((D ".390"),(D ".397"),(D ".404"),(D ".408"),(D ".410"),(D ".410"),(D ".408"),(D ".405"),(D ".402"),(D ".400")) `
    @((D ".750"),(D ".752"),(D ".755"),(D ".758"),(D ".758"),(D ".755"),(D ".750"),(D ".745"),(D ".740"),(D ".735")) `
    @((D ".095"),(D ".094"),(D ".092"),(D ".090"),(D ".088"),(D ".087"),(D ".086"),(D ".085"),(D ".085"),(D ".085")) `
    @((D ".063"),(D ".062"),(D ".061"),(D ".060"),(D ".059"),(D ".059"),(D ".058"),(D ".058"),(D ".058"),(D ".058")) `
    @((D ".175"),(D ".175"),(D ".175"),(D ".177"),(D ".178"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180")) `
    @((D ".028"),(D ".029"),(D ".029"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030")) `
    @((D ".030"),(D ".031"),(D ".031"),(D ".031"),(D ".031"),(D ".030"),(D ".030"),(D ".029"),(D ".029"),(D ".029")) `
    @((D ".008"),(D ".008"),(D ".008"),(D ".008"),(D ".007"),(D ".007"),(D ".006"),(D ".006"),(D ".005"),(D ".005")) `
    @((D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030")) `
    (D ".050") $Interest `
    @((D ".050"),(D ".055"),(D ".060"),(D ".060"),(D ".055"),(D ".050"),(D ".045"),(D ".040"),(D ".035"),(D ".030")) `
    @((D ".390"),(D ".270"),(D ".170"),(D ".065"),(D ".105"))

$Configs += New-Config "O2" "Ecosystem harvest" (D "0.440") (D "0.0225") `
    @((D ".035"),(D ".030"),(D ".025"),(D ".020"),(D ".015"),(D ".015"),(D ".0125"),(D ".010"),(D ".010"),(D ".010")) `
    @((D ".030"),(D ".030"),(D ".025"),(D ".020"),(D ".020"),(D ".015"),(D ".015"),(D ".010"),(D ".010"),(D ".010")) `
    @((D ".015"),(D ".020"),(D ".015"),(D ".015"),(D ".015"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010")) `
    @((D ".020"),(D ".025"),(D ".020"),(D ".020"),(D ".020"),(D ".015"),(D ".015"),(D ".0125"),(D ".010"),(D ".010")) `
    @((D ".080"),(D ".075"),(D ".065"),(D ".055"),(D ".045"),(D ".040"),(D ".035"),(D ".030"),(D ".0275"),(D ".025")) `
    @((D ".385"),(D ".385"),(D ".383"),(D ".380"),(D ".378"),(D ".375"),(D ".373"),(D ".371"),(D ".370"),(D ".370")) `
    @((D ".745"),(D ".742"),(D ".738"),(D ".734"),(D ".730"),(D ".726"),(D ".722"),(D ".718"),(D ".715"),(D ".712")) `
    @((D ".092"),(D ".091"),(D ".090"),(D ".089"),(D ".088"),(D ".088"),(D ".087"),(D ".087"),(D ".087"),(D ".087")) `
    @((D ".063"),(D ".062"),(D ".061"),(D ".060"),(D ".060"),(D ".060"),(D ".059"),(D ".059"),(D ".059"),(D ".059")) `
    @((D ".175"),(D ".175"),(D ".176"),(D ".177"),(D ".178"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180")) `
    @((D ".0275"),(D ".0275"),(D ".0275"),(D ".0275"),(D ".0275"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027")) `
    @((D ".027"),(D ".027"),(D ".0265"),(D ".026"),(D ".026"),(D ".0255"),(D ".025"),(D ".025"),(D ".025"),(D ".025")) `
    @((D ".005"),(D ".005"),(D ".005"),(D ".005"),(D ".005"),(D ".005"),(D ".005"),(D ".005"),(D ".005"),(D ".005")) `
    @((D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030"),(D ".030")) `
    (D ".040") $Interest `
    @((D ".030"),(D ".030"),(D ".028"),(D ".025"),(D ".022"),(D ".020"),(D ".018"),(D ".016"),(D ".015"),(D ".015")) `
    @((D ".400"),(D ".270"),(D ".160"),(D ".065"),(D ".105"))

$Configs += New-Config "O3" "Platform unbundling" (D "0.180") (D "0.015") `
    @((D ".020"),(D ".020"),(D ".015"),(D ".015"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010")) `
    @((D ".020"),(D ".020"),(D ".015"),(D ".015"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010")) `
    @((D ".010"),(D ".015"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010")) `
    @((D ".015"),(D ".015"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010")) `
    @((D ".050"),(D ".040"),(D ".020"),(D ".000"),(D "-.020"),(D "-.010"),(D ".000"),(D ".005"),(D ".010"),(D ".015")) `
    @((D ".380"),(D ".370"),(D ".365"),(D ".360"),(D ".360"),(D ".360"),(D ".360"),(D ".360"),(D ".360"),(D ".360")) `
    @((D ".710"),(D ".680"),(D ".660"),(D ".650"),(D ".650"),(D ".650"),(D ".650"),(D ".650"),(D ".650"),(D ".650")) `
    @((D ".095"),(D ".096"),(D ".096"),(D ".095"),(D ".094"),(D ".093"),(D ".092"),(D ".091"),(D ".090"),(D ".090")) `
    @((D ".063"),(D ".064"),(D ".064"),(D ".064"),(D ".064"),(D ".063"),(D ".063"),(D ".063"),(D ".063"),(D ".063")) `
    @((D ".175"),(D ".176"),(D ".178"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180")) `
    @((D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027")) `
    @((D ".026"),(D ".026"),(D ".0255"),(D ".025"),(D ".025"),(D ".0245"),(D ".024"),(D ".024"),(D ".024"),(D ".024")) `
    @((D ".0045"),(D ".0045"),(D ".0045"),(D ".0045"),(D ".0045"),(D ".0045"),(D ".0045"),(D ".0045"),(D ".0045"),(D ".0045")) `
    @((D ".029"),(D ".029"),(D ".029"),(D ".029"),(D ".029"),(D ".029"),(D ".029"),(D ".029"),(D ".029"),(D ".029")) `
    (D ".080") $Interest `
    @((D ".020"),(D ".020"),(D ".015"),(D ".015"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010"),(D ".010")) `
    @((D ".390"),(D ".270"),(D ".150"),(D ".065"),(D ".125"))

$Configs += New-Config "O4" "Franchise erosion" (D "0.078") (D "0.005") `
    @((D "-.020"),(D "-.050"),(D "-.070"),(D "-.080"),(D "-.070"),(D "-.050"),(D "-.030"),(D "-.020"),(D "-.010"),(D ".000")) `
    @((D "-.010"),(D "-.040"),(D "-.060"),(D "-.070"),(D "-.060"),(D "-.040"),(D "-.020"),(D "-.010"),(D ".000"),(D ".000")) `
    @((D ".000"),(D "-.030"),(D "-.050"),(D "-.060"),(D "-.050"),(D "-.030"),(D "-.020"),(D "-.010"),(D ".000"),(D ".000")) `
    @((D ".000"),(D "-.030"),(D "-.050"),(D "-.060"),(D "-.050"),(D "-.030"),(D "-.020"),(D "-.010"),(D ".000"),(D ".000")) `
    @((D ".040"),(D ".010"),(D "-.020"),(D "-.050"),(D "-.060"),(D "-.050"),(D "-.030"),(D "-.020"),(D "-.010"),(D ".000")) `
    @((D ".360"),(D ".330"),(D ".300"),(D ".270"),(D ".250"),(D ".240"),(D ".240"),(D ".240"),(D ".240"),(D ".240")) `
    @((D ".700"),(D ".650"),(D ".600"),(D ".560"),(D ".540"),(D ".530"),(D ".530"),(D ".530"),(D ".535"),(D ".540")) `
    @((D ".100"),(D ".105"),(D ".110"),(D ".110"),(D ".105"),(D ".100"),(D ".095"),(D ".090"),(D ".085"),(D ".085")) `
    @((D ".070"),(D ".072"),(D ".075"),(D ".075"),(D ".073"),(D ".071"),(D ".070"),(D ".070"),(D ".070"),(D ".070")) `
    @((D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180"),(D ".180")) `
    @((D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027"),(D ".027")) `
    @((D ".024"),(D ".024"),(D ".023"),(D ".023"),(D ".022"),(D ".022"),(D ".022"),(D ".022"),(D ".022"),(D ".022")) `
    @((D ".004"),(D ".004"),(D ".004"),(D ".004"),(D ".004"),(D ".004"),(D ".004"),(D ".004"),(D ".004"),(D ".004")) `
    @((D ".027"),(D ".027"),(D ".026"),(D ".025"),(D ".024"),(D ".023"),(D ".022"),(D ".022"),(D ".022"),(D ".022")) `
    (D ".050") $Interest `
    @((D ".000"),(D "-.020"),(D "-.040"),(D "-.060"),(D "-.070"),(D "-.060"),(D "-.040"),(D "-.030"),(D "-.020"),(D "-.010")) `
    @((D ".410"),(D ".280"),(D ".100"),(D ".070"),(D ".140"))

function Build-Scenario($C, [bool]$HoldPreFade) {
    $rows = @()
    [decimal]$iphone=$Base.iPhone; [decimal]$mac=$Base.Mac; [decimal]$ipad=$Base.iPad; [decimal]$wear=$Base.Wear; [decimal]$services=$Base.Services
    [decimal]$prevProducts=$iphone+$mac+$ipad+$wear; [decimal]$prevRevenue = $prevProducts+$services
    [decimal]$nwc=$StartNwc; [decimal]$ppe=$StartPpe; [decimal]$otherAssets=$StartOtherOperatingAssets
    [decimal]$devices=2500
    for ($i=0; $i -lt 10; $i++) {
        $j=$i
        if ($HoldPreFade -and $i -gt 4) { $j=4 }
        $iphone=$iphone*(1+$C.iPhoneG[$j]); $mac=$mac*(1+$C.MacG[$j]); $ipad=$ipad*(1+$C.iPadG[$j]); $wear=$wear*(1+$C.WearG[$j]); $services=$services*(1+$C.ServicesG[$j])
        [decimal]$products=$iphone+$mac+$ipad+$wear; [decimal]$revenue=$products+$services
        [decimal]$productGross=$products*$C.ProductGm[$j]; [decimal]$servicesGross=$services*$C.ServicesGm[$j]; [decimal]$gross=$productGross+$servicesGross
        [decimal]$rd=$revenue*$C.Rd[$j]; [decimal]$sga=$revenue*$C.Sga[$j]; [decimal]$opIncome=$gross-$rd-$sga
        [decimal]$financing=$Debt*$C.InterestRate[$j]; [decimal]$pretax=$opIncome-$financing; [decimal]$tax=$pretax*$C.Tax[$j]; [decimal]$ni=$pretax-$tax
        [decimal]$da=$revenue*$C.Da[$j]; [decimal]$capex=$revenue*$C.Capex[$j]; [decimal]$wc=($revenue-$prevRevenue)*$C.WcIntensity; [decimal]$other=$revenue*$C.Other[$j]
        [decimal]$ownerCash=$ni+$da-$capex-$wc-$other; [decimal]$sbc=$revenue*$C.Sbc[$j]
        [decimal]$ppeDep=$da*$PpeDepShare; [decimal]$amort=$da-$ppeDep
        $nwc=$nwc+$wc; $ppe=$ppe+$capex-$ppeDep; $otherAssets=$otherAssets+$other-$amort
        [decimal]$invested=$OperatingCash+$nwc+$ppe+$otherAssets
        $devices=$devices*(1+$C.ActiveDeviceG[$j])
        $reg=@(); for($k=0;$k -lt 5;$k++){ [decimal]$share=$StartRegionShare[$k]+($C.RegionEndShare[$k]-$StartRegionShare[$k])*([decimal]($i+1)/[decimal]10); $reg += $revenue*$share }
        $rows += ,@{Period=$i+1; Date=$Dates[$i]; iPhone=$iphone; Mac=$mac; iPad=$ipad; Wear=$wear; Services=$services; Products=$products; ProductGrowth=($products/$prevProducts)-1; Revenue=$revenue; RevenueGrowth=($revenue/$prevRevenue)-1; ProductGm=$C.ProductGm[$j]; ServicesGm=$C.ServicesGm[$j]; Gross=$gross; GrossMargin=$gross/$revenue; Rd=$rd; Sga=$sga; OpIncome=$opIncome; Financing=$financing; Pretax=$pretax; Tax=$tax; TaxRate=$C.Tax[$j]; NetIncome=$ni; Da=$da; Capex=$capex; Wc=$wc; Other=$other; Sbc=$sbc; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue; Nwc=$nwc; Ppe=$ppe; OtherAssets=$otherAssets; Invested=$invested; Devices=$devices; DeviceGrowth=$C.ActiveDeviceG[$j]; Regions=$reg }
        $prevProducts=$products; $prevRevenue=$revenue
    }
    $last=$rows[9]
    [decimal]$rev11=$last.Revenue*(1+$C.G); [decimal]$products11=$last.Products*(1+$C.G); [decimal]$services11=$last.Services*(1+$C.G)
    [decimal]$gross11=$products11*$C.ProductGm[9]+$services11*$C.ServicesGm[9]
    [decimal]$op11=$gross11-$rev11*$C.Rd[9]-$rev11*$C.Sga[9]
    [decimal]$fin11=$Debt*$C.InterestRate[9]; [decimal]$pretax11=$op11-$fin11; [decimal]$tax11=$pretax11*$C.Tax[9]; [decimal]$ni11=$pretax11-$tax11
    [decimal]$da11=$rev11*$C.Da[9]; [decimal]$capex11=$rev11*$C.Capex[9]; [decimal]$wc11=($rev11-$last.Revenue)*$C.WcIntensity; [decimal]$other11=$rev11*$C.Other[9]
    if ($C.Id -eq "O4") {
        [decimal]$targetNetReinvestment=($ni11-$last.NetIncome)/$R
        $other11=$targetNetReinvestment-($capex11-$da11)-$wc11
        if ($other11 -lt 0) { $other11=0 }
    }
    [decimal]$netReinvestment=$capex11-$da11+$wc11+$other11; [decimal]$owner11=$ni11-$netReinvestment
    [decimal]$ic11=$last.Invested+$netReinvestment
    [decimal]$reinvRate=$netReinvestment/$last.NetIncome; [decimal]$impliedReturn=$C.G/$reinvRate; [decimal]$bsReturn=($ni11-$last.NetIncome)/($ic11-$last.Invested)
    $terminal=@{Revenue=$rev11; Products=$products11; Services=$services11; GrossMargin=$gross11/$rev11; NetIncome=$ni11; Da=$da11; Capex=$capex11; Wc=$wc11; Other=$other11; NetReinvestment=$netReinvestment; ReinvestmentRate=$reinvRate; ImpliedReturn=$impliedReturn; BsReturn=$bsReturn; OwnerCash=$owner11; OwnerCashMargin=$owner11/$rev11; Invested=$ic11}
    return @{Rows=$rows; Terminal=$terminal}
}

function Value-Scenario($Built, [decimal]$Rate, [decimal]$G) {
    [decimal]$factor=1; [decimal]$pvExplicit=0
    foreach($row in $Built.Rows){ $factor=$factor*(1+$Rate); $pvExplicit=$pvExplicit+$row.OwnerCash/$factor }
    [decimal]$tv=$Built.Terminal.OwnerCash/($Rate-$G); [decimal]$pvTv=$tv/$factor; [decimal]$equity=$pvExplicit+$pvTv+$ExcessAssets; [decimal]$perShare=$equity/$Shares
    return @{PvExplicit=$pvExplicit; Tv=$tv; PvTv=$pvTv; Equity=$equity; PerShare=$perShare}
}

function Print-Scenario($C) {
    $B=Build-Scenario $C $false; $V=Value-Scenario $B $R $C.G; $Low=Value-Scenario $B (D ".0819") $C.G; $High=Value-Scenario $B (D ".1019") $C.G
    $BF=Build-Scenario $C $true; $VF=Value-Scenario $BF $R $C.G
    "SCENARIO|$($C.Id)|$($C.Name)|prob=$($C.Probability)"
    "CATEGORY|P|End|iPhone|Mac|iPad|Wear|Services|Total|ProductGrowth|TotalGrowth"
    foreach($x in $B.Rows){ "CATEGORY|P$($x.Period)|$($x.Date)|$(F1 $x.iPhone)|$(F1 $x.Mac)|$(F1 $x.iPad)|$(F1 $x.Wear)|$(F1 $x.Services)|$(F1 $x.Revenue)|$(P1 $x.ProductGrowth)|$(P1 $x.RevenueGrowth)" }
    "REGION|P|Americas|Europe|GreaterChina|Japan|RestAPAC"
    foreach($x in $B.Rows){ "REGION|P$($x.Period)|$(F1 $x.Regions[0])|$(F1 $x.Regions[1])|$(F1 $x.Regions[2])|$(F1 $x.Regions[3])|$(F1 $x.Regions[4])" }
    "PL|P|Revenue|GrossMargin|R&D|SG&A|OperatingIncome|FinancingExpense|Pretax|Tax|NetIncome"
    foreach($x in $B.Rows){ "PL|P$($x.Period)|$(F1 $x.Revenue)|$(P1 $x.GrossMargin)|$(F1 $x.Rd)|$(F1 $x.Sga)|$(F1 $x.OpIncome)|$(F1 $x.Financing)|$(F1 $x.Pretax)|$(F1 $x.Tax)|$(F1 $x.NetIncome)" }
    "OCF|P|NetIncome|D&A|Capex|WCInvestment|OtherReinvestment|OwnerCash|OwnerCashMargin|SBCexpensed"
    foreach($x in $B.Rows){ "OCF|P$($x.Period)|$(F1 $x.NetIncome)|$(F1 $x.Da)|$(F1 $x.Capex)|$(F1 $x.Wc)|$(F1 $x.Other)|$(F1 $x.OwnerCash)|$(P1 $x.OwnerCashMargin)|$(F1 $x.Sbc)" }
    "BS|P|OperatingCash|OperatingNWC|NetPP&E|OtherOperatingAssets|InvestedCapital|Debt|OwnerDistribution"
    foreach($x in $B.Rows){ "BS|P$($x.Period)|$(F1 $OperatingCash)|$(F1 $x.Nwc)|$(F1 $x.Ppe)|$(F1 $x.OtherAssets)|$(F1 $x.Invested)|$(F1 $Debt)|$(F1 $x.OwnerCash)" }
    "DEVICES|P|ActiveDevicesM|Growth"
    foreach($x in $B.Rows){ "DEVICES|P$($x.Period)|$(F1 $x.Devices)|$(P1 $x.DeviceGrowth)" }
    "TERMINAL|Revenue|GrossMargin|NetIncome|D&A|Capex|WCInvestment|OtherReinvestment|NetReinvestment|ReinvestmentRate|ImpliedReturn|BSIncrementalReturn|OwnerCash|OwnerCashMargin|InvestedCapital"
    $t=$B.Terminal; "TERMINAL|$(F1 $t.Revenue)|$(P1 $t.GrossMargin)|$(F1 $t.NetIncome)|$(F1 $t.Da)|$(F1 $t.Capex)|$(F1 $t.Wc)|$(F1 $t.Other)|$(F1 $t.NetReinvestment)|$(P1 $t.ReinvestmentRate)|$(P1 $t.ImpliedReturn)|$(P1 $t.BsReturn)|$(F1 $t.OwnerCash)|$(P1 $t.OwnerCashMargin)|$(F1 $t.Invested)"
    "VALUE|PVExplicit|TerminalValueP10|PVTerminal|ExcessAssets|Equity|PerShare|RateDown100bp|RateUp100bp|HoldP5RatiosPerShare"
    "VALUE|$(F1 $V.PvExplicit)|$(F1 $V.Tv)|$(F1 $V.PvTv)|$(F1 $ExcessAssets)|$(F1 $V.Equity)|$(F2 $V.PerShare)|$(F2 $Low.PerShare)|$(F2 $High.PerShare)|$(F2 $VF.PerShare)"
}

foreach($c in $Configs){ if($Only -eq "ALL" -or $Only -eq $c.Id){ Print-Scenario $c } }

# Failure mechanism: liquidation estate, not a going-concern DCF.
if($Only -eq "ALL" -or $Only -eq "O5"){
    [decimal]$cashSecurities=146517
    [decimal]$receivableRecovery=58907*(D ".75")
    [decimal]$inventoryRecovery=11092*(D ".50")
    [decimal]$ppeRecovery=51431*(D ".35")
    [decimal]$otherRecovery=94977*(D ".20")
    [decimal]$grossProceeds=$cashSecurities+$receivableRecovery+$inventoryRecovery+$ppeRecovery+$otherRecovery
    [decimal]$liabilities=275746
    [decimal]$costs=10000
    [decimal]$unfloored=$grossProceeds-$liabilities-$costs
    [decimal]$perShare=$unfloored/$Shares
    "FAILURE|CashSecurities|Receivables75%|Inventory50%|PP&E35%|OtherAssets20%|GrossProceeds|Liabilities|RestructuringCosts|UnflooredEquity|UnflooredPerShare|ReportedPerShare"
    "FAILURE|$(F1 $cashSecurities)|$(F1 $receivableRecovery)|$(F1 $inventoryRecovery)|$(F1 $ppeRecovery)|$(F1 $otherRecovery)|$(F1 $grossProceeds)|$(F1 $liabilities)|$(F1 $costs)|$(F1 $unfloored)|$(F2 $perShare)|0.00"
}

[decimal]$weighted=0
foreach($c in $Configs){ $b=Build-Scenario $c $false; $v=Value-Scenario $b $R $c.G; $weighted=$weighted+$c.Probability*$v.PerShare }
# O5 has $0 per share.
"WEIGHTED|$(F2 $weighted)"
