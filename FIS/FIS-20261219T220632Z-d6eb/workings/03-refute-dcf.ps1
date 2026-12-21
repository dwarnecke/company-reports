[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent reconstruction. Prior exports are only read after valuations are calculated.
# Amounts in $m, and shares in millions. Snapshot from 2026-09-30.
$asOf = [datetime]'2026-12-19'
$fiscalQuarterEnd = [datetime]'2026-12-31'
$q4Days = ($fiscalQuarterEnd-[datetime]'2026-09-30').Days
$futureQ4 = [decimal]($fiscalQuarterEnd-$asOf).Days/$q4Days
$elapsedQ4 = 1-$futureQ4
$fy27Days = [decimal]($asOf.AddYears(1)-$fiscalQuarterEnd).Days/365
$riskFree = .0498d
$erp = .0462d
$discount = $riskFree+$erp
$growth = .0325d
$taxRate = .2325d
$basicShares = 515.470244d
$shares = $basicShares+1
$startDebt = [decimal](3904+1732+15133)
$hedgeAndInterest = [decimal](93+482-65-171+326-51)
$openingInvestedSep = $startDebt+16231+$hedgeAndInterest-209
$leverage = $startDebt/$openingInvestedSep
$minCash = [decimal]740
$worldpayTax = [decimal](498+44-477)
$excess = (2200-1861-29)*$elapsedQ4+80-.44d*$basicShares-$worldpayTax+13+.50d*196
$q4 = @{Bank=1744; Issuer=645; Markets=895; Other=65; Ebitda=1390; Dna=682; BuyDna=320; PpeDna=65;
         Capex=340; ContractAdd=122; ContractAmort=98; Transition=155; Interest=(785-596+29); CashTax=55}
$fullGuideInterest = 785*1.10d+(87/3d)*4
$full26 = @((5485+$q4.Bank),(1920+$q4.Issuer+55),(2456+$q4.Markets),(265+$q4.Other))
$startWc = (740+587+2357+247+1294-2361-638-939+93)+110*$elapsedQ4
$startContract = 1306+24*$elapsedQ4
$startPlant = 1103+(340*.17d-65)*$elapsedQ4
$startSoftware = 3219+(340*.83d-199)*$elapsedQ4
$startPurchased = 6027-320*$elapsedQ4
$startGoodwill = [decimal]25002
$contingentFV = [decimal]125
$otherOperating = $openingInvestedSep-(1380+1306+1103+3219+6027+25002-125)-80
$volume = @(.047d,.045d,.044d,.041d,.039d,.037d,.035d,.033d,.031d,.029d)
$account = @(.019d,.019d,.017d,.016d,.015d,.014d,.012d,.011d,.010d,.010d)
$issuerAccount = @(.025d,.027d,.025d,.025d,.023d,.022d,.020d,.018d,.016d,.015d)
$capitalUse = @(.028d,.032d,.034d,.035d,.035d,.033d,.030d,.027d,.024d,.022d)
$bankFee = @(.020d,.019d,.019d,.018d,.018d,.017d,.017d,.016d,.016d,.015d)
$issueFee = @(0,.002d,.002d,.002d,.002d,.002d,.002d,.002d,.002d,.001d)
$marketFee = @(.018d,.019d,.019d,.019d,.018d,.017d,.017d,.017d,.016d,.015d)
$transition = @(360,300,235,205,190,190,190,190,190,190)
$capexShare = @(.106d,.106d,.106d,.108d,.109d,.110d,.112d,.114d,.116d,.117d)
$ratePath = @(.0435d,.045d,.047d,.0485d,.0495d,.050d,.0505d,.051d,.051d,.051d)
$slump = @(0,0,-.105d,-.0525d,0,0,0,0,0,0)
$oldAmort = @(1020,920,800,700,650,600,480,335,200,40)
$taxBenefits = @(195,195,195,195,190,187,173,147,140,135,90,90,90,90)
$serviceWC = @(0,350,420,300,170,80,40,0,0,0)
$serviceCharge = @(0,570,490,310,180,95,40,0,0,0)
$serviceFunding = @(0,.008d,.014d,.014d,.011d,.008d,.005d,.003d,.001d,0)
$serviceLeverage = @(0,4.4d,4.15d,3.90d,3.75d,3.75d)
$cases = [ordered]@{
    A=@{Name='Installed Base'; P=.50d; Bank=0; Issuer=0; Cap=0; Delivery=0; PPE=0; Buy=.006d; Size=@(16800,20850)}
    B=@{Name='Platform Adoption'; P=.20d; Bank=.025d; Issuer=.025d; Cap=.014d; Delivery=-.018d; PPE=.004d; Buy=.0075d; Size=@(18600,25000)}
    C=@{Name='Modular Migration'; P=.15d; Bank=-.026d; Issuer=0; Cap=-.004d; Delivery=.036d; PPE=.003d; Buy=.005d; Size=@(15150,17600)}
    D=@{Name='Issuer Insourcing'; P=.10d; Bank=0; Issuer=-.012d; Cap=0; Delivery=.011d; PPE=-.002d; Buy=.0055d; Size=@(15700,19150)}
    E=@{Name='Service Failure'; P=.04d; Bank=-.005d; Issuer=-.008d; Cap=-.003d; Delivery=.035d; PPE=.004d; Buy=.004d; Size=@(12600,15700)}
    F=@{Name='Creditor Restructuring'; P=.01d}
}
$scheduleDiscount = [decimal]1
$earnoutFactor = [decimal]0
foreach ($y in 1..7) {
    $scheduleDiscount *= 1+$discount
    if ($y -ge 2) { $earnoutFactor += 1/$scheduleDiscount }
}
$revisedEarnout = $contingentFV/$earnoutFactor
# Broadridge FY26: EBIT and taxes, funded capital before the optional digital-asset adjustment.
$peerProfit = 1300.6d*(1-.222d)
$peerCapital = ((3254.6d+2840.5d-402.9d)+(2753d+499.3d+2655.1d-561.5d))/2
$peerReturn = $peerProfit/$peerCapital
$competitiveReturn = [math]::Round($discount+.15d*($peerReturn-$discount),3)

# Gross FY27 nonrecurring revenue losses identified by FIS. The partner mix is undisclosed.
$equipmentExit = 87.5d
$normalizedTermFees = 100d
$upfrontPartners = 140d
$capitalLicenseShift = 62.5d
$replacementPartner = @(0,35,35,35,0,0,0,0,0,0)
$replacementLicense = @(0,18.75d,18.75d,25,0,0,0,0,0,0)
$equipmentMargin = .075d

function Blend ([decimal]$fiscal,[decimal]$stub) { $fiscal*$fy27Days+$stub*$futureQ4 }

function Get-Branch {
    param([string]$Id,[int]$Revision,[decimal]$Rate,[switch]$NoBorrow,[switch]$Hold)
    $c=$cases[$Id]
    $factor=[decimal]1
    if ($Id -eq 'F') {
        foreach ($unusedYear in 1..4) { $factor*=1+$Rate }
        $raw=([decimal]2800*5.5d+600-19600-950-600)/$factor/$shares
        return [pscustomobject]@{ID=$Id; Value=[decimal]0; Raw=$raw; Rows=@()}
    }
    $lastSales=$full26[0]+$full26[1]+$full26[2]+$full26[3]
    $bankCore=$full26[0]*.58d; $bankRail=$full26[0]*.29d; $bankProject=$full26[0]*.13d
    $cardAccount=$full26[1]*.48d; $cardUnits=$full26[1]*.42d; $cardExtras=$full26[1]*.10d
    $marketsRecurring=$full26[2]*.74d; $marketsLicense=$full26[2]*.17d; $marketsServices=$full26[2]*.09d
    $other=[decimal]$full26[3]; $debt=$startDebt
    $wc=$startWc; $contract=$startContract; $plant=$startPlant; $software=$startSoftware
    $purchased=$startPurchased; $goodwill=$startGoodwill; $earnout=$contingentFV
    $opCapital=$wc+$contract+$plant+$software+$purchased+$goodwill+$otherOperating-$earnout
    $opEquity=$opCapital-$debt-$hedgeAndInterest
    $legacyCashPV=[decimal]0
    $earnoutAccretion=[decimal]0
    $rows=[System.Collections.Generic.List[object]]::new()
    $buys=[System.Collections.Generic.List[decimal]]::new()
    $fixedRatios=@{}
    foreach ($p in 1..10) {
        $i=$p-1
        $mature=[math]::Min(1d,[decimal]$i/6)
        $activation=[math]::Min(1d,[decimal]$i/2)
        $momentum=$activation*(1-.14d*[math]::Max(0,$p-6))
        $b=$c.Bank*$momentum; $v=$c.Issuer*$momentum; $m=$c.Cap*$momentum+$capitalUse[$i]
        $bankCore *= (1+$account[$i]+.72d*$b)*(1+$bankFee[$i]+.006d+.46d*$b)
        $bankRail *= (1+$volume[$i]+.85d*$b)*(1-.007d+.30d*$b)
        $bankProject *= 1+.60d*$b+.01d
        $cardAccount *= (1+$issuerAccount[$i]+.80d*$v)*(1+$issueFee[$i]+.30d*$v)
        $cardUnits *= (1+$volume[$i]+$v)*(1+$issueFee[$i]-.007d)
        $cardExtras *= 1+.048d+1.1d*$v
        if ($Revision -ge 4 -and $p -eq 2) {
            # P1 is guided. Remove expired sales from the underlying base that would otherwise reappear in P2.
            $bankProject -= $equipmentExit+$normalizedTermFees+$upfrontPartners/2
            $marketsLicense -= $upfrontPartners/2+$capitalLicenseShift
        }
        if ($Id -eq 'D' -and $p -eq 3) {
            $cardAccount*=.76d; $cardUnits*=.76d; $cardExtras*=.76d
        }
        if ($Id -eq 'E' -and $p -eq 2) {
            $bankCore*=.85d; $bankRail*=.85d; $bankProject*=.85d
            $cardAccount*=.825d; $cardUnits*=.825d; $cardExtras*=.825d
            $marketsRecurring*=.885d; $marketsLicense*=.885d; $marketsServices*=.885d
        }
        if ($Id -eq 'E' -and $p -eq 3) {
            $bankCore*=.972d; $bankRail*=.972d; $cardAccount*=.967d; $cardUnits*=.967d
            $marketsRecurring*=.977d; $marketsLicense*=.977d; $marketsServices*=.977d
        }
        $marketsRecurring *= (1+$m)*(1+$marketFee[$i])
        $marketsLicense *= 1+.65d*$m
        $marketsServices *= 1+.80d*$m
        if ($Revision -ge 4 -and $p -in (2..4)) {
            $partnerAdd=[decimal]$replacementPartner[$i]
            $licenseAdd=[decimal]$replacementLicense[$i]
            if ($Id -eq 'E') { $partnerAdd*=.85d; $licenseAdd*=.885d }
            $bankCore+=$partnerAdd/2
            $marketsRecurring+=$partnerAdd/2+$licenseAdd
        }
        $buyRate=[decimal]0
        if ($p -ge 4 -and ($Id -ne 'E' -or $p -ge 6)) { $buyRate=$c.Buy*[math]::Min(1d,[decimal]($p-3)/3) }
        $buyBank=($bankCore+$bankRail+$bankProject)*$buyRate
        $buyCard=($cardAccount+$cardUnits+$cardExtras)*$buyRate*.65d
        $buyMarkets=($marketsRecurring+$marketsLicense+$marketsServices)*$buyRate
        $bankCore+=$buyBank; $cardAccount+=$buyCard; $marketsRecurring+=$buyMarkets
        $spendBuy=5*($buyBank+$buyCard+$buyMarkets)
        $bank=$bankCore+$bankProject+$bankRail*(1+$slump[$i])
        $card=$cardAccount+$cardExtras+$cardUnits*(1+$slump[$i])
        $markets=$marketsRecurring+$marketsLicense+$marketsServices
        $other=[math]::Max(100d,$other*.83d)
        $otherReported=$other
        if ($p -eq 1) {
            $bank=($full26[0]+$full26[1])*1.0075d-$card
            $markets=$full26[2]*.995d
        }
        $sales=$bank+$card+$markets+$otherReported
        $direct=$bank*(.164d-.007d*$mature)+$card*(.213d-.007d*$mature)+$markets*.061d
        $people=$bank*(.234d-.011d*$mature)+$card*(.165d-.012d*$mature)+$markets*(.250d-.011d*$mature)
        $hosting=$bank*(.040d-.003d*$mature)+$card*(.097d-.013d*$mature)+$markets*(.035d-.003d*$mature)
        $staffingEffect=($bank+$card)*(.007d+$c.Delivery)*$mature-$slump[$i]*(.12d*$bank+.18d*$card)
        $central=[decimal]995
        for ($yearIndex=0;$yearIndex -lt $i;$yearIndex++) { $central*=1.022d }
        $shared=$bank*.111d+$card*.073d+$markets*.138d+$central-135*$mature+.22d*$otherReported
        $contractDna=$sales*.029d
        $growthExpense=[decimal]$transition[$i]
        if ($Id -eq 'B' -and $p -in (2..4)) { $growthExpense+=65 }
        if ($Id -eq 'C' -and $p -in (3..6)) { $growthExpense+=70 }
        if ($Id -eq 'D' -and $p -in (3..5)) { $growthExpense+=100 }
        if ($Id -eq 'E') { $growthExpense+=$serviceCharge[$i] }
        $daPpe=$sales*.018d; $daSoftware=$sales*.061d
        $daBuy=[decimal]$oldAmort[$i]
        for ($j=[math]::Max(0,$i-6);$j -lt $i;$j++) { $daBuy+=$buys[$j]/24 }
        $buys.Add($spendBuy)
        $capex=$sales*($capexShare[$i]+$c.PPE*$mature)
        $contractSpend=$sales*(.033d+$buyRate*.35d)
        $targetWc=$minCash*(.60d+.40d*$sales/13530)+$sales*(.047d-.001d*$mature)
        if ($Id -eq 'E') { $targetWc+=$serviceWC[$i] }
        $coupon=$ratePath[$i]+.005d*$activation
        if ($Id -eq 'C' -and $p -ge 3) { $coupon+=.003d }
        if ($Id -eq 'D' -and $p -in (3..6)) { $coupon+=.0045d }
        if ($Id -eq 'E') { $coupon+=$serviceFunding[$i] }
        if ($Revision -ge 1 -and $p -eq 1) { $coupon=$fullGuideInterest/$startDebt }
        $interest=$debt*$coupon
        $ebitda=$sales*(1-.018d)-$direct-$people-$hosting-$staffingEffect-$shared+$contractDna
        if ($Revision -ge 4 -and $p -ge 2) {
            $equipmentBase=$equipmentExit
            if ($Id -eq 'E') { $equipmentBase*=.85d }
            # Restate the equipment's contribution from the blended Banking variable-cost rate to its disclosed economics.
            $blendedContribution=1-.018d-(.164d-.007d*$mature)-(.234d-.011d*$mature)-(.040d-.003d*$mature)-.111d-(.007d+$c.Delivery)*$mature+.029d
            $ebitda+=$equipmentBase*($blendedContribution-$equipmentMargin)
        }
        $p1CashTax=[decimal]0
        if ($p -eq 1) {
            $p1CashTax=Blend (($sales*(.4095d-.115d)-$interest)*.1225d-$growthExpense*$taxRate) $q4.CashTax
            $ebitda=Blend ($sales*.4095d) $q4.Ebitda
            $daSoftware=Blend ($sales*.115d-$daPpe-$contractDna) ($q4.Dna-$q4.BuyDna-$q4.PpeDna-$q4.ContractAmort)
            $bank=Blend $bank $q4.Bank; $card=Blend $card $q4.Issuer
            $markets=Blend $markets $q4.Markets; $otherReported=Blend $otherReported $q4.Other
            $sales=$bank+$card+$markets+$otherReported
            $capex=Blend $capex $q4.Capex; $daPpe=Blend $daPpe $q4.PpeDna; $daBuy=Blend $daBuy $q4.BuyDna
            $contractSpend=Blend $contractSpend $q4.ContractAdd; $contractDna=Blend $contractDna $q4.ContractAmort
            $interest=Blend $interest $q4.Interest; $growthExpense=Blend $growthExpense $q4.Transition
        }
        $daBuy=[math]::Min($purchased,$daBuy)
        $da=$daPpe+$daSoftware+$daBuy+$contractDna
        $ebit=$ebitda-$growthExpense-$da
        if ($p -eq 6) { $fixedRatios=@{Margin=$ebit/$sales; Capex=$capex/$sales; WC=$targetWc/$sales; Dna=$da/$sales; Buy=$daBuy/$sales} }
        if ($Hold -and $p -gt 6) {
            $ebit=$sales*$fixedRatios.Margin; $capex=$sales*$fixedRatios.Capex
            $targetWc=$sales*$fixedRatios.WC; $da=$sales*$fixedRatios.Dna
            $daBuy=[math]::Min($purchased,$sales*$fixedRatios.Buy)
            $contractDna=$sales*.029d; $daPpe=$sales*.018d
            $daSoftware=$da-$daBuy-$contractDna-$daPpe
        }
        $beforeTax=$ebit-$interest
        $cashTax=[math]::Max(0d,($beforeTax+$daBuy)*$taxRate-$taxBenefits[$i])
        if ($p -eq 1) { $cashTax=$p1CashTax }
        $income=$beforeTax-$cashTax-3
        $payout=[decimal]0
        $accrete=[decimal]0
        if ($Revision -ge 2 -and $p -le 7) {
            $accrete=$earnout*$discount
            if ($p -ge 2) { $payout=$revisedEarnout }
        }
        if ($Revision -lt 2 -and $p -in (2..6)) { $payout=25 }
        $wcMove=$targetWc-$wc
        $netInvestment=$capex-$da+$wcMove+$contractSpend+$spendBuy+$payout
        $debtMove=$leverage*$netInvestment
        if ($Id -eq 'E' -and $p -in (2..6)) { $debtMove=[math]::Min($debtMove,$serviceLeverage[$i]*($ebitda-$contractDna)-$debt) }
        if ($NoBorrow) { $debtMove=[math]::Min(0d,$debtMove) }
        $debtMove=[math]::Max(-$debt,$debtMove)
        $owner=$income+$debtMove-$netInvestment
        $factor*=1+$Rate
        $pv=$owner/$factor
        $legacyCashPV+=$pv
        $wc=$targetWc; $contract+=$contractSpend-$contractDna
        $plant+=.17d*$capex-$daPpe; $software+=.83d*$capex-$daSoftware
        $purchased+=.25d*$spendBuy-$daBuy; $goodwill+=.75d*$spendBuy
        $earnout+=$accrete-$payout
        $opEquity+=$income-$owner-$accrete
        $debt+=$debtMove
        $opCapital=$wc+$contract+$plant+$software+$purchased+$goodwill+$otherOperating-$earnout
        $balance=$opCapital-$debt-$hedgeAndInterest-$opEquity
        if ([math]::Abs($balance) -gt .00000001d) { throw "Imbalance $Id $p $balance" }
        $rows.Add([pscustomobject][ordered]@{
            ID=$Id; P=$p; Date=$asOf.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$sales; Growth=$sales/$lastSales-1
            Bank=$bank; Issuer=$card; Markets=$markets; Other=$otherReported
            EBITDA=$ebitda; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$cashTax; NormalizedNet=$income
            BookNet=$beforeTax*(1-$taxRate)-3-$accrete; DA=$da; AcquiredDA=$daBuy; Capex=$capex; WCMove=$wcMove
            ContractSpend=$contractSpend; Acquisitions=$spendBuy; EarnoutCash=$payout; EarnoutAccretion=$accrete
            NetInvestment=$netInvestment; Borrowing=$debtMove; Owner=$owner; PV=$pv; Debt=$debt; Coupon=$coupon
            WC=$wc; Contracts=$contract; Plant=$plant; Software=$software; Acquired=$purchased; Goodwill=$goodwill
            OtherAssets=$otherOperating; Earnout=$earnout; Capital=$opCapital; Financing=$hedgeAndInterest
            Equity=$opEquity; Balance=$balance
        })
        $lastSales=$sales
    }
    if ([math]::Abs($earnout) -gt .00000001d) { throw "Residual earnout $Id" }
    $last=$rows[9]
    $rNew=$Rate
    if ($Id -ne 'E') { $rNew=if ($Revision -ge 3) { $competitiveReturn } else { .12d } }
    $endSales=$last.Revenue*(1+$growth)
    $endEBIT=$endSales*$last.Margin
    $endInterest=$last.Debt*$last.Coupon
    $terminalNopat=$endEBIT*(1-$taxRate)
    $endNI=($endEBIT-$endInterest)*(1-$taxRate)-$taxRate*$last.AcquiredDA*(1+$growth)-3*(1+$growth)
    $endNetInvest=$terminalNopat*$growth/$rNew
    $endBorrow=$endNetInvest*$leverage
    if ($NoBorrow) { $endBorrow=0 }
    $endOwner=$endNI-$endNetInvest+$endBorrow
    $endValue=$endOwner/($Rate-$growth)
    $endPV=$endValue/$factor
    $extraTax=[decimal]0
    foreach ($t in 10..13) { $factor*=1+$Rate; $extraTax+=$taxBenefits[$t]/$factor }
    $price=($legacyCashPV+$endPV+$extraTax+$excess)/$shares
    [pscustomobject]@{
        ID=$Id; Value=[math]::Max(0d,$price); Raw=$price; Rows=$rows; PVYears=$legacyCashPV
        PVTerminal=$endPV; PVExtraTax=$extraTax; TerminalSales=$endSales; TerminalEBIT=$endEBIT
        TerminalNOPAT=$terminalNopat; TerminalInterest=$endInterest; TerminalNI=$endNI; TerminalInvestment=$endNetInvest
        TerminalBorrow=$endBorrow; TerminalOwner=$endOwner; R=$rNew; Reinvest=$growth/$rNew
    }
}

if (121d/(1.10d*1.10d) -ne 100d) { throw 'Decimal discount test failed' }
$history=@{}
$summary=foreach ($revision in 0..4) {
    foreach ($id in $cases.Keys) {
        $result=Get-Branch $id $revision $discount
        $history["$revision$id"]=$result
        [pscustomobject]@{Step=$revision; ID=$id; Prob=$cases[$id].P; Value=$result.Value; Unfloored=$result.Raw}
    }
}
$before=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-Final-values.csv')
foreach ($previous in $before) {
    $rebuilt=$history["0$($previous.ID)"]
    if ([math]::Abs($rebuilt.Value-[decimal]$previous.Base) -gt .000001d) { throw "Value does not reproduce $($previous.ID): $($rebuilt.Value) versus $($previous.Base)" }
    if ($previous.ID -eq 'F') { continue }
    $priorRows=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-Final-$($previous.ID).csv")
    for ($i=0;$i -lt 10;$i++) {
        $row=$rebuilt.Rows[$i]
        foreach ($pair in @(@('Revenue','Revenue'),@('EBIT','EBIT'),@('Owner','Owner'),@('Debt','Debt'),@('Capital','InvestedCapital'),@('PV','PV'))) {
            if ([math]::Abs($row.($pair[0])-[decimal]$priorRows[$i].($pair[1])) -gt .000001d) { throw "Annual mismatch $($previous.ID) $i $($pair[0])" }
        }
    }
    foreach ($check in @(@((Get-Branch $previous.ID 0 ($discount-.01d)).Value,'LowRate'),
                         @((Get-Branch $previous.ID 0 ($discount+.01d)).Value,'HighRate'),
                         @((Get-Branch $previous.ID 0 $discount -NoBorrow).Value,'NoLoan'),
                         @((Get-Branch $previous.ID 0 $discount -Hold).Value,'PreFade'))) {
        if ([math]::Abs($check[0]-[decimal]$previous.($check[1])) -gt .000001d) { throw "Sensitivity does not reproduce $($previous.ID) $($check[1])" }
    }
}
$summary | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-steps.csv')
$sum=[decimal]0
$weighted=[decimal]0
$weightedPrinted=[decimal]0
$jsonRows=@()
$output=foreach ($id in $cases.Keys) {
    $result=$history["4$id"]
    $prob=[decimal]$cases[$id].P
    $printed=[math]::Round($result.Value,2,[MidpointRounding]::AwayFromZero)
    if ($prob -lt 0d -or ($prob % .01d) -ne 0d -or ($prob -ge .10d -and ($prob % .05d) -ne 0d)) {
        throw "Probability increment invalid for $id"
    }
    $sum+=$prob; $weighted+=$result.Value*$prob; $weightedPrinted+=$printed*$prob
    $jsonRows+=[ordered]@{name=$cases[$id].Name; probability=$prob; fair_value=$printed}
    if ($id -eq 'F') {
        [pscustomobject]@{ID=$id; Name=$cases[$id].Name; P=$prob; Value=$printed; Raw=$result.Raw; LowRate=0; HighRate=0; NoBorrow=0; PreFade=0}
        continue
    }
    $ratio5=$result.Rows[4].Revenue/$cases[$id].Size[0]-1
    $ratio10=$result.Rows[9].Revenue/$cases[$id].Size[1]-1
    if ([math]::Abs($ratio5) -gt .25d -or [math]::Abs($ratio10) -gt .25d) { throw "Size test failed $id" }
    $result.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id.csv")
    [pscustomobject]@{
        ID=$id; Name=$cases[$id].Name; P=$prob; Value=$printed; Raw=$result.Raw
        LowRate=(Get-Branch $id 4 ($discount-.01d)).Value; HighRate=(Get-Branch $id 4 ($discount+.01d)).Value
        NoBorrow=(Get-Branch $id 4 $discount -NoBorrow).Value; PreFade=(Get-Branch $id 4 $discount -Hold).Value
        P5=$result.Rows[4].Revenue; P10=$result.Rows[9].Revenue; P5Gap=$ratio5; P10Gap=$ratio10
        ExplicitPV=$result.PVYears; TerminalPV=$result.PVTerminal; R=$result.R; ShareReinvested=$result.Reinvest
        TerminalSales=$result.TerminalSales; TerminalEbit=$result.TerminalEBIT; NOPAT=$result.TerminalNOPAT
        TerminalInterest=$result.TerminalInterest; TerminalNI=$result.TerminalNI; Invest=$result.TerminalInvestment
        TerminalBorrow=$result.TerminalBorrow; TerminalFCFE=$result.TerminalOwner
    }
}
if ([math]::Abs($sum-1d) -gt .000000001d) { throw "Probabilities total $sum" }
if ([math]::Round($weighted,2) -ne [math]::Round($weightedPrinted,2)) { throw 'Rounded weighted result differs from printed values' }
$output | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$jsonLines=foreach ($line in $jsonRows) {
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        (ConvertTo-Json $line.name -Compress),
        $line.probability.ToString('0.00',[cultureinfo]::InvariantCulture),
        $line.fair_value.ToString('0.00',[cultureinfo]::InvariantCulture)
}
$json="[`r`n"+($jsonLines -join ",`r`n")+"`r`n]"
$parsed=ConvertFrom-Json $json
if ($parsed.Count -ne $jsonRows.Count -or @($parsed | Where-Object {$_.PSObject.Properties.Name.Count -ne 3}).Count) { throw 'Invalid JSON' }
for ($i=0;$i -lt $parsed.Count;$i++) {
    if ($parsed[$i].name -ne $output[$i].Name -or [decimal]$parsed[$i].probability -ne $output[$i].P -or [decimal]$parsed[$i].fair_value -ne $output[$i].Value) {
        throw "JSON discrepancy at row $i"
    }
}
$json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')
'Prior schedules and sensitivities matched; {0} final balances checked' -f (5*10)
'r {0}; L {1}; shares {2}; excess {3:N6}; full FY27 interest {4}; revised earnout {5:N4}; weighted {6:N6}; printed weighted {7:N6}' -f $discount,$leverage,$shares,$excess,$fullGuideInterest,$revisedEarnout,$weighted,$weightedPrinted
'Broadridge comparable book return {0:P4}; protected-case terminal R {1:P2}' -f $peerReturn,$competitiveReturn
$output | Format-Table ID,Value,LowRate,HighRate,NoBorrow,PreFade
