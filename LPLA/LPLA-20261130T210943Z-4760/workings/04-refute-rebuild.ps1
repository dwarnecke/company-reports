$ErrorActionPreference = 'Stop'

# USD millions and millions of common shares. Decimals throughout.
# FY2025 Form 10-K, income and cash-flow statements; September 2026 Form 10-Q, same statements.
# Column order: FY2025, nine months to September 2026, nine months to September 2025.
$history = [ordered]@{
    Revenue=16989.479D,15469.087D,12057.009D
    Pretax=1149.507D,1485.214D,751.946D
    Interest=403.406D,307.628D,297.793D
    Tax=286.483D,392.988D,189.641D
    PropertyDA=393.434D,332.843D,288.309D
    IntangibleDA=236.578D,210.960D,154.330D
    Capex=570.376D,594.897D,398.695D
    CapitalizedInterest=6.826D,8.369D,4.509D
    SBC=79.362D,68.693D,58.979D
    LoanFunding=1751.748D,761.403D,1565.992D
    Forgiveness=430.787D,435.975D,295.429D
    AcquisitionCash=1787.592D,336.295D,1730.077D
    ContingentCash=47.395D,29.438D,34.895D
    OtherInvestments=29.070D,20.164D,0D
    SaleOtherInvestments=7.271D,0.400D,0D
    CFO=-411.404D,989.498D,-1196.415D
}
# Signed cash-flow working-capital lines, excluding advisor loans.
$wcChanges = @(
    ,@(-175.845D,7.487D,-270.373D,11.640D,-413.296D,409.085D,21.292D,23.187D,161.291D,-617.789D,-3.019D)
    ,@(-316.180D,-39.818D,-129.082D,-61.709D,-130.288D,-51.369D,66.535D,41.418D,-59.182D,238.904D,-6.824D)
    ,@(-144.383D,-2.881D,-136.921D,-111.473D,-238.013D,97.378D,66.500D,17.028D,110.802D,-688.300D,-1.007D)
)

$asOf = [datetime]'2026-11-30'
$r = 0.0493D + 0.0441D # Treasury November 30, 2026; Damodaran November 1, 2026
$basic = 77.868413D
$diluted = $basic + 0.310D
$cash = 1059.019D
$corporateCash = 562.759D
$minimumCash = 450D
$declaredDividendPerShare = 0.30D
$dividendCash = $declaredDividendPerShare * $basic
$bookDebt = 7802.917D
$bookEquity = 5812.318D
$faceDebt = 7836D + 411D + 750D - 743.6D
$excessBefore = $corporateCash - $minimumCash
$bookIC = $bookDebt + $bookEquity - $excessBefore
$debtFraction = $bookDebt / $bookIC
$strippedIncome = $excessBefore * 0.0493D
$tax = 0.26D
$credit = 2.4D
# September assets less related liabilities, retaining the published opening balance proxy.
$working = 1694.088D + 1119.673D + 110.715D + 1323.879D + 155.287D - 2256.906D - 217.055D - 403.041D - 782.312D
$fixedNet = $cash - $excessBefore + 149.970D + 2424.558D - 2596.071D
$startingLoans = 3979.817D
$startingPpe = 1681.641D
$startingIntangible = 3472.226D
$startingGoodwill = 2699.747D

# Filed maturities and coupons. Residual revolver after note issuance from November 424B5, S-24.
# The Term Loan A and revolver use last filed floating rates until their modeled replacement.
$contracts = @(
    ,@(1020D,0.05151D,'2028-12-05')
    ,@(500D,0.057D,'2027-05-20')
    ,@(400D,0.04625D,'2027-11-15')
    ,@(500D,0.049D,'2028-04-03')
    ,@(750D,0.0675D,'2028-11-17')
    ,@(900D,0.04D,'2029-03-15')
    ,@(750D,0.052D,'2030-03-15')
    ,@(500D,0.0515D,'2030-06-15')
    ,@(400D,0.04375D,'2031-05-15')
    ,@(500D,0.06D,'2034-05-20')
    ,@(500D,0.0565D,'2035-03-15')
    ,@(500D,0.0575D,'2035-06-15')
    ,@(283.4D,0.05299D,'2029-05-20')
    ,@(750D,0.0585D,'2029-11-16')
)

# One third of the model's Q4 forecast and eleven months of the 2027 drivers.
$dec = 1D / 3D
$next = 11D / 12D
$q4RevenueBySource = 2990D,1270D,490D,417D,(215D+82D+47.4D+20D-$strippedIncome/4D)
$q4Costs = 3770.1D,52D,565D,95D,160D,22.5D,130D,71.413D
$fy26Core = 1583.5D + 565D
$yearEndAssets = 1590000D,1010000D,56500D,32.75D
$legacyAmort = 281.914D,280.217D,273.858D,271.381D,245D,245D,245D,245D,245D,245D
$ordinaryRelationshipShare = 0.65D
$life = 14D
$ownedTurnover = 0.10D
$ownedYield = 0.21D
$ownCost = 0.36D

# Individually transcribed model anchors from the model deliverable. P1/P2/P5/P10.
# Units: percentages, except Ancillary in thousands per advisor and the four yields in basis points.
$scenarios = [ordered]@{
    A=@{
        P=0.55D; G=0.035D; R=0.12D; Conversion=50D
        Adv=10D,9D,6.5D,3.9D; Broker=3.4D,3.5D,3.2D,3D; Sweep=5.5D,4.5D,3.9D,3.5D; Advisor=3D,4D,3.2D,2D
        AdvFee=74D,73.9D,73.3D,72.6D; BrokerFee=50.2D,50D,49.5D,49D; CashFee=354D,340D,327D,320D; Sponsor=6.57D,6.58D,6.38D,6.20D
        Ancillary=44D,45D,46D,50D; Payout=88.4D,88.3D,88.35D,88.5D; GA=5.42D,5D,4D,3.2D; Clearing=0.95D,0.93D,0.90D,0.92D
        Promo=1.80D,1.70D,1.55D,1.50D; SBC=0.425D,0.425D,0.425D,0.425D; LoanAmort=2.80D,2.65D,2.4D,2.25D; Loan=1.4D,1.3D,1D,0.7D
        Capex=3.95D,3.6D,3.2D,3.05D; Dep=2.30D,2.36D,2.42D,2.45D; WC=7.8D,7.8D,7.5D,7.4D; Deals=1.30D,1.30D,1.40D,1.75D
        Owned=0D,0D,0D,0D; DebtRate=5.85D,5.85D,5.85D,5.85D
    }
    B=@{
        P=0.20D; G=0.0325D; R=0.12D; Conversion=50D
        Adv=9.7D,9D,6.2D,3.7D; Broker=3.5D,3.5D,3.1D,2.7D; Sweep=6.5D,7.1D,4.8D,3.6D; Advisor=3.2D,3.8D,3.1D,1.8D
        AdvFee=73.9D,73.7D,73.1D,72.4D; BrokerFee=50D,49.8D,49.3D,48.8D; CashFee=328D,268D,243D,240D; Sponsor=6.54D,6.50D,6.30D,6.14D
        Ancillary=44D,45D,46D,50D; Payout=88.4D,88.4D,88.45D,88.55D; GA=7.3D,5D,3.8D,3D; Clearing=0.96D,0.95D,0.93D,0.93D
        Promo=1.90D,1.80D,1.60D,1.55D; SBC=0.425D,0.425D,0.425D,0.425D; LoanAmort=2.85D,2.80D,2.57D,2.40D; Loan=1.4D,1.3D,1D,0.7D
        Capex=4.05D,3.70D,3.30D,3.10D; Dep=2.33D,2.40D,2.45D,2.45D; WC=8.0D,8.0D,7.7D,7.5D; Deals=1.10D,1.10D,1.15D,1.35D
        Owned=0D,0D,0D,0D; DebtRate=5.85D,5.85D,5.85D,5.85D
    }
    C=@{
        P=0.15D; G=0.025D; R=0D; Conversion=70D
        Adv=6.8D,5.3D,4.4D,3.1D; Broker=2.1D,1.6D,1.1D,1.3D; Sweep=2.8D,2D,1.9D,2.4D; Advisor=1.4D,0.8D,0.6D,0.9D
        AdvFee=73.4D,72.6D,71.2D,69.9D; BrokerFee=49.9D,49.4D,48.6D,47.8D; CashFee=348D,339D,326D,315D; Sponsor=6.42D,6.32D,6.06D,5.96D
        Ancillary=43.5D,44D,45D,48D; Payout=88.7D,89.2D,89.8D,90D; GA=9.2D,4.8D,2.9D,2.3D; Clearing=0.97D,0.98D,0.98D,0.97D
        Promo=1.90D,1.90D,1.80D,1.70D; SBC=0.430D,0.430D,0.430D,0.430D; LoanAmort=2.95D,3.10D,3.15D,3D; Loan=1.7D,1.6D,1.2D,0.7D
        Capex=4.10D,3.80D,3.50D,3.20D; Dep=2.35D,2.42D,2.52D,2.55D; WC=8.3D,8.3D,8.0D,7.7D; Deals=1.10D,1.0D,0.90D,0.85D
        Owned=0D,0D,0D,0D; DebtRate=5.85D,6.25D,6.75D,6.75D
    }
    D=@{
        P=0.08D; G=0.035D; R=0.12D; Conversion=50D
        Adv=10D,9.2D,7D,3.9D; Broker=3.5D,3.6D,3.2D,2.9D; Sweep=5.6D,4.7D,3.9D,3.5D; Advisor=3.1D,4.1D,3.2D,2D
        AdvFee=74D,73.9D,73.4D,72.7D; BrokerFee=50.2D,50D,49.5D,49D; CashFee=354D,340D,327D,320D; Sponsor=6.57D,6.58D,6.38D,6.20D
        Ancillary=44D,45D,46D,50D; Payout=88.4D,88.3D,88.2D,88.3D; GA=6.1D,5.2D,4.1D,3.3D; Clearing=0.95D,0.93D,0.90D,0.92D
        Promo=1.80D,1.70D,1.55D,1.50D; SBC=0.425D,0.425D,0.425D,0.425D; LoanAmort=2.85D,2.70D,2.50D,2.35D; Loan=1.5D,1.4D,1D,0.7D
        Capex=4.10D,3.80D,3.40D,3.15D; Dep=2.33D,2.40D,2.48D,2.50D; WC=7.9D,7.9D,7.6D,7.4D; Deals=1.30D,1.30D,1.20D,1.30D
        Owned=1.50D,2.10D,2.20D,1.90D; DebtRate=5.85D,5.85D,5.85D,5.85D
    }
}
$pDefault = 0.02D
# Raymond James FY2026 Form 10-K, income statement, financial condition and Note 22.
$peerPretax = 3075D
$peerTax = 707D
$peerDebtInterest = 172D
$peerAverageBookCapital = (12504D+13204D+3520D+3522D)/2D
$modeled = @{
    A=366.49D,443.17D,312.24D,303.10D,368.89D
    B=298.63D,359.12D,255.28D,247.59D,289.26D
    C=157.99D,180.91D,140.29D,127.56D,163.64D
    D=388.00D,472.94D,328.08D,310.81D,377.58D
}

function Sum-Decimal($Items) {
    [decimal]$total = 0
    foreach ($item in $Items) { $total += [decimal]$item }
    $total
}
function Blend($Values, [int]$Year) {
    if ($Year -eq 1) { return $Values[0] }
    if ($Year -le 5) {
        return ($Values[1] * (5 - $Year) + $Values[2] * ($Year - 2)) / 3D
    }
    ($Values[2] * (10 - $Year) + $Values[3] * ($Year - 5)) / 5D
}
function Fix-Interest([datetime]$Start,[datetime]$End,[decimal]$RefinancingRate) {
    [decimal]$delta = 0
    foreach ($line in $contracts) {
        $maturity = [datetime]$line[2]
        if ($maturity -le $Start) { continue }
        if ($maturity -gt $End) { $maturity = $End }
        $portion = [decimal]($maturity-$Start).Days / [decimal]($End-$Start).Days
        $delta += $line[0] * ($line[1] - $RefinancingRate) * $portion
    }
    $delta
}

[decimal]$knownDiscount = 1
foreach ($year in 1..2) { $knownDiscount /= 1.25D }
if ($knownDiscount -ne 0.64D -or (Blend @(1D,2D,5D,10D) 4) -ne 4D) { throw 'Known calculation check failed.' }
$contractTotal = Sum-Decimal @($contracts | ForEach-Object { $_[0] })
if ($contractTotal -ne $faceDebt) { throw 'Opening principal schedule does not reconcile.' }
$q4 = Sum-Decimal $q4RevenueBySource
$base = [ordered]@{}
foreach ($field in $history.Keys) {
    $line=$history[$field]
    $base[$field]=$line[0]+$line[1]-$line[2]
}
$base.NetIncome=$base.Pretax-$base.Tax
$base.EBIT=$base.Pretax+$base.Interest
$base.DA=$base.PropertyDA+$base.IntangibleDA
$wcByPeriod = @($wcChanges | ForEach-Object { -(Sum-Decimal $_) })
$base.WCExLoans=$wcByPeriod[0]+$wcByPeriod[1]-$wcByPeriod[2]
$base.WCIncludingLoans=$base.WCExLoans+$base.LoanFunding
$base.LoanNet=$base.LoanFunding-$base.Forgiveness
$previousSales = $base.Revenue + (1D-$dec)*($q4 - ($history.Revenue[0]-$history.Revenue[2]))

function Rebuild($S,[decimal]$Rate,[decimal]$BorrowShare,[bool]$Freeze,[bool]$TakeDividend,[bool]$CarryContracts) {
    $excess=$excessBefore
    if ($TakeDividend) { $excess-=$dividendCash }
    $assets=[decimal[]]$yearEndAssets.Clone()
    $salesPrior=$previousSales
    $gaAnnual=$fy26Core
    $workingNet=$working
    $loanNet=$startingLoans
    $ppe=$startingPpe
    $intang=$startingIntangible
    $goodwill=$startingGoodwill
    $owned=0D
    $newIntangibleCost=0D
    $debt=$faceDebt
    $equity=$bookIC-$faceDebt
    $df=1D
    $pv=0D
    $maxError=0D
    $rows=@(foreach ($year in 1..10) {
        $a=@{}
        foreach ($key in $S.Keys) {
            if ($S[$key] -is [array]) { $a[$key]=Blend $S[$key] $year }
        }
        $part=1D
        $stub=0D
        if ($year -eq 1) { $part=$next; $stub=$dec }
        $bookGrowth=$a.Adv,$a.Broker,$a.Sweep,$a.Advisor
        $mean=@(for ($j=0; $j -lt 4; $j++) {
            $increment=$assets[$j]*$bookGrowth[$j]/100D*$part
            $assets[$j]+=$increment
            $assets[$j]-$increment/2D
        })
        $portion=@(
            ($mean[0]*$a.AdvFee/10000D*$part),
            ($mean[1]*$a.BrokerFee/10000D*$part),
            ($mean[2]*$a.CashFee/10000D*$part),
            (($mean[0]+$mean[1])*$a.Sponsor/10000D*$part),
            (($mean[3]*$a.Ancillary-$strippedIncome)*$part)
        )
        $platform=$q4*$stub+(Sum-Decimal $portion)
        $flowRevenue=$platform-$q4*$stub
        $ordinary=$platform*$a.Deals/100D
        $ownOut=$platform*$a.Owned/100D
        $ownIn=$owned*$ownedTurnover
        $ownershipRevenue=($owned+($ownOut-$ownIn)/2D)*$ownedYield
        $owned+=$ownOut-$ownIn
        $sales=$platform+$ownershipRevenue

        $priorGA=$gaAnnual
        $gaAnnual*=(1D+$a.GA/100D)
        if ($year -eq 1) { $core=565D*$stub+$gaAnnual*$part }
        else { $core=$priorGA/12D+$gaAnnual*11D/12D }
        $cashOpex = 3770.1D*$stub + ($portion[0]+$portion[1])*$a.Payout/100D +
            52D*$stub + $flowRevenue*$a.Clearing/100D + $core +
            95D*$stub + $flowRevenue*$a.Promo/100D +
            22.5D*$stub + ($sales-$q4*$stub)*$a.SBC/100D +
            160D*$stub + $flowRevenue*$a.LoanAmort/100D + $ownershipRevenue*$ownCost
        $propDA=130D*$stub+$flowRevenue*$a.Dep/100D
        $intDA=71.413D*$stub+$legacyAmort[$year-1]*$part
        if ($year -gt 1) {
            $intDA=($legacyAmort[$year-2]+11D*$legacyAmort[$year-1])/12D+$newIntangibleCost/$life
        }
        $capex=235D*$stub+$flowRevenue*$a.Capex/100D
        $wcr=$a.WC/100D
        $loanr=$a.Loan/100D
        if ($Freeze -and $year -gt 5) {
            $propDA=$fade.PropertyRatio*$sales
            $intDA=$fade.IntangibleRatio*$sales
            $capex=$fade.CapexRatio*$sales
            $wcr=$fade.WCRatio
            $loanr=$fade.LoanRatio
        }
        $da=$propDA+$intDA
        $ebit=$sales-$cashOpex-$da
        if ($Freeze -and $year -gt 5) { $ebit=$fade.Margin*$sales }
        $wc=$wcr*($sales-$salesPrior)
        $loan=$loanr*$platform
        $integration=0D
        if ($year -eq 1) { $integration=$S.Conversion }
        $other=$loan+$ordinary+$ownOut-$ownIn+$integration
        $investment=$capex-$da+$wc+$other

        $coupon=$a.DebtRate/100D
        $interest=$debt*$coupon
        $yearEnd=$asOf.AddYears($year)
        if ($CarryContracts) { $interest+=Fix-Interest $asOf.AddYears($year-1) $yearEnd $coupon }
        $ni=($ebit-$interest)*(1D-$tax)
        if ($year -le 2) { $ni+=$credit }
        $borrow=$BorrowShare*$investment
        $cf=$ni+$da-$capex-$wc-$other+$borrow
        $df/=(1D+$Rate)
        $pv+=$cf*$df

        $workingNet+=$wc
        $loanNet+=$loan
        $ppe+=$capex-$propDA
        $intang+=$ordinary*$ordinaryRelationshipShare-$intDA
        $goodwill+=$ordinary*(1D-$ordinaryRelationshipShare)
        $newIntangibleCost+=$ordinary*$ordinaryRelationshipShare
        $debt+=$borrow
        $equity+=$ni-$integration-$cf
        $capital=$workingNet+$loanNet+$ppe+$intang+$goodwill+$owned+$fixedNet
        $error=[math]::Abs($capital-$debt-$equity)
        $maxError=[math]::Max($maxError,$error)
        if ($error -gt 0.0000001D) { throw "Balance mismatch in year $year." }
        $salesPrior=$sales
        $row=[pscustomobject]@{
            Period=$year; Date=$yearEnd.ToString('yyyy-MM-dd'); Revenue=$sales; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest
            NI=$ni; DA=$da; Capex=$capex; WC=$wc; Other=$other; Borrow=$borrow; Flow=$cf; PV=$cf*$df
            Capital=$capital; Debt=$debt; Equity=$equity; Error=$error; Coverage=$ebit/$interest; Leverage=$debt/($ebit+$da)
            PropertyRatio=$propDA/$sales; IntangibleRatio=$intDA/$sales; CapexRatio=$capex/$sales; WCRatio=$wcr; LoanRatio=$loanr
        }
        if ($year -eq 5) { $fade=$row }
        $row
    })
    $last=$rows[-1]
    $return=$S.R
    if ($return -eq 0D) { $return=$Rate }
    $growth=$S.G
    $nopat=$last.EBIT*(1D+$growth)*(1D-$tax)
    $terminalReinvestment=$nopat*$growth/$return
    $terminalIncome=$nopat-($debt*$coupon)*(1D-$tax)
    $terminalCF=$terminalIncome-(1D-$BorrowShare)*$terminalReinvestment
    $tv=$terminalCF/($Rate-$growth)
    $unfloored=($pv+$tv*$df+$excess)/$diluted
    [pscustomobject]@{
        Rows=$rows; MaxError=$maxError; NOPAT=$nopat; Reinvest=$terminalReinvestment; Payout=$terminalCF; TV=$tv; PVTV=$tv*$df
        PVYears=$pv; Value=[math]::Max(0D,$unfloored); Unfloored=$unfloored
    }
}

if ([math]::Abs($working+$fixedNet+$startingLoans+$startingPpe+$startingIntangible+$startingGoodwill-$bookIC) -gt 0.0000001D) { throw 'Opening operating capital does not balance.' }
'Rebuilt trailing baseline, USD millions:'
[pscustomobject]$base | Format-List | Out-String -Width 200
'Common inputs and corrections:'
[pscustomobject]@{Rate=$r; Shares=$diluted; L=$debtFraction; ExcessBefore=$excessBefore; Dividend=$dividendCash
    ExcessCorrected=$excessBefore-$dividendCash; Date=$asOf.ToString('yyyy-MM-dd'); OpeningDebt=$faceDebt; OpeningIC=$bookIC
    Q4Revenue=$q4; Q4EBIT=$q4-(Sum-Decimal $q4Costs); NovemberPriorRevenue=$previousSales; Q4FiledInterestGuide=105.834D+11D
    CouponRunRate=(Sum-Decimal @($contracts | ForEach-Object { $_[0]*$_[1] }))
    PeerROIC=($peerPretax+$peerDebtInterest)*(1D-$peerTax/$peerPretax)/$peerAverageBookCapital
} | Format-List | Out-String -Width 200

$wtBase=0D
$wtDiv=0D
$wtFinal=0D
$sum=$pDefault
foreach ($id in $scenarios.Keys) {
    $s=$scenarios[$id]
    $old=Rebuild $s $r $debtFraction $false $false $false
    $onlyDividend=Rebuild $s $r $debtFraction $false $true $false
    $final=Rebuild $s $r $debtFraction $false $true $true
    $sens=@(
        (Rebuild $s ($r-0.01D) $debtFraction $false $true $true),
        (Rebuild $s ($r+0.01D) $debtFraction $false $true $true),
        (Rebuild $s $r 0D $false $true $true),
        (Rebuild $s $r $debtFraction $true $true $true)
    )
    $originalSens=@(
        (Rebuild $s ($r-0.01D) $debtFraction $false $false $false),
        (Rebuild $s ($r+0.01D) $debtFraction $false $false $false),
        (Rebuild $s $r 0D $false $false $false),
        (Rebuild $s $r $debtFraction $true $false $false)
    )
    $check=@($old.Value)+@($originalSens | ForEach-Object { $_.Value })
    for ($i=0;$i -lt $check.Count;$i++) {
        if ([decimal]::Round($check[$i],2) -ne $modeled[$id][$i]) {
            throw "Reproduction failure $id index ${i}: $($check[$i]) instead of $($modeled[$id][$i])."
        }
    }
    $sum+=$s.P
    $wtBase+=$s.P*$old.Value
    $wtDiv+=$s.P*$onlyDividend.Value
    $wtFinal+=$s.P*$final.Value
    $p1=$final.Rows[0]
    $p10=$final.Rows[-1]
    "$id case results"
    [pscustomobject]@{ Unmodified=$old.Value; AfterDividend=$onlyDividend.Value; Corrected=$final.Value
        Down=$sens[0].Value; Up=$sens[1].Value; NoNew=$sens[2].Value; Freeze=$sens[3].Value
        P1Revenue=$p1.Revenue; P1EBIT=$p1.EBIT; OldP1Interest=$old.Rows[0].Interest; P1Interest=$p1.Interest
        P1NI=$p1.NI; P1DA=$p1.DA; P1Capex=$p1.Capex; P1WC=$p1.WC; P1Other=$p1.Other; P1Borrow=$p1.Borrow; P1Flow=$p1.Flow
        P10Flow=$p10.Flow; P10Capital=$p10.Capital; P10Debt=$p10.Debt; P10Equity=$p10.Equity
        P10Growth=$p10.Revenue/$final.Rows[8].Revenue-1D; P10Margin=$p10.Margin
        IncrementalEBIT_P1_P10=($p10.EBIT-$p1.EBIT)/($p10.Revenue-$p1.Revenue)
        FadeMargin=$final.Rows[4].Margin; FadeCapex=$final.Rows[4].CapexRatio
        FadeDA=$final.Rows[4].PropertyRatio+$final.Rows[4].IntangibleRatio; FadeWC=$final.Rows[4].WCRatio
        NOPAT=$final.NOPAT; Reinvest=$final.Reinvest; TerminalCF=$final.Payout; TV=$final.TV
        PVTV=$final.PVTV; PVYears=$final.PVYears; BalanceMaxError=$final.MaxError
    } | Format-List | Out-String -Width 200
    $final.Rows | Select-Object Period,Date,Revenue,Interest,NI,Flow,Capital,Debt,Equity,Error |
        Format-Table @{e={$_.Period};l='P'},Date,@{e={$_.Revenue.ToString('F2')};l='Revenue'},@{e={$_.Interest.ToString('F2')};l='Interest'},@{e={$_.NI.ToString('F2')};l='NI'},@{e={$_.Flow.ToString('F2')};l='FCFE'},@{e={$_.Capital.ToString('F2')};l='Capital'},@{e={$_.Debt.ToString('F2')};l='Debt'},@{e={$_.Equity.ToString('F2')};l='Equity'},Error |
        Out-String -Width 150
}

$distressBefore=$bookIC+$excessBefore-$startingGoodwill-$startingIntangible -
    0.20D*$startingLoans - 0.45D*$startingPpe + 0.25D*($startingGoodwill+$startingIntangible) - 200D - $faceDebt
$distressAfter=$distressBefore-$dividendCash
if ($sum -ne 1D -or $distressBefore -ge 0D -or $distressAfter -ge 0D -or [decimal]::Round($wtBase,2) -ne 316.03D) { throw 'Probability, recovery or weighted baseline check failed.' }
[pscustomobject]@{ProbabilityTotal=$sum; EBef=$distressBefore/$diluted; EAft=$distressAfter/$diluted
    Before=$wtBase; DividendOnly=$wtDiv; DividendEffect=$wtDiv-$wtBase; InterestEffect=$wtFinal-$wtDiv; Final=$wtFinal
} | Format-List | Out-String -Width 200
