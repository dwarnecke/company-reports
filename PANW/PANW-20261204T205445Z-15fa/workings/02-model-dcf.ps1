param(
    [ValidateSet('Base','Sensitivities','Study','All')][string]$Mode = 'Base',
    [string]$Assumption,
    [decimal]$Value,
    [switch]$WriteSchedules
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-Interpolation([decimal]$First, [decimal]$Last, [int]$Index, [int]$Length) {
    $First + ($Last - $First) * [decimal]$Index / [decimal]$Length
}

function Get-Phase($Points, [int]$Year, [int]$Pivot, [int]$Last) {
    if ($Year -le $Pivot) {
        return Get-Interpolation $Points[0] $Points[1] ($Year - 1) ($Pivot - 1)
    }
    Get-Interpolation $Points[1] $Points[2] ($Year - $Pivot) ($Last - $Pivot)
}

function Get-PresentValue([decimal[]]$Flows, [decimal]$Rate) {
    $present = [decimal]0
    $denominator = [decimal]1
    foreach ($flow in $Flows) {
        $denominator *= [decimal]1 + $Rate
        $present += $flow / $denominator
    }
    $present
}

function Get-Sum($Values) {
    $sum = [decimal]0
    foreach ($item in $Values) { $sum += [decimal]$item }
    $sum
}

function Get-Nonnegative([decimal]$Number) {
    if ($Number -lt 0) { return [decimal]0 }
    $Number
}

function Get-Lower([decimal]$First, [decimal]$Second) {
    if ($First -lt $Second) { return $First }
    $Second
}

if ((Get-PresentValue @(110,121) 0.1) -ne [decimal]200) {
    throw 'Known present-value calculation failed.'
}
if ((Get-Interpolation 10 20 1 2) -ne [decimal]15) {
    throw 'Known interpolation calculation failed.'
}
if ((Get-Sum @($cases.Values | ForEach-Object P)) -ne [decimal]1) {
    throw 'Probabilities must sum to one.'
}
if ((Get-Sum @($categories | ForEach-Object FY27Rest)) -ne ($config.FY27GuidanceMid - $config.FY27Q1)) {
    throw 'Fiscal bridge must reconcile to guidance.'
}
if ((Get-Sum $config.ExistingAmort) -ne $config.OpeningIntangible) {
    throw 'Opening intangible amortization must exhaust the opening asset.'
}

function Get-Inputs([string]$Override, [decimal]$Size) {
    $settings = @{}
    foreach ($key in $study.Keys) { $settings[$key] = [decimal]$study[$key][1] }
    if ($Override) {
        if (!$study.Contains($Override)) { throw "Unknown assumption: $Override" }
        $settings[$Override] = $Size
    }
    $settings
}

function Get-Opening($Settings) {
    $beginningCash = [decimal]$Settings.CashReserve
    $operatingAssets = $config.OpeningAssets - $config.OpeningLiquidAssets - $config.CappedCall + $beginningCash
    $operatingLiabilities = $config.OpeningLiabilities - $config.NoteFairValue - $config.LitigationClaim - $config.QRadarClaim
    $capital = $operatingAssets - $operatingLiabilities
    $netOptionClaim = $config.NoteFairValue - $config.OpeningFaceDebt - $config.CappedCall
    $excess = $config.OpeningLiquidAssets - $beginningCash - $Settings.TrappedCash - $netOptionClaim -
        $config.LitigationClaim - $config.QRadarClaim + $config.DailySwingCash
    @{
        GrossAssets = $operatingAssets
        GrossLiabilities = $operatingLiabilities
        Capital = $capital
        DebtShare = $config.OpeningFaceDebt / $capital
        Excess = $excess
    }
}

function Invoke-Case([string]$Id, $Settings, [decimal]$Rate, [switch]$NoBorrow, [switch]$Hold) {
    $case = $cases[$Id]
    $opening = Get-Opening $Settings
    if ($case.Years -eq 0) {
        $residual = (Get-Sum $config.DefaultAssets) - (Get-Sum $config.DefaultClaims)
        $lossFlow = ,([decimal]0) * ($config.DefaultYear - 1) + @($residual)
        $unfloored = (Get-PresentValue $lossFlow $Rate) / $config.Shares
        return [pscustomobject]@{
            Id=$Id; Name=$case.Name; Probability=[decimal]$case.P; Value=(Get-Nonnegative $unfloored);
            Unfloored=$unfloored; Residual=$residual; Rows=@(); Terminal=$null
        }
    }

    $years = [int]$case.Years
    $pivot = 5
    if ($years -gt 10) { $pivot = 10 }
    $priceEnd = [decimal]0
    $operatingCash = [decimal]$Settings.CashReserve
    $trade = $config.OpeningAR
    $finance = $config.OpeningFinanceAR
    $commissions = $config.OpeningCommissions
    $prepaid = $config.OpeningPrepaid
    $accrual = $config.OpeningAccruals
    $deferred = $config.OpeningDeferredRevenue
    $ppe = $config.OpeningPPEAndSoftware
    $intangible = $config.OpeningIntangible
    $goodwill = $config.OpeningGoodwill
    $dealPrepaid = [decimal]0
    $otherAssets = $config.OpeningOtherOA
    $otherLiabilities = $config.OpeningOtherOL
    $debt = $config.OpeningFaceDebt
    $equity = $opening.Capital - $debt
    $wc = $operatingCash + $trade + $finance + $commissions + $prepaid - $accrual - $deferred
    if ($wc + $ppe + $intangible + $goodwill + $otherAssets - $otherLiabilities -ne $opening.Capital) {
        throw 'Opening operating balance sheet does not tie.'
    }

    $beginningRevenue = Get-Sum @($categories | ForEach-Object HistoricBase)
    $lastRevenue = $beginningRevenue
    $lastRecurring = $beginningRevenue - $categories[0].HistoricBase - $categories[7].HistoricBase
    $volume = [decimal[]](,(1) * $categories.Count)
    $asp = [decimal[]](,(1) * $categories.Count)
    $periodOne = [decimal[]](,(0) * $categories.Count)
    $rows = [System.Collections.Generic.List[object]]::new()
    $regularAcqs = [System.Collections.Generic.List[decimal]]::new()
    $nol = [decimal]0
    $afterDateStub = $config.ElapsedStubDays / $config.Q2Days
    $df = [decimal]1
    $pv = [decimal]0
    $priorAsset = $opening.Capital

    for ($year=1; $year -le $years; $year++) {
        $segment = [decimal[]](,(0) * $categories.Count)
        $directCosts = [decimal[]](,(0) * $categories.Count)
        $firstPhase = [decimal]($year - 1) / [decimal]($years - 1)
        $adoptPhase = Get-Lower ([decimal]($year - 1) / [decimal]3) ([decimal]1)
        for ($i=0; $i -lt $categories.Count; $i++) {
            $product = $categories[$i]
            if ($year -eq 1) {
                $periodOne[$i] = [decimal]$product.FY27Rest + [decimal]$product.Q1FY28 +
                    $afterDateStub * [decimal]$product.Q2FY27 * [decimal]$product.Q2FY28Growth
                if ($i -eq 8) {
                    $periodOne[$i] = $config.LaunchSales
                    if ($Id -eq 'E') { $periodOne[$i] = $config.ComputeBreakoutSales }
                    $periodOne[$i] *= $Settings.Compute
                } else {
                    $periodOne[$i] *= $Settings.FirstYearScope
                }
            } else {
                $points = $case.Vol[$i]
                $price = Get-Interpolation $case.Price[$i] $priceEnd ([Math]::Min($year - 2, $years - 2)) ($years - 2)
                if ($year -le 5) {
                    $quantityGrowth = Get-Interpolation $points[0] $points[1] ($year - 2) 3
                } elseif ($year -le 10) {
                    $quantityGrowth = Get-Interpolation $points[1] $points[2] ($year - 5) 5
                } else {
                    $endGrowth = $Settings.G + [decimal]0.006
                    $quantityGrowth = Get-Interpolation $points[2] $endGrowth ($year - 10) 10
                }
                if ($i -in 1,2,3,4,5,6) {
                    $quantityGrowth += $Settings.Adoption * $adoptPhase * (1 - $firstPhase)
                    $price += $Settings.Pricing * (1 - $firstPhase)
                }
                if ($year -eq $years -and $years -eq 10) {
                    $quantityGrowth = Get-Lower $quantityGrowth ($Settings.G + [decimal]0.018)
                }
                if ($year -eq 6 -and $i -eq 0) { $quantityGrowth -= [decimal]0.085 }
                if ($year -eq 7 -and $i -eq 0) { $quantityGrowth += [decimal]0.050 }
                if ($year -eq 6 -and $i -in 1,2,4,6) { $quantityGrowth -= [decimal]0.012 }
                $volume[$i] *= 1 + $quantityGrowth
                $asp[$i] *= 1 + $price
                if ($case.Shock -and $case.Shock.ContainsKey($year) -and $i -ne 0) {
                    $volume[$i] *= 1 - (1 - [decimal]$case.Shock[$year]) * $Settings.Incident
                } elseif ($Id -eq 'D' -and $year -eq 3 -and $i -eq 0) {
                    $volume[$i] *= 1 - [decimal]0.17 * $Settings.Incident
                }
            }
            $segment[$i] = $periodOne[$i] * $volume[$i] * $asp[$i]
            $directRate = Get-Interpolation $product.StartingCOGS $case.COGS[$i] ($year - 1) ($years - 1)
            $directCosts[$i] = $segment[$i] * ($directRate + $Settings.Direct * $adoptPhase)
        }
        $sales = Get-Sum $segment
        $recurring = $sales - $segment[0] - $segment[7] - $segment[8]
        $changeRevenue = $sales - $lastRevenue
        $changeRecurring = $recurring - $lastRecurring
        $trade += [decimal]0.18 * $changeRevenue
        $finance += [decimal]0.08 * $changeRevenue
        $commissions += [decimal]0.07 * $changeRecurring
        $prepaid += [decimal]0.04 * $changeRevenue
        $operatingCash += ($Settings.CashReserve / $beginningRevenue) * $changeRevenue
        $accrual += [decimal]0.09 * $changeRevenue
        $deferRate = (Get-Phase $case.DeferredRate $year $pivot $years) + $Settings.Deferral * $adoptPhase
        $deferred += $deferRate * $changeRecurring
        if ($Id -eq 'D' -and $year -eq 3) { $deferred -= [decimal]650 * $Settings.Incident }
        $nextWC = $operatingCash + $trade + $finance + $commissions + $prepaid - $accrual - $deferred
        $wcInvestment = $nextWC - $wc

        $regularAcq = $sales * ((Get-Phase $case.Acq $year $pivot $years) + $Settings.Reinvestment * $adoptPhase)
        $regularAcq = Get-Nonnegative $regularAcq
        $regularAcqs.Add($regularAcq)
        $newAcquired = $config.RegularIntangibleFraction * $regularAcq
        $capex = $sales * ((Get-Phase $case.Capex $year $pivot $years) + $Settings.Capital * $adoptPhase)
        $physicalDA = $sales * (Get-Phase $case.PhysicalDA $year $pivot $years)
        $purchasedDA = [decimal]0
        if ($year -le $config.ExistingAmort.Count) { $purchasedDA = [decimal]$config.ExistingAmort[$year-1] }
        for ($acqYear = [Math]::Max(0, $year - $config.RegularIntangibleLife); $acqYear -lt $year; $acqYear++) {
            $purchasedDA += $config.RegularIntangibleFraction * $regularAcqs[$acqYear] / $config.RegularIntangibleLife
        }
        $dealOutlay = [decimal]0
        if ($year -eq 1) {
            $dealOutlay = $Settings.DealCost - $config.AppliedCash
            $dealPrepaid += $config.AppliedPrepaid
            $newAcquired += $config.AppliedIntangible
            $goodwill += $dealOutlay - $config.AppliedPrepaid - $config.AppliedIntangible
            $purchasedDA += $config.AppliedIntangible / 14
        } elseif ($year -le 7) {
            $purchasedDA += $config.AppliedIntangible / 7
        } elseif ($year -eq 8)  {
            $purchasedDA += $config.AppliedIntangible / 14
        }
        $prepaidUsed = [decimal]0
        if ($year -in 2,3,4) {
            $prepaidUsed = Get-Lower $dealPrepaid ($config.AppliedPrepaid / 3)
            $dealPrepaid -= $prepaidUsed
        }
        $goodwill += $regularAcq - ($config.RegularIntangibleFraction * $regularAcq)
        if ($Hold -and $year -gt $pivot) {
            $freeze = $rows[$pivot-1]
            $capex = $freeze.Capex / $freeze.Revenue * $sales
            $totalFrozenDA = $freeze.DA / $freeze.Revenue * $sales
            $physicalDA = Get-Lower $physicalDA $totalFrozenDA
            $purchasedDA = Get-Lower ($intangible + $newAcquired) ($totalFrozenDA - $physicalDA)
            $physicalDA = $totalFrozenDA - $purchasedDA
            $frozenWC = $freeze.WCInvestment / $freeze.Revenue * $sales
            $deferred += $wcInvestment - $frozenWC
            $wcInvestment = $frozenWC
            $nextWC = $wc + $wcInvestment
            # The frozen D&A sensitivity uses a pooled operating asset book. If implied amortization
            # exceeds owned assets, release the remainder from acquired asset carrying value.
            $availableOwned = $ppe + $capex
            if ($physicalDA -gt $availableOwned) {
                $redeploy = $physicalDA - $availableOwned
                $goodwill -= $redeploy
                $ppe += $redeploy
            }
        }
        $da = $physicalDA + $purchasedDA
        $ppe += $capex - $physicalDA
        $intangible += $newAcquired - $purchasedDA
        $otherInvestment = $regularAcq + $dealOutlay - $prepaidUsed
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment

        $direct = Get-Sum $directCosts
        $rd = $sales * ((Get-Phase $case.RD $year $pivot $years) + $Settings.ResearchCost * $adoptPhase)
        $selling = $sales * ((Get-Phase $case.Sales $year $pivot $years) + $Settings.Selling * $adoptPhase)
        $admin = $sales * ((Get-Phase $case.Admin $year $pivot $years) + $Settings.AdminCost * $adoptPhase)
        $sbc = $sales * ((Get-Phase $case.SBC $year $pivot $years) + $Settings.Compensation * $adoptPhase)
        $incidentCost = [decimal]0
        if ($case.Incident -and $case.Incident.ContainsKey($year)) {
            $incidentCost = [decimal]$case.Incident[$year] * $Settings.Incident
        }
        $ebit = $sales - $direct - $rd - $selling - $admin - $sbc - $da - $incidentCost
        if ($Hold -and $year -gt $pivot) {
            $ebit = $sales * $freeze.EBIT / $freeze.Revenue
            $admin = $sales - $direct - $rd - $selling - $sbc - $da - $incidentCost - $ebit
        }
        $coupon = $config.RefiCoupon + $Settings.BorrowCost
        if ($year -eq 1) { $coupon = $config.FirstCoupon + $Settings.BorrowCost }
        $interest = $debt * $coupon
        $pbt = $ebit - $interest
        $tax = [decimal]0
        $credit = [decimal]0
        if ($pbt -lt 0) {
            $nol -= $pbt
        } else {
            $deduction = Get-Lower $nol ([decimal]0.8 * $pbt)
            $nol -= $deduction
            $tax = ($pbt - $deduction) * $Settings.Tax
            $creditWeights = @(85,75,65,55,45,35)
            if ($year -le $creditWeights.Count) {
                $credit = Get-Lower ($tax * [decimal]0.35) ($Settings.TaxCredits * $creditWeights[$year-1] / 360)
                $tax -= $credit
            }
        }
        $net = $pbt - $tax
        $deltaDebt = [decimal]0
        if (!$NoBorrow) {
            $deltaDebt = $opening.DebtShare * $netInvestment
            if ($deltaDebt -lt -$debt) { $deltaDebt = -$debt }
        }
        $debt += $deltaDebt
        $owners = $net - $netInvestment + $deltaDebt
        $equity += $net - $owners
        $assets = $operatingCash + $trade + $finance + $commissions + $prepaid + $ppe + $intangible + $goodwill + $dealPrepaid + $otherAssets
        $liab = $accrual + $deferred + $otherLiabilities
        $capital = $assets - $liab
        if ([math]::Abs([decimal]($capital - $debt - $equity)) -gt [decimal]0.0001 -or
            [math]::Abs([decimal]($capital - $priorAsset - $netInvestment)) -gt [decimal]0.0001) {
            throw "$Id period $year operating balance sheet does not roll."
        }
        if (!$Hold -and ($ppe -lt 0 -or $intangible -lt -[decimal]0.0001 -or $deferred -lt 0)) {
            throw "$Id period $year has a negative operating asset or contract liability."
        }
        $df *= 1 + $Rate
        $pv += $owners / $df
        $rows.Add([pscustomobject]@{
            Year=$year; Revenue=$sales; Growth=$sales/$lastRevenue-1; Segment=$segment; Units=$volume.Clone(); Prices=$asp.Clone()
            Network=(Get-Sum $segment[0..3]); Cortex=$segment[4]+$segment[5]; Idira=$segment[6]; Other=$segment[7]; Compute=$segment[8]
            Direct=$direct; RD=$rd; SalesCost=$selling; Admin=$admin; SBC=$sbc; Incident=$incidentCost; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; Taxes=$tax; Credits=$credit; NI=$net; DA=$da; PurchasedDA=$purchasedDA; Capex=$capex
            WCInvestment=$wcInvestment; OtherInvest=$otherInvestment; NetInvest=$netInvestment; Borrow=$deltaDebt; FCFE=$owners
            Cash=$operatingCash; AR=$trade; FinanceAR=$finance; Commissions=$commissions; Prepaid=$prepaid; Deferred=$deferred
            Accrual=$accrual; WC=$nextWC; PPE=$ppe; Intangible=$intangible; Goodwill=$goodwill; DealPrepaid=$dealPrepaid
            OpAssets=$assets; OpLiab=$liab; Capital=$capital; Debt=$debt; Equity=$equity; PV=$owners/$df
        })
        $lastRevenue = $sales
        $lastRecurring = $recurring
        $wc = $nextWC
        $priorAsset = $capital
    }
    $last = $rows[$years-1]
    $growth = [decimal]$Settings.G
    if ($growth -ge $Rate) { throw 'Terminal growth must be below the discount rate.' }
    $rOnCapital = $Rate
    if ($case.R -gt 0) { $rOnCapital = [decimal]$case.R + $Settings.MoatReturn }
    $terminalRevenue = $last.Revenue * (1 + $growth)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalInterest = $debt * ($config.RefiCoupon + $Settings.BorrowCost)
    $terminalTax = ($terminalEbit - $terminalInterest) * $Settings.Tax
    $terminalNet = $terminalEbit - $terminalInterest - $terminalTax
    $nopat = $terminalEbit * (1 - $Settings.Tax)
    $reinvestmentShare = $growth / $rOnCapital
    $terminalInvestment = $reinvestmentShare * $nopat
    $terminalCapex = $last.Capex * (1 + $growth)
    $terminalDA = $last.DA * (1 + $growth)
    $terminalWC = $last.WC * $growth
    $terminalOther = $terminalInvestment - $terminalCapex + $terminalDA - $terminalWC
    $terminalDebt = [decimal]0
    if (!$NoBorrow) { $terminalDebt = $opening.DebtShare * $terminalInvestment }
    $terminalFCFE = $terminalNet - $terminalInvestment + $terminalDebt
    $terminalValue = $terminalFCFE / ($Rate - $growth)
    $pvTerminal = $terminalValue / $df
    $unfloored = ($pv + $pvTerminal + $opening.Excess) / $config.Shares
    [pscustomobject]@{
        Id=$Id; Name=$case.Name; Probability=[decimal]$case.P; Value=(Get-Nonnegative $unfloored); Unfloored=$unfloored
        Rows=$rows.ToArray(); Rate=$Rate; L=$opening.DebtShare; Excess=$opening.Excess; PVExplicit=$pv; PVTerminal=$pvTerminal
        Terminal=[pscustomobject]@{
            Year=$years+1; Revenue=$terminalRevenue; EBIT=$terminalEbit; NOPAT=$nopat; Interest=$terminalInterest; Tax=$terminalTax
            NI=$terminalNet; R=$rOnCapital; ReinvestShare=$reinvestmentShare; Investment=$terminalInvestment
            Capex=$terminalCapex; DA=$terminalDA; WCInvestment=$terminalWC; OtherInvest=$terminalOther
            Borrow=$terminalDebt; FCFE=$terminalFCFE; Value=$terminalValue
        }
    }
}

function Invoke-Portfolio($Settings, [decimal]$Rate, [switch]$NoBorrow, [switch]$Hold) {
    foreach ($id in $cases.Keys) {
        Invoke-Case $id $Settings $Rate -NoBorrow:$NoBorrow -Hold:$Hold
    }
}

function Get-WeightedValue($Portfolio) {
    Get-Sum @($Portfolio | ForEach-Object { $_.Probability * $_.Value })
}

function Format-Row($Values) {
    ($Values | ForEach-Object {
        if ($_ -is [decimal]) { '{0:0.00}' -f $_ } else { [string]$_ }
    }) -join ' | '
}

$rate = $config.Treasury + $config.ERP
$settings = Get-Inputs $Assumption $Value
$base = @(Invoke-Portfolio $settings $rate)
$open = Get-Opening $settings
Write-Host "Known checks passed; opening operating assets $($open.GrossAssets), liabilities $($open.GrossLiabilities), invested capital $($open.Capital)."
Write-Host "r=$rate g=$($settings.G) L=$($open.DebtShare) excess=$($open.Excess) shares=$($config.Shares)"
Write-Host "Weighted $([decimal]::Round((Get-WeightedValue $base), 4))"
foreach ($result in $base) {
    if (!$result.Terminal) {
        Write-Host (Format-Row @($result.Id,$result.Name,$result.Probability,$result.Unfloored,$result.Value,$result.Residual))
        continue
    }
    $last = $result.Rows[-1]
    Write-Host (Format-Row @($result.Id,$result.Name,$result.Probability,$result.Unfloored,$result.Value,$result.Rows[4].Revenue,
        $result.Rows[9].Revenue,$last.Revenue,$last.Margin,$last.Growth,$result.PVExplicit,$result.PVTerminal,$result.Terminal.R,
        $result.Terminal.ReinvestShare,$result.Terminal.Investment,$result.Terminal.FCFE))
    if ($WriteSchedules) {
        $schedulePath = Join-Path $PSScriptRoot "02-model-schedule-$($result.Id).md"
        $schedule = [System.Collections.Generic.List[string]]::new()
        $schedule.Add("# $($result.Name)")
        $schedule.Add('')
        $schedule.Add('| P | Network | Cortex | Idira | Services | Compute | Revenue | Direct | R&D | Selling | G&A | SBC | Incident | D&A | EBIT | Interest | Taxes | NI | Capex | WC investment | Other investment | Borrow | FCFE |')
        $schedule.Add('|' + (' ---: |' * 23))
        foreach ($row in $result.Rows) {
            $schedule.Add('| ' + (Format-Row @($row.Year,$row.Network,$row.Cortex,$row.Idira,$row.Other,$row.Compute,$row.Revenue,
                $row.Direct,$row.RD,$row.SalesCost,$row.Admin,$row.SBC,$row.Incident,$row.DA,$row.EBIT,$row.Interest,$row.Taxes,$row.NI,
                $row.Capex,$row.WCInvestment,$row.OtherInvest,$row.Borrow,$row.FCFE)) + ' |')
        }
        $schedule.Add('')
        $schedule.Add('| P | Op cash | Trade AR | Finance AR | Commissions | Prepaid | Contract liabilities | Accruals | PPE and software | Intangibles | Goodwill | Acquired prepayments | Other operating assets | Other operating liabilities | Operating assets | Operating liabilities | Debt | Operating equity |')
        $schedule.Add('|' + (' ---: |' * 18))
        foreach ($row in $result.Rows) {
            $schedule.Add('| ' + (Format-Row @($row.Year,$row.Cash,$row.AR,$row.FinanceAR,$row.Commissions,$row.Prepaid,$row.Deferred,$row.Accrual,
                $row.PPE,$row.Intangible,$row.Goodwill,$row.DealPrepaid,$config.OpeningOtherOA,$config.OpeningOtherOL,
                $row.OpAssets,$row.OpLiab,$row.Debt,$row.Equity)) + ' |')
        }
        $schedule.Add('')
        $schedule.Add('| P | Firewall | Attach | SASE | AI Security | Cortex SOC | Observability | Idira | Services | Compute |')
        $schedule.Add('|' + (' ---: |' * 10))
        foreach ($row in $result.Rows) {
            $schedule.Add('| ' + (Format-Row (@($row.Year) + $row.Segment)) + ' |')
        }
        $schedule.Add('')
        $schedule.Add('Terminal ' + (Format-Row @($result.Terminal.Year,$result.Terminal.Revenue,$result.Terminal.EBIT,$result.Terminal.NOPAT,
            $result.Terminal.Interest,$result.Terminal.Tax,$result.Terminal.NI,$result.Terminal.R,$result.Terminal.ReinvestShare,
            $result.Terminal.Investment,$result.Terminal.Borrow,$result.Terminal.FCFE,$result.Terminal.Value,
            $result.Terminal.Capex,$result.Terminal.DA,$result.Terminal.WCInvestment,$result.Terminal.OtherInvest)))
        $schedule | Set-Content -LiteralPath $schedulePath -Encoding UTF8
    }
}

if ($Mode -in 'Sensitivities','All') {
    $lower = @(Invoke-Portfolio $settings ($rate - [decimal]0.01))
    $upper = @(Invoke-Portfolio $settings ($rate + [decimal]0.01))
    $noDebt = @(Invoke-Portfolio $settings $rate -NoBorrow)
    $frozen = @(Invoke-Portfolio $settings $rate -Hold)
    Write-Host 'Sensitivity | r - 100 bp | r + 100 bp | no new borrowing | pre-fade ratios'
    for ($i=0; $i -lt $base.Count; $i++) {
        Write-Host (Format-Row @($base[$i].Id,$lower[$i].Value,$upper[$i].Value,$noDebt[$i].Value,$frozen[$i].Value))
    }
    Write-Host (Format-Row @('Weighted',(Get-WeightedValue $lower),(Get-WeightedValue $upper),(Get-WeightedValue $noDebt),(Get-WeightedValue $frozen)))
}

if ($Mode -in 'Study','All') {
    $baseline = Get-WeightedValue $base
    $ranking = foreach ($key in $study.Keys) {
        $low = [decimal]$study[$key][0]
        $high = [decimal]$study[$key][2]
        $lowVal = Get-WeightedValue @(Invoke-Portfolio (Get-Inputs $key $low) $rate)
        $highVal = Get-WeightedValue @(Invoke-Portfolio (Get-Inputs $key $high) $rate)
        $move = [math]::Abs([decimal]($highVal - $lowVal))
        [pscustomobject]@{ Assumption=$key; Low=$low; High=$high; LowValue=$lowVal; HighValue=$highVal; Span=$move; Baseline=$baseline }
    }
    $ranking | Sort-Object Span -Descending | ForEach-Object {
        Write-Host (Format-Row @($_.Assumption,$_.Low,$_.High,$_.LowValue,$_.HighValue,$_.Span))
    }
}
