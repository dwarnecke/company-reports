# Caterpillar Stage 03 model
# All monetary values are USD millions except per-share values.
# Period t is the twelve months ending November 14 in 2027+t-1.
# This script deliberately uses [decimal] arithmetic and repeated multiplication
# for discount factors. It does not use Math.Pow.

$ErrorActionPreference = 'Stop'

# ---------- Constants and reported opening balances ----------
[decimal]$Treasury10Y = 0.0515       # U.S. Treasury, 2026-11-13
[decimal]$ImpliedErp = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$R = $Treasury10Y + $ImpliedErp
[decimal]$Shares = 459.394174
[decimal]$ExcessAssets = 3529
[decimal]$OpeningEquity = 21482
[decimal]$OpeningMpeDebt = 10650
[decimal]$OpeningFpDebt = 34551
[decimal]$OpeningFpAssetsExCash = 45029 - 827
[decimal]$FpFundedShare = $OpeningFpDebt / $OpeningFpAssetsExCash
[decimal]$OpeningInvestedCapital = $OpeningEquity + $OpeningMpeDebt - $ExcessAssets
[decimal]$L = $OpeningMpeDebt / $OpeningInvestedCapital

# Operating-balance-sheet components. These reconcile to opening invested capital.
[decimal]$OpeningRequiredLiquidity = 6000
[decimal]$OpeningNwc = 11223
[decimal]$OpeningNetPpe = 16011
[decimal]$OpeningGoodwillIntangibles = 6314
[decimal]$OpeningOtherNetOperatingAssets = -1847
[decimal]$OpeningFinanceReceivables = 25453
[decimal]$OpeningAssetLinkedFunding = -34551

# Latest-quarter annualized comparators and 2026 guidance.
[decimal]$Q3AnnualRevenue = 20682 * 4
[decimal]$Q3AdjustedOperatingMargin = 0.206
[decimal]$Q3AnnualCapex = (2012 - 1315) * 4
[decimal]$Q3AnnualDa = (1826 - 1211) * 4
[decimal]$GuidanceRevenueMid = 67589 * 1.17
[decimal]$GuidanceCapex = 3300
[decimal]$GuidanceTax = 0.23

# Q3 annualized segment-revenue bases.
[decimal]$BasePe = 8784 * 4
[decimal]$BaseCi = 7983 * 4
[decimal]$BaseRi = 4615 * 4
[decimal]$BaseFp = 1028 * 4

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }

function DecArray([string]$csv) {
    return @($csv.Split(',') | ForEach-Object { D($_.Trim()) })
}

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal]$Pe1, [decimal]$Ci1, [decimal]$Ri1, [decimal]$Fp1,
        [decimal[]]$PeGrowth, [decimal[]]$CiGrowth, [decimal[]]$RiGrowth, [decimal[]]$FpGrowth,
        [decimal[]]$PeMargin, [decimal[]]$CiMargin, [decimal[]]$RiMargin, [decimal[]]$FpMargin,
        [decimal[]]$CorpCostRatio, [decimal[]]$CapexRatio, [decimal[]]$DaRatio,
        [decimal[]]$WcInvestmentRatio, [decimal[]]$LeasedNetRatio,
        [decimal[]]$MpeInterestRate, [decimal]$TerminalGrowth, [int]$PreFadeYear
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        Pe1=$Pe1; Ci1=$Ci1; Ri1=$Ri1; Fp1=$Fp1
        PeGrowth=$PeGrowth; CiGrowth=$CiGrowth; RiGrowth=$RiGrowth; FpGrowth=$FpGrowth
        PeMargin=$PeMargin; CiMargin=$CiMargin; RiMargin=$RiMargin; FpMargin=$FpMargin
        CorpCostRatio=$CorpCostRatio; CapexRatio=$CapexRatio; DaRatio=$DaRatio
        WcInvestmentRatio=$WcInvestmentRatio; LeasedNetRatio=$LeasedNetRatio
        MpeInterestRate=$MpeInterestRate; TerminalGrowth=$TerminalGrowth; PreFadeYear=$PreFadeYear
    }
}

$Outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Power-led expansion' -Probability (D '0.36') `
      -Pe1 39000 -Ci1 31000 -Ri1 18500 -Fp1 4300 `
      -PeGrowth (DecArray '0, .16, .14, .11, .08, .06, .05, .045, .040, .038') `
      -CiGrowth (DecArray '0, .02, .03, .03, .035, .035, .035, .035, .035, .035') `
      -RiGrowth (DecArray '0, .03, .04, .04, .04, .04, .038, .036, .035, .035') `
      -FpGrowth (DecArray '0, .04, .04, .04, .04, .04, .038, .036, .035, .035') `
      -PeMargin (DecArray '.230,.240,.250,.255,.255,.252,.249,.246,.243,.240') `
      -CiMargin (DecArray '.200,.200,.198,.195,.192,.191,.190,.190,.190,.190') `
      -RiMargin (DecArray '.140,.145,.150,.155,.160,.160,.160,.160,.160,.160') `
      -FpMargin (DecArray '.220,.220,.220,.220,.220,.218,.216,.214,.212,.210') `
      -CorpCostRatio (DecArray '.030,.030,.029,.029,.029,.029,.029,.029,.029,.029') `
      -CapexRatio (DecArray '.046,.048,.048,.047,.045,.044,.044,.044,.045,.045') `
      -DaRatio (DecArray '.030,.031,.032,.034,.035,.035,.035,.035,.034,.034') `
      -WcInvestmentRatio (DecArray '.015,.018,.015,.012,.008,.007,.006,.006,.006,.006') `
      -LeasedNetRatio (DecArray '.009,.010,.010,.009,.008,.007,.007,.007,.007,.007') `
      -MpeInterestRate (DecArray '.050,.051,.052,.053,.054,.055,.055,.055,.055,.055') `
      -TerminalGrowth (D '.035') -PreFadeYear 5),

    (New-Outcome -Id 'O2' -Name 'Synchronized buildout' -Probability (D '0.20') `
      -Pe1 39000 -Ci1 33000 -Ri1 20000 -Fp1 4500 `
      -PeGrowth (DecArray '0,.16,.14,.11,.08,.06,.05,.045,.040,.038') `
      -CiGrowth (DecArray '0,.08,.07,.06,.05,.045,.040,.038,.036,.035') `
      -RiGrowth (DecArray '0,.10,.09,.08,.07,.06,.05,.045,.040,.038') `
      -FpGrowth (DecArray '0,.07,.07,.06,.05,.045,.040,.038,.036,.035') `
      -PeMargin (DecArray '.235,.245,.255,.260,.262,.260,.258,.255,.252,.250') `
      -CiMargin (DecArray '.205,.215,.220,.225,.225,.223,.221,.219,.217,.215') `
      -RiMargin (DecArray '.150,.160,.170,.180,.185,.185,.184,.183,.182,.180') `
      -FpMargin (DecArray '.220,.220,.222,.222,.220,.219,.218,.217,.216,.215') `
      -CorpCostRatio (DecArray '.030,.029,.028,.028,.028,.028,.028,.028,.028,.028') `
      -CapexRatio (DecArray '.050,.052,.052,.050,.047,.045,.044,.044,.045,.045') `
      -DaRatio (DecArray '.030,.031,.032,.034,.035,.036,.036,.036,.035,.035') `
      -WcInvestmentRatio (DecArray '.022,.025,.020,.015,.012,.009,.008,.007,.007,.007') `
      -LeasedNetRatio (DecArray '.011,.012,.012,.011,.010,.009,.008,.008,.008,.008') `
      -MpeInterestRate (DecArray '.050,.051,.052,.053,.054,.055,.055,.055,.055,.055') `
      -TerminalGrowth (D '.035') -PreFadeYear 5),

    (New-Outcome -Id 'O3' -Name 'Machine-cycle reset' -Probability (D '0.25') `
      -Pe1 38500 -Ci1 27000 -Ri1 16000 -Fp1 3900 `
      -PeGrowth (DecArray '0,.14,.12,.10,.07,.055,.045,.040,.037,.035') `
      -CiGrowth (DecArray '0,-.08,-.03,.04,.06,.05,.045,.040,.037,.035') `
      -RiGrowth (DecArray '0,-.05,0,.03,.06,.05,.045,.040,.037,.035') `
      -FpGrowth (DecArray '0,-.04,-.02,.02,.04,.04,.04,.038,.036,.035') `
      -PeMargin (DecArray '.210,.215,.225,.235,.242,.245,.242,.238,.234,.230') `
      -CiMargin (DecArray '.110,.075,.085,.120,.155,.175,.182,.184,.185,.185') `
      -RiMargin (DecArray '.080,.050,.060,.090,.125,.145,.152,.154,.155,.155') `
      -FpMargin (DecArray '.150,.100,.110,.150,.180,.200,.205,.207,.208,.208') `
      -CorpCostRatio (DecArray '.032,.035,.035,.033,.031,.030,.029,.029,.029,.029') `
      -CapexRatio (DecArray '.036,.030,.028,.032,.038,.041,.041,.042,.043,.043') `
      -DaRatio (DecArray '.032,.033,.033,.032,.032,.033,.034,.034,.034,.034') `
      -WcInvestmentRatio (DecArray '-.010,-.015,-.005,.005,.008,.006,.005,.005,.005,.005') `
      -LeasedNetRatio (DecArray '.002,-.002,-.002,.003,.006,.006,.006,.007,.007,.007') `
      -MpeInterestRate (DecArray '.055,.060,.060,.058,.057,.056,.055,.055,.055,.055') `
      -TerminalGrowth (D '.033') -PreFadeYear 6),

    (New-Outcome -Id 'O4' -Name 'Capacity overhang' -Probability (D '0.13') `
      -Pe1 34000 -Ci1 30000 -Ri1 18000 -Fp1 4000 `
      -PeGrowth (DecArray '0,-.15,-.10,0,.04,.05,.045,.040,.035,.030') `
      -CiGrowth (DecArray '0,-.05,0,.03,.04,.04,.038,.035,.032,.030') `
      -RiGrowth (DecArray '0,-.03,0,.03,.04,.04,.038,.035,.032,.030') `
      -FpGrowth (DecArray '0,-.04,-.03,0,.03,.035,.035,.033,.031,.030') `
      -PeMargin (DecArray '.150,.030,.020,.070,.120,.160,.180,.190,.195,.198') `
      -CiMargin (DecArray '.160,.100,.095,.120,.145,.160,.170,.176,.180,.182') `
      -RiMargin (DecArray '.100,.060,.060,.080,.110,.135,.145,.150,.153,.155') `
      -FpMargin (DecArray '.160,.100,.080,.120,.160,.190,.200,.203,.205,.205') `
      -CorpCostRatio (DecArray '.040,.050,.052,.045,.040,.036,.033,.031,.030,.030') `
      -CapexRatio (DecArray '.046,.032,.025,.024,.030,.034,.038,.040,.042,.043') `
      -DaRatio (DecArray '.034,.038,.040,.039,.037,.035,.034,.034,.034,.034') `
      -WcInvestmentRatio (DecArray '.005,-.020,-.010,0,.003,.004,.004,.005,.005,.005') `
      -LeasedNetRatio (DecArray '.003,-.005,-.005,0,.003,.004,.005,.006,.006,.006') `
      -MpeInterestRate (DecArray '.060,.070,.070,.068,.065,.062,.060,.058,.056,.055') `
      -TerminalGrowth (D '.030') -PreFadeYear 7),

    (New-Outcome -Id 'O5' -Name 'Aftermarket erosion' -Probability (D '0.05') `
      -Pe1 38000 -Ci1 31000 -Ri1 18000 -Fp1 4200 `
      -PeGrowth (DecArray '0,.12,.10,.08,.06,.05,.04,.035,.030,.025') `
      -CiGrowth (DecArray '0,.035,.035,.035,.032,.030,.028,.027,.026,.025') `
      -RiGrowth (DecArray '0,.04,.04,.038,.035,.032,.030,.028,.026,.025') `
      -FpGrowth (DecArray '0,.03,.03,.03,.03,.028,.027,.026,.025,.025') `
      -PeMargin (DecArray '.220,.220,.215,.205,.195,.188,.182,.178,.174,.174') `
      -CiMargin (DecArray '.180,.178,.174,.168,.162,.157,.153,.150,.147,.147') `
      -RiMargin (DecArray '.130,.128,.125,.120,.116,.112,.109,.106,.103,.103') `
      -FpMargin (DecArray '.200,.198,.195,.190,.185,.180,.175,.170,.165,.165') `
      -CorpCostRatio (DecArray '.032,.032,.032,.033,.033,.034,.034,.035,.035,.035') `
      -CapexRatio (DecArray '.041,.042,.041,.039,.037,.036,.037,.038,.039,.040') `
      -DaRatio (DecArray '.031,.032,.033,.033,.033,.033,.033,.032,.032,.032') `
      -WcInvestmentRatio (DecArray '.012,.010,.008,.006,.005,.004,.004,.004,.005,.005') `
      -LeasedNetRatio (DecArray '.007,.007,.006,.006,.005,.005,.005,.005,.005,.005') `
      -MpeInterestRate (DecArray '.055,.057,.058,.059,.060,.060,.060,.060,.060,.060') `
      -TerminalGrowth (D '.025') -PreFadeYear 5)
)

function Invoke-Model {
    param([pscustomobject]$O, [decimal]$Rate, [bool]$ZeroNetBorrowing=$false, [bool]$HoldPreFade=$false)

    $rows = @()
    [decimal]$pe=$O.Pe1; [decimal]$ci=$O.Ci1; [decimal]$ri=$O.Ri1; [decimal]$fp=$O.Fp1
    [decimal]$debt=$OpeningMpeDebt
    [decimal]$nwc=$OpeningNwc
    [decimal]$netPpe=$OpeningNetPpe
    [decimal]$finRec=$OpeningFinanceReceivables
    [decimal]$assetFunding=-$OpeningAssetLinkedFunding
    [decimal]$ownerIc=$OpeningInvestedCapital-$OpeningMpeDebt
    [decimal]$pv=0
    [decimal]$discountFactor=1
    [decimal]$previousFp=$BaseFp

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $gIndex=$i
            if ($HoldPreFade -and ($i+1 -gt $O.PreFadeYear)) { $gIndex=$O.PreFadeYear-1 }
            $pe=$pe*(1+$O.PeGrowth[$gIndex])
            $ci=$ci*(1+$O.CiGrowth[$gIndex])
            $ri=$ri*(1+$O.RiGrowth[$gIndex])
            $fp=$fp*(1+$O.FpGrowth[$gIndex])
        }
        [decimal]$grossMpe=$pe+$ci+$ri
        [decimal]$otherElim=-.08*$grossMpe
        [decimal]$revenue=$grossMpe+$otherElim+$fp

        $ratioIndex=$i
        if ($HoldPreFade -and ($i+1 -gt $O.PreFadeYear)) { $ratioIndex=$O.PreFadeYear-1 }

        [decimal]$segmentProfit=$pe*$O.PeMargin[$ratioIndex]+$ci*$O.CiMargin[$ratioIndex]+$ri*$O.RiMargin[$ratioIndex]+$fp*$O.FpMargin[$ratioIndex]
        [decimal]$corporateCost=$grossMpe*$O.CorpCostRatio[$ratioIndex]
        [decimal]$operatingProfit=$segmentProfit-$corporateCost
        [decimal]$openingDebt=$debt
        [decimal]$interest=$openingDebt*$O.MpeInterestRate[$ratioIndex]
        [decimal]$pbt=$operatingProfit-$interest
        [decimal]$tax= if ($pbt -gt 0) { $pbt*$GuidanceTax } else { 0 }
        [decimal]$netIncome=$pbt-$tax

        [decimal]$capex=$revenue*$O.CapexRatio[$ratioIndex]
        [decimal]$da=$revenue*$O.DaRatio[$ratioIndex]
        [decimal]$wcInvestment=$revenue*$O.WcInvestmentRatio[$ratioIndex]
        [decimal]$leasedNet=$revenue*$O.LeasedNetRatio[$ratioIndex]
        [decimal]$financeAssetGrowth= if ($previousFp -ne 0) { $finRec*(($fp/$previousFp)-1) } else { 0 }
        [decimal]$linkedFundingGrowth=$financeAssetGrowth*$FpFundedShare
        [decimal]$ownerFinanceGrowth=$financeAssetGrowth-$linkedFundingGrowth
        [decimal]$otherReinvestment=$leasedNet+$ownerFinanceGrowth
        [decimal]$netInvestment=$capex-$da+$wcInvestment+$otherReinvestment
        [decimal]$netBorrowing= if ($ZeroNetBorrowing) { 0 } else { $L*$netInvestment }
        [decimal]$ownerCash=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing

        $debt=$debt+$netBorrowing
        $nwc=$nwc+$wcInvestment
        $netPpe=$netPpe+$capex+$leasedNet-$da
        $finRec=$finRec+$financeAssetGrowth
        $assetFunding=$assetFunding+$linkedFundingGrowth
        $ownerIc=$ownerIc+$netInvestment-$netBorrowing

        $discountFactor=$discountFactor*(1+$Rate)
        [decimal]$pvOwnerCash=$ownerCash/$discountFactor
        $pv=$pv+$pvOwnerCash

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=('{0}-11-14' -f (2027+$i))
            PE=$pe; CI=$ci; RI=$ri; FP=$fp; OtherElim=$otherElim; Revenue=$revenue
            OperatingProfit=$operatingProfit; OperatingMargin=$operatingProfit/$revenue
            OpeningDebt=$openingDebt; Interest=$interest; PBT=$pbt; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; LeasedNet=$leasedNet
            FinanceAssetGrowth=$financeAssetGrowth; LinkedFundingGrowth=$linkedFundingGrowth
            OwnerFinanceGrowth=$ownerFinanceGrowth; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            NWC=$nwc; NetPPE=$netPpe; FinanceReceivables=$finRec; AssetLinkedFunding=$assetFunding
            Debt=$debt; OwnerInvestedCapital=$ownerIc; DiscountFactor=$discountFactor; PV=$pvOwnerCash
        }
        $previousFp=$fp
    }

    $last=$rows[-1]
    [decimal]$terminalCash=$last.OwnerCash*(1+$O.TerminalGrowth)
    [decimal]$terminalValue=$terminalCash/($Rate-$O.TerminalGrowth)
    [decimal]$pvTerminal=$terminalValue/$last.DiscountFactor
    [decimal]$equityValue=$pv+$pvTerminal+$ExcessAssets
    [decimal]$perShare=$equityValue/$Shares

    [decimal]$ownerReinvestment=$last.NetInvestment-$last.NetBorrowing
    [decimal]$reinvestmentRate=if ($last.NetIncome -ne 0) {$ownerReinvestment/$last.NetIncome} else {0}
    [decimal]$impliedReturn=if ($reinvestmentRate -ne 0) {$O.TerminalGrowth/$reinvestmentRate} else {0}
    [decimal]$bsReturn=($rows[-1].NetIncome-$rows[-2].NetIncome)/($rows[-1].OwnerInvestedCapital-$rows[-2].OwnerInvestedCapital)

    return [pscustomobject]@{
        Outcome=$O; Rows=$rows; PVExplicit=$pv; PVTerminal=$pvTerminal; TerminalValue=$terminalValue
        EquityValue=$equityValue; PerShare=$perShare; ReinvestmentRate=$reinvestmentRate
        ImpliedReturn=$impliedReturn; BalanceSheetIncrementalReturn=$bsReturn
    }
}

function Invoke-FundingBreak {
    param([decimal]$Rate)
    # Representative mechanism: funding remains open for six months, then closes.
    # Common owners fund liquidity/collateral support and receive zero recovery.
    [decimal]$receipt1=-1800
    [decimal]$receipt2=-2500
    [decimal]$df1=1+$Rate
    [decimal]$df2=$df1*(1+$Rate)
    [decimal]$pv=$receipt1/$df1+$receipt2/$df2
    [decimal]$unfloored=$pv/$Shares
    [decimal]$floored=if ($unfloored -lt 0) {0} else {$unfloored}
    return [pscustomobject]@{ Receipt1=$receipt1; Receipt2=$receipt2; Recovery=0; PV=$pv; Unfloored=$unfloored; PerShare=$floored }
}

# Sanity test required by the analytical policy.
[decimal]$sanity=(D '.1')+(D '.2')
"Decimal sanity test (0.1 + 0.2): {0}" -f $sanity
"Rate: Treasury {0:P4} + ERP {1:P4} = {2:P4}" -f $Treasury10Y,$ImpliedErp,$R
"Opening invested capital: {0:N3}; L: {1:P6}; FP funded share: {2:P6}" -f $OpeningInvestedCapital,$L,$FpFundedShare
"Opening operating balance check: {0:N3}" -f ($OpeningRequiredLiquidity+$OpeningNwc+$OpeningNetPpe+$OpeningGoodwillIntangibles+$OpeningOtherNetOperatingAssets+$OpeningFinanceReceivables+$OpeningAssetLinkedFunding)
"Q3 annualized revenue {0:N3}; guidance midpoint {1:N3}; capex run-rate {2:N3}; D&A run-rate {3:N3}" -f $Q3AnnualRevenue,$GuidanceRevenueMid,$Q3AnnualCapex,$Q3AnnualDa

$Results=@{}
foreach ($o in $Outcomes) {
    $base=Invoke-Model -O $o -Rate $R
    $zero=Invoke-Model -O $o -Rate $R -ZeroNetBorrowing $true
    $lowRate=Invoke-Model -O $o -Rate ($R-.01)
    $highRate=Invoke-Model -O $o -Rate ($R+.01)
    $hold=Invoke-Model -O $o -Rate $R -HoldPreFade $true
    $Results[$o.Id]=[pscustomobject]@{Base=$base;Zero=$zero;LowRate=$lowRate;HighRate=$highRate;Hold=$hold}

    ""
    "{0} {1}" -f $o.Id,$o.Name
    "Value/share base {0:N4}; zero borrowing {1:N4}; r-100bp {2:N4}; r+100bp {3:N4}; pre-fade hold {4:N4}" -f $base.PerShare,$zero.PerShare,$lowRate.PerShare,$highRate.PerShare,$hold.PerShare
    "PV explicit {0:N3}; PV terminal {1:N3}; terminal reinvestment rate {2:P4}; implied return {3:P4}; BS incremental return {4:P4}" -f $base.PVExplicit,$base.PVTerminal,$base.ReinvestmentRate,$base.ImpliedReturn,$base.BalanceSheetIncrementalReturn
    "Period | End | Revenue | OpProfit | OpMargin | Interest | Tax | NetIncome | D&A | Capex | WCInv | OtherReinv | NetBorrow | OwnerCash | Debt | OwnerIC"
    foreach ($row in $base.Rows) {
        "{0} | {1} | {2:N1} | {3:N1} | {4:P2} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1}" -f $row.Period,$row.EndDate,$row.Revenue,$row.OperatingProfit,$row.OperatingMargin,$row.Interest,$row.Tax,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.Debt,$row.OwnerInvestedCapital
    }
    "Segment schedule: Period | PE | CI | RI | FP | Other/eliminations"
    foreach ($row in $base.Rows) {
        "{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1}" -f $row.Period,$row.PE,$row.CI,$row.RI,$row.FP,$row.OtherElim
    }
    "Operating balance: Period | Required liquidity | NWC | Net PP&E | GW/intangibles | Other net | Finance receivables | Asset funding | Invested capital check"
    foreach ($row in $base.Rows) {
        [decimal]$ic=$OpeningRequiredLiquidity+$row.NWC+$row.NetPPE+$OpeningGoodwillIntangibles+$OpeningOtherNetOperatingAssets+$row.FinanceReceivables-$row.AssetLinkedFunding
        "{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | ({7:N1}) | {8:N1}" -f $row.Period,$OpeningRequiredLiquidity,$row.NWC,$row.NetPPE,$OpeningGoodwillIntangibles,$OpeningOtherNetOperatingAssets,$row.FinanceReceivables,$row.AssetLinkedFunding,$ic
    }
}

$funding=Invoke-FundingBreak -Rate $R
$fundingLow=Invoke-FundingBreak -Rate ($R-.01)
$fundingHigh=Invoke-FundingBreak -Rate ($R+.01)
""
"O6 Funding break"
"Receipt/owner funding Y1 {0:N1}; Y2 {1:N1}; common recovery {2:N1}; PV {3:N1}; unfloored/share {4:N4}; reported/share {5:N4}" -f $funding.Receipt1,$funding.Receipt2,$funding.Recovery,$funding.PV,$funding.Unfloored,$funding.PerShare
"Rate sensitivity: r-100bp unfloored/share {0:N4}, reported {1:N4}; r+100bp unfloored/share {2:N4}, reported {3:N4}" -f $fundingLow.Unfloored,$fundingLow.PerShare,$fundingHigh.Unfloored,$fundingHigh.PerShare

[decimal]$probSum=0
[decimal]$weighted=0
foreach ($o in $Outcomes) { $probSum+=$o.Probability; $weighted+=$o.Probability*$Results[$o.Id].Base.PerShare }
$probSum+=(D '.01')
$weighted+=(D '.01')*$funding.PerShare
"Probability sum: {0:N9}" -f $probSum
"Probability-weighted scenario value/share: {0:N4}" -f $weighted
