# INTU Stage 3 model. Dollar figures are USD millions unless stated otherwise.
# All inputs are explicit so a later stage can edit an assumption and rerun the model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Common constants
[decimal]$Treasury10Y = 0.0488       # U.S. Treasury, 2026-11-09
[decimal]$ImpliedERP = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$LongRunRealGDP = 0.020
[decimal]$LongRunInflation = 0.020
[decimal]$NominalEconomyAnchor = ([decimal]1+$LongRunRealGDP)*([decimal]1+$LongRunInflation)-[decimal]1
[decimal]$Shares = 268.236           # diluted shares, millions
[decimal]$ExcessAssets = 3698        # pro forma valuation-date excess assets
[decimal]$OperatingCash = 3000       # minimum operating cash judgment
[decimal]$Equity = 18992             # 2026-07-31 book common equity
[decimal]$TotalDebtCarrying = 7669
[decimal]$AssetSpecificDebt = 970    # nonrecourse SPV facilities; operating funding
[decimal]$CorporateDebt = $TotalDebtCarrying - $AssetSpecificDebt
[decimal]$ExcessAtJuly31 = 4448      # 4705 cash + 2495 current inv. + 248 LT inv. - 3000 operating cash
[decimal]$StartingInvestedCapital = $Equity + $CorporateDebt - $ExcessAtJuly31
[decimal]$L = $CorporateDebt / $StartingInvestedCapital
[decimal]$OpeningCorporateDebt = $CorporateDebt - 750 # September notes repaid in August 2026
[decimal]$LoanBookGross = 1647        # HFI 1468 + HFS 179
[decimal]$LoanFunding = 970
[decimal]$LoanFundedShare = $LoanFunding / $LoanBookGross
[decimal]$Q2DayFraction = [decimal]8 / [decimal]92
[decimal]$FY27GuidanceRevenue = 23395.5
[decimal]$FY27Q1Guidance = 4303.5
[decimal]$FY26Q2Revenue = 4651
[decimal]$FY26Revenue = 21448
[decimal]$FY27Q2Estimate = $FY27GuidanceRevenue * ($FY26Q2Revenue / $FY26Revenue)
[decimal]$ReplacementFraction = ($FY27Q1Guidance + $Q2DayFraction * $FY27Q2Estimate) / $FY27GuidanceRevenue

# Starting/recast segment revenue and FY2027 guidance midpoints.
$BaseSegment = [ordered]@{ Business = [decimal]11596; Consumer = [decimal]8584; Mailchimp = [decimal]1268 }
$GuideSegment = [ordered]@{ Business = [decimal]13113; Consumer = [decimal]9021.5; Mailchimp = [decimal]1261 }

$PeriodEnds = @('2027-11-08','2028-11-08','2029-11-08','2030-11-08','2031-11-08','2032-11-08','2033-11-08','2034-11-08','2035-11-08','2036-11-08')
$InterestRate = @([decimal]0.0466,0.0480,0.0490,0.0500,0.0510,0.0520,0.0520,0.0520,0.0520,0.0520)

function DArray([string]$s) {
    return ,@($s.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

# Growth is period-over-period. P1 segment revenue is built from FY27 guidance by replacing
# the already elapsed Q1 and first eight Q2 days with the comparable FY28 portions.
$Outcomes = [ordered]@{
    A = [ordered]@{
        Name='Agentic expansion'; Probability=[decimal]0.170; G=[decimal]0.040
        BusinessGrowth=DArray '0,0.17,0.17,0.16,0.155,0.17,0.15,0.13,0.10,0.06'
        ConsumerGrowth=DArray '0,0.095,0.095,0.09,0.085,0.10,0.09,0.08,0.06,0.045'
        MailchimpGrowth=DArray '0,0.05,0.07,0.08,0.08,0.08,0.07,0.06,0.05,0.04'
        OperatingMargin=DArray '0.324,0.335,0.345,0.350,0.355,0.360,0.360,0.355,0.350,0.345'
        TaxRate=DArray '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24'
        DARatio=DArray '0.036,0.034,0.032,0.030,0.028,0.027,0.026,0.025,0.025,0.025'
        CapexRatio=DArray '0.011,0.012,0.013,0.014,0.015,0.015,0.015,0.014,0.013,0.013'
        WCRatio=DArray '0.005,0.006,0.007,0.008,0.008,0.007,0.006,0.005,0.005,0.005'
        OtherRatio=DArray '0.030,0.035,0.040,0.045,0.050,0.055,0.057,0.058,0.058,0.058'
        SBCRatio=DArray '0.086,0.085,0.083,0.080,0.080,0.080,0.080,0.080,0.080,0.080'
        LoanGrowth=DArray '0.15,0.20,0.20,0.18,0.15,0.12,0.10,0.08,0.06,0.05'
        OnlineGrowth=DArray '0.05,0.08,0.09,0.10,0.10,0.09,0.08,0.07,0.06,0.05'
        TTShareChange=DArray '-0.5,-0.5,0,0.5,1,1,1,1,1,1'
        ChannelFlag=@(0,0,1,1,1,1,1,1,1,1); ErosionCause=@(0,0,0,0,0,0,0,0,0,0)
    }
    C = [ordered]@{
        Name='Platform compounding'; Probability=[decimal]0.480; G=[decimal]0.035
        BusinessGrowth=DArray '0,0.12,0.115,0.11,0.10,0.09,0.08,0.085,0.075,0.05'
        ConsumerGrowth=DArray '0,0.06,0.06,0.055,0.05,0.045,0.04,0.06,0.055,0.035'
        MailchimpGrowth=DArray '0,0.01,0.02,0.03,0.03,0.03,0.03,0.03,0.03,0.03'
        OperatingMargin=DArray '0.318,0.325,0.330,0.333,0.335,0.335,0.333,0.330,0.327,0.325'
        TaxRate=DArray '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24'
        DARatio=DArray '0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.027'
        CapexRatio=DArray '0.011,0.011,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012'
        WCRatio=DArray '0.004,0.004,0.005,0.005,0.005,0.005,0.004,0.004,0.004,0.004'
        OtherRatio=DArray '0.022,0.025,0.030,0.035,0.040,0.045,0.050,0.054,0.056,0.0577'
        SBCRatio=DArray '0.086,0.085,0.083,0.080,0.080,0.080,0.080,0.080,0.080,0.080'
        LoanGrowth=DArray '0.10,0.12,0.12,0.10,0.08,0.06,0.05,0.04,0.035,0.035'
        OnlineGrowth=DArray '0.04,0.04,0.05,0.05,0.05,0.045,0.04,0.04,0.035,0.03'
        TTShareChange=DArray '-0.5,-1,-1,-1.5,-1.5,-1.5,-1.5,-1.5,-1.5,-1.5'
        ChannelFlag=@(0,0,0,0,0,0,0,0,0,0); ErosionCause=@(0,0,0,0,0,0,0,0,0,0)
    }
    M = [ordered]@{
        Name='Franchise maturity'; Probability=[decimal]0.270; G=[decimal]0.030
        BusinessGrowth=DArray '0,0.08,0.06,0.05,0.045,0.04,0.038,0.035,0.032,0.03'
        ConsumerGrowth=DArray '0,0.03,0.025,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
        MailchimpGrowth=DArray '0,-0.02,-0.01,0,0.01,0.01,0.01,0.01,0.01,0.01'
        OperatingMargin=DArray '0.315,0.310,0.305,0.300,0.295,0.290,0.285,0.280,0.275,0.270'
        TaxRate=DArray '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24'
        DARatio=DArray '0.036,0.036,0.036,0.035,0.035,0.034,0.033,0.032,0.031,0.030'
        CapexRatio=DArray '0.011,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
        WCRatio=DArray '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'
        OtherRatio=DArray '0.010,0.010,0.012,0.015,0.020,0.025,0.032,0.040,0.047,0.051'
        SBCRatio=DArray '0.086,0.085,0.083,0.080,0.080,0.080,0.080,0.080,0.080,0.080'
        LoanGrowth=DArray '0.05,0,-0.02,-0.03,-0.03,-0.02,0,0.01,0.02,0.02'
        OnlineGrowth=DArray '0.03,0.02,0.02,0.01,0,0,-0.01,0,0.01,0.01'
        TTShareChange=DArray '-1,-2,-2.5,-3,-3.5,-4,-4,-4,-4,-4'
        ChannelFlag=@(0,0,0,0,0,0,0,0,0,0); ErosionCause=@(0,0,0,0,0,0,0,0,0,0)
    }
    E = [ordered]@{
        Name='Open-stack erosion'; Probability=[decimal]0.075; G=[decimal]0.015
        BusinessGrowth=DArray '0,0.02,0,-0.02,-0.01,0,0.005,0.01,0.012,0.015'
        ConsumerGrowth=DArray '0,0.01,-0.02,-0.03,-0.02,-0.01,0,0.005,0.01,0.015'
        MailchimpGrowth=DArray '0,-0.05,-0.08,-0.08,-0.05,-0.03,-0.01,0,0.01,0.015'
        OperatingMargin=DArray '0.295,0.250,0.200,0.150,0.120,0.100,0.100,0.105,0.110,0.115'
        TaxRate=DArray '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24'
        DARatio=DArray '0.036,0.038,0.040,0.042,0.045,0.045,0.043,0.040,0.038,0.035'
        CapexRatio=DArray '0.011,0.010,0.009,0.008,0.008,0.008,0.008,0.008,0.008,0.008'
        WCRatio=DArray '0,-0.005,-0.005,-0.005,-0.003,-0.002,0,0,0,0'
        OtherRatio=DArray '0.020,0.025,0.030,0.035,0.040,0.040,0.040,0.040,0.041,0.042'
        SBCRatio=DArray '0.086,0.087,0.088,0.088,0.085,0.082,0.080,0.080,0.080,0.080'
        LoanGrowth=DArray '0,-0.20,-0.20,-0.15,-0.10,-0.05,0,0,0,0'
        OnlineGrowth=DArray '0.02,-0.02,-0.04,-0.05,-0.05,-0.04,-0.03,-0.02,-0.01,0'
        TTShareChange=DArray '-1,-3,-5,-6,-7,-8,-8,-8,-8,-8'
        ChannelFlag=@(0,0,0,0,0,0,0,0,0,0); ErosionCause=@(0,1,1,1,1,1,1,1,1,1)
    }
}

function Get-P1Segment([decimal]$Guide, [decimal]$NextGrowth) {
    return $Guide * ([decimal]1 + $ReplacementFraction * $NextGrowth)
}

function Get-CAGR([decimal]$Start, [decimal]$End, [int]$Years) {
    if ($Start -le 0 -or $End -le 0) { return [decimal]-1 }
    # Decimal Newton iteration avoids using a binary double in material calculations.
    [decimal]$target = $End / $Start
    [decimal]$x = [decimal]1
    for ($n=0; $n -lt 40; $n++) {
        [decimal]$xp = [decimal]1
        for ($j=1; $j -le ($Years-1); $j++) { $xp *= $x }
        [decimal]$xn = (([decimal]($Years-1) * $x) + ($target / $xp)) / [decimal]$Years
        [decimal]$diff=$xn-$x
        if($diff -lt 0){$diff=-$diff}
        if ($diff -lt [decimal]0.00000000000000000001) { $x=$xn; break }
        $x=$xn
    }
    return $x-[decimal]1
}

function Get-DiscountFactor([decimal]$Rate, [int]$T) {
    [decimal]$f=[decimal]1
    for ($i=1; $i -le $T; $i++) { $f *= ([decimal]1+$Rate) }
    return $f
}

function Build-OperatingOutcome([string]$Id, [System.Collections.IDictionary]$O, [decimal]$DiscountRate=$R, [bool]$NoBorrowing=$false, [bool]$PreFadeTerminal=$false) {
    $rows = New-Object System.Collections.Generic.List[object]
    [decimal]$business=Get-P1Segment $GuideSegment.Business $O.BusinessGrowth[1]
    [decimal]$consumer=Get-P1Segment $GuideSegment.Consumer $O.ConsumerGrowth[1]
    [decimal]$mailchimp=Get-P1Segment $GuideSegment.Mailchimp $O.MailchimpGrowth[1]
    [decimal]$debt=$OpeningCorporateDebt
    [decimal]$ic=$StartingInvestedCapital
    [decimal]$loan=$LoanBookGross
    [decimal]$pv=[decimal]0
    [decimal]$factor=[decimal]1
    [decimal]$priorRevenue=$FY26Revenue
    for ($t=1; $t -le 10; $t++) {
        $i=$t-1
        if ($t -gt 1) {
            $business *= ([decimal]1+$O.BusinessGrowth[$i])
            $consumer *= ([decimal]1+$O.ConsumerGrowth[$i])
            $mailchimp *= ([decimal]1+$O.MailchimpGrowth[$i])
        }
        [decimal]$revenue=$business+$consumer+$mailchimp
        [decimal]$growth=($revenue/$priorRevenue)-[decimal]1
        [decimal]$openingDebt=$debt
        [decimal]$openingIC=$ic
        [decimal]$opIncome=$revenue*$O.OperatingMargin[$i]
        [decimal]$interest=$openingDebt*$InterestRate[$i]
        [decimal]$pretax=$opIncome-$interest
        [decimal]$tax=if($pretax -gt 0){$pretax*$O.TaxRate[$i]}else{[decimal]0}
        [decimal]$netIncome=$pretax-$tax
        [decimal]$da=$revenue*$O.DARatio[$i]
        [decimal]$capex=$revenue*$O.CapexRatio[$i]
        [decimal]$wc=$revenue*$O.WCRatio[$i]
        [decimal]$other=$revenue*$O.OtherRatio[$i]
        [decimal]$netInvestment=$capex-$da+$wc+$other
        [decimal]$netBorrowing=if($NoBorrowing){[decimal]0}else{$L*$netInvestment}
        [decimal]$ownerCash=$netIncome+$da-$capex-$wc-$other+$netBorrowing
        $debt=$openingDebt+$netBorrowing
        $ic=$openingIC+$netInvestment
        $loan *= ([decimal]1+$O.LoanGrowth[$i])
        [decimal]$spv=$loan*$LoanFundedShare
        [decimal]$netLoan=$loan-$spv
        [decimal]$operatingEquity=$ic-$debt
        [decimal]$otherNetOperatingAssets=$ic-$OperatingCash-$netLoan
        $factor *= ([decimal]1+$DiscountRate)
        [decimal]$pvCash=$ownerCash/$factor
        $pv += $pvCash
        $rows.Add([pscustomobject]@{
            P=$t; End=$PeriodEnds[$i]; Business=$business; Consumer=$consumer; Mailchimp=$mailchimp; Revenue=$revenue; Growth=$growth
            OpMargin=$O.OperatingMargin[$i]; OperatingIncome=$opIncome; OperatingExpense=$revenue-$opIncome; SBC=$revenue*$O.SBCRatio[$i]
            Interest=$interest; Pretax=$pretax; Tax=$tax; TaxRate=$O.TaxRate[$i]; NetIncome=$netIncome; DA=$da; Capex=$capex; WC=$wc; Other=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OCFMargin=$ownerCash/$revenue
            OpeningIC=$openingIC; EndingIC=$ic; OpeningDebt=$openingDebt; EndingDebt=$debt; OperatingEquity=$operatingEquity
            OperatingCash=$OperatingCash; GrossLoanBook=$loan; SPVFunding=$spv; NetLoanBook=$netLoan; OtherNetOperatingAssets=$otherNetOperatingAssets
            OnlineGrowth=$O.OnlineGrowth[$i]; TTShareChange=$O.TTShareChange[$i]; ChannelFlag=$O.ChannelFlag[$i]; ErosionCause=$O.ErosionCause[$i]
            DiscountFactor=$factor; PVCash=$pvCash
        })
        $priorRevenue=$revenue
    }
    $last=$rows[9]
    $ratioIndex=if($PreFadeTerminal){6}else{9} # P7 ratios for the requested pre-fade sensitivity
    [decimal]$termRevenue=$last.Revenue*([decimal]1+$O.G)
    [decimal]$termOpIncome=$termRevenue*$O.OperatingMargin[$ratioIndex]
    [decimal]$termInterest=$last.EndingDebt*$InterestRate[9]
    [decimal]$termPretax=$termOpIncome-$termInterest
    [decimal]$termTax=if($termPretax -gt 0){$termPretax*$O.TaxRate[$ratioIndex]}else{[decimal]0}
    [decimal]$termNI=$termPretax-$termTax
    [decimal]$termDA=$termRevenue*$O.DARatio[$ratioIndex]
    [decimal]$termCapex=$termRevenue*$O.CapexRatio[$ratioIndex]
    [decimal]$termWC=$termRevenue*$O.WCRatio[$ratioIndex]
    [decimal]$termOther=$termRevenue*$O.OtherRatio[$ratioIndex]
    [decimal]$termNetInvestment=$termCapex-$termDA+$termWC+$termOther
    [decimal]$termNetBorrowing=if($NoBorrowing){[decimal]0}else{$L*$termNetInvestment}
    [decimal]$termOCF=$termNI+$termDA-$termCapex-$termWC-$termOther+$termNetBorrowing
    [decimal]$tv=$termOCF/($DiscountRate-$O.G)
    [decimal]$pvTV=$tv/$last.DiscountFactor
    [decimal]$unfloored=($pv+$pvTV+$ExcessAssets)/$Shares
    [decimal]$value=if($unfloored -lt 0){[decimal]0}else{$unfloored}
    [decimal]$termNOPAT=$termOpIncome*([decimal]1-$O.TaxRate[$ratioIndex])
    [decimal]$p10NOPAT=$last.OperatingIncome*([decimal]1-$O.TaxRate[9])
    [decimal]$reinvestmentRate=$termNetInvestment/$p10NOPAT
    [decimal]$impliedRONIC=$O.G/$reinvestmentRate
    [decimal]$bsMarginalRONIC=($termNOPAT-$p10NOPAT)/$termNetInvestment
    [decimal]$accountingROIC=$p10NOPAT/(($rows[8].EndingIC+$last.EndingIC)/[decimal]2)
    return [pscustomobject]@{
        Id=$Id; Name=$O.Name; Probability=$O.Probability; Rows=$rows; PVExplicit=$pv; TV=$tv; PVTV=$pvTV; Unfloored=$unfloored; Value=$value
        TermRevenue=$termRevenue; TermOpMargin=$O.OperatingMargin[$ratioIndex]; TermDA=$termDA; TermCapex=$termCapex; TermWC=$termWC; TermOther=$termOther
        TermNetInvestment=$termNetInvestment; TermNetBorrowing=$termNetBorrowing; TermOCF=$termOCF; G=$O.G; ReinvestmentRate=$reinvestmentRate
        ImpliedRONIC=$impliedRONIC; BSMarginalRONIC=$bsMarginalRONIC; AccountingROIC=$accountingROIC
    }
}

function Build-Tests([string]$Id, $M) {
    $tests=New-Object System.Collections.Generic.List[object]
    [bool]$aSegmentByP5=$false; [bool]$aOnline=$false; [bool]$cOnline=$false
    for($t=1;$t -le 10;$t++){
        $i=$t-1; $row=$M.Rows[$i]
        [decimal]$threeYearGrowth=[decimal]0
        [decimal]$businessCAGR=[decimal]0
        [decimal]$consumerCAGR=[decimal]0
        if($t -ge 3){
            $startRevenue=if($t -eq 3){$FY26Revenue}else{$M.Rows[$i-3].Revenue}
            $startBusiness=if($t -eq 3){$BaseSegment.Business}else{$M.Rows[$i-3].Business}
            $startConsumer=if($t -eq 3){$BaseSegment.Consumer}else{$M.Rows[$i-3].Consumer}
            $threeYearGrowth=Get-CAGR $startRevenue $row.Revenue 3
            $businessCAGR=Get-CAGR $startBusiness $row.Business 3
            $consumerCAGR=Get-CAGR $startConsumer $row.Consumer 3
        }
        if($t -le 5 -and $t -ge 3 -and $businessCAGR -gt [decimal]0.15 -and $consumerCAGR -gt [decimal]0.08){$aSegmentByP5=$true}
        if($t -ge 2 -and $row.OnlineGrowth -ge [decimal]0.08 -and $M.Rows[$i-1].OnlineGrowth -ge [decimal]0.08){$aOnline=$true}
        if($t -le 5 -and $t -ge 2 -and $row.OnlineGrowth -ge [decimal]0.04 -and $M.Rows[$i-1].OnlineGrowth -ge [decimal]0.04){$cOnline=$true}
        [bool]$onlineDecline2=$t -ge 2 -and $row.OnlineGrowth -lt 0 -and $M.Rows[$i-1].OnlineGrowth -lt 0
        [bool]$shareLossPersistent=$t -ge 5 -and $row.TTShareChange -le [decimal]-5 -and $M.Rows[$i-1].TTShareChange -le [decimal]-5 -and $M.Rows[$i-2].TTShareChange -le [decimal]-5
        [bool]$lowCAGR=$t -ge 3 -and $threeYearGrowth -le [decimal]0.03
        [bool]$lowOCF2=$t -ge 2 -and $row.OCFMargin -le [decimal]0.14 -and $M.Rows[$i-1].OCFMargin -le [decimal]0.14
        [bool]$eQuant=$onlineDecline2 -or $shareLossPersistent -or $lowCAGR -or $lowOCF2
        [bool]$ePass=($t -eq 5 -or $t -eq 10) -and $row.ErosionCause -eq 1 -and $eQuant
        [decimal]$lateGrowth=[decimal]0; [decimal]$lateOCF=[decimal]0
        if($t -eq 10){
            $lateGrowth=(($M.Rows[5].Growth+$M.Rows[6].Growth+$M.Rows[7].Growth+$M.Rows[8].Growth+$M.Rows[9].Growth)/[decimal]5)
            $lateOCF=(($M.Rows[5].OCFMargin+$M.Rows[6].OCFMargin+$M.Rows[7].OCFMargin+$M.Rows[8].OCFMargin+$M.Rows[9].OCFMargin)/[decimal]5)
        }
        [bool]$aPass=$t -eq 10 -and -not $ePass -and $aSegmentByP5 -and $aOnline -and $row.ChannelFlag -eq 1 -and $lateGrowth -ge [decimal]0.10 -and $lateOCF -ge [decimal]0.21
        [decimal]$p3p5CAGR=if($t -ge 5){Get-CAGR $M.Rows[1].Revenue $M.Rows[4].Revenue 3}else{[decimal]0}
        [decimal]$p8p10Growth=if($t -eq 10){($M.Rows[7].Growth+$M.Rows[8].Growth+$M.Rows[9].Growth)/[decimal]3}else{[decimal]0}
        [decimal]$p8p10OCF=if($t -eq 10){($M.Rows[7].OCFMargin+$M.Rows[8].OCFMargin+$M.Rows[9].OCFMargin)/[decimal]3}else{[decimal]0}
        [bool]$cEarly=$t -ge 5 -and $cOnline -and $M.Rows[4].TTShareChange -ge [decimal]-2 -and $p3p5CAGR -ge [decimal]0.07
        [bool]$cPass=$t -eq 10 -and -not $ePass -and -not $aPass -and $cEarly -and $p8p10Growth -ge [decimal]0.06 -and $p8p10OCF -ge [decimal]0.18
        [bool]$mPass=$t -eq 10 -and -not $ePass -and -not $aPass -and -not $cPass
        $tests.Add([pscustomobject]@{P=$t;End=$row.End;Business3Y=$businessCAGR;Consumer3Y=$consumerCAGR;Online=$row.OnlineGrowth;TTShare=$row.TTShareChange;Channel=$row.ChannelFlag;Growth3Y=$threeYearGrowth;OCF=$row.OCFMargin;EQuant=[int]$eQuant;EPass=[int]$ePass;LateGrowth=$lateGrowth;LateOCF=$lateOCF;APass=[int]$aPass;P3P5=$p3p5CAGR;P8P10Growth=$p8p10Growth;P8P10OCF=$p8p10OCF;CPass=[int]$cPass;MPass=[int]$mPass})
    }
    return $tests
}

function Build-Distress([decimal]$DiscountRate=$R) {
    # Restructuring mechanism: P1 operating receipt, P2 run-off loss, P3 restructuring payment;
    # no later common receipt and zero common recovery. Excess assets are consumed by the loss path.
    [decimal]$p1Revenue=Get-P1Segment $FY27GuidanceRevenue ([decimal]-0.10)
    [decimal]$p1Op=$p1Revenue*[decimal]0.27
    [decimal]$p1Interest=$OpeningCorporateDebt*[decimal]0.0466
    [decimal]$p1NI=($p1Op-$p1Interest)*([decimal]1-[decimal]0.24)
    [decimal]$p1DA=$p1Revenue*[decimal]0.036
    [decimal]$p1Capex=$p1Revenue*[decimal]0.010
    [decimal]$p1WC=$p1Revenue*[decimal]0.020
    [decimal]$p1Other=$p1Revenue*[decimal]0.030
    [decimal]$p1OCF=$p1NI+$p1DA-$p1Capex-$p1WC-$p1Other
    [decimal]$p2Revenue=$p1Revenue*[decimal]0.70
    [decimal]$p2Op=$p2Revenue*[decimal]-0.15
    [decimal]$p2Interest=$OpeningCorporateDebt*[decimal]0.070
    [decimal]$p2NI=$p2Op-$p2Interest
    [decimal]$p2DA=$p2Revenue*[decimal]0.05
    [decimal]$p2Capex=$p2Revenue*[decimal]0.005
    [decimal]$p2WC=$p2Revenue*[decimal]-0.05
    [decimal]$p2Other=$p2Revenue*[decimal]0.15
    [decimal]$p2DebtPay=[decimal]-500
    [decimal]$p2OCF=$p2NI+$p2DA-$p2Capex-$p2WC-$p2Other+$p2DebtPay
    [decimal]$p3OCF=[decimal]-6000
    [decimal]$f1=Get-DiscountFactor $DiscountRate 1
    [decimal]$f2=Get-DiscountFactor $DiscountRate 2
    [decimal]$f3=Get-DiscountFactor $DiscountRate 3
    [decimal]$pv=$p1OCF/$f1+$p2OCF/$f2+$p3OCF/$f3
    [decimal]$unfloored=($pv+$ExcessAssets)/$Shares
    [decimal]$value=if($unfloored -lt 0){[decimal]0}else{$unfloored}
    $rows=@(
        [pscustomobject]@{P=1;End=$PeriodEnds[0];Revenue=$p1Revenue;OpMargin=[decimal]0.27;OperatingIncome=$p1Op;Interest=$p1Interest;Tax=($p1Op-$p1Interest)*[decimal]0.24;NetIncome=$p1NI;DA=$p1DA;Capex=$p1Capex;WC=$p1WC;Other=$p1Other;NetBorrowing=[decimal]0;OwnerCash=$p1OCF;Distress=0},
        [pscustomobject]@{P=2;End=$PeriodEnds[1];Revenue=$p2Revenue;OpMargin=[decimal]-0.15;OperatingIncome=$p2Op;Interest=$p2Interest;Tax=[decimal]0;NetIncome=$p2NI;DA=$p2DA;Capex=$p2Capex;WC=$p2WC;Other=$p2Other;NetBorrowing=$p2DebtPay;OwnerCash=$p2OCF;Distress=0},
        [pscustomobject]@{P=3;End=$PeriodEnds[2];Revenue=[decimal]0;OpMargin=[decimal]0;OperatingIncome=[decimal]0;Interest=[decimal]0;Tax=[decimal]0;NetIncome=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]6000;NetBorrowing=[decimal]0;OwnerCash=$p3OCF;Distress=1}
    )
    return [pscustomobject]@{Id='D';Name='Funding failure';Probability=[decimal]0.005;Rows=$rows;PVExplicit=$pv;PVTV=[decimal]0;TV=[decimal]0;Unfloored=$unfloored;Value=$value}
}

$Models=[ordered]@{}
$NoBorrow=[ordered]@{}
$RateLow=[ordered]@{}
$RateHigh=[ordered]@{}
$PreFade=[ordered]@{}
foreach($id in @('A','C','M','E')){
    $Models[$id]=Build-OperatingOutcome $id $Outcomes[$id]
    $NoBorrow[$id]=Build-OperatingOutcome $id $Outcomes[$id] $R $true
    $RateLow[$id]=Build-OperatingOutcome $id $Outcomes[$id] ($R-[decimal]0.01)
    $RateHigh[$id]=Build-OperatingOutcome $id $Outcomes[$id] ($R+[decimal]0.01)
    $PreFade[$id]=Build-OperatingOutcome $id $Outcomes[$id] $R $false $true
}
$Models.D=Build-Distress
$NoBorrow.D=$Models.D
$RateLow.D=Build-Distress ($R-[decimal]0.01)
$RateHigh.D=Build-Distress ($R+[decimal]0.01)

# Assertions: probability partition, rate construction, and scenario classification.
[decimal]$prob=0
foreach($id in @('A','C','M','E','D')){$prob += $Models[$id].Probability}
if($prob -ne [decimal]1){throw "Probabilities do not sum to one: $prob"}
if($R -ne [decimal]0.0929){throw "Rate error: $R"}
$ExpectedClass=@{A='APass';C='CPass';M='MPass';E='EPass'}
foreach($id in @('A','C','M','E')){
    $test=Build-Tests $id $Models[$id]
    $Models[$id] | Add-Member Tests $test
    $pass=($test | Measure-Object -Property $ExpectedClass[$id] -Sum).Sum
    if($pass -lt 1){throw "Outcome $id does not satisfy its own partition test"}
}

[decimal]$weighted=0
foreach($id in @('A','C','M','E','D')){$weighted += $Models[$id].Probability*$Models[$id].Value}

"CONSTANTS"
"Treasury=$Treasury10Y ERP=$ImpliedERP r=$R nominalEconomyAnchor=$NominalEconomyAnchor shares=$Shares excess=$ExcessAssets corporateDebt=$CorporateDebt investedCapital=$StartingInvestedCapital L=$L loanFundedShare=$LoanFundedShare replacementFraction=$ReplacementFraction"
"ProbabilitySum=$prob WeightedValue=$weighted"
foreach($id in @('A','C','M','E')){
    $m=$Models[$id]
    "`nOUTCOME $id $($m.Name)"
    "Value=$($m.Value) NoBorrow=$($NoBorrow[$id].Value) RateLow=$($RateLow[$id].Value) RateHigh=$($RateHigh[$id].Value) PreFade=$($PreFade[$id].Value) PVExplicit=$($m.PVExplicit) PVTV=$($m.PVTV)"
    "Terminal: g=$($m.G) Revenue=$($m.TermRevenue) Margin=$($m.TermOpMargin) DA=$($m.TermDA) Capex=$($m.TermCapex) WC=$($m.TermWC) Other=$($m.TermOther) NetInv=$($m.TermNetInvestment) OCF=$($m.TermOCF) ReinvRate=$($m.ReinvestmentRate) RONIC=$($m.ImpliedRONIC) BSRONIC=$($m.BSMarginalRONIC) AccountingROIC=$($m.AccountingROIC)"
    $m.Rows | Select-Object P,End,Business,Consumer,Mailchimp,Revenue,Growth,OpMargin,OperatingIncome,Interest,Tax,NetIncome,DA,Capex,WC,Other,NetInvestment,NetBorrowing,OwnerCash,OCFMargin,EndingIC,EndingDebt,GrossLoanBook,SPVFunding,OperatingEquity | Format-Table -AutoSize | Out-String -Width 320
    "TESTS"
    $m.Tests | Format-Table -AutoSize | Out-String -Width 320
}
"`nOUTCOME D Funding failure"
"Value=$($Models.D.Value) Unfloored=$($Models.D.Unfloored) RateLow=$($RateLow.D.Value) RateHigh=$($RateHigh.D.Value) PVExplicit=$($Models.D.PVExplicit)"
$Models.D.Rows | Format-Table -AutoSize | Out-String -Width 260
