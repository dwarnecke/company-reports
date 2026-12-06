param([switch]$Write)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Copy only the declared scenario input tables into a restricted data file.
# These are the already-stated operating assumptions. This audit reads no model schedule.
$modelText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$pathData = [regex]::Match($modelText, '(?ms)^\$paths\s*=\s*(@\{.*?^\})\r?$').Groups[1].Value
$stockData = [regex]::Match($modelText, '(?m)^\$stockPath\s*=\s*(@\{[^\r\n]+\})').Groups[1].Value
if (!$pathData -or !$stockData) { throw 'Driver declarations missing' }
$driverFile = Join-Path $PSScriptRoot '03-refute-drivers.psd1'
$driverPayload = "@{`r`nPaths = $pathData`r`nStock = $stockData`r`n}" -replace '\[decimal\]', ''
Set-Content -LiteralPath $driverFile -Value $driverPayload -Encoding UTF8
$drivers = Import-PowerShellDataFile -LiteralPath $driverFile

# Sourced September balance sheet and 9M flows, model assumptions and 10-Q Note 6 schedule.
$asOf = [datetime]'2026-12-04'
$yield = [decimal]0.0508
$premium = [decimal]0.0462
$r = $yield + $premium
$g = [decimal]0.03
$shares = [decimal]1.037917 + [decimal]0.008069
$tax = [decimal]0.24
$faceDebt = [decimal]7.60
$marketable = [decimal]2.393 + [decimal]2.214 + [decimal]2.354
$netDebt = $faceDebt - $marketable
$capitalShare = $netDebt / ($netDebt + [decimal]13.096)
$revisedTaxRatio = ([decimal]0.594 + [decimal]0.083 + [decimal]0.187) /
    ([decimal]2.530 + [decimal]0.356 + [decimal]0.770)
$refi = [decimal]0.057
$noteTranches = @(
    @{ P=0.750; C=0.0425; Date=[datetime]'2028-05-15' },
    @{ P=1.500; C=0.0140; Date=[datetime]'2030-09-01' },
    @{ P=0.600; C=0.0470; Date=[datetime]'2031-08-15' },
    @{ P=0.650; C=0.0505; Date=[datetime]'2033-05-15' },
    @{ P=1.250; C=0.0540; Date=[datetime]'2036-05-15' },
    @{ P=0.750; C=0.0630; Date=[datetime]'2056-05-15' }
)
$acquiredAmortization = [decimal[]]@(0.197, 0.783, 0.730, 0.702, 0.649, 0.370, 0.135, 0.028)
$creditWeights = [decimal[]]@(0.38,0.29,0.20,0.13)
$historical = @{
    FY25Sales=13.278; FY25EBIT=1.824; FY25NI=1.748; Y26Sales=11.863; Y25Sales=9.710
    Y26EBIT=1.050; Y25EBIT=1.381; Y26NI=1.044; Y25NI=1.347; Y26CFO=3.096; Y26Capex=0.346
    AR=2.222; Prepaid=1.042; AP=1.991; ContractLiability=7.733; Commissions=1.764
    PPE=2.145; Intangible=3.594; Goodwill=10.012; OtherAssets=1.590; Credits=0.450; OtherLiab=1.486
    Q3Dep=0.162; Q3InterestEarned=0.069; Q3InterestPaid=0.081
}
$q4Subscription = ([decimal]4.245 + [decimal]4.255)/2
$q4Services = [decimal]0.120
$q4Sales = $q4Subscription + $q4Services
$fy26Sales = [decimal]$historical.Y26Sales + $q4Sales
$yearEnd = [datetime]'2026-12-31'
$q4Start = [datetime]'2026-09-30'
$dec26Fraction = [decimal]($yearEnd-$asOf).Days / ($yearEnd-$q4Start).Days
$elapsedQ4 = 1-$dec26Fraction
$laterDecemberRevenueFraction = $dec26Fraction * [decimal]0.27
$laterDecemberAmortFraction = $dec26Fraction / 4
$stubCFO = ([decimal]0.37*$fy26Sales - [decimal]$historical.Y26CFO)*[decimal]0.40
$stubCapex = ([decimal]0.03*$fy26Sales - [decimal]$historical.Y26Capex)*$elapsedQ4
$openingCash = $fy26Sales * [decimal]0.04
$openingCom = [decimal]$historical.Commissions + [decimal]0.072
$openingPPE = [decimal]$historical.PPE + $stubCapex - [decimal]$historical.Q3Dep*$elapsedQ4
$openingIntangible = [decimal]$historical.Intangible - $acquiredAmortization[0]*$elapsedQ4
$stubPretax = ($q4Sales*[decimal]0.12 + [decimal]$historical.Q3InterestEarned -
    [decimal]$historical.Q3InterestPaid)*$elapsedQ4
$stubNonWc = $stubPretax*(1-$tax) + ($acquiredAmortization[0] + [decimal]$historical.Q3Dep +
    [decimal]0.14*$q4Sales+[decimal]0.030)*$elapsedQ4 - [decimal]0.072
$openingAdvances = [decimal]$historical.ContractLiability + $stubCFO - $stubNonWc
$openingNWC = [decimal]$historical.AR + [decimal]$historical.Prepaid - [decimal]$historical.AP - $openingAdvances
$openingAssets = $openingCash + [decimal]$historical.AR + [decimal]$historical.Prepaid + $openingCom +
    $openingPPE + $openingIntangible + [decimal]$historical.Goodwill + [decimal]$historical.OtherAssets + [decimal]$historical.Credits
$openingLiab = [decimal]$historical.AP + $openingAdvances + [decimal]$historical.OtherLiab
$openingEquity = $openingAssets - $openingLiab - $faceDebt
$excess = $marketable + $stubCFO - $stubCapex - [decimal]0.100 + [decimal]0.030 -
    $openingCash + [decimal]2.050*[decimal]0.65
if (([decimal]121 / ([decimal]1.10*[decimal]1.10)) -ne 100) { throw 'Decimal check failed' }

function Get-Curve([hashtable]$curve,[int]$t) {
    $years = @($curve.Keys | Sort-Object)
    $lower = $years[0]
    $upper = $years[-1]
    foreach ($knot in $years) {
        if ($knot -le $t) { $lower = $knot }
        if ($knot -ge $t) { $upper = $knot; break }
    }
    if ($lower -eq $upper) { return [decimal]$curve[$lower] }
    $lowerWeight = [decimal]($upper-$t)/($upper-$lower)
    [decimal]$curve[$lower]*$lowerWeight + [decimal]$curve[$upper]*(1-$lowerWeight)
}

function Get-CouponCharge([int]$t,[decimal]$debt,[bool]$dated) {
    $start = $asOf.AddYears($t-1)
    $end = $asOf.AddYears($t)
    $paperRate = if ($t -eq 1) { [decimal]0.0405 } else { $refi }
    $amount = ($debt-[decimal]5.5)*$paperRate
    foreach ($issue in $noteTranches) {
        $originalFraction = [decimal]1
        if ($issue.Date -le $start) { $originalFraction = [decimal]0 }
        elseif ($issue.Date -lt $end) {
            $originalFraction = if ($dated) { [decimal]($issue.Date-$start).Days/($end-$start).Days } else { [decimal]0.5 }
        }
        $amount += [decimal]$issue.P * ($originalFraction*[decimal]$issue.C + (1-$originalFraction)*$refi)
    }
    $amount
}

function Invoke-Audit([string]$id,[decimal]$discountRate,[decimal]$L,[int]$stage,[bool]$freeze) {
    $p = $drivers.Paths[$id]
    $taxBasis = $stage -ge 1
    $useDates = $stage -ge 2
    $trueFreeze = $stage -ge 3
    $customers = [decimal]9200
    $contracted = [decimal]16.25
    $previousCore = $q4Subscription*[decimal]0.99*$dec26Fraction
    $previousUsage = $q4Subscription*[decimal]0.01*$dec26Fraction
    $previousService = $q4Services*$dec26Fraction
    $previousPPA = $acquiredAmortization[0]*$dec26Fraction
    $wc = $openingNWC
    $cash = $openingCash
    $commission = $openingCom
    $ppe = $openingPPE
    $intangible = $openingIntangible
    $goodwill = [decimal]$historical.Goodwill
    $credits = [decimal]$historical.Credits
    $priorDebt = $faceDebt
    $equity = $openingEquity
    $newIntangible = [decimal]0
    $deferredBasisRunoff = [decimal]0
    $discount = [decimal]1
    $yearsPV = [decimal]0
    $held = @{}
    $schedule = [System.Collections.Generic.List[object]]::new()
    for ($t=1; $t -le $p.Years; $t++) {
        $v = @{}
        foreach ($key in $p.Keys) {
            if ($p[$key] -is [hashtable]) { $v[$key] = Get-Curve $p[$key] $t }
        }
        $fadeApplies = $freeze -and $t -gt $p.Fade
        $grossNew = $customers*$v.New
        $newValue = $grossNew*($contracted/$customers)*[decimal]0.73
        $addScope = $contracted*$v.Expand
        $endACV = $contracted*(1-$v.Churn-$v.Down)+$addScope+$newValue
        $annualCore = ($contracted+$endACV)/2
        $annualUse = $annualCore*$v.Meter
        $annualService = ($annualCore+$annualUse)*$v.Service
        $core = $annualCore*(1-$laterDecemberRevenueFraction)+$previousCore
        $usage = $annualUse*(1-$laterDecemberRevenueFraction)+$previousUsage
        $services = $annualService*(1-$laterDecemberRevenueFraction)+$previousService
        $revenue = $core+$usage+$services
        $previousCore = $annualCore*$laterDecemberRevenueFraction
        $previousUsage = $annualUse*$laterDecemberRevenueFraction
        $previousService = $annualService*$laterDecemberRevenueFraction
        $legacyFY = if ($t -lt $acquiredAmortization.Count) { $acquiredAmortization[$t] } else { [decimal]0 }
        $legacyAmort = $legacyFY*(1-$laterDecemberAmortFraction)+$previousPPA
        $previousPPA = $legacyFY*$laterDecemberAmortFraction
        $ar = $revenue*[decimal]0.15
        $prepaid = $revenue*[decimal]0.066
        $payable = $revenue*[decimal]0.127
        $nextCash = $revenue*[decimal]0.04
        $advanceRate = if ($fadeApplies) { $held.Advance } else { $v.Upfront }
        $advance = ($contracted+($endACV-$contracted)*(1-$laterDecemberRevenueFraction))*$advanceRate
        if ($fadeApplies -and $trueFreeze) { $advance = $ar+$prepaid-$payable-$held.Nwc*$revenue }
        $nextWC = $ar+$prepaid-$payable-$advance
        $spendCapex = $revenue * $(if ($fadeApplies) { $held.Capex } else { $v.Capex })
        $deal = $revenue * $(if ($fadeApplies) { $held.Deal } else { $v.MA })
        $boughtAmort = ($newIntangible + $deal*[decimal]0.35)*[decimal]0.20
        $newIntangible += $deal*[decimal]0.70-$boughtAmort
        if ($fadeApplies) {
            $commissionCash = $revenue*$held.CommissionPaid
            $commissionExpense = $revenue*$held.CommissionExp
            $depreciation = $revenue*$held.Dep
            $purchaseExpense = $revenue*$held.Ppa
            $stock = $revenue*$held.Sbc
            $hosting = $revenue*$held.Hosting
            $support = $revenue*$held.Support
            $directService = $revenue*$held.Service
            $sales = $revenue*$held.Sales
            $engineering = $revenue*$held.RD
            $administration = $revenue*$held.GA
            $cashCharges = $revenue*$held.Charges
        } else {
            $commissionCash = $core*[decimal]0.037 + ($newValue+$addScope)*[decimal]0.12
            $commissionExpense = $commission*[decimal]0.34 + $commissionCash*[decimal]0.10
            $depreciation = ($ppe+$spendCapex/2)*[decimal]0.30
            $purchaseExpense = $legacyAmort+$boughtAmort
            $ramp = [decimal][Math]::Min(6,$t-1)/6
            $stock = $revenue*((Get-Curve $drivers.Stock $t)+$v.SBCDelta+[decimal]0.010*$ramp)
            $hosting = $core*$v.Host+$usage*[decimal]0.52
            $support = $core*$v.Support
            $directService = $services*$v.ServiceCost
            $sales = $revenue*($v.Sell+[decimal]0.007*$ramp)
            $engineering = $revenue*$v.RD
            $administration = $revenue*$v.GA
            $cashCharges = $revenue*$v.CashCharges
        }
        $operatingProfit = $revenue - ($hosting+$support+$directService+$sales+$engineering+
            $administration+$stock+$cashCharges+$commissionExpense+$depreciation+$purchaseExpense)
        if ($t -eq 1) {
            $stubSales = $q4Sales*$dec26Fraction
            $operatingProfit = $operatingProfit*(1-$stubSales/$revenue)+$stubSales*[decimal]0.12
        }
        $bookPpa = [decimal][Math]::Min($purchaseExpense,$intangible+$deal*[decimal]0.70)
        if ($fadeApplies -and $trueFreeze) {
            # Hold total D&A mathematically for this diagnostic using the pooled
            # acquisition asset balance if stand-alone acquired intangibles are depleted.
            $goodwill -= $purchaseExpense-$bookPpa
            $bookPpa = $purchaseExpense
            $intangible += [decimal][Math]::Max([decimal]0,$purchaseExpense-($intangible+$deal*[decimal]0.70))
        }
        $intangible += $deal*[decimal]0.70-$bookPpa
        $goodwill += $deal*[decimal]0.30
        $commission += $commissionCash-$commissionExpense
        $ppe += $spendCapex-$depreciation
        $interest = Get-CouponCharge $t $priorDebt $useDates
        $beforeTax = $operatingProfit-$interest
        $bookTax = [decimal][Math]::Max([decimal]0,$tax*$beforeTax)
        $credit = [decimal]0
        if ($t -le 4) { $credit = [decimal][Math]::Min($bookTax,[decimal]0.450*$creditWeights[$t-1]) }
        $credits -= $credit
        $taxCashAdjustment = if ($taxBasis) { $legacyAmort*$revisedTaxRatio } else { [decimal]0 }
        $deferredBasisRunoff += $taxCashAdjustment
        $cashTax = $bookTax-$credit+$taxCashAdjustment
        $ni = $beforeTax-$bookTax
        $workingChange = $nextWC-$wc
        $netInvest = $spendCapex-$depreciation+$deal-$bookPpa+
            $commissionCash-$commissionExpense+$workingChange+$nextCash-$cash
        $borrowing = $L*$netInvest
        $cashToOwner = $beforeTax-$cashTax-$netInvest+$borrowing
        $equity += $ni-$cashToOwner
        $closingDebt = $priorDebt+$borrowing
        $assets = $nextCash+$ar+$prepaid+$commission+$ppe+$intangible+$goodwill+
            [decimal]$historical.OtherAssets+$credits+$deferredBasisRunoff
        $liabs = $payable+$advance+[decimal]$historical.OtherLiab
        $identity = $assets - ($liabs+$closingDebt+$equity)
        if ([Math]::Abs($identity) -gt [decimal]0.000000001) { throw "Balance sheet failure in $id P$t" }
        $discount *= 1+$discountRate
        $checkedPv = $cashToOwner/$discount
        $yearsPV += $checkedPv
        if ($t -eq $p.Fade) {
            $held = @{ Advance=$v.Upfront; Nwc=$nextWC/$revenue; Capex=$v.Capex; Deal=$v.MA
                CommissionPaid=$commissionCash/$revenue; CommissionExp=$commissionExpense/$revenue
                Dep=$depreciation/$revenue; Ppa=$purchaseExpense/$revenue; Sbc=$stock/$revenue
                Hosting=$hosting/$revenue; Support=$support/$revenue; Service=$directService/$revenue
                Sales=$sales/$revenue; RD=$engineering/$revenue; GA=$administration/$revenue; Charges=$cashCharges/$revenue }
        }
        if ($fadeApplies -and $trueFreeze) {
            foreach ($difference in @(
                ($nextWC/$revenue-$held.Nwc),
                ($spendCapex/$revenue-$held.Capex),
                (($depreciation+$bookPpa)/$revenue-$held.Dep-$held.Ppa),
                ($operatingProfit/$revenue-$schedule[$p.Fade-1].Margin)
            )) {
                if ([Math]::Abs($difference) -gt [decimal]0.000000001) { throw "Frozen ratio drift in $id P$t" }
            }
        }
        $schedule.Add([pscustomobject][ordered]@{
            ID=$id; P=$t; Date=$asOf.AddYears($t).ToString('yyyy-MM-dd'); Core=$core; Usage=$usage; Services=$services
            Revenue=$revenue; EBIT=$operatingProfit; Margin=$operatingProfit/$revenue; Interest=$interest
            PPA=$purchaseExpense; LegacyAmort=$legacyAmort; Depreciation=$depreciation; BookTax=$bookTax
            BasisTax=$taxCashAdjustment; CashTax=$cashTax; NetIncome=$ni; NetInvestment=$netInvest
            Owner=$cashToOwner; PV=$checkedPv; Assets=$assets; OperatingLiabs=$liabs; Debt=$closingDebt; Equity=$equity
            BalanceCheck=$identity; NWC=$nextWC; Capex=$spendCapex; Advances=$advance; OpeningCreditUse=$credit
        })
        $customers += $grossNew - $customers*$v.LogoLoss
        $contracted=$endACV
        $wc=$nextWC
        $cash=$nextCash
        $priorDebt=$closingDebt
    }
    $final = $schedule[$p.Years-1]
    $return = if ($p.Moat) { [decimal]0.20 } else { $discountRate }
    $termProfit = $final.EBIT*(1+$g)
    $termNopat = $termProfit*(1-$tax)
    $termInterest = Get-CouponCharge ($p.Years+1) $priorDebt $useDates
    $termNI = ($termProfit-$termInterest)*(1-$tax)
    $termInvest = $termNopat*$g/$return
    $termFlow = $termNI-$termInvest*(1-$L)
    $termValue = $termFlow/($discountRate-$g)
    $unfloored = ($yearsPV+$termValue/$discount+$excess)/$shares
    $shareValue = [decimal][Math]::Max([decimal]0,$unfloored)
    [pscustomobject]@{
        Name=$p.Name; ID=$id; P=[decimal]$p.Prob; Value=$shareValue; Unfloored=$unfloored
        Rows=$schedule.ToArray(); PVFlows=$yearsPV; R=$return; TermNopat=$termNopat; TermNI=$termNI
        TermInvest=$termInvest; TermFlow=$termFlow; TermValue=$termValue; PVTerminal=$termValue/$discount
    }
}

function Invoke-All([decimal]$discountRate,[decimal]$L,[int]$stage,[bool]$hold) {
    $out = [ordered]@{}
    foreach ($id in @('A','B','C','D')) { $out[$id] = Invoke-Audit $id $discountRate $L $stage $hold }
    $lossPool = [decimal]0.60+[decimal]0.90+[decimal]0.80+[decimal]1.10+[decimal]0.50-
        [decimal]7.60-[decimal]0.60
    $discount = [decimal]1
    for ($t=1; $t -le 4; $t++) { $discount *= 1+$discountRate }
    $out.E = [pscustomobject]@{ Name='Balance Sheet Failure'; ID='E'; P=[decimal]0.01
        Value=[decimal][Math]::Max([decimal]0,$lossPool)/$discount/$shares; Unfloored=$lossPool/$discount/$shares }
    $out
}

function Get-Weighted($out,[bool]$roundInputs) {
    $probability = [decimal]0
    $weighted = [decimal]0
    foreach ($path in $out.Values) {
        if (($path.P -ge [decimal]0.10 -and $path.P % [decimal]0.05 -ne 0) -or
            ($path.P % [decimal]0.01 -ne 0)) { throw "Invalid probability step for $($path.ID)" }
        $probability += $path.P
        $inputValue = if ($roundInputs) { [decimal]::Round($path.Value,2) } else { $path.Value }
        $weighted += $path.P*$inputValue
    }
    if ([Math]::Abs($probability-1) -gt [decimal]0.000000001) { throw 'Probability check failed' }
    $weighted
}
$original = Invoke-All $r $capitalShare 0 $false
$taxCorrected = Invoke-All $r $capitalShare 1 $false
$final = Invoke-All $r $capitalShare 3 $false
$modelFade = Invoke-All $r $capitalShare 0 $true
$correctedFade = Invoke-All $r $capitalShare 3 $true
$rateLow = Invoke-All ($r-[decimal]0.01) $capitalShare 3 $false
$rateHigh = Invoke-All ($r+[decimal]0.01) $capitalShare 3 $false
$noNewDebt = Invoke-All $r 0 3 $false

'Opening assets={0:F6}, operating liabilities={1:F6}, debt={2}, operating equity={3:F6}, cash={4:F6}, advances={5:F6}, excess={6:F6}, L={7:P6}' -f $openingAssets,$openingLiab,$faceDebt,$openingEquity,$openingCash,$openingAdvances,$excess,$capitalShare
'r={0:P2}, shares={1}, acquisition DTL runoff ratio={2:P6}' -f $r,$shares,$revisedTaxRatio
'TTM revenue={0:F3}, EBIT={1:F3}, net income={2:F3}; FY26 revenue anchor={3:F3}' -f (([decimal]$historical.FY25Sales+[decimal]$historical.Y26Sales)-[decimal]$historical.Y25Sales),(([decimal]$historical.FY25EBIT+[decimal]$historical.Y26EBIT)-[decimal]$historical.Y25EBIT),(([decimal]$historical.FY25NI+[decimal]$historical.Y26NI)-[decimal]$historical.Y25NI),$fy26Sales
'Original / after tax / final / final from printed values = {0:F8} / {1:F8} / {2:F8} / {3:F8}' -f (Get-Weighted $original $false),(Get-Weighted $taxCorrected $false),(Get-Weighted $final $false),(Get-Weighted $final $true)
foreach ($id in $final.Keys) {
    $p = $final[$id]
    '{0} | original={1:F8} | after tax={2:F8} | final={3:F8} | unfloored={4:F8} | final sensitivities: {5:F8} / {6:F8} / {7:F8} / {8:F8} | former fade={9:F8}' -f $id,$original[$id].Value,$taxCorrected[$id].Value,$p.Value,$p.Unfloored,$rateLow[$id].Value,$rateHigh[$id].Value,$noNewDebt[$id].Value,$correctedFade[$id].Value,$modelFade[$id].Value
    if ($id -eq 'E') { continue }
    'P1, P2, P5, P10, last revenue: {0:F5}, {1:F5}, {2:F5}, {3:F5}, {4:F5}. P1/P2 NI: {5:F6}, {6:F6}. LTM terminal NOPAT {7:F6}; I/term flow/TV/PV(t)/PV(exp): {8:F6}, {9:F6}, {10:F6}, {11:F6}, {12:F6}.' -f $p.Rows[0].Revenue,$p.Rows[1].Revenue,$p.Rows[4].Revenue,$p.Rows[9].Revenue,$p.Rows[-1].Revenue,$p.Rows[0].NetIncome,$p.Rows[1].NetIncome,$p.TermNopat,$p.TermInvest,$p.TermFlow,$p.TermValue,$p.PVTerminal,$p.PVFlows
    if ($Write) {
        $p.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id.csv") -NoTypeInformation -Encoding UTF8
    }
}
if ($Write) {
    $jsonObjects = @(
        foreach ($path in $final.Values) {
            [pscustomobject][ordered]@{ name=$path.Name; probability=$path.P; fair_value=[decimal]::Round($path.Value,2) }
        }
    )
    $jsonText = ConvertTo-Json -InputObject $jsonObjects
    $parsed = ConvertFrom-Json -InputObject $jsonText
    if ($parsed.Count -ne 5) { throw 'JSON count failed' }
    $jsonWeighted = [decimal]0
    for ($i=0; $i -lt $parsed.Count; $i++) {
        if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON schema failed' }
        if ($parsed[$i].name -ne $jsonObjects[$i].name -or
            [decimal]$parsed[$i].probability -ne $jsonObjects[$i].probability -or
            [decimal]$parsed[$i].fair_value -ne $jsonObjects[$i].fair_value) { throw 'JSON data failed' }
        $jsonWeighted += [decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
    }
    if ($jsonWeighted -ne (Get-Weighted $final $true)) { throw 'JSON weighted value failed' }
    $jsonText | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Encoding UTF8
}
