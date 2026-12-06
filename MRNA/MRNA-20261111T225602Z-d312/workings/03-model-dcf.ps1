# Moderna (MRNA) outcome DCF model as of 2026-11-11
# Units: USD millions except per-share values, ratios and dates.
# All arithmetic is [decimal]. Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function A([string]$Text) {
    [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function Pct([decimal]$Value) { '{0:N2}%' -f ([double]($Value * 100)) }
function Num([decimal]$Value) { '{0:N1}' -f ([double]$Value) }
function Money([decimal]$Value) { '${0:N2}' -f ([double]$Value) }

# Calculation-tool control: 1.25 x 2.00 must equal 2.50.
$KnownTest = [decimal]1.25 * [decimal]2.00
if ($KnownTest -ne [decimal]2.50) { throw 'Decimal arithmetic control failed.' }

# Common constants
$ValuationDate = Get-Date '2026-11-11'
$Treasury10Y = [decimal]4.98 / [decimal]100
$ImpliedERP = [decimal]4.41 / [decimal]100
$R = $Treasury10Y + $ImpliedERP
$Shares = [decimal]428.620975

# Sep. 30, 2026 excess assets, rolled to the valuation date using 42/92 of
# management's midpoint Q4 cash-and-investment increase ($8.2bn less $7.976bn).
$ExcessAtSep30 = [decimal]5475
$Q4CashIncrease = [decimal]8200 - [decimal]7976
$ValuationStubFraction = [decimal]42 / [decimal]92
$ExcessAssets = $ExcessAtSep30 + $Q4CashIncrease * $ValuationStubFraction

# Operating invested capital: required operating cash plus operating assets,
# less non-interest-bearing operating liabilities (Sep. 30, 2026 balance sheet).
$OperatingCash = [decimal]2500
$AR = [decimal]1367
$Inventory = [decimal]313
$Prepaids = [decimal]493
$PPE = [decimal]2036
$ROUAssets = [decimal]687
$OtherNonCurrentAssets = [decimal]596
$AP = [decimal]259
$Accrued = [decimal]1395
$DeferredCurrent = [decimal]268
$OtherCurrentLiabilities = [decimal]106
$DeferredNonCurrent = [decimal]139
$LeaseNonCurrent = [decimal]630
$OtherNonCurrentLiabilities = [decimal]285
$OpeningNWC = $AR + $Inventory + $Prepaids - $AP - $Accrued - $DeferredCurrent - $OtherCurrentLiabilities
$OpeningFixedOther = $OperatingCash + $PPE + $ROUAssets + $OtherNonCurrentAssets - $DeferredNonCurrent - $LeaseNonCurrent - $OtherNonCurrentLiabilities
$OpeningIC = $OpeningNWC + $OpeningFixedOther
$BalanceSheetDebt = [decimal]591 + [decimal]2958
$L = $BalanceSheetDebt / $OpeningIC

# Principal used for interest and maturity schedules.
$OpeningLoanPrincipal = [decimal]600
$OpeningConvertPrincipal = [decimal]3000
$LoanRate = [decimal]9.23 / [decimal]100

# Period 1 is explicitly built from 50/92 of guided Q4 2026 plus 315/365 of
# each outcome's calendar 2027 revenue path.
$Q4RevenueMidpoint = (([decimal]1944 * ([decimal]1 + [decimal]0.20)) - [decimal]1847)
$FutureQ4Fraction = [decimal]50 / [decimal]92
$FY2027Fraction = [decimal]315 / [decimal]365
$FutureQ4Revenue = $Q4RevenueMidpoint * $FutureQ4Fraction

function New-Outcome {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability,
        [decimal[]]$Covid, [decimal[]]$Respiratory, [decimal[]]$TherapeuticOther,
        [decimal[]]$NetMargin, [decimal[]]$TaxRate, [decimal[]]$DARatio,
        [decimal[]]$CapexRatio, [decimal[]]$WCRatio, [decimal[]]$OtherRatio,
        [decimal]$TerminalGrowth, [int]$ForecastPeriods = 10,
        [bool]$DefaultMechanism = $false
    )
    [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; Covid=$Covid;
        Respiratory=$Respiratory; TherapeuticOther=$TherapeuticOther;
        NetMargin=$NetMargin; TaxRate=$TaxRate; DARatio=$DARatio;
        CapexRatio=$CapexRatio; WCRatio=$WCRatio; OtherRatio=$OtherRatio;
        TerminalGrowth=$TerminalGrowth; ForecastPeriods=$ForecastPeriods;
        DefaultMechanism=$DefaultMechanism
    }
}

function P1Segments([decimal]$Covid2027, [decimal]$Resp2027, [decimal]$Other2027) {
    # Guided Q4 stub is allocated $220m COVID and the residual to other revenue.
    [pscustomobject]@{
        Covid = ([decimal]220 * $FutureQ4Fraction) + ($Covid2027 * $FY2027Fraction)
        Respiratory = $Resp2027 * $FY2027Fraction
        Other = (($Q4RevenueMidpoint - [decimal]220) * $FutureQ4Fraction) + ($Other2027 * $FY2027Fraction)
    }
}

$P1O1 = P1Segments 2100 350 650
$P1O2 = P1Segments 2200 600 200
$P1O3 = P1Segments 2200 100 100
$P1O4 = P1Segments 2100 100 100
$P1O5 = P1Segments 2000 100 100

$Outcomes = @()
$Outcomes += New-Outcome 'O1' 'Therapeutic engine' ([decimal]0.30) `
        (@($P1O1.Covid)+(A '2300,2400,2450,2500,2450,2400,2350,2300,2250')) `
        (@($P1O1.Respiratory)+(A '800,1300,1600,1800,1950,2050,2100,2100,2100')) `
        (@($P1O1.Other)+(A '1000,1700,2750,3700,4500,5050,5450,5700,5950')) `
        (A '-0.42,-0.10,0.05,0.12,0.18,0.17,0.14,0.10,0.05,0.03') `
        (A '0,0,0,0.10,0.20,0.22,0.22,0.25,0.25,0.25') `
        (A '0.075,0.055,0.042,0.035,0.03,0.028,0.027,0.027,0.028,0.03') `
        (A '0.065,0.055,0.045,0.035,0.03,0.03,0.03,0.03,0.03,0.03') `
        (A '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02') `
        (A '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01') ([decimal]0.02)

$Outcomes += New-Outcome 'O2' 'Vaccine network' ([decimal]0.28) `
        (@($P1O2.Covid)+(A '2300,2350,2350,2300,2200,2100,2000,1900,1800')) `
        (@($P1O2.Respiratory)+(A '1050,1500,1750,1900,2050,2200,2350,2500,2700')) `
        (@($P1O2.Other)+(A '200,250,300,300,330,320,300,280,227')) `
        (A '-0.43,-0.16,0,0.06,0.10,0.09,0.075,0.06,0.045,0.03') `
        (A '0,0,0,0.10,0.20,0.22,0.23,0.24,0.25,0.25') `
        (A '0.075,0.06,0.05,0.045,0.04,0.038,0.037,0.036,0.035,0.035') `
        (A '0.065,0.055,0.045,0.035,0.03,0.031,0.032,0.033,0.034,0.035') `
        (A '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01') `
        (A '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005') ([decimal]0.01)

$Outcomes += New-Outcome 'O3' 'Contracted core' ([decimal]0.24) `
        (@($P1O3.Covid)+(A '2050,1900,1880,1980,1960,1940,1920,1900,1880')) `
        (@($P1O3.Respiratory)+(A '75,75,85,110,110,110,110,110,110')) `
        (@($P1O3.Other)+(A '75,75,85,110,110,110,110,110,110')) `
        (A '-0.55,-0.38,-0.18,-0.04,0.02,0.02,0.015,0.012,0.01,0.01') `
        (A '0,0,0,0,0,0,0.05,0.10,0.15,0.20') `
        (A '0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.032,0.03') `
        (A '0.06,0.05,0.04,0.035,0.03,0.03,0.03,0.03,0.03,0.03') `
        (A '0,0,0,0,0,0,0,0,0,0') `
        (A '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005') ([decimal]0)

$Outcomes += New-Outcome 'O4' 'Partnered retrenchment' ([decimal]0.14) `
        (@($P1O4.Covid)+(A '1750,1350,1420,1580,1650,1670,1690,1700,1710')) `
        (@($P1O4.Respiratory)+(A '75,75,90,110,130,145,160,170,180')) `
        (@($P1O4.Other)+(A '75,75,90,110,120,135,150,150,150')) `
        (A '-0.60,-0.52,-0.32,-0.17,-0.05,-0.04,-0.03,-0.02,-0.005,0.005') `
        (A '0,0,0,0,0,0,0,0,0,0') `
        (A '0.095,0.09,0.08,0.07,0.06,0.05,0.04,0.032,0.027,0.025') `
        (A '0.05,0.04,0.03,0.025,0.02,0.021,0.022,0.023,0.024,0.025') `
        (A '0,0,0,0,0,0,0,0,0,0') `
        (A '0.005,0.005,0.005,0.005,0.005,0.006,0.007,0.008,0.009,0.01') ([decimal]0.005)

$Outcomes += New-Outcome 'O5' 'Creditor resolution' ([decimal]0.04) `
        (@($P1O5.Covid)+(A '1650,1250,1050')) `
        (@($P1O5.Respiratory)+(A '75,75,75')) `
        (@($P1O5.Other)+(A '75,75,75')) `
        (A '-0.65,-0.65,-0.55,-0.60') `
        (A '0,0,0,0') `
        (A '0.10,0.10,0.10,0.10') `
        (A '0.04,0.03,0.025,0.02') `
        (A '0,0,0,-0.05') `
        (A '0,0,0,0') ([decimal]0) 4 $true

# Q3 2026 D&A was $68m ($190m nine-month less $122m six-month), or $272m
# annualized. Period 1 holds that latest-quarter run rate in every outcome.
foreach ($o in $Outcomes) {
    $p1Revenue = $o.Covid[0] + $o.Respiratory[0] + $o.TherapeuticOther[0]
    $o.DARatio[0] = [decimal]272 / $p1Revenue
}

$probabilitySum = [decimal]0
foreach ($o in $Outcomes) { $probabilitySum += $o.Probability }
$probabilityDifference = $probabilitySum-[decimal]1
if ($probabilityDifference -lt 0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) { throw 'Outcome probabilities do not sum to one.' }

function Invoke-Case {
    param(
        [pscustomobject]$Outcome,
        [decimal]$DiscountRate = $R,
        [bool]$UseBorrowing = $true,
        [bool]$HoldPreFade = $false
    )

    $rows = @()
    $nwc = $OpeningNWC
    $fixedOther = $OpeningFixedOther
    $debtCarrying = $BalanceSheetDebt
    $loanDebt = $OpeningLoanPrincipal
    $convertDebt = $OpeningConvertPrincipal
    $discountFactor = [decimal]1
    $pvCash = [decimal]0
    $preFadeGrowth = if ($Outcome.ForecastPeriods -ge 5) {
        (($Outcome.Covid[4]+$Outcome.Respiratory[4]+$Outcome.TherapeuticOther[4]) /
        ($Outcome.Covid[3]+$Outcome.Respiratory[3]+$Outcome.TherapeuticOther[3])) - [decimal]1
    } else { [decimal]0 }
    $p5Revenue = if ($Outcome.ForecastPeriods -ge 5) { $Outcome.Covid[4]+$Outcome.Respiratory[4]+$Outcome.TherapeuticOther[4] } else { [decimal]0 }

    for ($t=1; $t -le $Outcome.ForecastPeriods; $t++) {
        $i = $t-1
        if ($HoldPreFade -and $t -ge 6) {
            $previousRevenue = [decimal]$rows[-1].Revenue
            $revenue = $previousRevenue * ([decimal]1 + $preFadeGrowth)
            $covid = $revenue * ($Outcome.Covid[4] / $p5Revenue)
            $resp = $revenue * ($Outcome.Respiratory[4] / $p5Revenue)
            $otherRevenue = $revenue * ($Outcome.TherapeuticOther[4] / $p5Revenue)
            $netMargin = $Outcome.NetMargin[4]
            $taxRate = $Outcome.TaxRate[4]
            $daRatio = $Outcome.DARatio[4]
            $capexRatio = $Outcome.CapexRatio[4]
            $wcRatio = $Outcome.WCRatio[4]
            $otherRatio = $Outcome.OtherRatio[4]
        } else {
            $covid = $Outcome.Covid[$i]
            $resp = $Outcome.Respiratory[$i]
            $otherRevenue = $Outcome.TherapeuticOther[$i]
            $revenue = $covid + $resp + $otherRevenue
            $netMargin = $Outcome.NetMargin[$i]
            $taxRate = $Outcome.TaxRate[$i]
            $daRatio = $Outcome.DARatio[$i]
            $capexRatio = $Outcome.CapexRatio[$i]
            $wcRatio = $Outcome.WCRatio[$i]
            $otherRatio = $Outcome.OtherRatio[$i]
        }

        # Opening-debt interest. The convertible is 0% until March 2032; period 6
        # charges eight months at the filed 9.23% refinancing benchmark, then all
        # refinanced debt carries 9.23% from period 7.
        if ($t -le 5) {
            $interest = $loanDebt * $LoanRate
        } elseif ($t -eq 6) {
            $interest = ($loanDebt * $LoanRate) + ($convertDebt * $LoanRate * ([decimal]8/[decimal]12))
        } else {
            $interest = ($loanDebt + $convertDebt) * $LoanRate
        }

        $netIncome = $revenue * $netMargin
        if ($netIncome -gt 0 -and $taxRate -gt 0) {
            $pretax = $netIncome / ([decimal]1 - $taxRate)
            $tax = $pretax - $netIncome
        } else {
            $pretax = $netIncome
            $tax = [decimal]0
        }
        $operatingIncome = $pretax + $interest
        $operatingCost = $revenue - $operatingIncome
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $wcInvestment = $revenue * $wcRatio
        $otherInvestment = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $caseL = if ($Outcome.DefaultMechanism) { [decimal]0 } else { $L }
        $netBorrowing = if ($UseBorrowing) { $caseL * $netInvestment } else { [decimal]0 }
        $ownerCashBefore = $netIncome + $da - $capex - $wcInvestment - $otherInvestment
        $ownerCashAfter = $ownerCashBefore + $netBorrowing

        $openingICPeriod = $nwc + $fixedOther
        $nwc += $wcInvestment
        $fixedOther += $capex - $da + $otherInvestment
        $endingIC = $nwc + $fixedOther
        $openingDebtPeriod = $debtCarrying
        $debtCarrying += $netBorrowing

        if ($netBorrowing -ge 0) {
            $loanDebt += $netBorrowing
        } else {
            $repay = -$netBorrowing
            $loanRepay = if ($repay -lt $loanDebt) { $repay } else { $loanDebt }
            $loanDebt -= $loanRepay
            $repay -= $loanRepay
            if ($repay -gt 0) {
                $convertDebt = if (($convertDebt-$repay) -gt 0) { $convertDebt-$repay } else { [decimal]0 }
            }
        }
        if ($t -eq 6) {
            $loanDebt += $convertDebt
            $convertDebt = [decimal]0
        }

        $discountFactor *= ([decimal]1 + $DiscountRate)
        $pv = $ownerCashAfter / $discountFactor
        $pvCash += $pv
        $endDate = $ValuationDate.AddYears($t).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{
            Period=$t; EndDate=$endDate; Covid=$covid; Respiratory=$resp;
            TherapeuticOther=$otherRevenue; Revenue=$revenue; NetMargin=$netMargin;
            OperatingCost=$operatingCost; OperatingIncome=$operatingIncome;
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome;
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment;
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment;
            NetBorrowing=$netBorrowing; OwnerCashBefore=$ownerCashBefore;
            OwnerCashAfter=$ownerCashAfter; OpeningNWC=($nwc-$wcInvestment);
            EndingNWC=$nwc; OpeningFixedOther=($fixedOther-$capex+$da-$otherInvestment);
            EndingFixedOther=$fixedOther; OpeningIC=$openingICPeriod; EndingIC=$endingIC;
            OpeningDebt=$openingDebtPeriod; EndingDebt=$debtCarrying;
            OwnerCapital=($endingIC-$debtCarrying); DiscountFactor=$discountFactor; PV=$pv;
            DARatio=$daRatio; CapexRatio=$capexRatio; WCRatio=$wcRatio;
            OtherRatio=$otherRatio; TaxRate=$taxRate
        }
    }

    $terminal = $null
    $eventNetClaim = [decimal]0
    $pvEvent = [decimal]0
    if (-not $Outcome.DefaultMechanism) {
        $last = $rows[-1]
        $terminalRevenue = [decimal]$last.Revenue * ([decimal]1 + $Outcome.TerminalGrowth)
        $terminalNetIncome = $terminalRevenue * [decimal]$last.NetMargin
        $terminalTaxRate = [decimal]$last.TaxRate
        $terminalInterest = ($loanDebt + $convertDebt) * $LoanRate
        if ($terminalNetIncome -gt 0 -and $terminalTaxRate -gt 0) {
            $terminalPretax = $terminalNetIncome / ([decimal]1 - $terminalTaxRate)
            $terminalTax = $terminalPretax - $terminalNetIncome
        } else {
            $terminalPretax = $terminalNetIncome
            $terminalTax = [decimal]0
        }
        $terminalOperatingIncome = $terminalPretax + $terminalInterest
        $terminalNOPAT = $terminalOperatingIncome * ([decimal]1 - $terminalTaxRate)
        $terminalDA = $terminalRevenue * [decimal]$last.DARatio
        $terminalCapex = $terminalRevenue * [decimal]$last.CapexRatio
        $terminalWC = $terminalRevenue * [decimal]$last.WCRatio
        $terminalOther = $terminalRevenue * [decimal]$last.OtherRatio
        $terminalNetInvestment = $terminalCapex-$terminalDA+$terminalWC+$terminalOther
        $terminalBorrowing = if ($UseBorrowing) { $L*$terminalNetInvestment } else { [decimal]0 }
        $terminalOwnerCash = $terminalNetIncome+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrowing
        $terminalValue = $terminalOwnerCash / ($DiscountRate-$Outcome.TerminalGrowth)
        $pvTerminal = $terminalValue / $discountFactor
        $endingTerminalIC = [decimal]$last.EndingIC + $terminalNetInvestment
        $reinvestmentRate = if ($terminalNOPAT -ne 0) { $terminalNetInvestment/$terminalNOPAT } else { [decimal]0 }
        $impliedROC = if ($reinvestmentRate -ne 0) { $Outcome.TerminalGrowth/$reinvestmentRate } else { [decimal]0 }
        $balanceSheetROC = if ($endingTerminalIC -ne 0) { $terminalNOPAT/$endingTerminalIC } else { [decimal]0 }
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; NetMargin=[decimal]$last.NetMargin;
            OperatingMargin=($terminalOperatingIncome/$terminalRevenue);
            DA=$terminalDA; Capex=$terminalCapex; WC=$terminalWC; Other=$terminalOther;
            NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalBorrowing;
            OwnerCash=$terminalOwnerCash; Growth=$Outcome.TerminalGrowth;
            Value=$terminalValue; PV=$pvTerminal; NOPAT=$terminalNOPAT;
            ReinvestmentRate=$reinvestmentRate; ImpliedROC=$impliedROC;
            BalanceSheetROC=$balanceSheetROC; EndingIC=$endingTerminalIC
        }
        $unflooredEquity = $ExcessAssets + $pvCash + $pvTerminal
    } else {
        # Resolution at end of period 4: recover 30% of operating invested capital,
        # then deduct principal debt and $1.6bn wind-down/priority claims. Excess
        # assets are separately included at the valuation date and fund the modeled burn.
        $last = $rows[-1]
        $liquidationRecovery = [decimal]0.30 * [decimal]$last.EndingIC
        $windDownClaims = [decimal]1600
        $eventNetClaim = $liquidationRecovery - ($loanDebt+$convertDebt) - $windDownClaims
        $pvEvent = $eventNetClaim / [decimal]$last.DiscountFactor
        $unflooredEquity = $ExcessAssets + $pvCash + $pvEvent
    }
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; Terminal=$terminal; PVCash=$pvCash;
        PVEvent=$pvEvent; EventNetClaim=$eventNetClaim; UnflooredEquity=$unflooredEquity;
        Equity=$equity; PerShare=($equity/$Shares); DiscountRate=$DiscountRate;
        UseBorrowing=$UseBorrowing; HoldPreFade=$HoldPreFade
    }
}

$Results = @()
foreach ($o in $Outcomes) {
    $base = Invoke-Case $o $R $true $false
    $noBorrow = Invoke-Case $o $R $false $false
    $lowRate = Invoke-Case $o ($R-[decimal]0.01) $true $false
    $highRate = Invoke-Case $o ($R+[decimal]0.01) $true $false
    $holdFade = if ($o.DefaultMechanism) { $null } else { Invoke-Case $o $R $true $true }
    $Results += [pscustomobject]@{ Base=$base; NoBorrow=$noBorrow; LowRate=$lowRate; HighRate=$highRate; HoldFade=$holdFade }
}

Write-Output "CONTROL | 1.25 x 2.00 = $KnownTest"
Write-Output "CONSTANTS | Treasury=$(Pct $Treasury10Y) | ERP=$(Pct $ImpliedERP) | r=$(Pct $R) | Shares=$(Num $Shares)m | Sep30 excess=$(Num $ExcessAtSep30) | Stub cash=$(Num ($Q4CashIncrease*$ValuationStubFraction)) | Valuation excess=$(Num $ExcessAssets) | Opening IC=$(Num $OpeningIC) | Debt=$(Num $BalanceSheetDebt) | L=$(Pct $L)"
Write-Output "P1_COMPONENT | Guided Q4 midpoint=$(Num $Q4RevenueMidpoint) | Future Q4 fraction=$(Pct $FutureQ4Fraction) | FY2027 fraction=$(Pct $FY2027Fraction) | Future Q4 revenue=$(Num $FutureQ4Revenue)"
Write-Output "P1_BENCHMARK | Line | FY2026 guidance | Q3 annualized excluding identified one-offs"
$guidanceMidRevenue = [decimal]1944 * ([decimal]1+[decimal]0.20)
$guidanceMidOpMargin = ($guidanceMidRevenue-[decimal]1700-[decimal]2700-[decimal]1000)/$guidanceMidRevenue
$q3OpMargin = [decimal]130/[decimal]1313
Write-Output ("P1_BENCHMARK | Revenue | 2,235.6-2,430.0 (midpoint 2,332.8) | {0}" -f (Num ([decimal]1313*4)))
Write-Output ("P1_BENCHMARK | Operating margin | {0} midpoint-derived | {1}" -f (Pct $guidanceMidOpMargin),(Pct $q3OpMargin))
Write-Output ("P1_BENCHMARK | Capex | 200.0 | {0}" -f (Num (([decimal]146-[decimal]99)*4)))
Write-Output ("P1_BENCHMARK | D&A | not guided | {0}" -f (Num (([decimal]190-[decimal]122)*4)))
Write-Output ("P1_BENCHMARK | Tax | negligible | {0} expense; 5.26% Q3 effective rate" -f (Num ([decimal]9*4)))

foreach ($resultSet in $Results) {
    $b = $resultSet.Base
    $o = $b.Outcome
    Write-Output ""
    Write-Output "## $($o.ID) $($o.Name)"
    $p1=$b.Rows[0]
    Write-Output ("P1_OUTCOME | Revenue={0} | Operating margin={1} | Capex={2} | D&A={3} | Tax={4} | Cash operating cost={5}" -f (Num $p1.Revenue),(Pct ($p1.OperatingIncome/$p1.Revenue)),(Num $p1.Capex),(Num $p1.DA),(Num $p1.Tax),(Num ($p1.OperatingCost-$p1.DA)))
    Write-Output "SEGMENTS | Period | End date | COVID | Respiratory | Therapeutic/other | Revenue"
    foreach ($x in $b.Rows) {
        Write-Output ("SEGMENTS | {0} | {1} | {2} | {3} | {4} | {5}" -f $x.Period,$x.EndDate,(Num $x.Covid),(Num $x.Respiratory),(Num $x.TherapeuticOther),(Num $x.Revenue))
    }
    Write-Output "INCOME | Period | Revenue | Operating cost | Operating income | Interest | Pretax | Tax | Net income | Net margin"
    foreach ($x in $b.Rows) {
        Write-Output ("INCOME | {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8}" -f $x.Period,(Num $x.Revenue),(Num $x.OperatingCost),(Num $x.OperatingIncome),(Num $x.Interest),(Num $x.Pretax),(Num $x.Tax),(Num $x.NetIncome),(Pct $x.NetMargin))
    }
    Write-Output "OWNER_CASH | Period | Net income | +D&A | -Capex | -WC investment | -Other reinvestment | +Net borrowing | Owner cash"
    foreach ($x in $b.Rows) {
        Write-Output ("OWNER_CASH | {0} | {1} | {2} | ({3}) | ({4}) | ({5}) | {6} | {7}" -f $x.Period,(Num $x.NetIncome),(Num $x.DA),(Num $x.Capex),(Num $x.WCInvestment),(Num $x.OtherInvestment),(Num $x.NetBorrowing),(Num $x.OwnerCashAfter))
    }
    Write-Output "BALANCE | Period | Opening NWC | Ending NWC | Opening fixed/other | Ending fixed/other | Ending IC | Ending debt | Owner capital"
    foreach ($x in $b.Rows) {
        Write-Output ("BALANCE | {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7}" -f $x.Period,(Num $x.OpeningNWC),(Num $x.EndingNWC),(Num $x.OpeningFixedOther),(Num $x.EndingFixedOther),(Num $x.EndingIC),(Num $x.EndingDebt),(Num $x.OwnerCapital))
    }
    Write-Output "DCF | Period | Owner cash | Discount factor | Present value"
    foreach ($x in $b.Rows) {
        Write-Output ("DCF | {0} | {1} | {2:N6} | {3}" -f $x.Period,[double]$x.OwnerCashAfter,[double]$x.DiscountFactor,(Num $x.PV))
    }
    if ($null -ne $b.Terminal) {
        $t = $b.Terminal
        Write-Output ("TERMINAL | Revenue={0} | Net margin={1} | Operating margin={2} | D&A={3} | Capex={4} | WC={5} | Other reinvestment={6} | Net investment={7} | Net borrowing={8} | Owner cash={9} | g={10} | Reinvestment rate={11} | g/reinvestment={12} | BS ROC={13} | TV={14} | PV(TV)={15}" -f (Num $t.Revenue),(Pct $t.NetMargin),(Pct $t.OperatingMargin),(Num $t.DA),(Num $t.Capex),(Num $t.WC),(Num $t.Other),(Num $t.NetInvestment),(Num $t.NetBorrowing),(Num $t.OwnerCash),(Pct $t.Growth),(Pct $t.ReinvestmentRate),(Pct $t.ImpliedROC),(Pct $t.BalanceSheetROC),(Num $t.Value),(Num $t.PV))
        Write-Output ("VALUATION | PV explicit={0} | PV terminal={1} | Excess assets={2} | Equity={3} | Per share={4} | No borrowing={5} | r-100bp={6} | r+100bp={7} | Pre-fade ratios held={8}" -f (Num $b.PVCash),(Num $t.PV),(Num $ExcessAssets),(Num $b.Equity),(Money $b.PerShare),(Money $resultSet.NoBorrow.PerShare),(Money $resultSet.LowRate.PerShare),(Money $resultSet.HighRate.PerShare),(Money $resultSet.HoldFade.PerShare))
    } else {
        Write-Output ("RESOLUTION | PV explicit={0} | Event net claim={1} | PV event={2} | Excess assets={3} | Unfloored equity={4} | Floored equity={5} | Per share={6} | r-100bp={7} | r+100bp={8}" -f (Num $b.PVCash),(Num $b.EventNetClaim),(Num $b.PVEvent),(Num $ExcessAssets),(Num $b.UnflooredEquity),(Num $b.Equity),(Money $b.PerShare),(Money $resultSet.LowRate.PerShare),(Money $resultSet.HighRate.PerShare))
    }
}

# Reconcile to the Weigh-stage representative economics.
$anchorChecks = @(
    @('O1',5,[decimal]1200), @('O2',5,[decimal]427.5),
    @('O3',5,[decimal]77), @('O4',5,[decimal]-27), @('O5',4,[decimal]-564)
)
foreach ($check in $anchorChecks) {
    $rset = $Results | Where-Object { $_.Base.Outcome.ID -eq $check[0] }
    $actual = [decimal]$rset.Base.Rows[[int]$check[1]-1].OwnerCashBefore
    $anchorDifference = $actual-[decimal]$check[2]
    if ($anchorDifference -lt 0) { $anchorDifference = -$anchorDifference }
    if ($anchorDifference -gt [decimal]0.000001) {
        throw "Weigh-stage owner-cash anchor failed for $($check[0])."
    }
}

$weighted = [decimal]0
foreach ($rset in $Results) { $weighted += [decimal]$rset.Base.Outcome.Probability * [decimal]$rset.Base.PerShare }
Write-Output ""
Write-Output "OUTCOMES | ID | Name | Probability | Per-share value | Weighted contribution"
foreach ($rset in $Results) {
    $b=$rset.Base
    Write-Output ("OUTCOMES | {0} | {1} | {2} | {3} | {4}" -f $b.Outcome.ID,$b.Outcome.Name,(Pct $b.Outcome.Probability),(Money $b.PerShare),(Money ([decimal]$b.Outcome.Probability*[decimal]$b.PerShare)))
}
Write-Output ("OUTCOMES | TOTAL | Scenario value | 100.00% | {0} | {0}" -f (Money $weighted))
