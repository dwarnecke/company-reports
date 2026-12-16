param([ValidateSet('Summary','Ranges','Export')][string]$Mode = 'Summary', [switch]$BeforeEvidence)
$ErrorActionPreference = 'Stop'
# USD millions and millions of shares. Source snapshots: Sep. 2026 10-Q, Dec. 2025 10-K, research schedules.
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$requiredReturn = $treasury + $erp
$shares = [decimal]253.287035
$operatingCash = [decimal]319
$latestDebt = [decimal]3743
$latestDebtCarrying = [decimal]3717
$pension = [decimal]80
$bookEquity = [decimal]6318
$bookInvestments = [decimal]126
$excessAssets = [decimal]116
$openingCapital = $latestDebtCarrying + $bookEquity + $pension - $bookInvestments
$debtShare = $latestDebtCarrying / $openingCapital
$date = [datetime]'2026-12-15'
$stub = @{ NetIncome=100; Dep=82; Capex=36; WC=-38; Dividend=76 }
$stubDebtRepayment = [decimal]$stub.NetIncome + [decimal]$stub.Dep - [decimal]$stub.Capex - [decimal]$stub.WC - [decimal]$stub.Dividend

$parameters = @{
    NA_Gross = [decimal]0.423
    EU_Gross = [decimal]0.384
    EU_Fixed = [decimal]0.174
    EU_Recapture = [decimal]0.016
    NA_Eligibility = [decimal]0.006
    NA_MechanicalJobs = [decimal]0.013
    NA_EndFixed = [decimal]0.159
    NA_EndService = [decimal]0.121
    SP_Gross = [decimal]0.243
    Growth = [decimal]0.020
    Tax = [decimal]0.268
    GermanyTaxableIncomeShare = [decimal]0.10
    CapexShift = [decimal]0
    InventoryDaysShift = [decimal]0
    PayableDaysShift = [decimal]0
    Interest = [decimal]0.055
    MoatReturn = [decimal]0.110
    CoreShock = [decimal]0.07
    SpecialtyShock = [decimal]0.26
    Restructuring = [decimal]0.002
    SpecialtyMultiple = [decimal]7
    EuropeMultiple = [decimal]7.5
    CompanyMultiple = [decimal]8.5
    SaleNetRatio = [decimal]0.90
    ExcessInvestments = $excessAssets
    StubRepayment = $stubDebtRepayment
    LiquidationInventory = [decimal]0.48
}
$ranges = [ordered]@{
    NA_Gross = @(0.405,0.445)
    EU_Gross = @(0.370,0.401)
    EU_Fixed = @(0.155,0.189)
    EU_Recapture = @(-0.005,0.032)
    NA_Eligibility = @(-0.015,0.029)
    NA_MechanicalJobs = @(0.002,0.025)
    NA_EndFixed = @(0.155,0.165)
    NA_EndService = @(0.117,0.125)
    SP_Gross = @(0.228,0.255)
    Growth = @(0.010,0.0275)
    Tax = @(0.245,0.307)
    CapexShift = @(-0.0025,0.006)
    InventoryDaysShift = @(-12,15)
    PayableDaysShift = @(-16,8)
    Interest = @(0.050,0.0725)
    MoatReturn = @(0.100,0.140)
    CoreShock = @(0.045,0.100)
    SpecialtyShock = @(0.13,0.30)
    Restructuring = @(0.001,0.006)
    SpecialtyMultiple = @(5,9)
    EuropeMultiple = @(5.5,9.5)
    CompanyMultiple = @(6.5,10.25)
    SaleNetRatio = @(0.80,0.96)
    ExcessInvestments = @(85,135)
    StubRepayment = @(30,190)
    LiquidationInventory = @(0.30,0.70)
}
if ($BeforeEvidence) {
    $parameters.NA_Gross = [decimal]0.426
    $parameters.EU_Fixed = [decimal]0.170
    $parameters.GermanyTaxableIncomeShare = [decimal]0
}
$paths = [ordered]@{
    A = @{ P=0.40; Name='European Repair'; DebtSpread=0; Moat=$true }
    B = @{ P=0.20; Name='European Attrition'; DebtSpread=0.006; Moat=$true }
    C = @{ P=0.10; Name='Collision Moat Erodes'; DebtSpread=0.008; Moat=$false }
    D = @{ P=0.15; Name='Specialty Sale'; DebtSpread=-0.001; Moat=$true; Exit='SP' }
    E = @{ P=0.05; Name='Insurer Adoption Broadens'; DebtSpread=0; Moat=$true }
    F = @{ P=0.03; Name='Whole Company Sale'; DebtSpread=0; Moat=$true; Close=2 }
    G = @{ P=0.02; Name='Creditor Restructuring'; Close=3 }
    H = @{ P=0.05; Name='Europe Exit'; DebtSpread=-0.003; Moat=$true; Exit='EU' }
}
$segments = [ordered]@{
    # 9M26 third-party sales, Q4 25 actual comparator, Q4 26 judgment; September operating balances.
    # Operating costs: merchandise and other variable/fixed expense rates, D&A and capex.
    NA = @{ Nine=4307; PriorQ4=1373; Q4=1375; AR=536; Inv=1403; PP=649; ROU=611; AP=807;
        OtherNet=-193; Acquired=2880; OtherLT=0; Cash=135; DA=0.033; TerminalDA=0.023; Capex=0.020;
        Gross=0.425; Service=0.121; Fixed=0.161; EndService=0.121; EndFixed=0.159;
        ReceivableRate=0.084; InventoryDays=160; PayableDays=89 }
    EU = @{ Nine=4529; PriorQ4=1562; Q4=1425; AR=675; Inv=1411; PP=624; ROU=528; AP=860;
        OtherNet=-207; Acquired=2580; OtherLT=0; Cash=144; DA=0.031; TerminalDA=0.022; Capex=0.023;
        Gross=0.374; Service=0.125; Fixed=0.194; EndService=0.120; EndFixed=0.170;
        ReceivableRate=0.096; InventoryDays=140; PayableDays=84 }
    SP = @{ Nine=1360; PriorQ4=377; Q4=385; AR=143; Inv=448; PP=123; ROU=144; AP=252;
        OtherNet=-59; Acquired=821; OtherLT=0; Cash=40; DA=0.020; TerminalDA=0.018; Capex=0.016;
        Gross=0.243; Service=0.086; Fixed=0.099; EndService=0.086; EndFixed=0.095;
        ReceivableRate=0.081; InventoryDays=126; PayableDays=68 }
}
# Acquired capital is allocated by historical goodwill and identifiable intangible activity.
# September non-current operating residual: other assets 412 less lease liabilities 1361,
# deferred liabilities 322 and other noncurrent 337, plus pension reclass 80.
$longTermOperatingNet = [decimal](412 - 1361 - 322 - 337 + 80)
$activePeriod = 10
$fadeStart = 5
$germanCutStart = 2028
$germanCutSteps = 5
$distress = @{ Cash=125; AR=0.78; PP=0.62; Intangibles=0.08;
    OtherAssets=125; Investment=95; Admin=175; LeaseExit=225; OtherSenior=125 }

function Blend([decimal]$begin, [decimal]$end, [decimal]$weight) { $begin + ($end-$begin)*$weight }

function ProductFactor($rates) {
    $factor = [decimal]1
    foreach ($rate in $rates) { $factor *= 1 + [decimal]$rate }
    $factor
}

function Get-DriverFactor([string]$segment,[string]$id,[int]$period,$p) {
    $midWeight = [decimal]0
    if ($period -gt 5) { $midWeight = [decimal]($period - 5)/5 }
    switch ($segment) {
        'NA' {
            $claims = Blend -0.014 -0.006 $midWeight
            $capture = [decimal]0.007
            $price = Blend 0.026 0.020 $midWeight
            $parts = [decimal]0.004
            $eligibility = [decimal]$p.NA_Eligibility
            if ($id -eq 'C' -and $period -ge 2) {
                $eligibility -= (Blend 0.054 0.021 $midWeight)
                $capture -= (Blend 0.035 0.010 $midWeight)
                $price -= [decimal]0.008
            }
            if ($id -eq 'E' -and $period -ge 2) {
                $eligibility += (Blend 0.045 0.023 $midWeight)
                $capture += (Blend 0.018 0.007 $midWeight)
            }
            $collision = ProductFactor @($claims,$parts,$eligibility,$capture,$price)
            $mechanical = ProductFactor @($p.NA_MechanicalJobs,0.002,0.004,0.018)
            $paint = ProductFactor @($claims,0.002,0.024)
            $scrap = ProductFactor @(0,0.009)
            return ([decimal]0.47*$collision + [decimal]0.32*$mechanical + [decimal]0.15*$paint + [decimal]0.06*$scrap)
        }
        'EU' {
            $garages = Blend ([decimal]$p.EU_Recapture) 0.002 $midWeight
            $jobs = [decimal]0.004
            $basketCapture = Blend 0.004 -0.002 $midWeight
            if ($id -eq 'B') {
                $garages = Blend -0.028 -0.007 $midWeight
                $basketCapture = [decimal](-0.004)
            }
            if ($period -eq 1 -and $id -ne 'B') { $garages = [decimal]0.004 }
            return (ProductFactor @($garages,$jobs,-0.003,$basketCapture,0.017))
        }
        'SP' {
            # Account, orders/account, units/order, net ASP. Cohort weights are judgments.
            $truck = ProductFactor @(0.010,0.003,0,0.013)
            $rvMarine = ProductFactor @(0.005,-0.004,0,0.013)
            $online = ProductFactor @(0.012,0.002,0.003,0.003)
            return ([decimal]0.55*$truck + [decimal]0.30*$rvMarine + [decimal]0.15*$online)
        }
    }
}

function Get-Floor([decimal]$value) {
    if ($value -gt 0) { return $value }
    [decimal]0
}

function Get-Case([string]$id,$p,[decimal]$discount,[bool]$noBorrowing=$false,[bool]$holdRatios=$false) {
    $path = $paths[$id]
    $discountFactor = [decimal]1
    $borrowingShare = $debtShare
    if ($noBorrowing) { $borrowingShare = [decimal]0 }
    if ($id -eq 'G') {
        $d = $distress
        $recoveryAssets = [decimal]$d.Cash + 1354*[decimal]$d.AR + 3262*[decimal]$p.LiquidationInventory +
            1396*[decimal]$d.PP + 1007*[decimal]$d.Intangibles + [decimal]$d.OtherAssets + [decimal]$d.Investment
        $seniorClaims = $latestDebt + $pension + 1919 + 176 + 120 + 434 + 78 +
            [decimal]$d.Admin + [decimal]$d.LeaseExit + [decimal]$d.OtherSenior
        for ($i=1; $i -le $path.Close; $i++) { $discountFactor *= 1+$discount }
        return [pscustomobject]@{
            ID=$id; Name=$path.Name; P=[decimal]$path.P; Value=[decimal]0;
            Raw=($recoveryAssets-$seniorClaims)/$discountFactor/$shares;
            RecoveryAssets=$recoveryAssets; SeniorClaims=$seniorClaims; Rows=@()
        }
    }
    $segmentRows = [System.Collections.Generic.List[object]]::new()
    $rows = [System.Collections.Generic.List[object]]::new()
    $past = @{}
    $trend = @{}
    $startRates = @{}
    $preFade = @{}
    $debt = $latestDebt-[decimal]$p.StubRepayment
    $residual = $longTermOperatingNet
    $renewalBalance = [decimal]0
    $terminalR = $discount
    if ($path.Moat) { $terminalR = [math]::Max($discount,[decimal]$p.MoatReturn) }
    $openingRecord = $null
    $cumPv = [decimal]0
    $sellerPv = [decimal]0
    $sellerEV = [decimal]0
    $pensionBalance = $pension
    $interestRate = [decimal]$p.Interest + [decimal]$path.DebtSpread
    $nciBase = [decimal]1

    foreach ($key in $segments.Keys) {
        $s = $segments[$key]
        $sales26 = [decimal]$s.Nine + [decimal]$s.Q4
        $fy27Factor = Get-DriverFactor $key $id 1 $p
        $q4Remaining = [decimal]$s.Q4*16/92
        $firstRevenue = $sales26*$fy27Factor + $q4Remaining*(1-$fy27Factor)
        $trend[$key] = $firstRevenue
        $weight = $sales26 / [decimal]13381
        $ar = [decimal]$s.AR + [decimal]$stub.WC*$weight
        $tradeWC = $ar + [decimal]$s.Inv - [decimal]$s.AP + [decimal]$s.OtherNet
        $openFixed = [decimal]$s.PP + [decimal]$s.Acquired + ([decimal]$stub.Capex-[decimal]$stub.Dep)*$weight
        $past[$key] = @{ Rev=$firstRevenue; AR=$ar; Inv=[decimal]$s.Inv; AP=[decimal]$s.AP;
            Other=[decimal]$s.OtherNet; WC=$tradeWC; Fixed=$openFixed; ROU=[decimal]$s.ROU; Cash=[decimal]$s.Cash;
            EBITDA=[decimal]0 }
        $startRates[$key] = @{
            DSO=$ar/$sales26; InventoryDays=([decimal]$s.Inv/($sales26*(1-[decimal]$s.Gross)))*365;
            PayableDays=([decimal]$s.AP/($sales26*(1-[decimal]$s.Gross)))*365;
            Other=[decimal]$s.OtherNet/$sales26
        }
    }
    $priorCapital = $residual
    foreach ($record in $past.Values) { $priorCapital += $record.WC+$record.Fixed+$record.ROU+$record.Cash }
    if ([math]::Abs($priorCapital - ($openingCapital + [decimal]$stub.WC + [decimal]$stub.Capex - [decimal]$stub.Dep)) -gt 0.0001) {
        throw "Opening balance sheet fails $id. $priorCapital versus $( $openingCapital + [decimal]$stub.WC + [decimal]$stub.Capex - [decimal]$stub.Dep )"
    }
    $operatingEquity = $priorCapital-$debt-$pensionBalance
    $openingRecord = [pscustomobject]@{ Capital=$priorCapital; Debt=$debt; Equity=$operatingEquity }
    for ($year=1; $year -le $activePeriod; $year++) {
        $revenue=$merchandise=$service=$fixedCost=$dep=$capex=$changeWC=$ebit=$saleProceeds=$bookExit=$financingExit=[decimal]0
        $arTotal=$invTotal=$apTotal=$otherTotal=$fixedTotal=$rouTotal=$minimumCash=[decimal]0
        $stranded = [decimal]0
        if ($path.Exit -and $year -ge 3 -and $year -le 6) {
            $stranded = [decimal]18*[decimal](7-$year)/4
            if ($path.Exit -eq 'EU') { $stranded *= [decimal]2.5 }
        }
        $transition = ([math]::Min([decimal]$year-1,4))/4
        $fade = ([math]::Max([decimal]$year-5,0))/5
        foreach ($key in $segments.Keys) {
            $s = $segments[$key]
            $prev = $past[$key]
            if ($path.Exit -eq $key -and $year -ge 3) {
                if ($year -eq 3) {
                    $multiple = $p.SpecialtyMultiple
                    if ($key -eq 'EU') { $multiple = $p.EuropeMultiple }
                    $saleProceeds = $prev.EBITDA * $multiple * [decimal]$p.SaleNetRatio
                    # Net allocated operating book capital leaves with the unit.
                    $residualExit = $longTermOperatingNet * ($prev.Cash/$operatingCash)
                    $residual -= $residualExit
                    $bookExit = $prev.WC+$prev.Fixed+$prev.ROU+$prev.Cash+$residualExit
                    $financingExit = [math]::Min($saleProceeds,$debt)
                }
                continue
            }
            if ($year -gt 1) { $trend[$key] *= (Get-DriverFactor $key $id $year $p) }
            $rev = [decimal]$trend[$key]
            if ($year -eq 3) {
                $drawdown = $p.CoreShock
                if ($key -eq 'SP') { $drawdown = $p.SpecialtyShock }
                $rev = $prev.Rev*(1-$drawdown)
            }
            if ($year -eq 4) { $rev *= [decimal]0.950 }
            if ($year -ge 5) { $rev *= (Blend 0.985 0.990 $fade) }

            $endGross = [decimal]$s.Gross
            $endFixed = [decimal]$s.EndFixed
            $endService = [decimal]$s.EndService
            switch ($key) {
                'NA' {
                    $endGross = $p.NA_Gross
                    $endFixed = $p.NA_EndFixed
                    $endService = $p.NA_EndService
                    if ($id -eq 'C') { $endGross -= [decimal]0.018; $endFixed += [decimal]0.010; $endService += [decimal]0.004 }
                    if ($id -eq 'E') { $endGross += [decimal]0.003; $endFixed -= [decimal]0.004 }
                }
                'EU' {
                    $endGross = $p.EU_Gross
                    $endFixed = $p.EU_Fixed
                    if ($id -eq 'B') { $endGross -= [decimal]0.010; $endFixed += [decimal]0.013; $endService += [decimal]0.002 }
                }
                'SP' { $endGross = $p.SP_Gross }
            }
            $gross = Blend $s.Gross ($endGross + [decimal]0.004) $transition
            $gross = Blend $gross $endGross $fade
            $variable = Blend $s.Service $endService $transition
            $fixed = Blend $s.Fixed ($endFixed-[decimal]0.003) $transition
            $fixed = Blend $fixed $endFixed $fade
            $depreciation = Blend $s.DA ($s.TerminalDA+[decimal]0.003) $transition
            $depreciation = Blend $depreciation $s.TerminalDA $fade
            $capitalExpense = [decimal]$s.Capex + [decimal]$p.CapexShift
            if ($year -le 2 -and $key -eq 'EU') { $capitalExpense += [decimal]0.004 }
            if ($year -le 5 -and $id -eq 'E' -and $key -eq 'NA') { $capitalExpense += [decimal]0.003 }
            $dso = Blend $startRates[$key].DSO $s.ReceivableRate $transition
            $dio = (Blend $startRates[$key].InventoryDays $s.InventoryDays $transition) +
                [decimal]$p.InventoryDaysShift*$transition
            $dpo = (Blend $startRates[$key].PayableDays $s.PayableDays $transition) +
                [decimal]$p.PayableDaysShift*$transition
            $otherRatio = $startRates[$key].Other
            if ($year -eq 3) {
                $underUse = ($trend[$key]/$rev-1)
                $fixed += $underUse*[decimal]0.11
                $gross -= [decimal]0.005
                $capitalExpense *= [decimal]0.82
                $dio += 6
                $dpo -= 5
                $dso += [decimal]0.004
            }
            if ($year -eq $fadeStart) {
                $preFade[$key] = @{ Gross=$gross; Variable=$variable; Fixed=$fixed; DA=$depreciation;
                    Capex=$capitalExpense; DSO=$dso; DIO=$dio; DPO=$dpo }
            }
            if ($holdRatios -and $year -gt $fadeStart) {
                $h = $preFade[$key]
                $gross=$h.Gross; $variable=$h.Variable; $fixed=$h.Fixed; $depreciation=$h.DA
                $capitalExpense=$h.Capex; $dso=$h.DSO; $dio=$h.DIO; $dpo=$h.DPO
            }
            $cost = $rev*(1-$gross)
            $selling = $rev*$variable
            $overhead = $rev*$fixed
            $daDollar = $rev*$depreciation
            $cxDollar = $rev*$capitalExpense
            $segmentEbitda = $rev-$cost-$selling-$overhead
            $segmentEbit = $segmentEbitda-$daDollar
            $ar = $rev*$dso
            $inv = $cost*$dio/365
            $ap = $cost*$dpo/365
            $other = $rev*$otherRatio
            $wc = $ar+$inv-$ap+$other
            $fixedAssets = $prev.Fixed + $cxDollar-$daDollar
            $deltaWC = $wc-$prev.WC
            $past[$key] = @{ Rev=$rev; AR=$ar; Inv=$inv; AP=$ap; Other=$other; WC=$wc;
                Fixed=$fixedAssets; ROU=$prev.ROU; Cash=$prev.Cash; EBITDA=$segmentEbitda }
            $revenue+=$rev; $merchandise+=$cost; $service+=$selling; $fixedCost+=$overhead
            $dep+=$daDollar; $capex+=$cxDollar; $changeWC+=$deltaWC; $ebit+=$segmentEbit
            $arTotal+=$ar; $invTotal+=$inv; $apTotal+=$ap; $otherTotal+=$other
            $fixedTotal+=$fixedAssets; $rouTotal+=$prev.ROU; $minimumCash+=$prev.Cash
            $segmentRows.Add([pscustomobject]@{
                ID=$id; Period=$year; Segment=$key; Revenue=$rev; Merch=$cost; Service=$selling;
                FixedExpense=$overhead; DA=$daDollar; EBIT=$segmentEbit; Capex=$cxDollar; AR=$ar; Inventory=$inv;
                AP=$ap; OtherWC=$other; WC=$wc; FixedAssets=$fixedAssets; GrossMargin=$gross
            })
        }
        $programCost = $revenue*[decimal]$p.Restructuring
        if ($year -eq 1) { $programCost += 25 }
        if ($year -eq 2) { $programCost += 8 }
        $programCost += $stranded
        $ebit -= $programCost
        $interest = $debt*$interestRate
        # Tax rate includes the modeled normalized current/deferred mix. $4m use from carryforwards over two years.
        $taxRate = [decimal]$p.Tax
        if ($path.Exit -eq 'EU' -and $year -ge 3) {
            $taxRate -= [decimal]0.012
        } else {
            $germanCuts = [math]::Min([math]::Max($date.Year+$year-$germanCutStart+1,0),$germanCutSteps)
            $taxRate -= [decimal]$germanCuts*[decimal]0.01*[decimal]$p.GermanyTaxableIncomeShare
        }
        $taxBenefit = [decimal]0
        if ($year -le 2) { $taxBenefit = [decimal]2 }
        $taxes = (Get-Floor (($ebit-$interest)*$taxRate))-$taxBenefit
        $nci = $nciBase*$revenue/13381
        $netIncome = $ebit-$interest-$taxes-$nci
        # Phase in the recurring investment in distribution rights, customer books and other
        # capitalized commercial assets required to carry the terminal installed base.
        # Hold physical capex, depreciation and trade working capital ratios at mature levels.
        $normalizedWC = ($arTotal+$invTotal-$apTotal+$otherTotal)*$p.Growth/(1+$p.Growth)
        $sustainableInvestment = ($p.Growth/$terminalR)*$ebit*(1-$taxRate)
        $renewal = $fade * (Get-Floor ($sustainableInvestment-($capex-$dep)-$normalizedWC))
        $renewalBalance += $renewal
        $fixedTotal += $renewalBalance
        $otherReinvestment = $renewal-$saleProceeds
        $organicNI = $capex-$dep+$changeWC
        $netBorrowing = $borrowingShare*($organicNI+$renewal)-$financingExit
        if ($noBorrowing) { $netBorrowing = [math]::Min([decimal]0,$debtShare*($organicNI+$renewal))-$financingExit }
        $endDebt = $debt+$netBorrowing
        if ($endDebt -lt 0) { $netBorrowing = -$debt; $endDebt = [decimal]0 }
        $ownerCF = $netIncome - $organicNI - $otherReinvestment + $netBorrowing
        $operatingCapital = $arTotal+$invTotal-$apTotal+$otherTotal+$fixedTotal+$rouTotal+$minimumCash+$residual
        $equityChange = $netIncome-$ownerCF+$saleProceeds-$bookExit
        $operatingEquity += $equityChange
        $balanceCheck = $operatingCapital-$endDebt-$pensionBalance-$operatingEquity
        $capitalCheck = $operatingCapital-($priorCapital+$organicNI+$renewal-$bookExit)
        if ([math]::Abs($balanceCheck) -gt 0.0001 -or [math]::Abs($capitalCheck) -gt 0.0001) {
            throw "Balance sheet did not balance for $id period $year. $balanceCheck / $capitalCheck"
        }
        $discountFactor *= 1+$discount
        $pvCF = $ownerCF/$discountFactor
        $cumPv += $pvCF
        if ($id -eq 'F' -and $year -le $path.Close) {
            $sellerPv += $pvCF
            if ($year -eq $path.Close) {
                $sellerEV = ($ebit+$dep+[decimal]8)*$p.CompanyMultiple*[decimal]0.98
                $sellerPv += ($sellerEV-$endDebt)/$discountFactor
            }
        }
        $rows.Add([pscustomobject]@{
            ID=$id; Period=$year; Date=$date.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$revenue;
            NA=$past.NA.Rev; EU=$past.EU.Rev; SP=$past.SP.Rev; Merch=$merchandise; Variable=$service;
            FixedExpense=$fixedCost; RunCosts=$programCost; DA=$dep; EBIT=$ebit; Margin=$ebit/$revenue;
            Interest=$interest; Tax=$taxes; TaxRate=$taxRate; NCI=$nci; NetIncome=$netIncome;
            Capex=$capex; WCInvestment=$changeWC; CommercialRenewal=$renewal; OtherReinvestment=$otherReinvestment;
            NetInvestment=$organicNI+$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCF=$ownerCF; PVCF=$pvCF;
            AR=$arTotal; Inv=$invTotal; AP=$apTotal; OtherWC=$otherTotal; WC=$arTotal+$invTotal-$apTotal+$otherTotal;
            FixedCapital=$fixedTotal; ROU=$rouTotal; OperatingCash=$minimumCash; OtherLT=$residual;
            Capital=$operatingCapital; GrossDebt=$endDebt; Pension=$pensionBalance; Equity=$operatingEquity;
            BookExit=$bookExit; SaleProceeds=$saleProceeds; BalanceCheck=$balanceCheck
        })
        if ($path.Exit -and $year -ge 3) { $rows[$rows.Count-1].($path.Exit) = [decimal]0 }
        $debt = $endDebt
        $priorCapital = $operatingCapital
    }
    $terminalRevenue = $rows[9].Revenue*(1+$p.Growth)
    $terminalEbit = $terminalRevenue*$rows[9].Margin
    $terminalNopat = $terminalEbit*(1-$rows[9].TaxRate)
    $terminalNI = ($terminalEbit-$debt*$interestRate)*(1-$rows[9].TaxRate)-$rows[9].NCI*(1+$p.Growth)
    $reinvestRate = $p.Growth/$terminalR
    $terminalInvestment = $reinvestRate*$terminalNopat
    $terminalCF = $terminalNI - $terminalInvestment + $borrowingShare*$terminalInvestment
    $terminalValue = $terminalCF/($discount-$p.Growth)
    $terminalPV = $terminalValue/$discountFactor
    $bridge = [decimal]$p.ExcessInvestments-$pension
    $raw = ($cumPv+$terminalPV+$bridge)/$shares
    if ($id -eq 'F') {
        # The terminal operating schedule is displayed for continuity under the buyer.
        # The transfer price replaces the seller's continuing operating and terminal value.
        $raw = ($sellerPv+$bridge)/$shares
    }
    return [pscustomobject]@{
        ID=$id; Name=$path.Name; P=[decimal]$path.P; Value=(Get-Floor $raw); Raw=$raw;
        ExplicitPV=$cumPv; TerminalPV=$terminalPV; TerminalValue=$terminalValue; TerminalRevenue=$terminalRevenue;
        TerminalNI=$terminalNI; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; R=$terminalR;
        ReinvestRatio=$reinvestRate; TerminalInvestment=$terminalInvestment; TerminalCF=$terminalCF;
        SellerPV=$sellerPv; SellerEV=$sellerEV; Bridge=$bridge; Opening=$openingRecord;
        Rows=$rows; Segments=$segmentRows
    }
}

function Get-Weighted($p) {
    $weighted = [decimal]0
    foreach ($id in $paths.Keys) {
        $case = Get-Case $id $p $requiredReturn
        $weighted += $case.Value*$case.P
    }
    $weighted
}

if ((ProductFactor @(0.10,0.10)) -ne 1.21) { throw 'Compound factor check failed.' }
$knownOwnerCash = [decimal]80+20-30-5-2+7
if ($knownOwnerCash -ne 70) { throw 'Cash flow check failed.' }
if (([decimal]0.0484+[decimal]0.0462) -ne [decimal]0.0946) { throw 'Discount calculation check failed.' }
$probabilitySum = [decimal]0
foreach ($path in $paths.Values) { $probabilitySum += [decimal]$path.P }
if ($probabilitySum -ne 1) { throw 'Probability sum check failed.' }

if ($Mode -eq 'Ranges') {
    $ranked = foreach ($name in $ranges.Keys) {
        $bounds = $ranges[$name]
        $trial = $parameters.Clone()
        $trial[$name] = [decimal]$bounds[0]
        $atLow = Get-Weighted $trial
        $trial[$name] = [decimal]$bounds[1]
        $atHigh = Get-Weighted $trial
        [pscustomobject]@{ Assumption=$name; Base=$parameters[$name]; Low=$bounds[0]; High=$bounds[1];
            ValueLow=[decimal]::Round($atLow,4); ValueHigh=[decimal]::Round($atHigh,4);
            Spread=[decimal]::Round([math]::Abs($atHigh-$atLow),4) }
    }
    $ranked | Sort-Object Spread -Descending | Format-Table -AutoSize
    $rangeFile = '02-model-ranges.csv'
    if ($BeforeEvidence) { $rangeFile = '02-model-ranges-before-evidence.csv' }
    $ranked | Sort-Object Spread -Descending | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot $rangeFile)
    return
}

$baseCases = @(foreach ($id in $paths.Keys) { Get-Case $id $parameters $requiredReturn })
$sens = @(foreach ($case in $baseCases) {
    $id = $case.ID
    $lower = Get-Case $id $parameters ($requiredReturn-[decimal]0.01)
    $higher = Get-Case $id $parameters ($requiredReturn+[decimal]0.01)
    $noLeverage = Get-Case $id $parameters $requiredReturn $true
    $noFade = Get-Case $id $parameters $requiredReturn $false $true
    [pscustomobject]@{ ID=$id; LowRate=$lower.Value; HighRate=$higher.Value; NoNewBorrowing=$noLeverage.Value; HeldRatios=$noFade.Value }
})
$weighted = [decimal]0
foreach ($case in $baseCases) { $weighted += $case.Value*$case.P }
'Rate {0:P2}, debt/capital {1:P5}, shares {2:N6}, opening debt {3:N0}, weighted value {4:N4}' -f $requiredReturn,$debtShare,$shares,($latestDebt-$stubDebtRepayment),$weighted
$baseCases | Select-Object ID,P,Value,Raw,ExplicitPV,TerminalPV,R,TerminalNI,TerminalInvestment,TerminalCF,SellerPV,SellerEV,RecoveryAssets,SeniorClaims |
    Format-Table -AutoSize
$sens | Format-Table -AutoSize

if ($Mode -eq 'Export' -and -not $BeforeEvidence) {
    $baseCases | Select-Object ID,Name,P,Value,Raw,ExplicitPV,TerminalPV,TerminalValue,TerminalRevenue,TerminalEbit,TerminalNopat,TerminalNI,R,ReinvestRatio,TerminalInvestment,TerminalCF,SellerPV,SellerEV,RecoveryAssets,SeniorClaims,Bridge | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.csv')
    $baseCases | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $baseCases | Where-Object { $_.ID -ne 'G' } | ForEach-Object { $_.Segments } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv')
    $sens | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    $schedules = @(
        foreach ($case in $baseCases) {
            if ($case.ID -eq 'G') { continue }
            "### $($case.ID) $($case.Name)"
            ''
            '| P | NA | Europe | Spec. | EBIT | EBIT % | NI | D&A | Capex | dWC | Other | dDebt | Owner CF | WC | Op. capital | Debt | Op. equity |'
            '| --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: |'
            foreach ($x in $case.Rows) {
                '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5:P1} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} | {13:F0} | {14:F0} | {15:F0} | {16:F0} |' -f
                    $x.Period,$x.NA,$x.EU,$x.SP,$x.EBIT,$x.Margin,$x.NetIncome,$x.DA,$x.Capex,$x.WCInvestment,$x.OtherReinvestment,$x.NetBorrowing,$x.OwnerCF,$x.WC,$x.Capital,$x.GrossDebt,$x.Equity
            }
            ''
            'Value {0:F4}, Explicit PV {1:F2}, TV PV {2:F2}, P11 sales {3:F2}, EBIT {4:F2}, NOPAT {5:F2}, NI {6:F2}, investment {7:F2}, FCFE {8:F2}.' -f
                $case.Value,$case.ExplicitPV,$case.TerminalPV,$case.TerminalRevenue,$case.TerminalEbit,$case.TerminalNopat,$case.TerminalNI,$case.TerminalInvestment,$case.TerminalCF
            ''
        }
    )
    $schedules | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
}


