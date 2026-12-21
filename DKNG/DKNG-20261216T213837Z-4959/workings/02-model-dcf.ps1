param(
    [ValidateSet('Summary','Schedules','Compact','Screen','Evidence')] [string]$Section = 'Summary',
    [ValidateSet('Initial','Final')] [string]$Version = 'Final',
    [string]$Assumption = '',
    [decimal]$Value = 0
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-DiscountFactor([decimal]$Rate, [int]$Years) {
    $compounded = 1d
    for ($y = 0; $y -lt $Years; $y++) { $compounded *= 1d + $Rate }
    1d / $compounded
}

function Get-Interpolate([decimal[]]$Series, [int]$Year) {
    for ($k = 1; $k -lt $AnchorYears.Count; $k++) {
        if ($Year -le $AnchorYears[$k]) {
            $progress = ([decimal]$Year - $AnchorYears[$k - 1]) / ($AnchorYears[$k] - $AnchorYears[$k - 1])
            return $Series[$k - 1] + ($Series[$k] - $Series[$k - 1]) * $progress
        }
    }
    throw "Forecast year outside anchor years: $Year"
}

function Get-CashTax([decimal]$Pretax, [decimal]$Revenue, [hashtable]$Carry, [int]$Year) {
    if ($Year -ge 6) { $Carry.Legacy = [math]::Max(0d, $Carry.Legacy - 100d) }
    $taxable = [math]::Max(0d, $Pretax)
    $legacyUse = [math]::Min($taxable, $Carry.Legacy)
    $Carry.Legacy -= $legacyUse
    $postLegacy = $taxable - $legacyUse
    $newUse = [math]::Min($postLegacy * .80d, $Carry.Federal)
    $Carry.Federal = $Carry.Federal - $newUse + [math]::Max(0d, -$Pretax)
    $stateUse = [math]::Min($Carry.State, $taxable * $StateShelterLimit)
    $Carry.State -= $stateUse
    $federalBill = ($postLegacy - $newUse) * $FederalTax
    $stateBill = ($taxable - $stateUse) * $StateTax
    $federalBill + [math]::Max($Revenue * $TaxLeakage, $stateBill)
}

function Get-OperatingYear([string]$Id, [hashtable]$Case, [hashtable]$Policy, [int]$Year) {
    $drivers = @{}
    foreach ($item in @('SportUsers','SportSpend','SportHold','CasinoUsers','CasinoSpend','CasinoHold','PredUsers','PredSpend','PredFee','Maker','Fantasy','Lottery','Misc','SportTax','CasinoTax','CoreMarketing','PredMarketing','Tech','Admin','Capex','DAratio','Wc','Collateral')) {
        $drivers[$item] = Get-Interpolate $Case[$item] $Year
    }
    $phase = [math]::Min(1d, ([decimal]$Year - 1d) / 6d)
    $sportUsers = $drivers.SportUsers * (1d + ($Policy.SportsScale - 1d) * $phase)
    $sportHandle = $sportUsers * $drivers.SportSpend
    $sportHold = $drivers.SportHold + $Policy.SportsHold * $phase
    $casinoUsers = $drivers.CasinoUsers * (1d + ($Policy.CasinoScale - 1d) * $phase)
    $casinoTurnover = $casinoUsers * $drivers.CasinoSpend
    $predVolume = $drivers.PredUsers * $drivers.PredSpend
    $predYield = $drivers.PredFee
    if ($Id -eq 'B') { $predYield += $Policy.ExchangeFee * $phase }
    $predMaker = $drivers.Maker
    $predFees = $predVolume * $predYield
    $fiscalProducts = @(
        ($sportHandle * $sportHold), ($casinoTurnover * $drivers.CasinoHold), ($predFees + $predMaker),
        ($drivers.Fantasy * 1.80d + $drivers.Lottery * 4.10d + $drivers.Misc)
    )
    $products = [decimal[]]$fiscalProducts.Clone()
    $predMarketing = $drivers.PredMarketing
    if ($Year -eq 1) {
        for ($product = 0; $product -lt 4; $product++) {
            $products[$product] = $fiscalProducts[$product] + ($StubQ4RevenueMix[$product] - $fiscalProducts[$product] * $FollowingYearQ4Weights[$product]) * $RemainingQ4
        }
        $sportHandle = $products[0] / $sportHold
        $casinoTurnover = $products[1] / $drivers.CasinoHold
        $predFactor = $products[2] / $fiscalProducts[2]
        $predVolume *= $predFactor
        $predMaker *= $predFactor
        $predFees *= $predFactor
        $predMarketing += (215d - $predMarketing * .29d) * $RemainingQ4
    }
    if ($Id -eq 'B') { $predMarketing *= $Policy.DirectAcquisition }
    $revenue = $products[0] + $products[1] + $products[2] + $products[3]
    $core = $products[0] + $products[1]

    # Gross taxable sports win adds back disallowed incentives. The handle levy
    # is federal excise plus weighted local / per-wager levies. Casino rates use
    # net sales with an uplift for the taxable gaming base. Exchange taxes and
    # other gaming assessments are charged separately.
    $sportTax = ($products[0] + $sportHandle * .023d) * ($drivers.SportTax + $Policy.SportsTax * $phase) + $sportHandle * .0029d
    $casinoTax = $products[1] * 1.12d * ($drivers.CasinoTax + $Policy.CasinoTax * $phase)
    $gamingTax = $sportTax + $casinoTax + .016d * $products[2] + .075d * $products[3]
    # Sports feeds / access / processing, casino content / processing,
    # exchange clearing plus net outside services, fulfillment and payments.
    $direct = $sportHandle * .0031d + $products[0] * .116d + $products[1] * .193d + $predVolume * .0025d + $products[2] * .177d + $products[3] * .355d
    $marketing = $core * ($drivers.CoreMarketing + $Policy.Marketing * $phase) + .16d * $products[3] + $predMarketing
    $tech = $drivers.Tech * (1d + ($Policy.FixedOpex - 1d) * $phase)
    $admin = $drivers.Admin * (1d + ($Policy.FixedOpex - 1d) * $phase)
    $sbcRate = .046d + ($Policy.Sbc - .046d) * ([decimal]($Year - 1) / 9d)
    $sbc = $revenue * $sbcRate
    $da = $LegacyDa[$Year - 1] + $drivers.DAratio * $revenue
    $capex = $revenue * ($drivers.Capex + $Policy.Capex * $phase)
    $earnout = 0d
    if ($Year -le $Case.Earnout.Count) { $earnout = $Case.Earnout[$Year - 1] }

    @{
        Year=$Year; FiscalRevenue=($fiscalProducts[0]+$fiscalProducts[1]+$fiscalProducts[2]+$fiscalProducts[3]); Revenue=$revenue
        Sports=$products[0]; Casino=$products[1]; Pred=$products[2]; Other=$products[3]; SportHandle=$sportHandle; CasinoTurnover=$casinoTurnover
        PredVolume=$predVolume; PredFees=$predFees; PredMaker=$predMaker; SportUsers=$sportUsers; CasinoUsers=$casinoUsers; PredUsers=$drivers.PredUsers
        GamingTax=$gamingTax; Direct=$direct; Marketing=$marketing; Tech=$tech; Admin=$admin; Sbc=$sbc; Da=$da; Capex=$capex
        Collateral=$drivers.Collateral; CoreWcRate=$drivers.Wc; Earnout=$earnout
    }
}

function Get-CaseValue([string]$Id, [hashtable]$Case, [hashtable]$Policy, [decimal]$Rate, [string]$Mode = 'Base') {
    if ($Id -eq 'E') {
        $residue = $Case.Sale + $Case.Cash + $Case.OtherAssets - $Case.FinancialClaims - $Case.PriorityClaims
        $unfloored = $residue * (Get-DiscountFactor $Rate $Case.EventYear) / $Shares
        return [pscustomobject]@{ Id=$Id; P=$Case.P; Value=[math]::Max(0d,$unfloored); Unfloored=$unfloored; EventResidue=$residue }
    }
    $rows = @(1..10 | ForEach-Object { Get-OperatingYear $Id $Case $Policy $_ })
    $reference = $rows[$PreFadeYear - 1]
    $minimum = $Policy.CashMinimum
    $excess = $CashAtValuation - $minimum + $VentureInvestments
    $userNet = $UserAndRestrictedAssets - $UserLiabilities
    $fixedNet = $OpeningFixedNet
    $earlierCoreWc = $NetOpeningCoreWc
    $earlierCash = $minimum
    $earlierCollateral = 0d
    $debt = $GrossDebtSeptember
    $priorRevenue = $Fiscal2026Revenue
    $carry = @{ Legacy=$OpeningFederalLegacyNol * $Policy.FederalNol; Federal=$OpeningFederalOtherNol * $Policy.FederalNol; State=$UsableStateNol }
    $openingIC = $fixedNet + $earlierCoreWc + $earlierCash + $userNet
    $equity = $openingIC - $debt
    $pv = 0d
    foreach ($row in $rows) {
        $year = $row.Year
        $revenue = $row.Revenue
        if ($Mode -eq 'Freeze' -and $year -gt $PreFadeYear) {
            foreach ($key in @('GamingTax','Direct','Marketing','Tech','Admin','Sbc','Da','Capex')) {
                $row.$key = $reference.$key / $reference.Revenue * $revenue
            }
            $row.CoreWcRate = $reference.CoreWcRate
        }
        $cashOperatingCosts = $row.GamingTax + $row.Direct + $row.Marketing + $row.Tech + $row.Admin
        $ebitdaBeforeSbc = $revenue - $cashOperatingCosts
        $ebit = $ebitdaBeforeSbc - $row.Sbc - $row.Da
        $openDebt = $debt
        if ($year -eq 1) {
            $interest = $TermB1 * $TermB1Rate + $TermB2 * $TermB2Rate + $FacilityFees
        } elseif ($year -eq 2) {
            # Zero-coupon notes roll on March 15, during calendar year 2028.
            $interest = ($openDebt - $Convertible) * ($Case.Price + $Policy.Refi) + $Convertible * (275d / 366d) * ($Case.Price + $Policy.Refi) + $FacilityFees
        } else {
            $interest = $openDebt * ($Case.Price + $Policy.Refi) + $FacilityFees
        }
        $pretax = $ebit - $interest
        $tax = Get-CashTax $pretax $revenue $carry $year
        $ni = $pretax - $tax
        $cash = $minimum + .035d * ($revenue - $rows[0].Revenue)
        $wc = $revenue * $row.CoreWcRate
        $wcInvestment = ($wc - $earlierCoreWc) + ($cash - $earlierCash)
        $deltaCollateral = $row.Collateral - $earlierCollateral
        $organicInvestment = $row.Capex - $row.Da + $wcInvestment + $deltaCollateral + $row.Earnout
        $operatingNopat = $ebit * (1d - $TerminalTax)
        $normalInvestment = [math]::Max(0d, $operatingNopat * $Policy.Growth / $Rate)
        $fade = [math]::Max(0d, ([decimal]$year - $PreFadeYear) / (10d - $PreFadeYear))
        $reserve = $fade * [math]::Max(0d, $normalInvestment - $organicInvestment)
        $otherInvestment = $deltaCollateral + $row.Earnout + $reserve
        $netInvestment = $row.Capex - $row.Da + $wcInvestment + $otherInvestment
        $borrowing = [math]::Max(-$openDebt, $DebtShare * $netInvestment)
        if ($Mode -eq 'NoBorrow') { $borrowing = [math]::Min(0d, $borrowing) }
        $ownerCash = $ni - $netInvestment + $borrowing
        $debt += $borrowing
        $df = Get-DiscountFactor $Rate $year
        $pv += $df * $ownerCash

        # Settlement reduces the operating acquisition liability up to its book
        # amount. Any additional cash earn-out and the transition investment are
        # included in the net deployed-asset pool under this economic schedule.
        $fixedNet += $row.Capex - $row.Da + $otherInvestment
        $invested = $cash + $wc + $userNet + $fixedNet
        $equity += $ni - $ownerCash
        $balanceCheck = $invested - $debt - $equity
        if ([math]::Abs($balanceCheck) -gt .0000001d) { throw "Operating balance does not reconcile: $Id P$year" }
        $fields = @{
            Growth=($revenue / $priorRevenue - 1d); Ebit=$ebit; EbitdaBeforeSbc=$ebitdaBeforeSbc; Margin=($ebit/$revenue)
            Interest=$interest; Pretax=$pretax; Tax=$tax; Ni=$ni; FederalNol=($carry.Legacy+$carry.Federal); WcInvestment=$wcInvestment
            Reserve=$reserve; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; Borrow=$borrowing; OwnerCash=$ownerCash
            DF=$df; PVCash=($df*$ownerCash); MinCash=$cash; CoreWc=$wc; UserNet=$userNet; FixedNet=$fixedNet; Invested=$invested
            OpeningDebt=$openDebt; Debt=$debt; Equity=$equity; BalanceCheck=$balanceCheck
        }
        foreach ($kv in $fields.GetEnumerator()) { $row[$kv.Key] = $kv.Value }
        $earlierCoreWc = $wc
        $earlierCash = $cash
        $earlierCollateral = $row.Collateral
        $priorRevenue = $revenue
    }

    $last = $rows[-1]
    $termRevenue = $last.Revenue * (1d + $Policy.Growth)
    $termEbit = $termRevenue * $last.Margin
    $termInterest = $last.Debt * ($Case.Price + $Policy.Refi) + $FacilityFees
    $termPretax = $termEbit - $termInterest
    $termNi = $termPretax - [math]::Max($termRevenue * $TaxLeakage, $termPretax * $TerminalTax)
    $termNopat = $termEbit * (1d - $TerminalTax)
    $returnOnNew = $Rate
    $reinvestFraction = $Policy.Growth / $returnOnNew
    $termInvestment = $reinvestFraction * $termNopat
    $termBorrow = $DebtShare * $termInvestment
    if ($Mode -eq 'NoBorrow') { $termBorrow = 0d }
    $termOwner = $termNi - $termInvestment + $termBorrow
    $termValue = $termOwner / ($Rate - $Policy.Growth)
    $pvTerm = $termValue * $last.DF
    $unfloored = ($pv + $pvTerm + $excess) / $Shares
    [pscustomobject]@{
        Id=$Id; P=$Case.P; Rows=$rows; Rate=$Rate; TerminalRevenue=$termRevenue; TerminalEbit=$termEbit; TerminalInterest=$termInterest
        TerminalNi=$termNi; R=$returnOnNew; ReinvestFraction=$reinvestFraction; TerminalNopat=$termNopat; TerminalInvestment=$termInvestment
        TerminalBorrow=$termBorrow; TerminalOwner=$termOwner; TerminalValue=$termValue; PVTerminal=$pvTerm; PVExplicit=$pv; OpeningIC=$openingIC
        Excess=$excess; Unfloored=$unfloored; Value=[math]::Max(0d,$unfloored)
    }
}

function Get-Portfolio([hashtable]$Policy, [decimal]$Rate, [string]$Mode = 'Base') {
    $weighted = 0d
    $portfolio = [ordered]@{}
    foreach ($key in $Cases.Keys) {
        $outcome = Get-CaseValue $key $Cases[$key] $Policy $Rate $Mode
        $portfolio[$key] = $outcome
        $weighted += $outcome.Value * $outcome.P
    }
    [pscustomobject]@{ Outcomes=$portfolio; Weighted=$weighted }
}

function Write-Table([string[]]$Headers, [object[]]$Data, [string[]]$Properties) {
    '| ' + ($Headers -join ' | ') + ' |'
    '| ' + ((@('---') * $Headers.Count) -join ' | ') + ' |'
    foreach ($row in $Data) {
        $cells = foreach ($name in $Properties) {
            $number = $row.$name
            if ($name -eq 'Year') { $number.ToString() }
            elseif ($name -in @('Growth','Margin')) { $number.ToString('P1') }
            elseif ($name -eq 'DF') { $number.ToString('F4') }
            else { $number.ToString('F0') }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

if ((Get-DiscountFactor .10d 2) * 121d -le 99.99999999d -or [math]::Abs((Get-DiscountFactor .10d 2) * 121d - 100d) -gt .00000001d) { throw 'Decimal discount check failed.' }
$probability = 0d
foreach ($case in $Cases.Values) { $probability += $case.P }
if ($probability -ne 1d) { throw 'Probabilities must total 1.' }
if (($StubQ4RevenueMix[0] + $StubQ4RevenueMix[1] + $StubQ4RevenueMix[2] + $StubQ4RevenueMix[3]) -ne ($Fiscal2026Revenue - $ReportedNineMonthRevenue)) { throw 'Fiscal stub does not reconcile.' }
$r = $Treasury + $Erp
$policy = $Settings.Clone()
if ($Version -eq 'Final') {
    foreach ($name in $ResearchChanges.Keys) { $policy[$name] = $ResearchChanges[$name] }
}
if ($Assumption) {
    if (-not $policy.ContainsKey($Assumption)) { throw "Unknown assumption: $Assumption" }
    $policy[$Assumption] = $Value
}
$base = Get-Portfolio $policy $r

if ($Section -in @('Screen','Evidence')) {
    $screenResults = foreach ($name in $Ranges.Keys) {
        if ($Section -eq 'Evidence' -and $name -notin $ResearchKeys) { continue }
        $lowPolicy = $policy.Clone()
        $highPolicy = $policy.Clone()
        $lowPolicy[$name] = $Ranges[$name][0]
        $highPolicy[$name] = $Ranges[$name][1]
        $lowValue = (Get-Portfolio $lowPolicy $r).Weighted
        $highValue = (Get-Portfolio $highPolicy $r).Weighted
        [pscustomobject]@{ Name=$name; Base=$policy[$name]; Low=$lowPolicy[$name]; High=$highPolicy[$name]; LowValue=$lowValue; HighValue=$highValue; Swing=[math]::Abs($highValue-$lowValue) }
    }
    '| Assumption | Base | Low | High | Weighted at low | Weighted at high | Swing |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($result in ($screenResults | Sort-Object Swing -Descending)) {
        '| {0} | {1} | {2} | {3} | {4:F2} | {5:F2} | {6:F2} |' -f $result.Name,$result.Base,$result.Low,$result.High,$result.LowValue,$result.HighValue,$result.Swing
    }
    return
}

'r={0:P2} = {1:P2} + {2:P2}; g={3:P2}; shares={4:F6}m; latest gross capital={5:F3}m; L={6:P5}; valuation-date cash={7:F3}m; excess assets={8:F3}m' -f $r,$Treasury,$Erp,$policy.Growth,$Shares,$LatestGrossCapital,$DebtShare,$CashAtValuation,($CashAtValuation - $policy.CashMinimum + $VentureInvestments)

if ($Section -in @('Schedules','Compact')) {
    foreach ($key in @('A','B','C','D')) {
        $oc = $base.Outcomes[$key]
        $final = $oc.Rows[-1]
        $p5 = $oc.Rows[4].Revenue
        $p10 = $final.Revenue
        ''
        '## {0} | {1}' -f $key,$Cases[$key].Name
        ''
        'P1 FY basis {0:F1}; P5 {1:F1} ({2:P1} vs research); P10 {3:F1} ({4:P1} vs research). P10 growth {5:P2}, P10 margin {6:P2}.' -f $oc.Rows[0].FiscalRevenue,$p5,($p5/$Cases[$key].P5-1d),$p10,($p10/$Cases[$key].P10-1d),$final.Growth,$final.Margin
        ''
        if ($Section -eq 'Compact') {
            Write-Table @('P','Sports','Casino','Pred','Other','Sales','Gaming tax','Direct','Mktg','Tech','Admin','SBC','D&A','EBIT','Int.','Income tax','NI') $oc.Rows @('Year','Sports','Casino','Pred','Other','Revenue','GamingTax','Direct','Marketing','Tech','Admin','Sbc','Da','Ebit','Interest','Tax','Ni')
            ''
            Write-Table @('P','Capex','WC inv.','Other inv.','Borrow','Owner flow','PV','Op cash','Core WC','Fixed net','Debt','Op equity') $oc.Rows @('Year','Capex','WcInvestment','OtherInvestment','Borrow','OwnerCash','PVCash','MinCash','CoreWc','FixedNet','Debt','Equity')
        } else {
            Write-Table @('P','Sportsbook','Casino','Predictions','Other','Sales','Growth','Sports handle','Casino stakes','Contract volume') $oc.Rows @('Year','Sports','Casino','Pred','Other','Revenue','Growth','SportHandle','CasinoTurnover','PredVolume')
            ''
            Write-Table @('P','Gaming tax','Direct costs','Marketing','Tech','Admin','SBC','D&A','EBIT','Margin','Interest','Taxes','Common NI') $oc.Rows @('Year','GamingTax','Direct','Marketing','Tech','Admin','Sbc','Da','Ebit','Margin','Interest','Tax','Ni')
            ''
            Write-Table @('P','Capex','WC investment','Other reinvestment','Of which reserve','Net investment','Net borrowing','Owner flow','DF','PV') $oc.Rows @('Year','Capex','WcInvestment','OtherInvestment','Reserve','NetInvestment','Borrow','OwnerCash','DF','PVCash')
            ''
            Write-Table @('P','Min cash','Core WC net','Net user/restricted','Fixed/other net','Net op assets','Debt','Op equity','Federal NOL') $oc.Rows @('Year','MinCash','CoreWc','UserNet','FixedNet','Invested','Debt','Equity','FederalNol')
        }
        ''
        'Terminal revenue {0:F1}; EBIT {1:F1}; interest {2:F1}; NI {3:F1}; NOPAT {4:F1}; R {5:P2}; reinvestment {6:F1} ({7:P1} NOPAT); borrowing {8:F1}; owner flow {9:F1}; TV {10:F1}; PV of TV {11:F1}; PV explicit {12:F1}; excess {13:F1}; unfloored and floored ${14:F2} / ${15:F2}.' -f $oc.TerminalRevenue,$oc.TerminalEbit,$oc.TerminalInterest,$oc.TerminalNi,$oc.TerminalNopat,$oc.R,$oc.TerminalInvestment,$oc.ReinvestFraction,$oc.TerminalBorrow,$oc.TerminalOwner,$oc.TerminalValue,$oc.PVTerminal,$oc.PVExplicit,$oc.Excess,$oc.Unfloored,$oc.Value
    }
    $e = $base.Outcomes.E
    ''
    'E | Net recovery before floor {0:F1}m at P2; present unfloored ${1:F2}; floored ${2:F2}.' -f $e.EventResidue,$e.Unfloored,$e.Value
    return
}

$minus = Get-Portfolio $policy ($r - .01d)
$plus = Get-Portfolio $policy ($r + .01d)
$noBorrow = Get-Portfolio $policy $r 'NoBorrow'
$freeze = Get-Portfolio $policy $r 'Freeze'
'| ID | Name | Probability | Unfloored | Base | r -100 bp | r +100 bp | No new borrowing | Pre-fade ratios |'
'|---|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($key in $Cases.Keys) {
    $rowValue = $base.Outcomes[$key]
    '| {0} | {1} | {2:F2} | ${3:F2} | ${4:F2} | ${5:F2} | ${6:F2} | ${7:F2} | ${8:F2} |' -f $key,$Cases[$key].Name,$rowValue.P,$rowValue.Unfloored,$rowValue.Value,$minus.Outcomes[$key].Value,$plus.Outcomes[$key].Value,$noBorrow.Outcomes[$key].Value,$freeze.Outcomes[$key].Value
}
'| Weighted | | 1.00 | | ${0:F2} | ${1:F2} | ${2:F2} | ${3:F2} | ${4:F2} |' -f $base.Weighted,$minus.Weighted,$plus.Weighted,$noBorrow.Weighted,$freeze.Weighted
