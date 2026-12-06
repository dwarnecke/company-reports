[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# Source reads: Treasury Nov. 30 par curve, Damodaran November adjusted payout,
# Adient FY26 10-K and Adient FY26 Q1/Q4 earnings-release exhibits.
$riskFree = [decimal]0.0493
$premium = [decimal]0.0441
$asOf = [datetime]'2026-11-30'
$shares = [decimal](74790776+2356719+1715552)/1000000
$history = @(
    @{ Year=2026; Sales=15168; Cost=14210; SGA=555; Res=108; JV=80; Finance=206; Pension=-11; Tax=115; NCI=82
       D=286; A=47; Capex=311; SBC=34; Movements=@(-140,-4,180,47,3); CFO=533; NCICash=92; Acq=11; Affiliates=6 },
    @{ Year=2025; Sales=14535; Cost=13574; SGA=522; Res=392; JV=68; Finance=193; Pension=10; Tax=103; NCI=90
       D=279; A=46; Capex=245; SBC=32; Movements=@(31,75,-121,-69,39); CFO=449; NCICash=90; Acq=0; Affiliates=3 },
    @{ Year=2024; Sales=14688; Cost=13760; SGA=507; Res=168; JV=90; Finance=189; Pension=21; Tax=32; NCI=83
       D=285; A=47; Capex=266; SBC=31; Movements=@(12,93,-57,90,-63); CFO=543; NCICash=72; Acq=0; Affiliates=0 }
)
$opening = @{
    Cash=886; MinCash=300; Trapped=100; CarryDebt=2352; FaceDebt=2383; NotePaid=25; Premium=1
    Common=1634; NCI=293; Redeemable=88; AR=1975; Inv=690; AP=2654; AccruedComp=404
    OtherCurrentAssets=495; OtherCurrentLiabilities=656; NoncurrentAssets=986; NoncurrentLiabilities=639
    CurrentProgram=241; LongProgram=369; CurrentReserve=67; LongReserve=88
    PensionLiability=104; PensionAsset=30; CurrentPension=6
    CurrentLease=88; LongLease=179; LeaseAsset=267
    PPE=1401; Intangibles=290; Goodwill=1808; JV=267; SaleAssets=20
}
$priorFirstQuarters = @(@{CFO=80; Capex=65; MinorityCash=76},@{CFO=109; Capex=64; MinorityCash=42})
$segment2026 = [decimal[]]@(7369,4742,3148)
$q1Segments = [decimal[]]@(1642,1205,819)
$q1Total = [decimal]3644
$q1Intersegment = [decimal]22
$priorAnnualIntersegment = [decimal]91
$fiscal27Elim = [decimal]90
$startVolume = [decimal[]]@(-2,-3,-2)
$startContent = [decimal[]]@(2,-1.5,3)
$startPrice = [decimal[]]@(-0.4,0.2,-0.7)
$fiscalFirst = @{ Gross=[decimal]6.82; Admin=[decimal]2.82; RD=[decimal]0.62; SBC=[decimal]0.22
    Res=35; DA=324; Capex=312; JV=73; JVCash=74; NCI=82 }
$firstInterest = [decimal]0.0775
$tax = [decimal]0.25
$consolidation = [decimal]0.006
$fadeAt = 5
$sectorR = [decimal]0.11
$managementFY27ResCash = [decimal]105
$volumeText = @('1 1.3 1.2 1.1 1 1 1 1 1','0 .5 .7 .8 .8 .8 .8 .8 .8','2 2 1.8 1.8 1.6 1.5 1.5 1.5 1.5')
$priceText = @('.4 .4 .45 .5 .5 .5 .5 .5 .5','.2 .3 .4 .45 .5 .5 .5 .5 .5','.3 .35 .4 .45 .5 .5 .5 .5 .5')
$weakPrice = '-.2 -.3 -.3 -.2 0 .1 .25 .35 .4'

# Stated stage-03 inputs, transcribed by driver. No prior model calculations are invoked.
# All ratio paths use percent or percentage points, with years ordered 1-10.
# Segment content paths begin in year 2. Capex paths shown here end in year 5.
$inputs = @{
    A=@{Name='Selective Renewal'; P=[decimal]0.45; G=[decimal]0.02; Refi=[decimal]0.075; RD=[decimal]0.62; NIShare=[decimal]0.55
        Content=@('1.1 1.5 1 .8 .6 .5 .5 .5 .5','-1.8 -.6 0 .4 .6 .7 .7 .7 .7','1 1 .7 .5 .3 .1 0 0 0')
        Gross='0 .16 .30 .40 .41 .35 .29 .25 .22 .20'; Admin='2.82 2.79 2.78 2.77 2.77 2.78 2.79 2.80 2.80 2.80'
        DA='2.17 2.17 2.15 2.12 2.10 2.09 2.07 2.05 2.03 2.02'; Capex='2.09 2.10 2.16 2.20 2.20'
        WC='-2 -2 -2.04 -2.10 -2.10 -2.08 -2.06 -2.04 -2.02 -2'
        Program='4.21 4.20 4.19 4.18 4.16 4.13 4.10 4.07 4.04 4'
        Res='35 25 18 14 14 14 14 15 15 16'; Reserve='110 65 35 25 25 25 25 25 25 25'
        JV='73 74 76 77 79 81 83 85 87 89'; Dividend='74 75 77 78 79 81 83 85 87 89'; Stakes='3 3 3 2 2 1 0 0 0 0'
        TaxFriction='.31 .30 .29 .28 .27 .26 .25 .24 .24 .24'; NOL='7 7 7 6 5 4 3 2 1 0'}
    B=@{Name='Integrated Awards'; P=[decimal]0.20; G=[decimal]0.025; Refi=[decimal]0.0715; RD=[decimal]0.65; NIShare=[decimal]0.55
        Content=@('2.2 3.1 2.8 2.3 1.9 1.6 1.3 1.15 1','-1.4 .3 1.2 1.4 1.5 1.5 1.4 1.3 1.2','2.2 2.7 2.4 1.9 1.5 1.3 1.1 1 .5')
        Gross='0 .31 .60 .91 1.15 1.28 1.26 1.21 1.16 1.10'; Admin='2.82 2.79 2.76 2.73 2.70 2.67 2.67 2.68 2.69 2.70'
        DA='2.17 2.21 2.24 2.23 2.22 2.20 2.17 2.15 2.12 2.10'; Capex='2.09 2.30 2.50 2.55 2.55'
        WC='-2 -1.90 -1.80 -1.78 -1.75 -1.82 -1.88 -1.92 -1.96 -2'
        Program='4.21 4.40 4.50 4.55 4.55 4.48 4.40 4.32 4.26 4.20'
        Res='35 27 22 18 16 16 16 16 16 16'; Reserve='110 65 35 26 26 26 26 26 26 26'
        JV='73 77 83 89 95 101 106 111 115 119'; Dividend='74 75 80 86 91 98 103 109 114 119'; Stakes='3 6 8 8 6 5 4 3 2 0'
        TaxFriction='.31 .29 .27 .25 .23 .21 .19 .18 .17 .16'; NOL='7 8 9 9 7 5 3 2 1 0'}
    C=@{Name='Network Erosion'; P=[decimal]0.20; G=[decimal]0.015; Refi=[decimal]0.085; RD=[decimal]0.58; NIShare=[decimal]0.57
        Content=@('-2.4 -4 -3.2 -2 -1.6 -.9 -.4 0 .1','-4 -5.2 -4.7 -3.3 -2.2 -1.4 -.3 .1 .3','-.7 -1.4 -1.4 -1 -.4 -.1 -.1 -.4 -.5')
        Gross='0 -.35 -.75 -1.07 -1.15 -1.05 -.91 -.77 -.70 -.70'; Admin='2.82 2.90 2.98 3.03 3.02 2.98 2.94 2.91 2.89 2.88'
        DA='2.17 2.15 2.10 2.03 1.97 1.95 1.95 1.96 1.97 1.98'; Capex='2.09 2.05 1.96 1.88 1.87'
        WC='-2 -1.75 -1.55 -1.40 -1.30 -1.34 -1.40 -1.46 -1.52 -1.60'
        Program='4.21 4.13 4.04 3.96 3.90 3.86 3.82 3.78 3.74 3.70'
        Res='35 50 55 45 35 28 23 21 19 18'; Reserve='110 100 90 65 45 35 30 28 26 25'
        JV='73 70 68 67 67 68 69 70 71 72'; Dividend='74 72 70 67 67 68 69 70 71 72'; Stakes='3 2 1 0 0 0 0 0 0 0'
        TaxFriction='.31 .34 .36 .38 .38 .37 .36 .34 .33 .32'; NOL='7 5 4 3 2 1 0 0 0 0'}
    D=@{Name='JV Reset'; P=[decimal]0.10; G=[decimal]0.0195; Refi=[decimal]0.078; RD=[decimal]0.62; NIShare=[decimal]0.55
        Content=@('1.1 1.5 1 .8 .6 .5 .5 .5 .5','-1.8 -.6 0 .4 .6 .7 .7 .7 .7','-2.4 -3.2 -.7 .4 .5 .25 0 0 -.1')
        Gross='0 -.15 -.13 -.04 .02 .04 .05 .05 .05 .05'; Admin='2.82 2.81 2.81 2.80 2.80 2.80 2.81 2.82 2.82 2.82'
        DA='2.17 2.17 2.14 2.12 2.10 2.08 2.06 2.05 2.03 2.02'; Capex='2.09 2.13 2.14 2.15 2.14'
        WC='-2 -1.85 -1.75 -1.78 -1.81 -1.84 -1.87 -1.90 -1.92 -1.95'
        Program='4.21 4.23 4.24 4.21 4.17 4.12 4.07 4.02 3.99 3.95'
        Res='35 30 25 19 17 16 16 16 16 16'; Reserve='110 70 45 31 26 25 25 25 25 25'
        JV='73 52 38 38 40 42 44 46 48 50'; Dividend='74 47 28 32 34 36 38 40 42 44'; Stakes='3 4 6 5 4 2 1 0 0 0'
        TaxFriction='.31 .32 .32 .31 .30 .29 .28 .27 .26 .25'; NOL='7 7 6 5 4 3 2 1 1 0'}
}
$recoveryInputs = @{P=[decimal]0.05; Years=4; Cash=350; AR=[decimal]0.70; Inv=[decimal]0.45
    PPE=[decimal]0.35; JV=[decimal]0.45; Other=[decimal]0.20; Sale=[decimal]0.50; Process=150; Rejection=80 }

function Sum-Decimal($Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += [decimal]$value }
    return $total
}

function Discount-Divisor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($k=0; $k -lt $Periods; $k++) { $factor *= 1+$Rate }
    return $factor
}

$test = [decimal]144 / (Discount-Divisor ([decimal]0.20) 2)
if ($test -ne 100 -or $test.GetType() -ne [decimal]) { throw "Decimal discount test failed with $test, type $($test.GetType())." }
$r = $riskFree+$premium

function Read-Path([string]$Path) {
    return [decimal[]]($Path.Split(' ') | ForEach-Object { [decimal]$_ })
}

function Model-Tax([decimal]$EBIT,[decimal]$Interest,[decimal]$Sales,[decimal]$Friction,[decimal]$NOL) {
    $afterInterest = $EBIT-$Interest
    if ($afterInterest -lt 0) { $afterInterest = [decimal]0 }
    $cashTax = $afterInterest*$tax+$Sales*$Friction/100-$NOL
    if ($cashTax -lt 0) { $cashTax = [decimal]0 }
    return $cashTax
}

$fy26Sales = [decimal]$history[0].Sales
$minorityCapital = [decimal]($opening.NCI+$opening.Redeemable)
$debt0 = [decimal]($opening.FaceDebt-$opening.NotePaid)
$operatingFunding = [decimal]($opening.CarryDebt+$opening.Common+$minorityCapital-$opening.Cash+$opening.MinCash)
$l = [decimal]$opening.CarryDebt/$operatingFunding
$elapsedCash = (Sum-Decimal ($priorFirstQuarters | ForEach-Object { $_.CFO-$_.Capex-$_.MinorityCash }))/3
$excess = $opening.Cash-$opening.MinCash-$opening.Trapped-$opening.NotePaid-$opening.Premium+$elapsedCash
$program0 = [decimal]($opening.CurrentProgram+$opening.LongProgram)
$reserve0 = [decimal]($opening.CurrentReserve+$opening.LongReserve)
$pension0 = [decimal]($opening.PensionAsset-$opening.PensionLiability)
$leaseNet = [decimal]($opening.LeaseAsset-$opening.CurrentLease-$opening.LongLease)
$wc0 = [decimal]($opening.MinCash+$opening.AR+$opening.Inv-$opening.AP+$opening.OtherCurrentAssets-
    $opening.CurrentProgram-$opening.AccruedComp-$opening.OtherCurrentLiabilities+$opening.CurrentReserve+
    $opening.CurrentLease+$opening.CurrentPension)
$otherLong0 = [decimal]($opening.NoncurrentAssets+$opening.SaleAssets-$opening.LongProgram-
    $opening.LeaseAsset-$opening.PensionAsset-$opening.NoncurrentLiabilities+$opening.LongReserve+$opening.LongLease)
$fixed0 = [decimal]($opening.PPE+$opening.Intangibles)
$eq0 = $operatingFunding-$debt0-$minorityCapital
$fiscal27 = for ($s=0; $s -lt 3; $s++) {
    $segment2026[$s]*(1+($startVolume[$s]+$startContent[$s]+$startPrice[$s])/100)
}
$fy27 = (Sum-Decimal $fiscal27)-$fiscal27Elim
$stubWeight = 2*$q1Total/(3*$fy26Sales)
$reportedFY27ResCashInModel = $fiscalFirst.Res+$reserve0-110
$reserveTimingChange = ($managementFY27ResCash-$reportedFY27ResCashInModel)*(1-$stubWeight)
$baseCashContribution = $fiscalFirst.Gross-$fiscalFirst.Admin-$fiscalFirst.RD
$fy27Adjusted = $fy27*$baseCashContribution/100+$fiscalFirst.DA+$fiscalFirst.JV
$volumes = foreach ($p in $volumeText) { ,(Read-Path $p) }
$prices = foreach ($p in $priceText) { ,(Read-Path $p) }
$erosionPrice = Read-Path $weakPrice
$balance0 = $wc0+$program0+$fixed0+$opening.Goodwill+$opening.JV-$reserve0+$otherLong0+$pension0+$leaseNet
if ($balance0 -ne $operatingFunding) { throw 'Filed opening bridge does not balance.' }

function Rebuild([string]$Id,[decimal]$Rate,[switch]$GatePremium,[switch]$AccelerateReserve,[switch]$NoBorrow,[switch]$Hold,[switch]$NaturalOther) {
    $s = $inputs[$Id]
    $g = $s.G
    $return = if ($Id -eq 'B' -and -not $GatePremium) { $sectorR } else { $Rate }
    $lambda = if ($NoBorrow) { [decimal]0 } else { $l }
    $series = @{}
    foreach ($key in @('Gross','Admin','DA','Capex','WC','Program','Res','Reserve','JV','Dividend','Stakes','TaxFriction','NOL')) {
        $series[$key] = Read-Path $s[$key]
    }
    $segments = [decimal[]]@(0,0,0)
    $futureFiscal = [decimal[]]@(0,0,0)
    $content = foreach ($p in $s.Content) { ,(Read-Path $p) }
    $annuals = @()
    foreach ($year in 1..10) {
        $index = $year-1
        $driver = [math]::Max(0,$index-1)
        for ($region=0; $region -lt 3; $region++) {
            $realizedPrice = if ($Id -eq 'C') { $erosionPrice[$driver] } else { $prices[$region][$driver] }
            $multiplier = 1+($realizedPrice+$volumes[$region][$driver]+$content[$region][$driver])/100
            if ($year -eq 1) {
                $share = 2*$q1Segments[$region]/(3*$segment2026[$region])
                $futureFiscal[$region] = $fiscal27[$region]*$multiplier
                $segments[$region] = $fiscal27[$region]+$share*($futureFiscal[$region]-$fiscal27[$region])
            } else { $segments[$region] *= $multiplier }
        }
        $revenue = (Sum-Decimal $segments)*(1-$consolidation)
        if ($year -eq 1) {
            $extraFiscal = (Sum-Decimal $futureFiscal)*(1-$consolidation)
            $elimWeight = 2*$q1Intersegment/(3*$priorAnnualIntersegment)
            $revenue = (Sum-Decimal $segments)-($fiscal27Elim*(1-$elimWeight)+
                (Sum-Decimal $futureFiscal)*$consolidation*$elimWeight)
        }
        $grossMargin = $fiscalFirst.Gross+$series.Gross[$index]
        $overhead = $series.Admin[$index]
        $restructure = $series.Res[$index]
        $grossProfit = $revenue*$grossMargin/100
        $rdExpense = $revenue*$s.RD/100
        $adminExpense = $revenue*$overhead/100
        $sbcExpense = $revenue*$fiscalFirst.SBC/100
        $da = $revenue*$series.DA[$index]/100
        $capex = if ($year -le $fadeAt) { $revenue*$series.Capex[$index]/100 } else { [decimal]0 }
        $nci = $revenue*$s.NIShare/100
        $jv = $series.JV[$index]
        $payout = $series.Dividend[$index]
        if ($year -eq 1) {
            $remainder = 1-$stubWeight
            $grossProfit = $remainder*$fy27*$fiscalFirst.Gross/100+
                $stubWeight*$extraFiscal*($fiscalFirst.Gross+$series.Gross[1])/100
            $rdExpense = ($remainder*$fy27*$fiscalFirst.RD+$stubWeight*$extraFiscal*$s.RD)/100
            $adminExpense = ($remainder*$fy27*$fiscalFirst.Admin+$stubWeight*$extraFiscal*$series.Admin[1])/100
            $restructure = $remainder*$fiscalFirst.Res+$stubWeight*$series.Res[1]
            $da = $remainder*$fiscalFirst.DA+$stubWeight*$extraFiscal*$series.DA[1]/100
            $capex = $remainder*$fiscalFirst.Capex+$stubWeight*$extraFiscal*$series.Capex[1]/100
            $nci = $remainder*$fiscalFirst.NCI+$stubWeight*$extraFiscal*$s.NIShare/100
            $jv = $remainder*$fiscalFirst.JV+$stubWeight*$series.JV[1]
            $payout = $remainder*$fiscalFirst.JVCash+$stubWeight*$series.Dividend[1]
        }
        $ebit = $grossProfit-$rdExpense-$adminExpense-$sbcExpense-$restructure
        $wc = $revenue*$series.WC[$index]/100
        $reserve = $series.Reserve[$index]
        if ($AccelerateReserve -and $year -eq 1) { $reserve -= $reserveTimingChange }
        if ($Hold -and $year -gt $fadeAt) {
            $anchor = $annuals[$fadeAt-1]
            $scale = $revenue/$anchor.Sales
            $ebit = $anchor.EBIT*$scale
            $da = $anchor.DA*$scale
            $capex = $anchor.Capex*$scale
            $wc = $anchor.WC*$scale
        }
        $annuals += [pscustomobject]@{Year=$year; End=$asOf.AddYears($year); Sales=$revenue
            Americas=$segments[0]; EMEA=$segments[1]; Asia=$segments[2]; EBIT=$ebit; SBC=$sbcExpense; DA=$da; Capex=$capex
            WC=$wc; Program=$revenue*$series.Program[$index]/100; Reserve=$reserve
            OtherLong=$otherLong0*$revenue/$fy26Sales; JV=$jv; Payout=$payout; JVBuy=$series.Stakes[$index]
            NCI=$nci; Friction=$series.TaxFriction[$index]; NOL=$series.NOL[$index]; Res=$restructure}
    }

    $y10 = $annuals[9]
    $next = 1+$g
    $terminalEBIT = $next*$y10.EBIT
    $terminalSales = $next*$y10.Sales
    $nopat = $terminalEBIT-(Model-Tax $terminalEBIT 0 $terminalSales $y10.Friction 0)
    $terminalWorking = $y10.WC*$g
    $otherFromBalances = ($y10.Program+$y10.OtherLong-$y10.Reserve)*$g+($y10.JV-$y10.Payout)*$next
    $terminalDA = $next*$y10.DA
    $fromReturn = $nopat*$g/$return
    if ($Hold) {
        $terminalCapex = $y10.Capex*$next
        $terminalOther = $fromReturn-($terminalCapex-$terminalDA+$terminalWorking)
        if ($NaturalOther) { $terminalOther = $otherFromBalances }
    } else {
        $terminalOther = $otherFromBalances
        $terminalCapex = $fromReturn+$terminalDA-$terminalWorking-$terminalOther
        $startRatio = $annuals[$fadeAt-1].Capex/$annuals[$fadeAt-1].Sales
        $sustainableRatio = $terminalCapex/$terminalSales
        foreach ($year in (($fadeAt+1)..10)) {
            $weight = [decimal]($year-$fadeAt)/(10-$fadeAt)
            $annuals[$year-1].Capex = ($startRatio*(1-$weight)+$sustainableRatio*$weight)*$annuals[$year-1].Sales
        }
    }
    $terminalInvestment = $terminalCapex-$terminalDA+$terminalWorking+$terminalOther
    if (-not $NaturalOther -and [math]::Abs($terminalInvestment-$fromReturn) -gt [decimal]0.000001) {
        throw "Terminal investment differs from g/R at $Id."
    }

    $fixedAssets = $fixed0
    $jvAsset = [decimal]$opening.JV
    $borrowed = $debt0
    $equityRoll = $eq0
    $oldWC = $wc0
    $oldOtherAssets = $program0+$otherLong0-$reserve0+$jvAsset
    $oldReserve = $reserve0
    $pv = [decimal]0
    $maxError = [decimal]0
    $out = foreach ($row in $annuals) {
        $jvAsset += ($row.JV+$row.JVBuy-$row.Payout)
        $fixedAssets += ($row.Capex-$row.DA)
        $otherAssets = $row.Program+$row.OtherLong-$row.Reserve+$jvAsset
        $wcInvestment = $row.WC-$oldWC
        $otherInvestment = $otherAssets-$oldOtherAssets
        $netInvestment = $wcInvestment+$otherInvestment+$row.Capex-$row.DA
        $newDebt = $lambda*$netInvestment
        $coupon = if ($row.Year -le 4) { $firstInterest } else { $s.Refi }
        $interest = $borrowed*$coupon
        $taxes = Model-Tax $row.EBIT $interest $row.Sales $row.Friction $row.NOL
        $earnings = ($row.EBIT+$row.JV)-($interest+$taxes+$row.NCI)
        $ownerCash = $earnings-$netInvestment+$newDebt
        $pv += $ownerCash/(Discount-Divisor $Rate $row.Year)
        $borrowed += $newDebt
        $equityRoll += $earnings-$ownerCash
        $operatingAssets = $fixedAssets+$row.WC+$otherAssets+$opening.Goodwill+$pension0+$leaseNet
        $difference = $operatingAssets-$equityRoll-$borrowed-$minorityCapital
        if ([math]::Abs($difference) -gt $maxError) { $maxError = [math]::Abs($difference) }
        $oldWC = $row.WC
        $oldOtherAssets = $otherAssets
        $resCash = $row.Res+$oldReserve-$row.Reserve
        $oldReserve = $row.Reserve
        [pscustomobject]@{ Year=$row.Year; End=$row.End.ToString('yyyy-MM-dd'); Sales=$row.Sales; EBIT=$row.EBIT
            NI=$earnings; Tax=$taxes; Interest=$interest; Capex=$row.Capex; DA=$row.DA; JV=$row.JV
            WC=$wcInvestment; Other=$otherInvestment; NewDebt=$newDebt; Owner=$ownerCash; NetAssets=$operatingAssets
            Debt=$borrowed; Equity=$equityRoll; Difference=$difference; ResCash=$resCash
            AdjEBITDA=$row.EBIT+$row.DA+$row.SBC+$row.JV+$row.Res
            IssuerFCF=$ownerCash-$newDebt+$row.NCI+$row.SBC+$row.JVBuy }
    }
    if ($maxError -gt [decimal]0.000001) { throw "Balance sheet does not roll for $Id." }
    $endInterest = $borrowed*$s.Refi
    $endTax = Model-Tax $terminalEBIT $endInterest $terminalSales $y10.Friction 0
    $ni11 = $terminalEBIT+$next*$y10.JV-$next*$y10.NCI-$endInterest-$endTax
    $cash11 = $ni11-(1-$lambda)*$terminalInvestment
    $tv = $cash11/($Rate-$g)
    $pvTV = $tv/(Discount-Divisor $Rate 10)
    $rawPS = ($pv+$pvTV+$excess)/$shares
    $shareValue = if ($rawPS -lt 0) { [decimal]0 } else { $rawPS }
    return [pscustomobject]@{ ID=$Id; R=$return; Years=$out; NOPAT11=$nopat; NI11=$ni11
        TerminalCapex=$terminalCapex; NaturalOther=$otherFromBalances; TerminalOther=$terminalOther
        Invest11=$terminalInvestment; Cash11=$cash11; RawTV=$tv; PVAnnual=$pv; PVTV=$pvTV
        RawPerShare=$rawPS; Value=$shareValue; MaxBalanceError=$maxError }
}

function Recovery([decimal]$Rate) {
    $e = $recoveryInputs
    $other = $opening.OtherCurrentAssets+$opening.NoncurrentAssets-$opening.LeaseAsset
    $realized = $e.Cash + $opening.AR*$e.AR + $opening.Inv*$e.Inv + $opening.PPE*$e.PPE +
        $opening.JV*$e.JV + $other*$e.Other + $opening.SaleAssets*$e.Sale
    $claims = $debt0+$opening.AP+$opening.AccruedComp+$e.Process+$e.Rejection-$pension0
    $residual = $realized-$claims
    $raw = $residual/(Discount-Divisor $Rate $e.Years)/$shares
    $value = if ($raw -lt 0) { [decimal]0 } else { $raw }
    return [pscustomobject]@{Realized=$realized; Claims=$claims; Residual=$residual; Raw=$raw; Value=$value}
}

"Decimal check passed=$test; r=$r; share count in millions=$shares; L=$l; book capital=$operatingFunding; excess=$excess"
"FY27 sales=$fy27; adjusted EBITDA proxy=$fy27Adjusted; Q4 annualized sales=14920 and adjusted EBITDA=916"
"FY27 planned restructuring cash=$managementFY27ResCash versus base reserve cash=$reportedFY27ResCashInModel; timing shift to period 1=$reserveTimingChange"
foreach ($y in $history) {
    $core = [decimal]($y.Sales-$y.Cost-$y.SGA-$y.Res)
    $ebit = $core+$y.JV
    $group = $ebit-$y.Finance-$y.Pension-$y.Tax
    $wc = -(Sum-Decimal $y.Movements[0..3])
    "FY$($y.Year) core EBIT=$core; reported EBIT=$ebit; group NI=$group; common NI=$($group-$y.NCI); D&A=$($y.D+$y.A); capex=$($y.Capex); WC investment=$wc; SBC=$($y.SBC); CFO-capex=$($y.CFO-$y.Capex); after minority distributions=$($y.CFO-$y.Capex-$y.NCICash)"
}

$baseWeighted = [decimal]0
$postGateWeighted = [decimal]0
$correctedWeighted = [decimal]0
$probability = [decimal]0
$values = foreach ($case in @('A','B','C','D')) {
    $base = Rebuild $case $r
    $gate = Rebuild $case $r -GatePremium
    $fix = Rebuild $case $r -GatePremium -AccelerateReserve
    $before = $inputs[$case].P
    $baseWeighted += $before*$base.Value
    $postGateWeighted += $before*$gate.Value
    $correctedWeighted += $before*$fix.Value
    $probability += $before
    $below = Rebuild $case ($r-[decimal]0.01) -GatePremium -AccelerateReserve
    $above = Rebuild $case ($r+[decimal]0.01) -GatePremium -AccelerateReserve
    $zero = Rebuild $case $r -GatePremium -AccelerateReserve -NoBorrow
    $freeze = Rebuild $case $r -GatePremium -AccelerateReserve -Hold
    $physicalFreeze = Rebuild $case $r -GatePremium -AccelerateReserve -Hold -NaturalOther
    [pscustomobject]@{Id=$case; Original=$base.Value; AfterR1=$gate.Value; Corrected=$fix.Value; Minus=$below.Value; Plus=$above.Value
        NoBorrow=$zero.Value; Held=$freeze.Value; NaturalHeld=$physicalFreeze.Value
        Base=$base; Fixed=$fix; Freeze=$freeze; NaturalFreeze=$physicalFreeze}
}
$e = Recovery $r
$probability += $recoveryInputs.P
if ($probability -ne 1) { throw "Invalid probability sum $probability." }
$baseWeighted += $recoveryInputs.P*$e.Value
$correctedWeighted += $recoveryInputs.P*$e.Value
foreach ($val in $values) {
    $val | Select-Object Id,Original,AfterR1,Corrected,Minus,Plus,NoBorrow,Held,NaturalHeld | Format-List | Out-String
    $val.Fixed | Select-Object R,NOPAT11,NI11,TerminalCapex,Invest11,Cash11,RawTV,PVAnnual,PVTV,MaxBalanceError | Format-List | Out-String
    "Frozen other investment=$($val.Freeze.TerminalOther) versus physical other investment=$($val.NaturalFreeze.TerminalOther); physical net investment=$($val.NaturalFreeze.Invest11)"
    $first = $val.Fixed.Years[0]
    "P1 old restructuring cash=$($val.Base.Years[0].ResCash); new restructuring cash=$($first.ResCash); after-tax owner cash=$($first.Owner); issuer FCF proxy=$($first.IssuerFCF)"
    $val.Fixed.Years | Format-Table Year,End,
        @{Name='Sales';Expression={[math]::Round($_.Sales,2)}},
        @{Name='EBIT';Expression={[math]::Round($_.EBIT,2)}},
        @{Name='NI';Expression={[math]::Round($_.NI,2)}},
        @{Name='OwnerCF';Expression={[math]::Round($_.Owner,2)}},
        @{Name='NetBorrow';Expression={[math]::Round($_.NewDebt,2)}},
        @{Name='Debt';Expression={[math]::Round($_.Debt,2)}},
        @{Name='NetAssets';Expression={[math]::Round($_.NetAssets,2)}},
        @{Name='Equity';Expression={[math]::Round($_.Equity,2)}} -AutoSize | Out-String -Width 200
}
$e | Format-List | Out-String
"Weighted before=$baseWeighted; after R1=$postGateWeighted; after R2=$correctedWeighted; R1 effect=$($postGateWeighted-$baseWeighted); R2 effect=$($correctedWeighted-$postGateWeighted); sum of probabilities=$probability"

