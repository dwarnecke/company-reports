param([ValidateSet('Base','Ranges','Export')][string]$Mode = 'Base', [switch]$BeforeEvidence)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if ($BeforeEvidence) {
    foreach ($changed in 'CreditNimal','AcquiringYield','PaidMediaYield') { $Assumptions[$changed].Value = [decimal]0 }
}

function Blend([decimal]$first, [decimal]$last, [decimal]$weight) {
    $first + ($last - $first) * $weight
}

function Get-Sum($rows, [string]$name) {
    [decimal]$sum = 0
    foreach ($row in $rows) { $sum += [decimal]$row[$name] }
    $sum
}

function Get-Inputs($Overrides) {
    $values = @{}
    foreach ($key in $Assumptions.Keys) { $values[$key] = $Assumptions[$key].Value }
    foreach ($key in $Overrides.Keys) { $values[$key] = $Overrides[$key] }
    $values
}

function New-Snapshot($Inputs) {
    $operatingFunding = $Constants.Securitization + $Constants.BrazilianCertificates
    $debt = $Constants.ReportedDebt - $operatingFunding
    $excess = $Constants.EligibleLiquid - $Inputs.CashReserve
    $capital = $Constants.Equity + $debt - $excess
    $loanFunding = $operatingFunding - $Constants.CardVehicleDebt
    $netLoan = $Constants.NetLoans - $loanFunding
    $payment = $Constants.PaymentReceivables - $Constants.PaymentLiabilities - $Constants.CardVehicleDebt
    # Commerce operating payables estimated at $3.667bn of the $6.231bn combined filing line.
    [decimal]$commerceWC = $Constants.ReceivablesAndInventory - [decimal]3.667
    $other = $capital - $Constants.ProductiveAssets - $Inputs.CashReserve - $netLoan - $payment - $commerceWC
    @{
        Capital=$capital; Debt=$debt; Excess=$excess; L=$debt / $capital
        Plant=$Constants.ProductiveAssets; Reserve=$Inputs.CashReserve; Other=$other
        CommerceWC=$commerceWC; Payment=$payment; NetLoan=$netLoan; GrossLoan=$Constants.GrossLoans
        LoanFunding=$loanFunding; Allowance=$Constants.GrossLoans - $Constants.NetLoans
    }
}

function New-Geographies {
    $base = foreach ($geo in $Geography) {
        $full = @(); $tail = @()
        for ($item=0; $item -lt 5; $item++) {
            $prior = [decimal]$geo.FY25[$item] - [decimal]$geo.Nine25[$item]
            $quarter = $prior * (1 + [decimal]$geo.Q4Growth[$item])
            $tail += $quarter
            $full += ([decimal]$geo.Nine26[$item] + $quarter)
        }
        @{
            Name=$geo.Name; Raw=$geo; FY=$full; Q4=$tail
            Commerce=$full[0]+$full[1]; AcqWeight=$full[2]; LoanWeight=$full[3]
            PriorQ4Commerce=([decimal]$geo.FY25[0]+[decimal]$geo.FY25[1])-([decimal]$geo.Nine25[0]+[decimal]$geo.Nine25[1])
        }
    }
    [decimal]$commerceTotal = Get-Sum $base 'Commerce'
    [decimal]$acqWeight = Get-Sum $base 'AcqWeight'
    [decimal]$loanWeight = Get-Sum $base 'LoanWeight'
    foreach ($geo in $base) {
        $gmv = ([decimal]63.694 + ([decimal]65.037 - [decimal]45.131) * [decimal]1.35) * $geo.Commerce / $commerceTotal
        $items = $gmv / [decimal]26.50
        $acq = ([decimal]188.351 + ([decimal]188.105 - [decimal]132.394) * [decimal]1.38) * $geo.AcqWeight / $acqWeight
        $wallet = $WalletBase[$geo.Name]
        $loan = [decimal]20.600 * $geo.LoanWeight / $loanWeight
        @{
            Name=$geo.Name; Raw=$geo.Raw; Baseline=$geo; Items=$items; Ticket=$gmv/$items; GMV=$gmv
            Acquiring=$acq; Wallet=$wallet; Loan=$loan; UnderItems=$items; UnderAcquiring=$acq; UnderWallet=$wallet; UnderLoan=$loan
            MerchandiseYield=$geo.FY[1]/$gmv
            Fee=$geo.FY[0]/($gmv-$geo.FY[1])-[decimal]0.024-([decimal]0.047*$gmv/($gmv-$geo.FY[1]))
            AdYield=[decimal]0.024; ShippingYield=[decimal]0.047
            AcqYield=[decimal]0.73*$geo.FY[2]/$acq; WalletYield=[decimal]0.27*$geo.FY[2]/$wallet
            DeviceYield=$geo.FY[4]/$acq
        }
    }
}

function New-ValuationOpening($Snapshot,$Base,$Inputs) {
    [decimal]$stub = ([decimal]92 - $Constants.StubDays) / $Constants.Q4Days
    $q4 = [decimal]0
    $fy = [decimal]0
    foreach ($geo in $Base) {
        foreach ($item in $geo.Baseline.Q4) { $q4 += $item }
        foreach ($item in $geo.Baseline.FY) { $fy += $item }
    }
    $q4NI = ($q4 * [decimal]0.060 - $Snapshot.Debt * $Inputs.CorporateInterest / 4) * [decimal]0.745
    $plant = $Snapshot.Plant + ([decimal]0.610 - [decimal]0.320)*$stub
    $reserve = $Snapshot.Reserve + [decimal]0.080*$stub
    $commerceWC = $Snapshot.CommerceWC - [decimal]0.200*$stub
    $payment = $Snapshot.Payment + [decimal]0.240*$stub
    $other = $Snapshot.Other - [decimal]0.090*$stub
    $gross = Blend $Snapshot.GrossLoan ([decimal]20.600) $stub
    $allowance = $Snapshot.Allowance * $gross / $Snapshot.GrossLoan
    $funding = $Snapshot.LoanFunding + ($gross - $Snapshot.GrossLoan)*[decimal]0.35
    $netLoan = $gross - $allowance - $funding
    $capital = $plant + $reserve + $commerceWC + $payment + $other + $netLoan
    $netInv = $capital - $Snapshot.Capital
    $borrow = $Snapshot.L * $netInv
    $cashMove = $q4NI*$stub - $netInv + $borrow
    @{
        Plant=$plant; Reserve=$reserve; CommerceWC=$commerceWC; Payment=$payment; Other=$other
        GrossLoan=$gross; Allowance=$allowance; LoanFunding=$funding; NetLoan=$netLoan; Capital=$capital
        Debt=$Snapshot.Debt+$borrow; Equity=$capital-$Snapshot.Debt-$borrow
        Excess=$Snapshot.Excess+$cashMove; StubNetIncome=$q4NI*$stub; StubInvestment=$netInv
        StubBorrowing=$borrow; StubCash=$cashMove; FY26=$fy; Q426=$q4
    }
}

function Get-Activity($Previous,[string]$ID,$Path,[int]$Year,$Inputs) {
    $rows = foreach ($old in $Previous) {
        $baseGeo = $old.Baseline
        [decimal]$fade = ([decimal]$Year - 1)/9
        [decimal]$stress = 0
        if ($Year -eq 5) { $stress = $Inputs.TroughDepth }
        if ($Year -eq 1) {
            $orders = [decimal]$old.Raw.P1Order; $ticketRate = [decimal]$old.Raw.P1Price
            $acqGrowth = [decimal]$old.Raw.P1Acq; $walletGrowth = [decimal]$old.Raw.P1Wallet
            $loanGrowth = [decimal]$old.Raw.P1Loans
        } else {
            $index = $Year - 2
            $relative = [decimal]$old.Raw.Relative * (1-$fade)
            $orders = [decimal]$Path.Orders[$index] + $relative + $Inputs.OrderGrowth*(1-($fade*[decimal]0.80))
            $ticketRate = Blend ([decimal]0.022) $Inputs.NominalTicketGrowth $fade
            $acqGrowth = [decimal]$Path.Acq[$index] + $relative
            $walletGrowth = [decimal]$Path.Wallet[$index] + $relative
            $loanGrowth = [decimal]$Path.Loans[$index] + $relative + $Inputs.LoanGrowth*(1-$fade*[decimal]0.75)
        }
        $underItems = $old.UnderItems*(1+$orders)
        $underAcq = $old.UnderAcquiring*(1+$acqGrowth)
        $ceiling = [decimal]$WalletCeilings[$ID][$old.Name]*$Inputs.WalletCeiling
        if ($Year -gt 1) {
            $headroom = ($ceiling-$old.UnderWallet)/($ceiling*[decimal]0.35)
            if ($headroom -lt 0) { $headroom=0 }
            if ($headroom -lt 1) { $walletGrowth *= $headroom }
        }
        $underWallet = $old.UnderWallet*(1+$walletGrowth)
        $underLoan = $old.UnderLoan*(1+$loanGrowth)
        $ticket = $old.Ticket*(1+$ticketRate)
        $items = $underItems*(1-$stress)
        $gmv = $items*$ticket
        $acq = $underAcq*(1-$stress*[decimal]0.64)
        $wallet = $underWallet*(1-$stress*[decimal]0.35)
        $loan = $underLoan*(1-$stress*[decimal]0.35)
        $mix1P = Blend $old.MerchandiseYield $Inputs.MerchandiseMix $fade
        $merch = $gmv*$mix1P
        $tpGMV = $gmv-$merch
        $feeRate = $old.Fee + [decimal]$Path.FeeDelta*$fade + $Inputs.CommerceFee*([decimal]0.25+[decimal]0.75*$fade)
        $adRate = Blend $old.AdYield ([decimal]$Path.AdsFinal+$Inputs.PaidMediaYield) $fade
        $shippingRate = Blend $old.ShippingYield $Inputs.ShippingCharge $fade
        $transaction = $tpGMV*$feeRate
        $advertising = $tpGMV*$adRate
        $shipmentFee = $items*($ticket*$shippingRate)
        $acqYield = Blend $old.AcqYield ([decimal]0.023+$Inputs.AcquiringYield) $fade
        $walletYield = Blend $old.WalletYield $Inputs.WalletRevenuePerUser $fade
        $paymentRevenue = $acq*$acqYield + $wallet*$walletYield
        $deviceRevenue = $acq*$old.DeviceYield
        $averageLoan = ($old.Loan+$loan)/2
        $yield = Blend ([decimal]0.508) ([decimal]$Path.CreditYield+$Inputs.CreditGrossYield) $fade
        $creditRevenue = $averageLoan*$yield
        if ($Year -eq 1) {
            # The last 12 days of FY27 are replaced by the final 12 days of FY26.
            # Maintain prior Q4 seasonality within each separate local product stream.
            $season = $Constants.StubDays/$Constants.Q4Days
            $retailServiceFY27 = $transaction+$advertising+$shipmentFee
            $retailServiceAdj = $season*$baseGeo.Q4[0]*(1-$retailServiceFY27/$baseGeo.FY[0])
            $transaction += $retailServiceAdj*$transaction/$retailServiceFY27
            $advertising += $retailServiceAdj*$advertising/$retailServiceFY27
            $shipmentFee += $retailServiceAdj*$shipmentFee/$retailServiceFY27
            $merch += $season*$baseGeo.Q4[1]*(1-$merch/$baseGeo.FY[1])
            $paymentRevenue += $season*$baseGeo.Q4[2]*(1-$paymentRevenue/$baseGeo.FY[2])
            $creditRevenue += $season*$baseGeo.Q4[3]*(1-$creditRevenue/$baseGeo.FY[3])
            $deviceRevenue += $season*$baseGeo.Q4[4]*(1-$deviceRevenue/$baseGeo.FY[4])
            $retailStub = $season*($baseGeo.Q4[0]+$baseGeo.Q4[1])/$baseGeo.Commerce
            $gmv = Blend $gmv $old.GMV $retailStub
            $items = Blend $items $old.Items $retailStub
            $acq = Blend $acq $old.Acquiring ($season*[decimal]0.29)
        }
        $retail = $transaction+$advertising+$shipmentFee+$merch
        $fintech = $paymentRevenue+$creditRevenue+$deviceRevenue
        @{
            Name=$old.Name; Raw=$old.Raw; Baseline=$baseGeo; Items=$items; Ticket=$ticket; GMV=$gmv
            Acquiring=$acq; Wallet=$wallet; Loan=$loan; AverageLoan=$averageLoan
            UnderItems=$underItems; UnderAcquiring=$underAcq; UnderWallet=$underWallet; UnderLoan=$underLoan
            MerchandiseYield=$old.MerchandiseYield; Fee=$old.Fee; AdYield=$old.AdYield; ShippingYield=$old.ShippingYield
            AcqYield=$old.AcqYield; WalletYield=$old.WalletYield; DeviceYield=$old.DeviceYield
            Transaction=$transaction; Ads=$advertising; Shipping=$shipmentFee; Merchandise=$merch
            Payments=$paymentRevenue; Credit=$creditRevenue; Devices=$deviceRevenue
            Commerce=$retail; Fintech=$fintech; Revenue=$retail+$fintech
        }
    }
    $rows
}

function Get-SegmentContributions($Local,$Totals) {
    # These relative weights allocate the modeled costs across countries.
    # The filing supplies a geography bridge but no product-line cost matrix.
    $shippingWeight = @(1.08,1.06,0.86,0.99)
    $paymentWeight = @(0.96,1.07,0.93,1.04)
    $trafficWeight = @(1.13,1.02,0.88,0.97)
    [decimal]$shipTotal=0; [decimal]$paymentTotal=0; [decimal]$trafficTotal=0
    for ($i=0; $i -lt $Local.Count; $i++) {
        $shipTotal += $Local[$i].GMV*[decimal]$shippingWeight[$i]
        $paymentTotal += $Local[$i].Acquiring*[decimal]$paymentWeight[$i]
        $trafficTotal += $Local[$i].GMV*[decimal]$trafficWeight[$i]
    }
    for ($i=0; $i -lt $Local.Count; $i++) {
        $geo=$Local[$i]
        $fulfillment=$Totals.Fulfillment*$geo.GMV*[decimal]$shippingWeight[$i]/$shipTotal
        $payments=$Totals.PaymentsCost*$geo.Acquiring*[decimal]$paymentWeight[$i]/$paymentTotal
        $traffic=$Totals.Marketing*$geo.GMV*[decimal]$trafficWeight[$i]/$trafficTotal
        $merchandise=$Totals.MerchandiseCost*$geo.Merchandise/$Totals.Merchandise
        $other=$Totals.CommerceOps*$geo.GMV/$Totals.GMV
        $financingAndLoss=$Totals.CreditCosts*$geo.AverageLoan/$Totals.AverageLoans
        $da=$Totals.DA*$geo.Commerce/$Totals.Commerce
        [pscustomobject]@{ Name=$geo.Name; Revenue=$geo.Revenue; Items=$geo.Items; Ticket=$geo.Ticket; GMV=$geo.GMV; Acquiring=$geo.Acquiring; MAU=$geo.Wallet; GrossLoan=$geo.Loan; Transaction=$geo.Transaction; Ads=$geo.Ads; Shipping=$geo.Shipping; Merchandise=$geo.Merchandise; Payments=$geo.Payments; Credit=$geo.Credit; Devices=$geo.Devices; Fulfillment=$fulfillment; PaymentsCost=$payments; Marketing=$traffic; MerchandiseCost=$merchandise; CommerceOps=$other; CreditCosts=$financingAndLoss; DA=$da; DirectContribution=$geo.Revenue-$fulfillment-$payments-$traffic-$merchandise-$other-$financingAndLoss-$da }
    }
}

function Get-Outcome([string]$ID,$Inputs,[decimal]$Rate,[switch]$NoBorrow,[switch]$HoldRatios) {
    $path=$Paths[$ID]
    $base = @(New-Geographies)
    $snap = New-Snapshot $Inputs
    $opening = New-ValuationOpening $snap $base $Inputs
    [decimal]$debtShare = $snap.L
    if ($NoBorrow) { $debtShare = 0 }
    $previous = $opening
    $local = $base
    $history = @()
    [decimal]$factor = 1
    [decimal]$pv = 0
    for ($year=1; $year -le 10; $year++) {
        $local = @(Get-Activity $local $ID $path $year $Inputs)
        $revenue = Get-Sum $local 'Revenue'
        $commerce = Get-Sum $local 'Commerce'
        $fintech = $revenue-$commerce
        $gmv = Get-Sum $local 'GMV'
        $items = Get-Sum $local 'Items'
        $acq = Get-Sum $local 'Acquiring'
        $wallet = Get-Sum $local 'Wallet'
        $grossLoan = Get-Sum $local 'Loan'
        $averageLoan = Get-Sum $local 'AverageLoan'
        $credit = Get-Sum $local 'Credit'
        $payments = Get-Sum $local 'Payments'
        $merch = Get-Sum $local 'Merchandise'
        $devices = Get-Sum $local 'Devices'
        [decimal]$fade = ([decimal]$year-1)/9
        $risk = [decimal]0
        if ($year -eq 5) { $risk=[decimal]0.027 }
        if ($ID -eq 'D' -and $year -ge 2 -and $year -le 4) { $risk += ([decimal]0.064 - ([decimal]$year-2)*[decimal]0.013) }

        $capitalFade = ([decimal]$year-1)/6
        if ($capitalFade -gt 1) { $capitalFade=1 }
        $fundRatio = Blend ([decimal]0.350) ([decimal]$path.FundingFinal+$Inputs.CreditFunding) $capitalFade
        $allowanceRatio = Blend ([decimal]0.269) ([decimal]0.235) $capitalFade + $risk*[decimal]0.55
        $allowance = $grossLoan*$allowanceRatio
        $funding = $grossLoan*$fundRatio
        $netLoan = $grossLoan-$allowance-$funding
        $fundRate = Blend ([decimal]0.120) ([decimal]$path.FundingCost) $fade + $risk*[decimal]0.22
        $fundCost = ($previous.LoanFunding+$funding)/2*$fundRate
        $afterLossSpread = Blend ([decimal]0.176) ([decimal]$path.CreditNimal+$Inputs.CreditNimal) $fade - $risk
        $provision = $credit - $fundCost - $averageLoan*$afterLossSpread
        $writeoffs = $provision - ($allowance-$previous.Allowance)
        if ($writeoffs -lt 0 -or $provision -lt 0) { throw "Invalid credit reserve roll in $ID P$year" }
        $creditService = $averageLoan*(Blend ([decimal]0.071) ([decimal]0.057) $fade)
        if ($ID -eq 'D' -and $year -ge 2 -and $year -le 3) { $creditService += $averageLoan*[decimal]0.032 }

        $capexRate = Blend ([decimal]0.045) ([decimal]$path.CapexFinal+$Inputs.CapexRatio) $capitalFade
        $capex = $revenue*$capexRate
        $da = $previous.Plant*(Blend ([decimal]0.305) $Inputs.MatureDepreciation $capitalFade) + $capex*[decimal]0.125
        $fulfillment = $gmv*(Blend ([decimal]0.110) ([decimal]$path.ShipCostFinal+$Inputs.FulfillmentCost) $fade)
        if ($year -eq 5) { $fulfillment += $fulfillment*$Inputs.TroughDepth/(1-$Inputs.TroughDepth)*[decimal]0.28 }
        $inventoryCost = $merch*(Blend ([decimal]0.913) ([decimal]0.906) $fade)
        $commerceOps = $gmv*(Blend ([decimal]0.020) ([decimal]0.019) $fade)
        $marketingFinal = $Inputs.TrafficSpending
        if ($ID -eq 'C') { $marketingFinal += [decimal]0.005 }
        $marketing = $gmv*(Blend ([decimal]0.042) $marketingFinal $fade)
        $paymentOps = $acq*(Blend ([decimal]0.0177) $Inputs.PaymentProcessing $fade) + $wallet*[decimal]8.2 + $devices*[decimal]0.86
        $overhead = $revenue*(Blend ([decimal]0.086) ([decimal]0.078+$Inputs.LongRunOverhead) $fade)
        if ($year -ge 4) { $overhead += [decimal]0.020 }
        $sbc = $revenue*[decimal]0.00004
        $cashRetention = $revenue*(Blend ([decimal]0.0075) ([decimal]0.0065) $fade)
        $otherOverhead = $overhead-$sbc-$cashRetention
        $ebit = $revenue - $fulfillment - $inventoryCost - $commerceOps - $marketing - $paymentOps - $fundCost - $provision - $creditService - $otherOverhead - $cashRetention - $sbc - $da

        $purchaseInventory = $merch*(Blend ([decimal]0.198) ([decimal]0.183) $fade)
        $tradeReceivables = $commerce*[decimal]0.020
        $tradePayables = $commerce*(Blend ([decimal]0.168) ([decimal]0.150-$Inputs.WorkingCapital) $fade)
        $commerceWC = $purchaseInventory+$tradeReceivables-$tradePayables
        $payment = $acq*(Blend ([decimal]0.0088) ([decimal]0.0078) $fade)
        $reserve = $Inputs.CashReserve*(Blend ([decimal]1) ($revenue/$opening.FY26) ([decimal]0.65))
        $other = $opening.Other*(Blend ([decimal]1) ($revenue/$opening.FY26) ([decimal]0.50))
        $wc = $commerceWC+$payment+$reserve
        if ($HoldRatios -and $year -ge 8) {
            $ref=$history[6]
            $ebit = $revenue*$ref.EBIT/$ref.Revenue
            $capex = $revenue*$ref.Capex/$ref.Revenue
            $da = $revenue*$ref.DA/$ref.Revenue
            $commerceWC = $revenue*$ref.CommerceWC/$ref.Revenue
            $payment = $revenue*$ref.Payment/$ref.Revenue
            $reserve = $revenue*$ref.Reserve/$ref.Revenue
            $wc = $commerceWC+$payment+$reserve
        }
        $plant = $previous.Plant+$capex-$da
        $netWCInvestment = $wc - ($previous.CommerceWC+$previous.Payment+$previous.Reserve)
        $otherReinvestment = ($netLoan+$other)-($previous.NetLoan+$previous.Other)
        $investment = $capex-$da+$netWCInvestment+$otherReinvestment
        $borrow = $investment*$debtShare
        if ($previous.Debt+$borrow -lt 0) { $borrow = -$previous.Debt }
        $interest = $previous.Debt*$Inputs.CorporateInterest
        $taxRate = Blend ([decimal]0.285) ([decimal]$path.TaxFinal+$Inputs.TaxRate) $fade
        $fxCost = $revenue*(Blend ([decimal]0.0040) ([decimal]0.0025) $fade)
        $pretax = $ebit-$interest-$fxCost
        [decimal]$taxCredits = 0
        if ($year -le 3) { $taxCredits = [decimal]0.055 + [decimal](4-$year)*[decimal]0.022 }
        $tax = $pretax*$taxRate-$taxCredits
        if ($pretax -le 0) { $tax=0 }
        $netIncome = $pretax-$tax
        $owner = $netIncome-$investment+$borrow
        $debt = $previous.Debt+$borrow
        $equity = $previous.Equity+$netIncome-$owner
        $capital = $plant+$wc+$netLoan+$other
        [decimal]$check = $capital-$debt-$equity
        if ([math]::Abs($check) -gt [decimal]0.00000001) { throw "Unbalanced $ID P$year : $check" }
        $factor *= 1+$Rate
        $discounted = $owner/$factor
        $pv += $discounted
        $segmentCosts=@{ Fulfillment=$fulfillment; PaymentsCost=$paymentOps; Marketing=$marketing; MerchandiseCost=$inventoryCost; Merchandise=$merch; CommerceOps=$commerceOps; GMV=$gmv; CreditCosts=$fundCost+$provision+$creditService; AverageLoans=$averageLoan; DA=$da; Commerce=$commerce }
        $geoSchedule=@(Get-SegmentContributions $local $segmentCosts)
        if (-not $HoldRatios) {
            [decimal]$directSum=0
            foreach ($geoRow in $geoSchedule) { $directSum += $geoRow.DirectContribution }
            if ([math]::Abs($directSum-$overhead-$ebit) -gt [decimal]0.00000001) { throw "Segment profit does not reconcile in $ID P$year" }
        }
        $row = @{
            ID=$ID; Period=$year; Revenue=$revenue; Commerce=$commerce; Fintech=$fintech; GMV=$gmv; Items=$items; Acquiring=$acq; MAU=$wallet
            Fees=(Get-Sum $local 'Transaction'); Ads=(Get-Sum $local 'Ads'); Shipping=(Get-Sum $local 'Shipping'); Merchandise=$merch; Payments=$payments; Credit=$credit; Devices=$devices
            Brazil=(Get-Sum @($local[0]) 'Revenue'); Mexico=(Get-Sum @($local[1]) 'Revenue'); Argentina=(Get-Sum @($local[2]) 'Revenue'); OtherGeography=(Get-Sum @($local[3]) 'Revenue')
            Fulfillment=$fulfillment; MerchandiseCost=$inventoryCost; CommerceOps=$commerceOps; Marketing=$marketing; PaymentsCost=$paymentOps
            CreditFundingCost=$fundCost; Provision=$provision; CreditService=$creditService; Overhead=$overhead; SBC=$sbc; Retention=$cashRetention; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; FX=$fxCost; Tax=$tax; TaxRate=$taxRate; TaxCredits=$taxCredits; NI=$netIncome; Nimal=$afterLossSpread
            DA=$da; Capex=$capex; WCInvestment=$netWCInvestment; OtherReinvestment=$otherReinvestment; Investment=$investment; Borrow=$borrow; Owner=$owner; PV=$discounted
            Plant=$plant; CommerceWC=$commerceWC; Payment=$payment; Reserve=$reserve; Other=$other; Capital=$capital; Debt=$debt; Equity=$equity; Check=$check
            GrossLoan=$grossLoan; Allowance=$allowance; Writeoffs=$writeoffs; LoanFunding=$funding; NetLoan=$netLoan; CountryRows=$geoSchedule
        }
        $history += $row
        $previous = $row
    }
    [decimal]$g = $Inputs.TerminalGrowth
    [decimal]$R = $Rate
    if ($path.Moat) { $R += $Inputs.MoatReturnSpread }
    $termRevenue = $previous.Revenue*(1+$g)
    $termEBIT = $previous.EBIT*(1+$g)
    $termFX = $previous.FX*(1+$g)
    $termTaxRate = $previous.TaxRate
    $termNopat = $termEBIT*(1-$termTaxRate)
    $termNI = ($termEBIT-$termFX-$previous.Debt*$Inputs.CorporateInterest)*(1-$termTaxRate)
    $termInvestment = $termNopat*$g/$R
    $termCash = $termNI-$termInvestment+$debtShare*$termInvestment
    $TV = $termCash/($Rate-$g)
    $pvTV = $TV/$factor
    $raw = ($pv+$pvTV+$opening.Excess)/$Constants.Shares
    $value = $raw
    if ($raw -lt 0) { $value = 0 }
    @{
        ID=$ID; Name=$path.Name; P=$path.Probability; Value=$value; Raw=$raw; Years=$history; Snapshot=$snap; Opening=$opening
        PV=$pv; PVTV=$pvTV; TV=$TV; R=$R; ReinvestmentShare=$g/$R
        TermRevenue=$termRevenue; TermEBIT=$termEBIT; Nopat=$termNopat; TermNI=$termNI; TermInvestment=$termInvestment; TermBorrow=$termInvestment*$debtShare; TermCash=$termCash
    }
}

function Get-Default([decimal]$Rate,$Inputs) {
    $restricted = $Constants.RestrictedCash
    $financingAssets = $Constants.NetLoans + $Constants.PaymentReceivables
    $otherAssets = $Constants.BalanceAssets-$restricted-$financingAssets-$Constants.EligibleLiquid-$Constants.ProductiveAssets
    $recovered = $restricted + $Constants.EligibleLiquid*[decimal]0.90 + $Constants.NetLoans*$Inputs.DistressedLoanRecovery + $Constants.PaymentReceivables*[decimal]0.83 + $Constants.ProductiveAssets*[decimal]0.30 + $otherAssets*[decimal]0.37
    $claims = ($Constants.BalanceAssets-$Constants.Equity) - [decimal]0.385 - [decimal]1.482 + [decimal]0.700
    [decimal]$factor=1
    for ($year=1; $year -le 3; $year++) { $factor*=1+$Rate }
    $raw=($recovered-$claims)/$factor/$Constants.Shares
    $value = $raw
    if ($raw -lt 0) { $value=0 }
    @{ ID='E'; Name=$Paths.E.Name; P=$Paths.E.Probability; Value=$value; Raw=$raw; Recovered=$recovered; Claims=$claims }
}

function Get-Portfolio($Inputs,[decimal]$Rate,[switch]$NoBorrow,[switch]$HoldRatios) {
    $outcomes = @(foreach ($id in 'A','B','C','D') { Get-Outcome $id $Inputs $Rate -NoBorrow:$NoBorrow -HoldRatios:$HoldRatios })
    $outcomes += (Get-Default $Rate $Inputs)
    [decimal]$weighted=0
    [decimal]$probability=0
    foreach ($path in $outcomes) { $weighted += $path.P*$path.Value; $probability += $path.P }
    if ($probability -ne 1) { throw 'Probabilities must sum to one' }
    @{ Outcomes=$outcomes; Value=$weighted }
}

[decimal]$smallCheck=1
foreach ($period in 1..2) { $smallCheck *= [decimal]1.10 }
if ($smallCheck -ne [decimal]1.21 -or [decimal]100/$smallCheck -ne [decimal]100/[decimal]1.21) { throw 'Decimal compounding failed' }
[decimal]$r = $Constants.Treasury+$Constants.ERP
$inputs = Get-Inputs @{}
$portfolio=Get-Portfolio $inputs $r

if ($Mode -eq 'Ranges') {
    $results = foreach ($key in $Assumptions.Keys) {
        $definition=$Assumptions[$key]
        $lowOptions=@{}; $lowOptions[$key]=$definition.Low
        $highOptions=@{}; $highOptions[$key]=$definition.High
        $low=(Get-Portfolio (Get-Inputs $lowOptions) $r).Value
        $high=(Get-Portfolio (Get-Inputs $highOptions) $r).Value
        [pscustomobject]@{ Name=$key; Value=$definition.Value; Low=$definition.Low; High=$definition.High; WeightedLow=$low; WeightedHigh=$high; Swing=[math]::Abs($high-$low) }
    }
    $results | Sort-Object Swing -Descending | Format-Table -AutoSize
    $rangeFile='02-model-ranges.csv'
    if ($BeforeEvidence) { $rangeFile='02-model-ranges-before.csv' }
    $results | Sort-Object Swing -Descending | Export-Csv (Join-Path $PSScriptRoot $rangeFile) -NoTypeInformation
    return
}

$minus = Get-Portfolio $inputs ($r-[decimal]0.01)
$plus = Get-Portfolio $inputs ($r+[decimal]0.01)
$unleveredInvest = Get-Portfolio $inputs $r -NoBorrow
$held = Get-Portfolio $inputs $r -HoldRatios
$valuation = for ($i=0; $i -lt 5; $i++) {
    $path=$portfolio.Outcomes[$i]
    [pscustomobject]@{ ID=$path.ID; Name=$path.Name; Probability=$path.P; Base=$path.Value; Raw=$path.Raw; RMinus=$minus.Outcomes[$i].Value; RPlus=$plus.Outcomes[$i].Value; NoBorrow=$unleveredInvest.Outcomes[$i].Value; Held=$held.Outcomes[$i].Value }
}
$sample = $portfolio.Outcomes[0]
'r={0:P2} g={1:P2} L={2:P6} excess={3:F6} weighted={4:F4}' -f $r,$inputs.TerminalGrowth,$sample.Snapshot.L,$sample.Opening.Excess,$portfolio.Value
$valuation | Format-Table -AutoSize
foreach ($case in $portfolio.Outcomes[0..3]) {
    $p5=$case.Years[4]; $p9=$case.Years[8]; $p10=$case.Years[9]
    '{0}: P5 Rev {1:F2} P10 Rev {2:F2} P10 growth {3:P1} P10 margin {4:P1} PV explicit {5:F2} PV terminal {6:F2} P10 invest {7:F2} terminal invest {8:F2} R {9:P2}' -f $case.ID,$p5.Revenue,$p10.Revenue,($p10.Revenue/$p9.Revenue-1),$p10.Margin,$case.PV,$case.PVTV,$p10.Investment,$case.TermInvestment,$case.R
}

if ($Mode -eq 'Export') {
    $columns = 'ID','Period','Revenue','Commerce','Fintech','Brazil','Mexico','Argentina','OtherGeography','GMV','Items','Acquiring','MAU','Fees','Ads','Shipping','Merchandise','Payments','Credit','Devices','Fulfillment','MerchandiseCost','CommerceOps','Marketing','PaymentsCost','CreditFundingCost','Provision','CreditService','Overhead','SBC','Retention','DA','EBIT','Margin','Interest','FX','Tax','NI','TaxRate','TaxCredits','Capex','WCInvestment','OtherReinvestment','Investment','Borrow','Owner','PV','Plant','CommerceWC','Payment','Reserve','Other','Capital','Debt','Equity','Check','GrossLoan','Allowance','Writeoffs','LoanFunding','NetLoan','Nimal'
    $flat = foreach ($case in $portfolio.Outcomes[0..3]) { foreach ($row in $case.Years) { $out=[ordered]@{}; foreach ($column in $columns) { $out[$column]=$row[$column] }; [pscustomobject]$out } }
    $flat | Export-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
    $valuation | Export-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    $geographies = foreach ($case in $portfolio.Outcomes[0..3]) {
        foreach ($year in $case.Years) {
            foreach ($geo in $year.CountryRows) {
                $record=[ordered]@{ ID=$case.ID; Period=$year.Period }
                foreach ($property in $geo.PSObject.Properties) { $record[$property.Name]=$property.Value }
                [pscustomobject]$record
            }
        }
    }
    $geographies | Export-Csv (Join-Path $PSScriptRoot '02-model-geographies.csv') -NoTypeInformation
    $portfolio | ConvertTo-Json -Depth 9 | Set-Content (Join-Path $PSScriptRoot '02-model-results.json') -Encoding UTF8
}

