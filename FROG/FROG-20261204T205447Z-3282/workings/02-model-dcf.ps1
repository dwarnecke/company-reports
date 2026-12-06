param(
    [ValidateSet('Base','Rank','All')][string]$Mode = 'All',
    [ValidateSet('Original','Final')][string]$Stage = 'Final'
)
$ErrorActionPreference = 'Stop'

# USD millions except the per-share output. Dollar share count in millions.
[decimal]$treasury = 0.0508
[decimal]$erp = 0.0462
[decimal]$baseRate = $treasury + $erp
[decimal]$shares = 133.685092
[decimal]$optionProceeds = 9.19462425
[decimal]$ttm = 642.225
[decimal]$ttmCashCosts = 508.922
[decimal]$filedCash = 880.888
[decimal]$reportedDebt = 0
[decimal]$filedEquity = 1010.048
[decimal]$fundingInterest = $treasury + [decimal]0.02
[decimal]$fy2026Mid = 681
[decimal]$nineMonths2026 = 496.919
[decimal]$q4SaaS = 110
[decimal]$fy27SaaS = 525
[decimal]$fy27Self = 308
[decimal]$fy27Q4RevenueShare = 0.28
[decimal]$q4Elapsed = [decimal]65 / 92
[decimal]$q4Remaining = 1 - $q4Elapsed
[decimal]$q4CFO = 52
[decimal]$q4Capex = 4
[decimal]$q4CashTax = 1.25
[decimal]$q4Amort = 2.607
$legacyAmort = [decimal[]]@(0,10.117,9.733,5.084,0,0)
[decimal]$repatriationTaxReserve = 2
$inception = @{
    AR=136.951; Prepaid=30.181; Other=11.622; AP=15.478; Accrued=88.780; DefRev=422.626; OtherLiab=9.810
    Commission=80.823; PPE=9.947; Intangible=27.541; Goodwill=371.512; ROU=109.291; Lease=112.014
}
$probability = [ordered]@{ A=[decimal]0.25; B=[decimal]0.55; C=[decimal]0.15; D=[decimal]0.05 }
$caseLength = @{ A=20; B=10; C=10 }
$preFade = @{ A=15; B=7; C=8 }
$size = @{ A=@(1900,4060); B=@(1400,2090); C=@(840,690) }

# Through year, cloud logo retention, self logo retention, migration,
# additions to effective billing groups (cloud, self), hosted volume/price/attach,
# and self-managed scope/price. Migration transfers old contract spend at cutover.
$drivers = @{
    A=@(
        @(5,.970,.965,.073,550,150,.110,.012,.045,.025,.012),
        @(10,.970,.962,.060,740,135,.057,.010,.028,.021,.010),
        @(15,.972,.960,.045,770,125,.035,.006,.016,.015,.007),
        @(19,.974,.956,.025,700,115,.022,.005,.006,.010,.006),
        @(20,.975,.955,.024,670,115,.014,.005,.004,.008,.006)
    )
    B=@(
        @(5,.966,.960,.066,465,140,.076,.006,.024,.020,.008),
        @(7,.967,.959,.048,440,115,.046,.005,.012,.014,.007),
        @(9,.967,.958,.043,370,100,.030,.004,.008,.010,.005),
        @(10,.970,.955,.035,320,100,.021,.004,.005,.008,.005)
    )
    C=@(
        @(3,.930,.947,.040,320,135,.070,-.013,.012,.017,-.006),
        @(5,.897,.918,.034,240,130,.044,-.035,.008,.013,-.018),
        @(8,.895,.922,.021,180,100,.027,-.040,.002,.017,-.015),
        @(9,.932,.943,.015,225,100,.030,-.015,.004,.018,-.006),
        @(10,.948,.952,.014,230,100,.032,-.005,.004,.018,.001)
    )
}
# Year, cash hosting/cloud revenue, cash cloud support/cloud revenue, cash self
# delivery/self sales, cash R&D, cash selling, cash admin, total economic SBC.
# The last four are shares of consolidated revenue. Acquired and PPE D&A are separate.
$costs = @{
    A=@(
        @(1,.155,.051,.093,.229,.235,.093,.217),
        @(5,.144,.046,.090,.196,.217,.082,.162),
        @(10,.137,.044,.088,.175,.185,.075,.115),
        @(15,.134,.042,.088,.164,.175,.072,.098),
        @(20,.132,.041,.088,.160,.170,.070,.090)
    )
    B=@(
        @(1,.155,.051,.093,.229,.235,.093,.217),
        @(5,.155,.049,.090,.202,.217,.083,.170),
        @(7,.157,.048,.091,.197,.207,.080,.142),
        @(10,.155,.047,.092,.187,.195,.076,.115)
    )
    C=@(
        @(1,.155,.051,.093,.229,.235,.093,.217),
        @(3,.169,.057,.102,.227,.231,.092,.193),
        @(5,.190,.062,.116,.220,.224,.097,.168),
        @(8,.212,.064,.134,.212,.208,.098,.144),
        @(10,.207,.061,.131,.195,.185,.089,.110)
    )
}
# Year, end receivables, other net WC asset inputs, deferred revenue, commissions
# and capex, all expressed as a share of trailing/forecast annual revenue.
# Prepaids, payables and accruals are available separately in the model output.
$capital = @{
    A=@(@(1,.202,.052,.018,.131,.650,.124,.016),@(5,.188,.046,.022,.121,.600,.120,.018),@(10,.170,.040,.022,.111,.540,.103,.018),@(20,.163,.038,.020,.103,.480,.091,.015))
    B=@(@(1,.202,.052,.018,.131,.650,.124,.016),@(5,.185,.047,.020,.124,.560,.111,.015),@(7,.179,.043,.020,.117,.510,.105,.014),@(10,.171,.040,.020,.111,.470,.096,.014))
    C=@(@(1,.202,.052,.018,.131,.650,.124,.016),@(5,.183,.059,.022,.131,.440,.108,.014),@(8,.182,.062,.024,.129,.358,.092,.013),@(10,.176,.050,.022,.115,.334,.084,.013))
}
$initial = @{
    StartCloudVolume=.110; CoreCloudVolume=.076; SalesCost=.195; CloudHosting=.155; MatureSBC=.115
    Growth=.0275; ReleaseReturn=.15; CoreAdds=465; TaxOther=.25; LongWC=.470; CashWeeks=8
    CloseoutLiability=315; MaintenanceCapex=.014; TechPurchases=.005; FY27Cloud=525; TrappedCash=0
    CashTaxFloor=.008; CashEngineering=.187; CashAdmin=.076; CloudSupport=.047; Retention=.966
    ReleaseAttach=.045; Migration=.066; ReleaseAdds=550; PortabilityDiscount=.035
    CommissionBalance=.096; PPEDepRate=.30; TaxIsrael=.12; LateReleaseVolume=.035
}
$finalChanges = [ordered]@{
    MatureSBC=.130
    SalesCost=.220
    CashTaxFloor=.012
}
# Bounds refer to the economic input, before its time or cross-case taper.
$ranges = [ordered]@{
    StartCloudVolume=@(.068,.155); CoreCloudVolume=@(.048,.110); SalesCost=@(.165,.245)
    CloudHosting=@(.120,.205); MatureSBC=@(.080,.165); Growth=@(.020,.0375)
    ReleaseReturn=@(.105,.20); CoreAdds=@(325,650); TaxOther=@(.21,.29); LongWC=@(.38,.56)
    CashWeeks=@(5,13); CloseoutLiability=@(175,430); MaintenanceCapex=@(.008,.025)
    TechPurchases=@(0,.012); FY27Cloud=@(476,564); TrappedCash=@(0,60)
    CashTaxFloor=@(.008,.015); CashEngineering=@(.169,.214); CashAdmin=@(.065,.095)
    CloudSupport=@(.037,.065); Retention=@(.943,.980); ReleaseAttach=@(.029,.065)
    Migration=@(.045,.095); ReleaseAdds=@(425,720); PortabilityDiscount=@(.015,.060)
    CommissionBalance=@(.070,.125); PPEDepRate=@(.22,.38); TaxIsrael=@(.12,.23)
    LateReleaseVolume=@(.020,.055)
}
$distress = @{
    AtPeriod=5; SurvivingLiquidity=160; ReceivableRecovery=40; TransferableCode=60; PPERecovery=5
    CustomerClaims=110; ContractExit=85; EmployeeAndVendor=58; WindDownCosts=62
}

if (([decimal]0.1 + [decimal]0.2) * [decimal]10 -ne [decimal]3) { throw 'Decimal check failed' }

function MinD([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function MaxD([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function Blend($points, [int]$p, [int]$col) {
    $left = $points[0]
    foreach ($right in $points) {
        if ($p -le $right[0]) {
            if ($right[0] -eq $left[0]) { return [decimal]$right[$col] }
            [decimal]$weight = [decimal]($p - $left[0]) / ($right[0] - $left[0])
            return [decimal]$left[$col] + ($weight * ([decimal]$right[$col] - [decimal]$left[$col]))
        }
        $left = $right
    }
    return [decimal]$left[$col]
}
function CapitalOf($b) {
    return $b.Cash + $b.AR + $b.Prepaid + $b.Other + $b.Commission + $b.PPE +
        $b.Intangible + $b.Goodwill + $b.ROU - $b.AP - $b.Accrued - $b.DefRev - $b.OtherLiab - $b.Lease
}
function WorkingOf($b) {
    return $b.Cash + $b.AR + $b.Prepaid + $b.Other - $b.AP - $b.Accrued - $b.DefRev - $b.OtherLiab + $b.ROU - $b.Lease
}
function OpenBook($settings, [switch]$AtFiling) {
    $book = @{}
    foreach ($key in $inception.Keys) { $book[$key] = [decimal]$inception[$key] }
    $book.Cash = [decimal]$settings.CashWeeks / 52 * $ttmCashCosts
    $book.Debt = $reportedDebt
    if ($AtFiling) { return $book }
    # Elapsed Q4 changes end before period 1. December invoice seasonality is kept in period 1.
    $book.AR += [decimal]7 * $q4Elapsed
    $book.Prepaid += [decimal]2 * $q4Elapsed
    $book.AP += [decimal]1 * $q4Elapsed
    $book.Accrued += [decimal]5 * $q4Elapsed
    $book.DefRev += [decimal]25 * $q4Elapsed
    $book.Commission += [decimal]6 * $q4Elapsed
    $book.Intangible -= $q4Amort * $q4Elapsed
    $book.PPE += ($q4Capex - [decimal]0.95) * $q4Elapsed
    $leaseRunoff = [decimal]1.928 * $q4Elapsed - $book.Lease * [decimal]0.045 * ([decimal]65 / 365)
    $book.ROU -= $leaseRunoff
    $book.Lease -= $leaseRunoff
    return $book
}
function Evaluate($settings, [decimal]$rate=$baseRate, [switch]$NoBorrow, [switch]$Freeze) {
    $result = [ordered]@{}
    $filedBook = OpenBook $settings -AtFiling
    $debtShare = $reportedDebt / (CapitalOf $filedBook)
    if ($NoBorrow) { $debtShare = [decimal]0 }
    $opening = OpenBook $settings
    $cashAtDate = $filedCash + (($q4CFO - $q4Capex) * $q4Elapsed)
    $excess = $cashAtDate - $opening.Cash - [decimal]$settings.TrappedCash - $repatriationTaxReserve + $optionProceeds
    $q4Revenue = $fy2026Mid - $nineMonths2026
    [decimal]$earlyFY27 = 1 - ($q4Remaining * $fy27Q4RevenueShare)
    [decimal]$firstCloud = $q4SaaS * $q4Remaining + [decimal]$settings.FY27Cloud * $earlyFY27
    [decimal]$firstSelf = ($q4Revenue - $q4SaaS) * $q4Remaining + $fy27Self * $earlyFY27
    [decimal]$priorDecRevenue = $ttm + ($q4Revenue - ($ttm - $nineMonths2026)) * $q4Elapsed
    foreach ($id in @('A','B','C')) {
        $book = $opening.Clone()
        [decimal]$operatingEquity = (CapitalOf $book) - $book.Debt
        [decimal]$cloudGroups = 4050
        [decimal]$selfGroups = 3250
        [decimal]$cloudSpend = $firstCloud / $cloudGroups
        [decimal]$selfSpend = $firstSelf / $selfGroups
        [decimal]$lastRevenue = $priorDecRevenue
        [decimal]$israelLoss = 239.7
        [decimal]$stateLoss = 76.5
        [decimal]$deflator = 1
        [decimal]$pv = 0
        [decimal]$buyIntangible = 0
        $schedule = @()
        $lock = $null
        for ($p=1; $p -le $caseLength[$id]; $p++) {
            [decimal]$migrations = 0
            [decimal]$newCloud = 0
            [decimal]$newSelf = 0
            if ($p -gt 1) {
                $phase = $drivers[$id] | Where-Object { $p -le $_[0] } | Select-Object -First 1
                [decimal]$eligibleMigration = [decimal]$phase[3] * [decimal]$settings.Migration / [decimal]0.066
                $migrations = $selfGroups * [decimal]$phase[2] * $eligibleMigration
                $cloudRetained = $cloudGroups * ([decimal]$phase[1] + ([decimal]$settings.Retention - [decimal]0.966))
                $selfRetained = $selfGroups * [decimal]$phase[2]
                $newCloud = [decimal]$phase[4]
                $newSelf = [decimal]$phase[5]
                [decimal]$usage = $phase[6]
                [decimal]$priceChange = $phase[7]
                [decimal]$attach = $phase[8]
                if ($id -eq 'A' -and $p -le 10) {
                    $usage += ([decimal]$settings.StartCloudVolume - [decimal]0.110) * $(if ($p -le 5) { [decimal]1 } else { [decimal]0.55 })
                    $attach += ([decimal]$settings.ReleaseAttach - [decimal]0.045) * $(if ($p -le 5) { [decimal]1 } else { [decimal]0.35 })
                    $newCloud += ([decimal]$settings.ReleaseAdds - 550) * $(if ($p -le 5) { [decimal]1 } else { [decimal]0.50 })
                }
                if ($id -eq 'A' -and $p -gt 10 -and $p -lt 20) {
                    $usage += ([decimal]$settings.LateReleaseVolume - [decimal]0.035) * $(if ($p -le 15) { [decimal]1 } else { [decimal]0.45 })
                }
                if ($id -eq 'B') {
                    $usage += ([decimal]$settings.CoreCloudVolume - [decimal]0.076) * $(if ($p -le 5) { [decimal]1 } else { [decimal]0.50 })
                    $newCloud += ([decimal]$settings.CoreAdds - 465) * $(if ($p -le 5) { [decimal]1 } else { [decimal]0.5 })
                }
                if ($id -eq 'C' -and $p -ge 4 -and $p -le 8) { $priceChange -= [decimal]$settings.PortabilityDiscount - [decimal]0.035 }
                $renewedCloudSpend = $cloudSpend * (1 + $usage) * (1 + $priceChange) * (1 + $attach)
                $renewedSelfSpend = $selfSpend * (1 + [decimal]$phase[9]) * (1 + [decimal]$phase[10])
                $cloudGroups = $cloudRetained + $migrations + $newCloud
                $selfGroups = $selfRetained - $migrations + $newSelf
                # New groups bill at cohort-average mix. Migrants transfer their prior contract
                # value; subsequently they take the installed-cloud cohort's expansion behavior.
                $cloudSpend = (($cloudRetained + $newCloud) * $renewedCloudSpend + $migrations * $renewedSelfSpend) / $cloudGroups
                $selfSpend = $renewedSelfSpend
            }
            $cloud = $cloudGroups * $cloudSpend
            $self = $selfGroups * $selfSpend
            $rev = $cloud + $self
            $growth = $rev / $lastRevenue - 1
            [decimal]$maturity = MinD 1 ([decimal]($p-1)/($caseLength[$id]-1))
            [decimal]$hostingRatio = (Blend $costs[$id] $p 1) + ([decimal]$settings.CloudHosting - [decimal]0.155) * $maturity
            [decimal]$sellRatio = (Blend $costs[$id] $p 5) + ([decimal]$settings.SalesCost - [decimal]0.195) * $maturity
            [decimal]$sbcRatio = (Blend $costs[$id] $p 7) + ([decimal]$settings.MatureSBC - [decimal]0.115) * $maturity
            $hosting = $cloud * $hostingRatio
            $support = $cloud * ((Blend $costs[$id] $p 2) + ([decimal]$settings.CloudSupport - [decimal]0.047) * $maturity) + $self * (Blend $costs[$id] $p 3)
            $research = $rev * ((Blend $costs[$id] $p 4) + ([decimal]$settings.CashEngineering - [decimal]0.187) * $maturity)
            $sales = $rev * $sellRatio
            $admin = $rev * ((Blend $costs[$id] $p 6) + ([decimal]$settings.CashAdmin - [decimal]0.076) * $maturity)
            $sbc = $rev * $sbcRatio
            $next = $book.Clone()
            $next.AR = $rev * (Blend $capital[$id] $p 1)
            $next.Prepaid = $rev * (Blend $capital[$id] $p 2)
            $next.AP = $rev * (Blend $capital[$id] $p 3)
            $next.Accrued = $rev * (Blend $capital[$id] $p 4)
            $next.DefRev = $rev * ((Blend $capital[$id] $p 5) + ([decimal]$settings.LongWC - [decimal]0.470) * $maturity)
            $next.Other = $rev * [decimal]0.017
            $next.OtherLiab = $rev * [decimal]0.014
            $next.Commission = $rev * ((Blend $capital[$id] $p 6) + ([decimal]$settings.CommissionBalance - [decimal]0.096) * $maturity)
            $next.Cash = [decimal]$settings.CashWeeks / 52 * ($hosting + $support + $research + $sales + $admin)
            # ROU mirrors lease principal movements. Cash rent is included in the functional expenses.
            $rent = MinD $book.Lease ((MinD ([decimal]18) ($rev * [decimal]0.019)) - $book.Lease * [decimal]0.045)
            $rent = MaxD 0 $rent
            $renewals = MaxD 0 ($rev * [decimal]0.035 - ($book.Lease - $rent))
            $next.Lease = $book.Lease - $rent + $renewals
            $next.ROU = $book.ROU - $rent + $renewals
            $capex = $rev * ((Blend $capital[$id] $p 7) + ([decimal]$settings.MaintenanceCapex - [decimal]0.014) * $maturity)
            $ppeDep = MinD ($book.PPE + $capex) (($book.PPE + $capex / 2) * [decimal]$settings.PPEDepRate)
            $amort = [decimal]0
            if ($p -lt $legacyAmort.Count) {
                $priorStub = $(if ($p -eq 1) { $q4Amort * $q4Remaining } else { $legacyAmort[$p-1] * [decimal]27 / 365 })
                $amort = MinD ($book.Intangible - $buyIntangible) ($legacyAmort[$p] * [decimal]338 / 365 + $priorStub)
            }
            $purchase = [decimal]0
            if ($id -eq 'A' -and $p -ge 3) { $purchase = $rev * [decimal]$settings.TechPurchases }
            $buyAmort = $buyIntangible * [decimal]0.20
            $da = $ppeDep + $amort + $buyAmort
            $credit = $(if ($p -le 4) { [decimal]3.6 } else { [decimal]0 })
            if ($p -eq 1) {
                # Annual costs comprise the FY27 cost plan and the remainder of the Q4 FY26 run rate.
                # The adjustment replaces implied costs on the stub with its own cost plan.
                $stubCloud = $q4SaaS * $q4Remaining
                $stubSelf = ($q4Revenue - $q4SaaS) * $q4Remaining
                $stubRevenue = $stubCloud + $stubSelf
                $hosting += $stubCloud * ([decimal]0.158 - $hostingRatio)
                $support += $stubCloud * ([decimal]0.052 - (Blend $costs[$id] $p 2)) + $stubSelf * ([decimal]0.095 - (Blend $costs[$id] $p 3))
                $research += $stubRevenue * ([decimal]0.244 - (Blend $costs[$id] $p 4))
                $sales += $stubRevenue * ([decimal]0.248 - $sellRatio)
                $admin += $stubRevenue * ([decimal]0.105 - (Blend $costs[$id] $p 6))
                $sbc += $stubRevenue * ([decimal]0.224 - $sbcRatio)
            }
            $ebit = $rev - $hosting - $support - $research - $sales - $admin - $sbc - $da + $credit
            # Preserve underlying balance-sheet identities in the pre-fade sensitivity.
            if ($Freeze -and $null -ne $lock) {
                $capex = $rev * $lock.Capex
                $da = $rev * $lock.DA
                $ebit = $rev * $lock.Margin
                foreach ($key in $lock.WC.Keys) { $next[$key] = $rev * $lock.WC[$key] }
                $ppeDep = $da - $amort - $buyAmort
                if ($ppeDep -lt 0 -or $ppeDep -gt ($book.PPE + $capex)) { throw "Pre-fade D&A exceeds the available depreciable base: $id period $p" }
                $da = $ppeDep + $amort + $buyAmort
            }
            $buyIntangible += $purchase - $buyAmort
            $next.Intangible = $book.Intangible + $purchase - $amort - $buyAmort
            $next.PPE = $book.PPE + $capex - $ppeDep
            $wc = (WorkingOf $next) - (WorkingOf $book)
            $comm = $next.Commission - $book.Commission
            $other = $comm + $purchase
            $investment = $capex - $da + $wc + $other
            $netBorrow = MaxD (-$book.Debt) ($debtShare * $investment)
            $next.Debt = $book.Debt + $netBorrow
            $interest = $book.Debt * $fundingInterest
            $preTax = $ebit - $interest
            $taxable = MaxD 0 $preTax
            $localTax = $taxable * [decimal]0.45
            $israelUsed = MinD $israelLoss $localTax
            $stateUsed = MinD $stateLoss ($taxable * [decimal]0.35)
            $israelLoss += (MaxD 0 (-$preTax)) * [decimal]0.45 - $israelUsed
            $stateLoss -= $stateUsed
            if ($p -eq 18) { $stateLoss = 0 }
            $tax = MaxD ($rev * [decimal]$settings.CashTaxFloor) (($localTax - $israelUsed) * [decimal]$settings.TaxIsrael +
                $taxable * [decimal]0.55 * [decimal]$settings.TaxOther - $stateUsed * [decimal]0.04)
            if ($p -eq 1) { $tax = MaxD $tax ($q4CashTax * $q4Remaining + $rev * [decimal]0.007) }
            $ni = $preTax - $tax
            $ocf = $ni - $investment + $netBorrow
            $deflator *= 1 + $rate
            $pv += $ocf / $deflator
            $operatingEquity += $ni - $ocf
            $ic = CapitalOf $next
            if ([math]::Abs($ic - $next.Debt - $operatingEquity) -gt [decimal]0.00000001) { throw "Balance sheet failed: $id period $p" }
            $row = [pscustomobject]@{
                ID=$id; Period=$p; Cloud=$cloud; Self=$self; Revenue=$rev; Growth=$growth
                CloudGroups=$cloudGroups; SelfGroups=$selfGroups; Migrants=$migrations; CloudAdds=$newCloud; SelfAdds=$newSelf
                CloudSpend=$cloudSpend; SelfSpend=$selfSpend; Hosting=$hosting; Support=$support
                RnD=$research; Sales=$sales; Admin=$admin; SBC=$sbc; Credit=$credit; EBIT=$ebit; Margin=$ebit/$rev
                Interest=$interest; Taxes=$tax; NI=$ni; DA=$da; Capex=$capex; WC=$wc; CommissionInv=$comm; Technology=$purchase
                NetBorrow=$netBorrow; OCF=$ocf; PV=$ocf/$deflator; Cash=$next.Cash; AR=$next.AR
                Prepaid=$next.Prepaid; OtherAssets=$next.Other; CommAsset=$next.Commission; PPE=$next.PPE; Intangible=$next.Intangible
                Goodwill=$next.Goodwill; ROU=$next.ROU; AP=$next.AP; Accrued=$next.Accrued; DefRev=$next.DefRev
                OtherLiabilities=$next.OtherLiab; Leases=$next.Lease; Debt=$next.Debt; Equity=$operatingEquity; IC=$ic
                Assets=$next.Cash+$next.AR+$next.Prepaid+$next.Other+$next.Commission+$next.PPE+$next.Intangible+$next.Goodwill+$next.ROU
                Liabilities=$next.AP+$next.Accrued+$next.DefRev+$next.OtherLiab+$next.Lease+$next.Debt
                IsraelNOL=$israelLoss; StateNOL=$stateLoss
            }
            $schedule += $row
            if ($Freeze -and $p -eq $preFade[$id]) {
                $lock = @{ Margin=$ebit/$rev; Capex=$capex/$rev; DA=$da/$rev; WC=@{} }
                foreach ($key in @('Cash','AR','Prepaid','Other','AP','Accrued','DefRev','OtherLiab')) {
                    $lock.WC[$key] = $next[$key] / $rev
                }
            }
            $book = $next
            $lastRevenue = $rev
        }
        [decimal]$g = $settings.Growth
        [decimal]$return = $rate
        if ($id -eq 'A') { $return = MaxD $rate ([decimal]$settings.ReleaseReturn) }
        $last = $schedule[-1]
        $tSales = $last.Revenue * (1 + $g)
        $tEbit = $last.Margin * $tSales
        $normalRate = [decimal]0.45 * [decimal]$settings.TaxIsrael + [decimal]0.55 * [decimal]$settings.TaxOther
        $nopat = $tEbit * (1 - $normalRate)
        $tInterest = $last.Debt * $fundingInterest
        $tNI = ($tEbit - $tInterest) * (1 - $normalRate)
        $tInvest = $g / $return * $nopat
        $tOCF = $tNI - $tInvest + $debtShare * $tInvest
        $tv = $tOCF / ($rate - $g)
        $pvTV = $tv / $deflator
        # Carryforwards left after the forecast produce a finite shield rather than a permanent lower tax rate.
        [decimal]$pvTaxTail = 0
        $tailDiscount = $deflator
        $tailProfit = $tEbit - $tInterest
        for ($tail=$caseLength[$id]+1; $tail -le $caseLength[$id]+20 -and ($israelLoss -gt 0 -or $stateLoss -gt 0); $tail++) {
            $tailDiscount *= 1 + $rate
            $localUse = MinD $israelLoss (MaxD 0 ($tailProfit * [decimal]0.45))
            $stateUse = $(if ($tail -le 18) { MinD $stateLoss (MaxD 0 ($tailProfit * [decimal]0.35)) } else { [decimal]0 })
            $pvTaxTail += ($localUse * [decimal]$settings.TaxIsrael + $stateUse * [decimal]0.04) / $tailDiscount
            $israelLoss -= $localUse
            $stateLoss -= $stateUse
            if ($tail -ge 18) { $stateLoss = [decimal]0 }
            $tailProfit *= 1 + $g
        }
        $unfloored = ($pv + $pvTV + $pvTaxTail + $excess) / $shares
        $result[$id] = [pscustomobject]@{
            ID=$id; Price=(MaxD 0 $unfloored); Unfloored=$unfloored; PV=$pv; PVTV=$pvTV; PVTaxTail=$pvTaxTail; Excess=$excess
            R=$return; Reinvestment=$g/$return; TerminalRevenue=$tSales; TerminalNOPAT=$nopat
            TerminalNI=$tNI; TerminalInvestment=$tInvest; TerminalOCF=$tOCF; TerminalValue=$tv; Schedule=$schedule
        }
    }
    $assets = [decimal]$distress.SurvivingLiquidity + [decimal]$distress.ReceivableRecovery +
        [decimal]$distress.TransferableCode + [decimal]$distress.PPERecovery
    $deflator = [decimal]1
    for ($i=1; $i -le $distress.AtPeriod; $i++) { $deflator *= 1 + $rate }
    $recovery = ($assets - [decimal]$settings.CloseoutLiability) / $deflator / $shares
    $result.D = [pscustomobject]@{ ID='D'; Price=(MaxD 0 $recovery); Unfloored=$recovery }
    $total = [decimal]0
    $weights = [decimal]0
    foreach ($id in $probability.Keys) {
        $total += $probability[$id] * $result[$id].Price
        $weights += $probability[$id]
    }
    if ($weights -ne 1) { throw 'Probabilities do not sum to one' }
    return [pscustomobject]@{ Cases=$result; Weighted=$total; Excess=$excess; CashAtDate=$cashAtDate; OpenCash=$opening.Cash
        FiledIC=(CapitalOf $filedBook); OpenBook=$opening; L=$debtShare; FirstCloud=$firstCloud; FirstSelf=$firstSelf
        Q4Revenue=$q4Revenue; Early2027=$earlyFY27; PriorDateRevenue=$priorDecRevenue }
}

$settings = $initial.Clone()
if ($Stage -eq 'Final') { foreach ($key in $finalChanges.Keys) { $settings[$key] = $finalChanges[$key] } }
$base = Evaluate $settings
if ($Mode -ne 'Rank') {
    "Decimal check: 3.0; r: $baseRate; share count: $shares; dated cash: $($base.CashAtDate); excess assets: $($base.Excess); minimum cash: $($base.OpenCash); invested capital filed: $($base.FiledIC); L: $($base.L)"
    "Q4 FY26 revenue: $($base.Q4Revenue); FY27 slice: $($base.Early2027); P1 hosted: $($base.FirstCloud); P1 self-managed: $($base.FirstSelf); opening trailing scale: $($base.PriorDateRevenue)"
    "Opening operating balance sheet: $(($base.OpenBook.GetEnumerator() | Sort-Object Name | ForEach-Object { "$($_.Name)=$($_.Value)" }) -join ', ')"
    'ID | P | Value | Unfloored | PV interim | PV terminal | R | g/R | T revenue | T NOPAT | T NI | T investment | T owner CF | terminal value | PV finite tax tail'
    foreach ($id in $base.Cases.Keys) {
        $o = $base.Cases[$id]
        if ($id -eq 'D') {
            '{0} | {1:F2} | {2:F4} | {3:F4}' -f $id,$probability[$id],$o.Price,$o.Unfloored
            continue
        }
        '{0} | {1:F2} | {2:F4} | {3:F4} | {4:F2} | {5:F2} | {6:P2} | {7:P2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2}' -f
            $id,$probability[$id],$o.Price,$o.Unfloored,$o.PV,$o.PVTV,$o.R,$o.Reinvestment,$o.TerminalRevenue,$o.TerminalNOPAT,$o.TerminalNI,$o.TerminalInvestment,$o.TerminalOCF,$o.TerminalValue,$o.PVTaxTail
        foreach ($p in @(5,10)) {
            '{0} P{1} revenue {2:F3} vs research {3:F0} ({4:P1})' -f $id,$p,$o.Schedule[$p-1].Revenue,$size[$id][[int]($p/5)-1],($o.Schedule[$p-1].Revenue/[decimal]$size[$id][[int]($p/5)-1]-1)
        }
        $o.Schedule | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-$id-schedule.csv")
    }
    'Weighted value {0:F4}' -f $base.Weighted
    $minus = Evaluate $settings -rate ($baseRate - [decimal]0.01)
    $plus = Evaluate $settings -rate ($baseRate + [decimal]0.01)
    $noDebt = Evaluate $settings -NoBorrow
    $frozen = Evaluate $settings -Freeze
    'ID | Base -100bp | Base +100bp | No borrowing | Pre-fade ratios'
    foreach ($id in $base.Cases.Keys) {
        '{0} | {1:F4} | {2:F4} | {3:F4} | {4:F4}' -f $id,$minus.Cases[$id].Price,$plus.Cases[$id].Price,$noDebt.Cases[$id].Price,$frozen.Cases[$id].Price
    }
    'Weighted | {0:F4} | {1:F4} | {2:F4} | {3:F4}' -f $minus.Weighted,$plus.Weighted,$noDebt.Weighted,$frozen.Weighted
}
if ($Mode -ne 'Base') {
    $ranking = foreach ($key in $ranges.Keys) {
        $lo = $settings.Clone()
        $hi = $settings.Clone()
        $lo[$key] = $ranges[$key][0]
        $hi[$key] = $ranges[$key][1]
        $vlo = (Evaluate $lo).Weighted
        $vhi = (Evaluate $hi).Weighted
        [pscustomobject]@{ Input=$key; Low=$lo[$key]; High=$hi[$key]; ValueLow=$vlo; ValueHigh=$vhi; Spread=[math]::Abs($vlo-$vhi) }
    }
    "Ranking around $Stage base: $($base.Weighted)"
    'Input | lower | upper | weighted at lower | weighted at upper | spread'
    foreach ($row in ($ranking | Sort-Object Spread -Descending)) {
        '{0} | {1} | {2} | {3:F4} | {4:F4} | {5:F4}' -f $row.Input,$row.Low,$row.High,$row.ValueLow,$row.ValueHigh,$row.Spread
    }
}

