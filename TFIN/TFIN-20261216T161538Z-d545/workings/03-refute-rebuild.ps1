param([switch]$NoExport)
$ErrorActionPreference = 'Stop'

# Read the model's stated scenario inputs only. No forecast code or output is used.
$inputText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$inputBlock = [regex]::Match($inputText, '(?s)(?m)^\$plans = @\{.*?(?=^function Get-DecimalMap)').Value
if (!$inputBlock) { throw 'Missing scenario inputs' }
. ([scriptblock]::Create($inputBlock))

# USD millions and shares in millions. Triumph Q3 10-Q, balance sheet, notes 4/14/17.
$actual = [ordered]@{
    Bank=3446.431; Fact=1832.122; Pay=405.952; HFS=2.396; Allowance=38.595
    Cash=1032.524; Sec=209.770; PPE=86.628; Soft=50.803; Intang=40.765
    Goodwill=355.296; Other=256.190; Deposits=6467.973; Liab=120.258
    Debt=113.491; Equity=978.560; Preferred=45; RWA=6197.9125
    Service=2639.810; Core=678.923; Warehouse=1081.012; Float=570.352; Reserve=379.363
}
$movement = @{
    Bank=85; Fact=75; Pay=20; Allowance=2; Sec=-12; PPE=-1; Soft=1.4; Intang=-2.3
    Other=3; Deposits=-140; Liab=5; Equity=23.3; RWA=180; Service=-180
    Core=45; Warehouse=21; Float=30; Reserve=15
}
$correctFact = [decimal]1832.253 + [decimal]2.886
$correctPay = [decimal]317.999 + [decimal]84.936
$claimsDebt = [decimal]70 + [decimal]51.031
$constantShares = ([decimal]23921510 + (24145411-23911970))/1000000
$r = [decimal]0.0484 + [decimal]0.0462
$g = [decimal]0.035
$leaseAdjustedExcess = [decimal]0
$debtShare = [decimal]$actual.Debt/([decimal]$actual.Debt+[decimal]$actual.Equity)
$annualTax = [decimal]0.245
$matchedDirectFee = [decimal]1.20
$exemptInterchange = [decimal]0.0147
$coveredInterchange = [decimal]0.0040
$shortFactoringDays = @(33,34)
$weights = @{'A'=[decimal]0.40; 'B'=[decimal]0.55; 'C'=[decimal]0.05}
$sizeTargets = @{ A=@(720,1100); B=@(535,650) }
$yearEnds = 2027..2036 | ForEach-Object { [datetime]::new($_,12,16) }
$valueDate = [datetime]::new(2026,12,16)
$quarterStart = [datetime]::new(2026,9,30)
$quarterEnd = [datetime]::new(2026,12,31)
$calendarShare = [decimal](($yearEnds[0]-[datetime]::new(2026,12,31)).Days)/365
$stubShare = [decimal](($quarterEnd-$valueDate).Days)/(($quarterEnd-$quarterStart).Days)

function Df([decimal]$discountRate,[int]$years) {
    [decimal]$factor=1
    for ($year=1; $year -le $years; $year++) { $factor *= 1+$discountRate }
    1/$factor
}
function Total($values) {
    [decimal]$total=0
    foreach ($v in $values) { $total += [decimal]$v }
    $total
}
function Check([decimal]$left,[decimal]$right,[string]$label) {
    if ([math]::Abs($left-$right) -gt [decimal]0.0000001) { throw "$label failed: $left vs $right" }
}
function Avg([decimal]$opening,[decimal]$closing) { ($opening+$closing)/2 }
function Blend([decimal]$calendar,[decimal]$stub) { $calendar*$calendarShare+$stub*$stubShare }
function BalanceAssets($x) {
    (Total @($x.Bank,$x.Fact,$x.Pay,$x.HFS,$x.Cash,$x.Sec,$x.PPE,$x.Soft,$x.Intang,$x.Goodwill,$x.Other))-$x.Allowance
}
function BalanceClaims($x) { Total @($x.Deposits,$x.Liab,$x.Debt,$x.Equity) }
function CoreCapital($x) { $x.Bank+$x.Fact+$x.Pay-$x.Allowance+$x.HFS+$x.Cash+$x.Sec-$x.Deposits }
function OrdinaryFunding($x) { $x.Deposits-$x.Service-$x.Reserve-$x.Core-$x.Float }

Check (121*(Df 0.10 2)) 100 'Known two-year discount'
Check (Total $weights.Values) 1 'Probabilities'
$actual = [ordered]@{} + $actual
foreach ($key in @($actual.Keys)) { $actual[$key]=[decimal]$actual[$key] }
Check (BalanceAssets $actual) 7680.282 'Filed assets'
Check (BalanceClaims $actual) 7680.282 'Filed liabilities and equity'
Check ($actual.Bank+$correctFact+$correctPay) 5684.505 'Filed segment loan attribution'

function Start-Balance([int]$stage) {
    $start = [ordered]@{} + $actual
    if ($stage -ge 1) { $start.Fact=$correctFact; $start.Pay=$correctPay }
    $elapsed = [decimal](($valueDate-$quarterStart).Days)/(($quarterEnd-$quarterStart).Days)
    foreach ($key in $movement.Keys) { $start[$key] += [decimal]$movement[$key]*$elapsed }
    $start.Cash = 0
    $start.Cash = (BalanceClaims $start)-(BalanceAssets $start)
    return $start
}

function Run-Resolution([int]$stage,[decimal]$rate) {
    $balances=$actual
    $fact = if ($stage -ge 1) { $correctFact } else { $balances.Fact }
    $pay = if ($stage -ge 1) { $correctPay } else { $balances.Pay }
    $proceeds = Total @($balances.Cash,($balances.Sec*[decimal]0.94),($balances.Bank*[decimal]0.91),
        ($fact*[decimal]0.84),($pay*[decimal]0.90),($balances.HFS*[decimal]0.90),
        ($balances.PPE*[decimal]0.53),45,($balances.Other*[decimal]0.55))
    $claims = Total @($balances.Deposits,$balances.Liab,$claimsDebt,$balances.Preferred,115)
    $raw = ($proceeds-$claims)*(Df $rate 4)/$constantShares
    [pscustomobject]@{ ID='C'; Proceeds=$proceeds; Claims=$claims; Raw=$raw; Value=[math]::Max([decimal]0,$raw) }
}

function Run-Business([string]$id,[int]$stage,[decimal]$rate,[switch]$NoBorrow,[switch]$HoldRatios) {
    $start=Start-Balance $stage
    $prior=$start
    $loan0=$start.Bank+$start.Fact+$start.Pay
    $financing = if ($NoBorrow) { [decimal]0 } else { $debtShare }
    $plan=$plans[$id]
    $equityReturn = if ($id -eq 'A' -and $stage -lt 5) { [decimal]0.12 } else { $rate }
    [decimal]$availableLegacyTax=5
    [decimal]$postDateLosses=0
    [decimal]$lastSales=544
    $coveredFrom=$null
    $results = for ($i=0; $i -lt $yearEnds.Count; $i++) {
        $p=$i+1
        $d=@{}
        foreach ($key in $plan.Keys) { if ($key -ne 'Probability') { $d[$key]=[decimal]$plan[$key][$i] } }
        $fulfilled=$d.Clients*$d.Jobs/1000000
        $face=$fulfilled*$d.Invoice
        $settled=$d.Paid*$d.PayTicket
        $creditShare = if ($id -eq 'A') { [decimal]0.072-[decimal]0.00065*$p } else { [decimal]0.071-[decimal]0.0015*$p }
        $factoringDays = if ($stage -ge 6 -and $p -le 2) { $shortFactoringDays[$i] } else { 36 }
        $close=[ordered]@{
            Bank=$d.BankLoans; Fact=$face*$factoringDays/365; Pay=$settled*$creditShare*36/365
            RWA=0; HFS=$actual.HFS; Warehouse=$d.Warehouse; Service=$d.Servicing; Core=$d.CoreNIB
            Goodwill=$actual.Goodwill; Preferred=$actual.Preferred
        }
        $close.Reserve=$close.Fact*[decimal]0.205
        $close.Float=$settled*([decimal]2.4+[decimal]0.8/3*[math]::Max(0,4-$p))/365
        $loans=$close.Bank+$close.Fact+$close.Pay
        $close.RWA=$start.RWA+$loans-$loan0-($close.Warehouse-$start.Warehouse)*[decimal]0.1
        $creditEquity=(CoreCapital $start)+($close.RWA-$start.RWA)*[decimal]0.108+[math]::Min(29,8*$p)
        $close.Allowance=($close.Bank*[decimal]0.0085+$close.Fact*[decimal]0.007+$close.Pay*[decimal]0.004)
        $close.Cash=135+[math]::Max([decimal]0,$close.Service-$close.Warehouse*[decimal]0.75)*[decimal]0.46+$loans*[decimal]0.015
        $close.Sec=[math]::Max([decimal]180,[decimal]194+($loans-$loan0)*[decimal]0.045)
        $close.Deposits=0
        $close.Deposits=(CoreCapital $close)-$creditEquity
        $bank=Avg $prior.Bank $close.Bank
        $fact=Avg $prior.Fact $close.Fact
        $pay=Avg $prior.Pay $close.Pay
        $warehouse=Avg $prior.Warehouse $close.Warehouse
        $cre=($bank-$warehouse)*([decimal]0.49-[decimal]0.003*$p)
        $commercial=($bank-$warehouse)*([decimal]0.37+[decimal]0.003*$p)
        $bankGross=$warehouse*[decimal]0.061+$cre*[decimal]0.067+$commercial*[decimal]0.078+
            ($bank-$warehouse-$cre-$commercial)*[decimal]0.064
        $cashInterest=(Avg $prior.Cash $close.Cash)*[decimal]0.037+(Avg $prior.Sec $close.Sec)*[decimal]0.043
        $fundingPrice=[decimal]0.0265-[math]::Max([decimal]0,[decimal]0.0045-[decimal]0.0015*($p-1))
        $fundingExpense=(Avg (OrdinaryFunding $prior) (OrdinaryFunding $close))*$fundingPrice+
            (Avg $prior.Service $close.Service)*[decimal]0.03
        $transferFact=($fact-(Avg $prior.Reserve $close.Reserve))*[decimal]0.033
        $transferPay=($pay-(Avg $prior.Float $close.Float))*[decimal]0.033
        $fee=$d.Fee*$d.Attach
        if ($stage -ge 3) { $fee += $matchedDirectFee-([decimal]$plan.Fee[0]*[decimal]$plan.Attach[0]) }
        $cardSpend=$d.LoadUsers*$d.LoadSpend/1000000
        [decimal]$coveredFraction=0
        if ($stage -ge 4 -and $coveredFrom -and $coveredFrom -le $yearEnds[$i]) {
            $periodStart=$yearEnds[$i-1]
            if ($coveredFrom -le $periodStart) { $coveredFraction=1 }
            else { $coveredFraction=[decimal](($yearEnds[$i]-$coveredFrom).Days+1)/(($yearEnds[$i]-$periodStart).Days) }
        }
        $interchange=$exemptInterchange+($coveredInterchange-$exemptInterchange)*$coveredFraction
        $revenue=[ordered]@{
            Bank=$bankGross+$cashInterest-$fundingExpense+$transferFact+$transferPay+$bank*[decimal]0.0062
            Fact=$face*$d.Discount+$fulfilled*[decimal]1.36-$transferFact
            Pay=$d.Paid*$fee+$pay*[decimal]0.105-$transferPay+$cardSpend*$interchange
            Intel=$d.IntelUsers*$d.IntelArpu/1000000+$d.License
            Corporate=[decimal]6.8+[decimal]0.20*$p
        }
        $cost=[ordered]@{
            Bank=$d.BankFixed+$bank*[decimal]0.0054; Fact=$fulfilled*$d.FactUnit+$d.FactFix
            Pay=$d.Paid*$d.PayUnit+$d.PayFixed+$cardSpend*[decimal]0.0032
            Intel=$d.IntelFix+$revenue.Intel*[decimal]0.16; Corporate=$d.Corporate
        }
        $annualSales=Total $revenue.Values
        $annualCapexProperty=($revenue.Bank*[decimal]0.028+$annualSales*[decimal]0.008)
        $annualCapexSoftware=($annualSales*[decimal]0.034+($revenue.Pay+$revenue.Intel)*[decimal]0.023)
        $stockPay=[decimal]15.0+[decimal]1.07*$p
        $loanProvision=$bank*$d.BankLoss+$fact*$d.FactLoss+$pay*$d.PayLoss
        $dep=$prior.PPE*[decimal]0.138
        $amortSoft=$prior.Soft*[decimal]0.283
        $amortIntang=$prior.Intang*[decimal]0.23
        if ($p -eq 1) {
            $revenue.Bank=Blend $revenue.Bank $q4.BankRevenue
            $revenue.Fact=Blend $revenue.Fact $q4.FactRevenue
            $revenue.Pay=Blend $revenue.Pay $q4.PayRevenue
            $revenue.Intel=Blend $revenue.Intel $q4.IntelRevenue
            $revenue.Corporate=Blend $revenue.Corporate $q4.CorporateOperating
            $cost.Bank=Blend $cost.Bank $q4.BankCost
            $cost.Fact=Blend $cost.Fact $q4.FactCost
            $cost.Pay=Blend $cost.Pay $q4.PayCost
            $cost.Intel=Blend $cost.Intel $q4.IntelCost
            $cost.Corporate=Blend $cost.Corporate $q4.CorpCost
            $stockPay=Blend $stockPay $q4.SBC
            $loanProvision=Blend $loanProvision $q4.Provision
            $dep=Blend $dep $q4.Dep
            $amortSoft=Blend $amortSoft $q4.SoftwareDA
            $amortIntang=Blend $amortIntang $q4.IntangibleDA
        }
        $sales=Total $revenue.Values
        if ($p -eq 1 -and $stage -lt 2) {
            $annualCapexProperty=$revenue.Bank*[decimal]0.028+$sales*[decimal]0.008
            $annualCapexSoftware=$sales*[decimal]0.034+($revenue.Pay+$revenue.Intel)*[decimal]0.023
        }
        $plantCapex=$annualCapexProperty
        $softCapex=$annualCapexSoftware
        if ($p -eq 1) {
            $plantFraction=$plantCapex/($plantCapex+$softCapex)
            $plantCapex=Blend $plantCapex ([decimal]$q4.Capex*$plantFraction)
            $softCapex=Blend $softCapex ([decimal]$q4.Capex*(1-$plantFraction))
        }
        $fadeYear=[math]::Max(0,$p-8)
        $provision=$loanProvision+$sales*[decimal]0.004*$fadeYear
        $runCost=(Total $cost.Values)*[decimal]1.02+$sales*[decimal]0.005*$fadeYear
        $cashMargin=$sales-$runCost-$stockPay-$provision
        $nonCash=$dep+$amortSoft+$amortIntang
        $wcRatio=[decimal]0.10-[decimal]0.003*$fadeYear
        $wc=$wcRatio*($sales-$lastSales)
        $data=[decimal]0.40+$revenue.Intel*[decimal]0.016
        if ($p -eq 8) {
            $reference=@{ Return=($cashMargin-$nonCash)/$sales; Capex=($plantCapex+$softCapex)/$sales
                DA=$nonCash/$sales; WC=$wcRatio }
        }
        if ($HoldRatios -and $p -gt 8) {
            $capitalFactor=$reference.Capex*$sales/($plantCapex+$softCapex)
            $plantCapex*=$capitalFactor
            $softCapex*=$capitalFactor
            $amortFactor=$reference.DA*$sales/$nonCash
            $dep*=$amortFactor
            $amortIntang=[math]::Min($amortIntang*$amortFactor,$prior.Intang+$data)
            $nonCash=$reference.DA*$sales
            $amortSoft=$nonCash-$dep-$amortIntang
            $cashMargin=$sales*$reference.Return+$nonCash
            $runCost=$sales-$stockPay-$provision-$cashMargin
            $wc=$reference.WC*($sales-$lastSales)
        }
        $ebit=$cashMargin-$nonCash
        $interest=$prior.Debt*[decimal]0.0675
        $ebt=$ebit-$interest
        $taxable=[math]::Max([decimal]0,$ebt)
        $postDateLosses+=[math]::Max([decimal]0,-$ebt)
        $lossUsed=[math]::Min($postDateLosses,$taxable*[decimal]0.80)
        $postDateLosses-=$lossUsed
        $taxable-=$lossUsed
        $legacyUsed=[math]::Min($availableLegacyTax,[math]::Min([decimal]0.84,$taxable*[decimal]0.04))
        $availableLegacyTax-=$legacyUsed
        $tax=$taxable*$annualTax-$legacyUsed
        $preferredDividend=$close.Preferred*[decimal]0.07125
        $common=$ebt-$tax-$preferredDividend
        $close.PPE=$prior.PPE+$plantCapex-$dep
        $close.Soft=$prior.Soft+$softCapex-$amortSoft
        $close.Intang=$prior.Intang+$data-$amortIntang
        $close.Other=$prior.Other+$wc*[decimal]1.3
        $close.Liab=$prior.Liab+$wc*[decimal]0.3
        $assetTotal=BalanceAssets $close
        $netCredit=$creditEquity-(CoreCapital $prior)
        $capex=$plantCapex+$softCapex
        $netInvestment=$capex-$nonCash+$wc+$netCredit+$data
        $borrow=$financing*$netInvestment
        $close.Debt=$prior.Debt+$borrow
        $close.Equity=$prior.Equity+$netInvestment-$borrow
        $distribution=$common+$prior.Equity-$close.Equity
        Check $assetTotal (BalanceClaims $close) "$id $p assets and claims"
        Check $distribution ($common+$nonCash-$capex-$wc-$netCredit-$data+$borrow) "$id $p cash flow"
        Check ($assetTotal-(BalanceAssets $prior)-($close.Deposits-$prior.Deposits)-($close.Liab-$prior.Liab)) $netInvestment "$id $p independent asset-change investment"
        $totalCapitalAdjustment=[decimal]563.549-($actual.Equity-$actual.Preferred-$actual.Goodwill-$actual.Intang)
        $cet1=($close.Equity-$close.Preferred-$close.Goodwill-$close.Intang+$totalCapitalAdjustment)/$close.RWA
        if (!$coveredFrom -and $assetTotal -ge 10000) { $coveredFrom=[datetime]::new($yearEnds[$i].Year+1,7,1) }
        $discount=Df $rate $p
        [pscustomobject][ordered]@{
            ID=$id; Period=$p; OperatingRevenue=$sales; NetRevenue=$sales-$interest; Bank=$revenue.Bank; Factoring=$revenue.Fact
            Payments=$revenue.Pay; Intelligence=$revenue.Intel; Corporate=$revenue.Corporate-$interest
            CashExpense=$runCost; SBC=$stockPay; NonInterestExpense=$runCost+$stockPay+$nonCash; Provision=$provision
            EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; PreferredDividend=$preferredDividend
            CommonNI=$common; DA=$nonCash; Capex=$capex; WC=$wc; CreditInvestment=$netCredit; DataRights=$data
            NetInvestment=$netInvestment; Borrow=$borrow; OwnerCF=$distribution; Discount=$discount; PV=$distribution*$discount
            DirectFee=$fee; Invoices=$d.Paid; CardSpend=$cardSpend; Interchange=$interchange; FactoringDays=$factoringDays
            FactoringPurchases=$face
            BankLoans=$close.Bank; FactLoans=$close.Fact; PayLoans=$close.Pay; HFS=$close.HFS; Allowance=$close.Allowance
            Cash=$close.Cash; Securities=$close.Sec; PPE=$close.PPE; Software=$close.Soft; Intangibles=$close.Intang
            Goodwill=$close.Goodwill; OtherAssets=$close.Other; Assets=$assetTotal; Deposits=$close.Deposits
            OtherLiabilities=$close.Liab; Debt=$close.Debt; Equity=$close.Equity; CET1=$cet1; RWA=$close.RWA
        }
        $lastSales=$sales
        $prior=$close
    }
    $last=$results[-1]
    $netOperating=$last.EBIT*(1+$g)
    $terminalInterest=$last.Debt*[decimal]0.0675
    $terminalIncome=($netOperating-$terminalInterest)*(1-$annualTax)-$last.PreferredDividend
    $terminalNOPAT=$netOperating*(1-$annualTax)
    $investment=$terminalNOPAT*$g/$equityReturn
    $terminalDebt=$investment*$financing
    $terminalCF=$terminalIncome+$terminalDebt-$investment
    Check ($investment*$equityReturn) ($g*$terminalNOPAT) "$id terminal reinvestment"
    $unadjustedTV=$terminalCF/($rate-$g)
    [decimal]$lateAdjustment=0
    $coveredTerminal=$coveredFrom
    if ($stage -ge 4 -and $last.Interchange -eq $exemptInterchange) {
        $nextAssets=$last.Assets
        $nextYear=$yearEnds[-1].Year
        while (!$coveredTerminal) {
            $nextAssets*=1+$g
            $nextYear++
            if ($nextAssets -ge 10000) { $coveredTerminal=[datetime]::new($nextYear+1,7,1) }
        }
        $firstCovered=$coveredTerminal.Year-$yearEnds[-1].Year
        $periodEnd=[datetime]::new($coveredTerminal.Year,12,16)
        $periodStart=$periodEnd.AddYears(-1)
        $partYear=[decimal](($periodEnd-$coveredTerminal).Days+1)/(($periodEnd-$periodStart).Days)
        # Value the lower ordinary card rate from its effective date using the same terminal net-investment rule.
        $revenueLinkedCost = if ($HoldRatios) { 1-$last.Margin } else { [decimal]0.018 }
        $unitLoss=$last.CardSpend*($exemptInterchange-$coveredInterchange)*(1-$revenueLinkedCost)*(1-$annualTax)
        $annualLoss=$unitLoss*(1-(1-$financing)*$g/$equityReturn)
        $growDiscount=1
        for ($j=1; $j -le $firstCovered; $j++) { $growDiscount *= (1+$g)/(1+$rate) }
        $lateAdjustment=$annualLoss*$growDiscount*($partYear+(1+$g)/($rate-$g))
    }
    $terminalValue=$unadjustedTV-$lateAdjustment
    $periodPV=Total $results.PV
    $terminalPV=$terminalValue*(Df $rate $results.Count)
    $raw=($periodPV+$terminalPV+$leaseAdjustedExcess)/$constantShares
    [pscustomobject]@{
        ID=$id; Rows=$results; Opening=$start; R=$equityReturn; RRate=$rate; PV=$periodPV; TerminalPV=$terminalPV
        NOPAT=$terminalNOPAT; TerminalNetRevenue=$last.OperatingRevenue*(1+$g)-$terminalInterest; TerminalEBIT=$netOperating
        TerminalInterest=$terminalInterest; TerminalIncome=$terminalIncome; TerminalInvest=$investment
        TerminalBorrow=$terminalDebt; TerminalCF=$terminalCF; TerminalValue=$terminalValue; LateAdjustment=$lateAdjustment
        CoveredFrom=$coveredTerminal; Raw=$raw; Value=[math]::Max([decimal]0,$raw)
    }
}

function Weighted($outcomes) {
    $parts=foreach ($case in $outcomes) { $weights[$case.ID]*$case.Value }
    Total $parts
}

$steps=@(
    'Original rebuild','F1 filed loan split','F2 P1 capex timing','F3 matched direct payment fee',
    'F4 debit interchange','F5 terminal return hurdle','F6 near-term factoring collection'
)
$changes = for ($stage=0; $stage -lt $steps.Count; $stage++) {
    $outcomes=@((Run-Business 'A' $stage $r),(Run-Business 'B' $stage $r),(Run-Resolution $stage $r))
    [pscustomobject]@{ Step=$steps[$stage]; A=$outcomes[0].Value; B=$outcomes[1].Value; C=$outcomes[2].Value; Weighted=(Weighted $outcomes); Cases=$outcomes }
}
Check ([math]::Round($changes[0].A,4)) 70.0517 'Original A published check'
Check ([math]::Round($changes[0].B,4)) 4.7911 'Original B published check'
Check ([math]::Round($changes[0].Cases[2].Raw,4)) -10.5257 'Original C published check'
$final=$changes[-1].Cases
$changes | ForEach-Object { '{0} | A {1:F9} | B {2:F9} | C {3:F9} | weighted {4:F9}' -f $_.Step,$_.A,$_.B,$_.C,$_.Weighted }
$start=Start-Balance 5
'Opening cash {0:F6}; assets {1:F6}; net credit {2:F6}; shares {3}; L {4:P8}' -f $start.Cash,(BalanceAssets $start),(CoreCapital $start),$constantShares,$debtShare
foreach ($case in $final) {
    if ($case.ID -eq 'C') {
        $case | Format-List
        continue
    }
    $case | Select-Object -Property * -ExcludeProperty Rows,Opening | Format-List
    $id=$case.ID
    $finalStage=$steps.Count-1
    $cases=@((Run-Business $id $finalStage ($r-[decimal]0.01)),(Run-Business $id $finalStage ($r+[decimal]0.01)),
        (Run-Business $id $finalStage $r -NoBorrow),(Run-Business $id $finalStage $r -HoldRatios))
    ('{0} sensitivities: {1:F6}, {2:F6}, {3:F6}, {4:F6}' -f $id,$cases[0].Value,$cases[1].Value,$cases[2].Value,$cases[3].Value)
    foreach ($j in 0,1,4,9) {
        $y=$case.Rows[$j]
        '{0} P{1} revenue {2:F6}, NI {3:F6}, EBIT {4:F6}, margin {5:P5}, opex {6:F6}, capex {7:F6}, net investment {8:F6}' -f $id,$y.Period,$y.NetRevenue,$y.CommonNI,$y.EBIT,$y.Margin,$y.NonInterestExpense,$y.Capex,$y.NetInvestment
    }
    foreach ($j in 0,1) {
        $y=$case.Rows[(@(4,9))[$j]]
        if ([math]::Abs($y.NetRevenue/$sizeTargets[$id][$j]-1) -gt [decimal]0.25) { throw "$id P$($y.Period) requires size review." }
    }
    if (!$NoExport) { $case.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "03-refute-outcome-$($id.ToLower()).csv") }
}
$printed = foreach ($case in $final) { [math]::Round($case.Value,2)*$weights[$case.ID] }
'Printed table weighted {0:F2}' -f (Total $printed)
