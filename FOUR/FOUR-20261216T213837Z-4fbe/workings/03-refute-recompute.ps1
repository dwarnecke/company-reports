[CmdletBinding()]
param([switch] $Export)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, except volume USD billions and rates as decimal fractions or basis points.
# Independent inputs from filings and the declared scenario drivers, with forecast output files
# used only for after-the-fact comparison.
$valuationDate = [datetime]'2026-12-16'
$r = [decimal]0.0484 + [decimal]0.0462
$growth = [decimal]0.035
$taxRate = [decimal]0.26
$openingDebtGross = [decimal]5539
$openingCash = [decimal]1242
$operatingCash = [decimal]200
$nonoperatingSecurities = [decimal]8
$balanceSheetEquity = [decimal]1575
$redeemableMinority = [decimal]5
$couponNoteFace = [decimal]633
$noteCouponRate = [decimal]0.005
$loanDebt = $openingDebtGross - $couponNoteFace
$capitalAtSeptember = $openingDebtGross + $balanceSheetEquity + $redeemableMinority - $openingCash + $operatingCash
$leverageShare = $openingDebtGross / $capitalAtSeptember
$finalLeverageShare = $openingDebtGross / ($capitalAtSeptember-$nonoperatingSecurities)
$preferredMM = [decimal]10.253296
$prefPrincipal = $preferredMM * 100
$preferredCashQuarter = $prefPrincipal * [decimal]0.06 / 4
$commonMM = [decimal]74.943944 + [decimal]2.897424
$commonDilutedMM = $commonMM + $preferredMM * [decimal]1.2224
$cashToDate = [decimal]110
$paramountPrice = [decimal]143
$paramountEarnout = [decimal]75
$freeCash = $openingCash + $cashToDate - $paramountPrice - $preferredCashQuarter - $couponNoteFace - $operatingCash
$capexMultiplier = [decimal]1
$spreadPressure = [decimal]-1.5
$stockCompRate = [decimal]0.037
$refundBasket = [decimal]1.022
$refundCommission = [decimal]0.995
$softwarePrice = [decimal]1.008
$initialReportedBalances = @{
    Receivables=[decimal]740; Prepaids=[decimal]127; SettlementNet=[decimal]10
    Payable=[decimal]648; Accrued=[decimal]270; OtherLiab=[decimal]37
    Plant=[decimal]307; InHouse=[decimal]178; CAC=[decimal]109
    Bought=[decimal]2681; Goodwill=[decimal]2862; TaxAsset=[decimal]589; TaxLiab=[decimal]458
    OtherAssets=[decimal]78; BuildingRoa=[decimal]55; RentLiab=[decimal]57; TRA=[decimal]227
    Earn=[decimal]90; Debt=$loanDebt; Shields=[decimal]58
}
$normalizedAcquiredAmort = @(223,208,197,191,176,159,142,127,115,104)
$baselineInterest = @(303,306,308,304,299)
$existingTraPayments = @(23,25,26,26,25,24,22,20,19,17)
$paymentVolumeCycle = @(1,1,.93,.98,1,1,1,1,.9955,.991)
$paymentRevenueCycle = @(1,1,.91,.98,1,1,1,1,.9945,.989)
$refundCycle = @(1,1,.09,.52,.88,1,1,1,.9245,.849)
$softwareCycle = @(1,1,.97,.99,1,1,1,1,.998,.996)
$incrementalFraud = @(0,0,1.60,.60,0,0,0,0,.11,.22)
$networkRenewalRate = @(0,0,0,0,0,0,.009,.022,.036,.052)
$lateCalendar = [decimal]15 / 92
$forwardCalendar = [decimal]350 / 365
$periodOneQ4 = @{Volume=67; NetworkBps=103; NetProcessing=404; Refunds=125; Subscription=105; BoughtDA=57}
$creditLimit = [decimal]5.4

$cases = [ordered]@{
    A = @{
        Name='Embedded Core'; Probability=[decimal]0.50
        FY27Volume=277; FY27Fee=102; FY27Spread=61.5; FY27Tfs=507; FY27Sub=445
        Sites=@(0,.061,.063,.061,.056,.052,.046,.038,.030,.021)
        Attach=@(0,.065,.065,.060,.055,.045,.040,.027,.013,.004)
        Fees=@(102,100,98,95,92,89,86,83,80,79)
        NetSpread=@(61.5,61,61,60,59,58,57,57,56,56)
        RefundTrips=@(0,.033,.033,.030,.029,.027,.025,.024,.022,.020)
        RefundValidation=@(0,.030,.029,.025,.022,.020,.016,.013,.009,.003)
        RefundPolicy=@(1,1,1,1,1,1,1,1,1,1)
        SoftwareAttach=@(0,.014,.014,.012,.011,.009,.009,.008,.006,.002)
        ResidsStart=.168; ResidsP8=.163; ResidsEnd=.165
        OverheadStart=.177; OverheadP8=.147; OverheadEnd=.151
        StableInterest=.063; CreditCap=4.50; ReinvestDebtCap=.45
        DealRatio=.014; ScaleReinvestment=1; NciRatio=.021; Moat=$true
    }
    B = @{
        Name='Global Cross-Sell'; Probability=[decimal]0.25
        FY27Volume=292; FY27Fee=102; FY27Spread=62.5; FY27Tfs=521; FY27Sub=459
        Sites=@(0,.054,.055,.060,.063,.067,.059,.048,.033,.018)
        Attach=@(0,.050,.058,.056,.061,.075,.065,.047,.026,.008)
        Fees=@(102,100,98,96,94,91,88,86,84,83)
        NetSpread=@(62.5,63,62,62,61,60,60,59,58,58)
        RefundTrips=@(0,.039,.038,.035,.033,.030,.028,.026,.023,.022)
        RefundValidation=@(0,.058,.051,.044,.038,.030,.021,.017,.010,.004)
        RefundPolicy=@(1,1,1,1,1,1,1,1,1,1)
        SoftwareAttach=@(0,.032,.028,.023,.023,.019,.018,.013,.010,.003)
        ResidsStart=.170; ResidsP8=.151; ResidsEnd=.154
        OverheadStart=.180; OverheadP8=.131; OverheadEnd=.137
        StableInterest=.060; CreditCap=4.50; ReinvestDebtCap=.45
        DealRatio=.025; ScaleReinvestment=1.10; NciRatio=.021; Moat=$true
    }
    C = @{
        Name='Open Routing'; Probability=[decimal]0.15
        FY27Volume=263; FY27Fee=100; FY27Spread=59; FY27Tfs=497; FY27Sub=435
        Sites=@(0,.042,.040,.038,.036,.032,.029,.025,.021,.017)
        Attach=@(0,.026,.024,.024,.022,.018,.016,.014,.010,.006)
        Fees=@(100,97,95,92,89,86,83,80,77,75)
        NetSpread=@(59,56,54,52,50,49,48,47,47,46)
        RefundTrips=@(0,.026,.025,.023,.022,.021,.020,.020,.019,.019)
        RefundValidation=@(0,.016,.015,.014,.011,.010,.009,.006,.004,.003)
        RefundPolicy=@(1,1,1,1,1,1,1,1,1,1)
        SoftwareAttach=@(0,.000,.000,.002,.003,.003,.003,.004,.003,.001)
        ResidsStart=.175; ResidsP8=.189; ResidsEnd=.187
        OverheadStart=.184; OverheadP8=.169; OverheadEnd=.166
        StableInterest=.078; CreditCap=4.00; ReinvestDebtCap=.22
        DealRatio=.005; ScaleReinvestment=.91; NciRatio=.021; Moat=$false
    }
    D = @{
        Name='Refund Bypass'; Probability=[decimal]0.07
        FY27Volume=274; FY27Fee=102; FY27Spread=61.0; FY27Tfs=502; FY27Sub=441
        Sites=@(0,.061,.061,.060,.054,.049,.043,.037,.027,.021)
        Attach=@(0,.059,.061,.055,.049,.043,.035,.023,.010,.004)
        Fees=@(102,100,98,95,92,89,86,83,80,79)
        NetSpread=@(61,60,60,59,58,58,57,56,56,56)
        RefundTrips=@(0,.029,.028,.027,.026,.025,.023,.022,.021,.020)
        RefundValidation=@(0,.018,.016,.013,.012,.010,.008,.006,.004,.003)
        RefundPolicy=@(1,.85,.62,.42,.30,.26,.226,.214,.208,.205)
        SoftwareAttach=@(0,.006,.006,.005,.005,.005,.005,.005,.004,.002)
        ResidsStart=.172; ResidsP8=.165; ResidsEnd=.168
        OverheadStart=.182; OverheadP8=.151; OverheadEnd=.155
        StableInterest=.069; CreditCap=4.15; ReinvestDebtCap=.30
        DealRatio=.009; ScaleReinvestment=.95; NciRatio=.017; Moat=$true
    }
    E = @{ Name='Creditor Restructuring'; Probability=[decimal]0.03 }
}
$periodTargets = @{ A=@(7400,10800); B=@(9200,15400); C=@(5700,6900); D=@(6800,9600) }


function Get-CostStep {
    param([decimal]$Start,[decimal]$At8,[decimal]$At10,[int]$Year)
    if ($Year -gt 8) { return ($At8 + ($At10-$At8)*($Year-8)/2) }
    return ($Start + ($At8-$Start)*($Year-1)/7)
}

function Invoke-Audit {
    param([decimal]$Rate,[int]$Stage,[string]$Stress = 'None')
    $runs = [ordered]@{}
    $weighted = [decimal]0
    foreach ($id in $cases.Keys) {
        $driver = $cases[$id]
        if ($id -eq 'E') {
            $liquidationPreference = $prefPrincipal
            $recoveryShareCount = $commonMM
            $recoveryPeriod = 0
            if ($Stage -ge 4) {
                # The middle-case 2032 maturity event is after mandatory conversion.
                $liquidationPreference = [decimal]0
                $recoveryShareCount = $commonDilutedMM
                $recoveryPeriod = 6
            }
            $recovery = [decimal]550 * [decimal]5.5 + 350 - 175 - $loanDebt - 100 - $liquidationPreference
            $recoveryDiscount = [decimal]1
            for ($period=1; $period -le $recoveryPeriod; $period++) { $recoveryDiscount *= 1+$Rate }
            $unflooredRecovery = $recovery/$recoveryShareCount/$recoveryDiscount
            $runs[$id] = [pscustomobject]@{ ID=$id; Name=$driver.Name; Probability=$driver.Probability;
                Value=[math]::Max([decimal]0,$unflooredRecovery); Unfloored=$unflooredRecovery;
                EventUnflooredPerShare=$recovery/$recoveryShareCount; Recovery=$recovery; RecoveryPeriod=$recoveryPeriod }
            continue
        }

        $fundamentalR = $Rate
        if ($Stage -lt 3 -and $driver.Moat) { $fundamentalR = [decimal]0.125 }
        $bs = $initialReportedBalances.Clone()
        $fundingShare = $leverageShare
        $excessForCase = $freeCash
        if ($Stage -ge 7) {
            # These securities are separately valued and have no forecast operating income.
            $bs.OtherAssets -= $nonoperatingSecurities
            $excessForCase += $nonoperatingSecurities
            $fundingShare = $finalLeverageShare
        }
        if ($Stage -ge 2) {
            # Current and noncurrent acquisition consideration already sits in the filing's
            # accrued and other liabilities. Present it only in the separate earnout ledger.
            $bs.Accrued -= [decimal]6
            $bs.OtherLiab -= [decimal]9
            if ($Stage -ge 5) { $bs.Accrued -= [decimal]10 }
        }
        $priorWC = $bs.Receivables+$bs.Prepaids+$bs.SettlementNet-$bs.Payable-$bs.Accrued
        $stableNetOther = $operatingCash + $bs.OtherAssets + $bs.BuildingRoa - $bs.TaxLiab - $bs.OtherLiab - $bs.RentLiab
        $bs.Equity = $stableNetOther + $priorWC + $bs.Plant + $bs.InHouse + $bs.CAC + $bs.Bought +
            $bs.Goodwill + $bs.TaxAsset - $bs.TRA - $bs.Earn - $bs.Debt
        $openEquity = $bs.Equity
        $allRows = [System.Collections.Generic.List[object]]::new()
        $pvOfOwners = [decimal]0
        $disc = [decimal]1
        $processed = $periodOneQ4.Volume*$lateCalendar + $driver.FY27Volume*$forwardCalendar
        $initialNetwork = $periodOneQ4.Volume*$periodOneQ4.NetworkBps*$lateCalendar/10 +
            [decimal]$driver.FY27Volume*$driver.FY27Fee*$forwardCalendar/10
        $initialMerchant = $periodOneQ4.NetProcessing*$lateCalendar +
            [decimal]$driver.FY27Volume*$driver.FY27Spread*$forwardCalendar/10
        $forecastRefunds = $periodOneQ4.Refunds*$lateCalendar+$driver.FY27Tfs*$forwardCalendar
        $fy27Subscription = [decimal]$driver.FY27Sub
        if ($Stage -ge 6 -and $id -in 'A','D') {
            # The disclosed flat opening run rate applies to the continuing embedded scenario
            # and its surviving payments operation in the refund-bypass scenario.
            $fy27Subscription = [decimal]420
        }
        $forecastSoftware = $periodOneQ4.Subscription*$lateCalendar+$fy27Subscription*$forwardCalendar
        $peakRatios = $null
        $previousGross = [decimal]3735 + $periodOneQ4.Volume*$periodOneQ4.NetworkBps/[decimal]10 +
            $periodOneQ4.NetProcessing+$periodOneQ4.Refunds+$periodOneQ4.Subscription

        for ($p=1; $p -le 10; $p++) {
            $i = $p - 1
            $disc *= 1+$Rate
            if ($p -eq 1) {
                $networkPerBillion = $initialNetwork/$processed
                $retentionPerBillion = $initialMerchant/$processed
            } else {
                $merchantSpend = [decimal]1.038
                if ($p -ge 9) { $merchantSpend = [decimal]1.033 }
                $locationFactor = 1+[decimal]$driver.Sites[$i]
                $processed = $processed * $locationFactor * $merchantSpend * (1+[decimal]$driver.Attach[$i])
                $networkPerBillion = [decimal]$driver.Fees[$i]/10
                $retentionPerBillion = ([decimal]$driver.NetSpread[$i]+$spreadPressure*$p/10)/10
                $forecastRefunds = $forecastRefunds * (1+[decimal]$driver.RefundTrips[$i]) *
                    (1+[decimal]$driver.RefundValidation[$i]) * $refundBasket * $refundCommission
                $forecastSoftware = $forecastSoftware * $locationFactor *
                    (1+[decimal]$driver.SoftwareAttach[$i]) * $softwarePrice
            }
            $volume = $processed*[decimal]$paymentVolumeCycle[$i]
            $pay = $processed*$retentionPerBillion*[decimal]$paymentRevenueCycle[$i]
            $network = $processed*$networkPerBillion*[decimal]$paymentRevenueCycle[$i]
            $eligibleRefunds = $forecastRefunds*[decimal]$driver.RefundPolicy[$i]
            $refunds = $eligibleRefunds*[decimal]$refundCycle[$i]
            $software = $forecastSoftware*[decimal]$softwareCycle[$i]
            $receipts = $pay+$refunds+$software
            $sales = $receipts+$network

            $partner = $pay*(Get-CostStep $driver.ResidsStart $driver.ResidsP8 $driver.ResidsEnd $p)
            $fraud = $volume*([decimal]1.75+[decimal]$incrementalFraud[$i])/10
            $support = $pay*[decimal]0.137
            $refundFacilities = $eligibleRefunds*[decimal]0.255
            if ($id -eq 'D' -and $p -in 2,3,4,5) { $refundFacilities += $forecastRefunds*[decimal]0.065 }
            if ($p -in 3,4) { $refundFacilities *= [decimal]0.90 }
            $refundCosts = $refunds*[decimal]0.33+$refundFacilities
            $softwareCosts = $software*[decimal]0.55+$forecastSoftware*[decimal]0.085
            $shared = $receipts*(Get-CostStep $driver.OverheadStart $driver.OverheadP8 $driver.OverheadEnd $p)
            if ($p -in 3,4) { $shared += ($processed-$volume)*$retentionPerBillion*[decimal]0.12 }
            $dealSpend = $receipts*[decimal]$driver.DealRatio
            $integration = $dealSpend*[decimal]0.80
            $sbc = $stockCompRate*$receipts
            $cashMargin = $receipts-$partner-$fraud-$support-$refundCosts-$softwareCosts-$shared-$integration-$sbc
            $capitalScale = [decimal]$driver.ScaleReinvestment*$capexMultiplier
            $hardware = (($processed*$networkPerBillion*[decimal]0.038+$forecastSoftware*[decimal]0.09)*
                ([decimal]0.60+[decimal]0.40*[decimal]$paymentVolumeCycle[$i]) +
                $eligibleRefunds*[decimal]0.024*([decimal]0.60+[decimal]0.40*[decimal]$refundCycle[$i]))*$capitalScale
            $code = ($pay*[decimal]0.060+$software*[decimal]0.060+$eligibleRefunds*[decimal]0.030)*$capitalScale
            $customer = ($processed*$retentionPerBillion*[decimal]0.042+$software*[decimal]0.020)*$capitalScale
            $renewal = $receipts*[decimal]$networkRenewalRate[$i]*$capitalScale
            $hardwareDA = $bs.Plant*[decimal]0.27+$hardware*[decimal]0.09
            $softwareDA = $bs.InHouse*[decimal]0.36+$code*[decimal]0.14
            $merchantDA = $bs.CAC*[decimal]0.28+$customer*[decimal]0.045
            $oldAcquiredDA = [decimal]$normalizedAcquiredAmort[$i]+10
            if ($p -eq 1) { $oldAcquiredDA = $oldAcquiredDA*$forwardCalendar + $periodOneQ4.BoughtDA*$lateCalendar }
            if ($id -eq 'D' -and $p -ge 4) { $oldAcquiredDA -= [decimal]30 }
            $boughtDA = [math]::Min($oldAcquiredDA + $dealSpend*[decimal]0.16,$bs.Bought+$dealSpend*[decimal]0.55)
            $da = $hardwareDA+$softwareDA+$merchantDA+$boughtDA
            $ebit = $cashMargin - $da

            $recv = $pay*[decimal]0.155+$refunds*[decimal]0.79+$software*[decimal]0.13
            if ($p -in 4,5) { $recv += $refunds*[decimal]0.085 }
            $prepaid = $receipts*[decimal]0.052
            $settlement = $volume*[decimal]0.047
            $merchantPayable = $network*[decimal]0.246
            $operatingAccrued = $receipts*[decimal]0.102
            $wc = $recv+$prepaid+$settlement-$merchantPayable-$operatingAccrued
            if ($Stress -eq 'Fade' -and $p -gt 8) {
                $ebit = $sales*$peakRatios.EBIT
                $da = $sales*$peakRatios.DA
                $hardwareDA = $da*$peakRatios.PlantDA
                $softwareDA = $da*$peakRatios.CodeDA
                $merchantDA = $da*$peakRatios.CustomerDA
                $boughtDA = $da-$hardwareDA-$softwareDA-$merchantDA
                $hardware = $sales*$peakRatios.Hardware
                $code = $sales*$peakRatios.Code
                $targetWC = $sales*$peakRatios.Working
                $recv += $targetWC-$wc
                $wc = $targetWC
            }
            $deltaWC = $wc-$priorWC
            $capex = $hardware+$code
            $other = $customer+$dealSpend+$renewal
            $need = $capex+$other+$deltaWC-$da

            $interest = $bs.Debt*[decimal]$driver.StableInterest
            if ($p -le 5) { $interest = $bs.Debt*[decimal]$baselineInterest[$i]/$loanDebt }
            if ($Stage -ge 1 -and $p -eq 1) { $interest += ([decimal]632.5)*$noteCouponRate }
            $preTax = $ebit-$interest
            $bookTax = [math]::Max([decimal]0,$preTax*$taxRate)
            $cashTaxTop = [math]::Max([decimal]0,($preTax+$boughtDA*[decimal]0.70)*$taxRate)
            $offset = [math]::Min($bs.Shields,[math]::Min([decimal]14,$cashTaxTop*[decimal]0.26))
            $bs.Shields -= $offset
            $cashTax = $cashTaxTop - $offset
            $minority = $refunds*[decimal]$driver.NciRatio
            $preferred = [decimal]0
            if ($p -eq 1) { $preferred = 4*$preferredCashQuarter }
            if ($p -eq 2) { $preferred = 2*$preferredCashQuarter }
            $commonBook = $preTax-$bookTax-$minority-$preferred
            $commonCash = $preTax-$cashTax-$minority-$preferred
            $traPayment = [math]::Min([decimal]$existingTraPayments[$i],$bs.TRA)
            if ($p -lt 10 -and $cashTax -lt $traPayment) { $traPayment = $cashTax }
            $earnoutPay = [decimal]0
            if ($p -eq 1) {
                $earnoutPay = [decimal]15
                if ($Stage -ge 2) { $earnoutPay = [decimal]6 }
            }
            if ($p -eq 2) {
                $earnoutPay = $paramountEarnout*[decimal]0.40
                if ($Stage -ge 2) { $earnoutPay += [decimal]9 }
            }
            if ($p -eq 3) { $earnoutPay = $paramountEarnout*[decimal]0.60 }

            $newDebt = $need*$fundingShare
            $lenderCashEarnings = $ebit+$da+$integration
            if ($newDebt -gt 0) {
                $capacity = [math]::Max([decimal]0,$lenderCashEarnings*$creditLimit-$bs.Debt)
                $newDebt = [math]::Min($newDebt,[math]::Min($capacity,$need*[decimal]$driver.ReinvestDebtCap))
                if ($Stress -eq 'NoBorrow') { $newDebt = [decimal]0 }
            }
            if ($p -in 6,7) {
                $newDebt = [math]::Min($newDebt,$lenderCashEarnings*[decimal]$driver.CreditCap-$bs.Debt)
            }
            $newDebt = [math]::Max($newDebt,-$bs.Debt)
            $ownerFCF = $commonCash+$da-$capex-$deltaWC-$other+$newDebt-$traPayment-$earnoutPay
            $pvOfOwners += $ownerFCF/$disc

            $writeOff = [decimal]0
            if ($id -eq 'D' -and $p -eq 4) { $writeOff = [decimal]650 }
            $bs.Plant += $hardware-$hardwareDA
            $bs.InHouse += $code+$renewal-$softwareDA
            $bs.CAC += $customer-$merchantDA
            $bs.Bought += $dealSpend*[decimal]0.55-$boughtDA
            $bs.Goodwill += $dealSpend*[decimal]0.45-$writeOff
            $bs.TaxAsset += $cashTax-$bookTax
            $debtBefore = $bs.Debt
            $bs.Debt += $newDebt
            $bs.TRA -= $traPayment
            $bs.Earn -= $earnoutPay
            $bs.Equity += $commonBook-$ownerFCF-$writeOff
            $assets = $operatingCash+$recv+$prepaid+$settlement+$bs.Plant+$bs.InHouse+$bs.CAC+
                $bs.Bought+$bs.Goodwill+$bs.TaxAsset+$bs.OtherAssets+$bs.BuildingRoa
            $opLiab = $merchantPayable+$operatingAccrued+$bs.TaxLiab+$bs.OtherLiab+$bs.RentLiab
            $residual = $assets-$opLiab-$bs.TRA-$bs.Earn-$bs.Debt-$bs.Equity
            if ([math]::Abs($residual) -gt [decimal]0.0000001) { throw "Balance failed at $id/$p" }
            if ($p -eq 8) {
                $peakRatios = @{ EBIT=$ebit/$sales; DA=$da/$sales; PlantDA=$hardwareDA/$da;
                    CodeDA=$softwareDA/$da; CustomerDA=$merchantDA/$da; Hardware=$hardware/$sales;
                    Code=$code/$sales; Working=$wc/$sales }
            }
            $allRows.Add([pscustomobject][ordered]@{ ID=$id; Period=$p; End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd')
                Volume=$volume; Payments=$pay+$network; NetPayments=$pay; Network=$network; TFS=$refunds
                Software=$software; Gross=$sales; EconomicRevenue=$receipts; GrossGrowth=$sales/$previousGross-1
                Partner=$partner; Fraud=$fraud; Support=$support; RefundCosts=$refundCosts; SoftwareCosts=$softwareCosts
                Shared=$shared; Integration=$integration; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$sales; DandA=$da;
                NoteAmort=$boughtDA; Interest=$interest; BookTax=$bookTax; CashTax=$cashTax; NCI=$minority;
                PrefDiv=$preferred; BookCommon=$commonBook; CashCommon=$commonCash; TRA=$traPayment; Earnout=$earnoutPay;
                ClaimAdjustedCommon=$commonCash-$traPayment-$earnoutPay; Capex=$capex; WCChange=$deltaWC; Other=$other;
                NetInvestment=$need; DebtOpen=$debtBefore; NewDebt=$newDebt; OwnerCash=$ownerFCF; PV=$ownerFCF/$disc;
                Receivables=$recv; Prepaids=$prepaid; Settlement=$settlement; Payable=$merchantPayable; Accrued=$operatingAccrued;
                WorkingCapital=$wc; Assets=$assets; OperLiab=$opLiab; TRAClosing=$bs.TRA; EarnClosing=$bs.Earn;
                Claims=$bs.TRA+$bs.Earn; DebtClosing=$bs.Debt; Equity=$bs.Equity; BalanceError=$residual })
            $previousGross = $sales
            $priorWC = $wc
        }
        $p10 = $allRows[9]
        $terminalSales = $p10.Gross*(1+$growth)
        $terminalEbit = $p10.EBIT*(1+$growth)
        $terminalNop = $terminalEbit*(1-$taxRate)
        $terminalInterest = $p10.DebtClosing*[decimal]$driver.StableInterest
        $terminalCashTax = [math]::Max([decimal]0,($terminalEbit-$terminalInterest+
            $p10.NoteAmort*(1+$growth)*[decimal]0.70)*$taxRate)
        $terminalMinority = $p10.NCI*(1+$growth)
        $terminalCommon = $terminalEbit-$terminalInterest-$terminalCashTax-$terminalMinority
        $terminalInvestment = $terminalNop*$growth/$fundamentalR
        if ($Stress -eq 'Fade') {
            $terminalInvestment = ($peakRatios.Hardware+$peakRatios.Code+$p10.Other/$p10.Gross-$peakRatios.DA)*
                $terminalSales+$p10.Gross*$growth*$peakRatios.Working
        }
        $newTermDebt = [math]::Min($terminalInvestment*$fundingShare,$terminalInvestment*[decimal]$driver.ReinvestDebtCap)
        $newTermDebt = [math]::Min($newTermDebt,$p10.DebtClosing*$growth)
        if ($Stress -eq 'NoBorrow') { $newTermDebt = [math]::Min([decimal]0,$newTermDebt) }
        $nextOwnerCash = $terminalCommon-$terminalInvestment+$newTermDebt
        $terminalValue = $nextOwnerCash/($Rate-$growth)
        $terminalPV = $terminalValue/$disc
        $priorityPV = $p10.Claims/$disc
        $equityValue = $pvOfOwners+$terminalPV+$excessForCase-$priorityPV
        $perShare = [math]::Max([decimal]0,$equityValue/$commonDilutedMM)
        $weighted += $perShare*$driver.Probability
        $runs[$id] = [pscustomobject][ordered]@{ ID=$id; Name=$driver.Name; Probability=$driver.Probability;
            Value=$perShare; Unfloored=$equityValue/$commonDilutedMM; P1Gross=$allRows[0].Gross; P5Gross=$allRows[4].Gross;
            P10Gross=$p10.Gross; P10Growth=$p10.GrossGrowth; P5Gap=$allRows[4].Gross/[decimal]$periodTargets[$id][0]-1;
            P10Gap=$p10.Gross/[decimal]$periodTargets[$id][1]-1; P10Margin=$p10.Margin; R=$fundamentalR; ReinvestmentRate=$growth/$fundamentalR;
            TerminalSales=$terminalSales; TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalCashTax=$terminalCashTax;
            TerminalNCI=$terminalMinority; TerminalCommon=$terminalCommon; TerminalNOPAT=$terminalNop; TerminalInvestment=$terminalInvestment;
            TerminalBorrowing=$newTermDebt; TerminalOwner=$nextOwnerCash; TerminalValue=$terminalValue; PVTerminal=$terminalPV;
            PVExplicit=$pvOfOwners; PVClaims=$priorityPV; EquityValue=$equityValue; OpenBookEquity=$openEquity; Rows=$allRows.ToArray() }
    }
    return [pscustomobject]@{Stage=$Stage; Weighted=$weighted; Results=$runs}
}

$known = [decimal]121
foreach ($iteration in 1..2) { $known /= [decimal]1.10 }
if ($known -ne 100) { throw 'Known decimal discount test failed' }
$prior = Invoke-Audit $r 0
$coupon = Invoke-Audit $r 1
$claims = Invoke-Audit $r 2
$moat = Invoke-Audit $r 3
$recovery = Invoke-Audit $r 4
$preferred = Invoke-Audit $r 5
$subscription = Invoke-Audit $r 6
$final = Invoke-Audit $r 7
$lower = Invoke-Audit ($r-[decimal]0.01) 7
$higher = Invoke-Audit ($r+[decimal]0.01) 7
$noNew = Invoke-Audit $r 7 'NoBorrow'
$fade = Invoke-Audit $r 7 'Fade'
$oldLower = Invoke-Audit ($r-[decimal]0.01) 0
$oldHigher = Invoke-Audit ($r+[decimal]0.01) 0
$oldNoNew = Invoke-Audit $r 0 'NoBorrow'
$oldFade = Invoke-Audit $r 0 'Fade'
$oldReported = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values-final.csv')
$oldSens = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities-final.csv')
$oldRows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules-final.csv')
$maximumVariance = [decimal]0
$maximumFinalBalanceError = [decimal]0
$officialWeighted = [decimal]0
$printedWeighted = [decimal]0
$probabilitySum = [decimal]0
$log = foreach ($id in $cases.Keys) {
    $model = $oldReported | Where-Object ID -eq $id
    $oldStress = $oldSens | Where-Object ID -eq $id
    $start = $prior.Results[$id]
    $finish = $final.Results[$id]
    if ([math]::Abs($start.Value-[decimal]$model.Value) -gt [decimal]0.000000001) { throw "Value failed for $id" }
    if ([math]::Abs($start.Unfloored-[decimal]$model.Unfloored) -gt [decimal]0.000000001) { throw "Unfloored failed for $id" }
    $stressPairs = @(
        @($oldLower.Results[$id].Value,[decimal]$oldStress.RateMinus),
        @($oldHigher.Results[$id].Value,[decimal]$oldStress.RatePlus),
        @($oldNoNew.Results[$id].Value,[decimal]$oldStress.NoBorrow),
        @($oldFade.Results[$id].Value,[decimal]$oldStress.PreFade)
    )
    foreach ($sp in $stressPairs) {
        if ([math]::Abs($sp[0]-$sp[1]) -gt [decimal]0.000000001) { throw "Reported stress failed for $id" }
    }
    if ($id -ne 'E') {
        $compare = $oldRows | Where-Object ID -eq $id
        $fields = @{Gross='Gross'; EBIT='OperatingProfit'; DandA='DA'; Capex='Capex'; WCChange='WCInvestment';
                    Other='OtherReinvestment'; CashCommon='NormalizedCommon'; NewDebt='NetBorrowing';
                    OwnerCash='FCFE'; PV='PV'; Assets='OperatingAssets'; OperLiab='OperatingLiabilities';
                    DebtClosing='DebtClose'; Equity='EquityClose'}
        for ($i=0;$i -lt 10;$i++) {
            foreach ($key in $fields.Keys) {
                $field = $fields[$key]
                $distance = [math]::Abs($start.Rows[$i].$key-[decimal]$compare[$i].$field)
                $maximumVariance = [math]::Max($maximumVariance,$distance)
                if ($distance -gt [decimal]0.0000001) { throw "Result did not reproduce at $id/$($i+1)/$key ($distance)" }
            }
            $maximumFinalBalanceError = [math]::Max($maximumFinalBalanceError,[math]::Abs($finish.Rows[$i].BalanceError))
        }
        foreach ($value in @($start,$finish)) {
            if ([math]::Abs($value.TerminalInvestment-$growth/$value.R*$value.TerminalNOPAT) -gt [decimal]0.000000001) {
                throw "Terminal investment failed for $id"
            }
        }
    }
    $p = $finish.Probability
    $probabilitySum += $p
    if ($p -ge [decimal]0.10 -and ($p % [decimal]0.05) -ne 0) { throw "Probability increment failed for $id" }
    if ($p -lt [decimal]0.10 -and ($p % [decimal]0.01) -ne 0) { throw "Probability increment failed for $id" }
    $officialWeighted += $finish.Value*$p
    $printedWeighted += [math]::Round($finish.Value,2,[MidpointRounding]::AwayFromZero)*$p
    [pscustomobject][ordered]@{ ID=$id; Name=$finish.Name; Probability=$p; Prior=$start.Value;
        AfterF1=$coupon.Results[$id].Value; AfterF2=$claims.Results[$id].Value; AfterF3=$moat.Results[$id].Value; AfterF4=$recovery.Results[$id].Value; AfterF5=$preferred.Results[$id].Value; AfterF6=$subscription.Results[$id].Value; AfterF7=$finish.Value; OldUnfloored=$start.Unfloored; FinalUnfloored=$finish.Unfloored;
        Minus=$lower.Results[$id].Value; Plus=$higher.Results[$id].Value;
        NoBorrow=$noNew.Results[$id].Value; PreFade=$fade.Results[$id].Value }
}
if ([math]::Abs($probabilitySum-1) -gt [decimal]0.000000001) {throw 'Probability add-up failed'}
Write-Output ('Published fair value from displayed outcomes = {0:F2}' -f $printedWeighted)
Write-Output ('Known test 121 discounted twice at 10% = {0}' -f $known)
Write-Output "r=$r shares=$commonDilutedMM cash=$freeCash excessAfter=$($freeCash+$nonoperatingSecurities) L=$leverageShare finalL=$finalLeverageShare maxOriginalRowVariance=$maximumVariance maxFinalBalanceDifference=$maximumFinalBalanceError"
Write-Output "Stage weighted: Prior=$($prior.Weighted), F1=$($coupon.Weighted), F2=$($claims.Weighted), F3=$($moat.Weighted), F4=$($recovery.Weighted), F5=$($preferred.Weighted), F6=$($subscription.Weighted), F7=$officialWeighted, printed-weighted=$printedWeighted"
foreach ($entry in $log) {
    Write-Output ('{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2}' -f
        $entry.ID,$entry.Prior,$entry.AfterF1,$entry.AfterF2,$entry.AfterF3,$entry.AfterF5,$entry.AfterF6,$entry.AfterF7,$entry.Minus,$entry.Plus,$entry.NoBorrow,$entry.PreFade)
}
if ($Export) {
    $log | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-change-log.csv')
    $allFinal = foreach ($id in 'A','B','C','D') { $final.Results[$id].Rows }
    $allFinal | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
    $summaryFields = @('ID','Name','Probability','Value','Unfloored','P1Gross','P5Gross','P10Gross','P10Growth',
        'P5Gap','P10Gap','P10Margin','R','ReinvestmentRate','TerminalSales','TerminalEbit','TerminalInterest',
        'TerminalCashTax','TerminalNCI','TerminalCommon','TerminalNOPAT','TerminalInvestment','TerminalBorrowing',
        'TerminalOwner','TerminalValue','PVTerminal','PVExplicit','PVClaims','EquityValue','OpenBookEquity',
        'EventUnflooredPerShare','Recovery','RecoveryPeriod')
    $preferred.Results.Values | Select-Object -Property $summaryFields |
        Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-before-outside-forecast-revision.csv')
    $subscription.Results.Values | Select-Object -Property $summaryFields |
        Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-before-securities-reclass.csv')
    $final.Results.Values | Select-Object -Property $summaryFields |
        Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values-final.csv')
}






