[CmdletBinding()]
param([switch]$Markdown)

$ErrorActionPreference = 'Stop'

# All monetary figures and share counts are in millions, except per-share values.
# Treasury nominal par yield 2026-11-30 and NYU Stern adjusted-payout ERP, November 2026.
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0441
$valuationDate = [datetime]'2026-11-30'
$dilutedShares = [decimal]78.863047

# Adient FY2026 Form 10-K, pp. 59-61 and Notes 1-3, 8-9, 14-18.
$cash = [decimal]886
$minimumCash = [decimal]300
$trappedCash = [decimal]100
$novemberPrincipal = [decimal]25
$novemberPremium = [decimal]1
$debtCarrying = [decimal]2352
$debtPrincipal = [decimal]2383
$commonEquity = [decimal]1634
$noncontrolling = [decimal]293
$redeemableNoncontrolling = [decimal]88
$fy26Sales = [decimal[]]@(7369,4742,3148)
$fy26Eliminations = [decimal]91
$fy26AdjustedEBITDA = [decimal]884
$fy26Quarter4Sales = [decimal]3730
$fy26Quarter4AdjustedEBITDA = [decimal]229
$fy26Capex = [decimal]311
$fy26GrossProfit = [decimal]958
$fy26NetResearch = [decimal]95
$fy26SBC = [decimal]34
$fy26SGA = [decimal]555
$fy26DA = [decimal]333
$fy26CashTax = [decimal]127
$fy25CashTax = [decimal]92
$fy24CashTax = [decimal]96
$fy26CoreROICInputs = [decimal[]]@(295,403,3267.5)
$fy26Pretax = [decimal]180
$fy26Provision = [decimal]115

# From FY2026 Q1 earnings release, consolidated income, cash-flow and segment tables.
$historicalQuarter1Sales = [decimal]3644
$historicalQuarter1Cash = [decimal[]]@(80,65,76,109,64,42)
$historicalQuarter1Segment = [decimal[]]@(1642,1205,819)
$historicalQuarter1Eliminations = [decimal]22
$fy27Volume = [decimal[]]@(-2,-3,-2)
$fy27Content = [decimal[]]@(2,-1.5,3)
$fy27Price = [decimal[]]@(-0.4,0.2,-0.7)
$fy27Eliminations = [decimal]90
$fy27GrossMargin = [decimal]6.82
$fy27AnnualCapex = [decimal]312
$fy27AnnualDA = [decimal]324
$fy27AnnualJVIncome = [decimal]73
$fy27AnnualJVCash = [decimal]74
$fy27AnnualNCI = [decimal]82
$firstResearchRate = [decimal]0.62
$marketVolume = @(
    [decimal[]]@(1,1.3,1.2,1.1,1,1,1,1,1),
    [decimal[]]@(0,0.5,0.7,0.8,0.8,0.8,0.8,0.8,0.8),
    [decimal[]]@(2,2,1.8,1.8,1.6,1.5,1.5,1.5,1.5)
)
$price = @(
    [decimal[]]@(0.4,0.4,0.45,0.5,0.5,0.5,0.5,0.5,0.5),
    [decimal[]]@(0.2,0.3,0.4,0.45,0.5,0.5,0.5,0.5,0.5),
    [decimal[]]@(0.3,0.35,0.4,0.45,0.5,0.5,0.5,0.5,0.5)
)
$erosionPrice = [decimal[]]@(-0.2,-0.3,-0.3,-0.2,0,0.1,0.25,0.35,0.4)
$revenueDriversA = @(
    [decimal[]]@(1.1,1.5,1,0.8,0.6,0.5,0.5,0.5,0.5),
    [decimal[]]@(-1.8,-0.6,0,0.4,0.6,0.7,0.7,0.7,0.7),
    [decimal[]]@(1,1,0.7,0.5,0.3,0.1,0,0,0)
)
$fadeYear = 5
$taxRate = [decimal]0.25
$firstInterest = [decimal]0.0775
$minimumCashRate = [decimal]0.02
$receivablesRate = [decimal]0.131
$inventoryRate = [decimal]0.046
$payablesRate = [decimal]0.176
$eliminationRate = [decimal]0.006
$firstRestructuring = [decimal]35

# Intercompany and customer program balances, leases and pension liabilities are operating.
# Other WC and noncurrent inputs are defined explicitly here to make opening capital auditable.
$balance = @{
    Cash = $minimumCash; AR = [decimal]1975; Inventory = [decimal]690; AP = [decimal]2654
    OtherWC = [decimal](495-241-404-656+67+88+6)
    Program = [decimal](135+106+168+30+171); Fixed = [decimal](1401+290)
    Goodwill = [decimal]1808; JV = [decimal]267; Reserve = [decimal]155
    LeaseAsset = [decimal]267; LeaseLiability = [decimal]267
    Pension = [decimal](249-323)
    OtherLong = [decimal](986+20-369-267-30-(639-88-179))
}
$balance['WC'] = $balance.Cash+$balance.AR+$balance.Inventory-$balance.AP+$balance.OtherWC
$balance['NOA'] = $balance.WC+$balance.Program+$balance.Fixed+$balance.Goodwill+$balance.JV-$balance.Reserve+$balance.LeaseAsset-$balance.LeaseLiability+$balance.Pension+$balance.OtherLong

# Annual forecast input rates are percentage points, unless explicitly decimals.
# Array order is period 1 through 10 for financial drivers, and period 2 through 10 for content.
$scenarios = @(
    @{
        Id='A'; Name='Selective Renewal'; Probability=[decimal]0.45; G=[decimal]0.020; MoatReturn=[decimal]0
        Content=$revenueDriversA
        Material=[decimal[]]@(0,0.03,0.08,0.10,0.08,0.06,0.05,0.05,0.05,0.05)
        Plant=[decimal[]]@(0,0.13,0.22,0.30,0.33,0.29,0.24,0.20,0.17,0.15)
        Admin=[decimal[]]@(2.82,2.79,2.78,2.77,2.77,2.78,2.79,2.80,2.80,2.80)
        RD=[decimal]0.62; SBC=[decimal]0.22
        DA=[decimal[]]@(2.17,2.17,2.15,2.12,2.10,2.09,2.07,2.05,2.03,2.02)
        Capex=[decimal[]]@(2.09,2.10,2.16,2.20,2.20)
        WC=[decimal[]]@(-2,-2,-2.04,-2.10,-2.10,-2.08,-2.06,-2.04,-2.02,-2)
        Program=[decimal[]]@(4.21,4.20,4.19,4.18,4.16,4.13,4.10,4.07,4.04,4)
        Restructuring=[decimal[]]@(35,25,18,14,14,14,14,15,15,16)
        Reserve=[decimal[]]@(110,65,35,25,25,25,25,25,25,25)
        JVIncome=[decimal[]]@(73,74,76,77,79,81,83,85,87,89)
        JVCash=[decimal[]]@(74,75,77,78,79,81,83,85,87,89)
        JVPurchases=[decimal[]]@(3,3,3,2,2,1,0,0,0,0)
        NCI=[decimal]0.55
        TaxFriction=[decimal[]]@(0.31,0.30,0.29,0.28,0.27,0.26,0.25,0.24,0.24,0.24)
        NOL=[decimal[]]@(7,7,7,6,5,4,3,2,1,0)
        Refi=[decimal]0.075
    },
    @{
        Id='B'; Name='Integrated Awards'; Probability=[decimal]0.20; G=[decimal]0.025; MoatReturn=[decimal]0.11
        Content=@(
            [decimal[]]@(2.2,3.1,2.8,2.3,1.9,1.6,1.3,1.15,1),
            [decimal[]]@(-1.4,0.3,1.2,1.4,1.5,1.5,1.4,1.3,1.2),
            [decimal[]]@(2.2,2.7,2.4,1.9,1.5,1.3,1.1,1.0,0.5)
        )
        Material=[decimal[]]@(0,0.13,0.26,0.38,0.48,0.53,0.49,0.45,0.42,0.40)
        Plant=[decimal[]]@(0,0.18,0.34,0.53,0.67,0.75,0.77,0.76,0.74,0.70)
        Admin=[decimal[]]@(2.82,2.79,2.76,2.73,2.70,2.67,2.67,2.68,2.69,2.70)
        RD=[decimal]0.65; SBC=[decimal]0.22
        DA=[decimal[]]@(2.17,2.21,2.24,2.23,2.22,2.20,2.17,2.15,2.12,2.10)
        Capex=[decimal[]]@(2.09,2.30,2.50,2.55,2.55)
        WC=[decimal[]]@(-2,-1.90,-1.80,-1.78,-1.75,-1.82,-1.88,-1.92,-1.96,-2)
        Program=[decimal[]]@(4.21,4.40,4.50,4.55,4.55,4.48,4.40,4.32,4.26,4.20)
        Restructuring=[decimal[]]@(35,27,22,18,16,16,16,16,16,16)
        Reserve=[decimal[]]@(110,65,35,26,26,26,26,26,26,26)
        JVIncome=[decimal[]]@(73,77,83,89,95,101,106,111,115,119)
        JVCash=[decimal[]]@(74,75,80,86,91,98,103,109,114,119)
        JVPurchases=[decimal[]]@(3,6,8,8,6,5,4,3,2,0)
        NCI=[decimal]0.55
        TaxFriction=[decimal[]]@(0.31,0.29,0.27,0.25,0.23,0.21,0.19,0.18,0.17,0.16)
        NOL=[decimal[]]@(7,8,9,9,7,5,3,2,1,0)
        Refi=[decimal]0.0715
    },
    @{
        Id='C'; Name='Network Erosion'; Probability=[decimal]0.20; G=[decimal]0.015; MoatReturn=[decimal]0
        Content=@(
            [decimal[]]@(-2.4,-4,-3.2,-2,-1.6,-0.9,-0.4,0,0.1),
            [decimal[]]@(-4,-5.2,-4.7,-3.3,-2.2,-1.4,-0.3,0.1,0.3),
            [decimal[]]@(-0.7,-1.4,-1.4,-1,-0.4,-0.1,-0.1,-0.4,-0.5)
        )
        Material=[decimal[]]@(0,-0.15,-0.29,-0.37,-0.37,-0.36,-0.33,-0.31,-0.30,-0.30)
        Plant=[decimal[]]@(0,-0.20,-0.46,-0.70,-0.78,-0.69,-0.58,-0.46,-0.40,-0.40)
        Admin=[decimal[]]@(2.82,2.90,2.98,3.03,3.02,2.98,2.94,2.91,2.89,2.88)
        RD=[decimal]0.58; SBC=[decimal]0.22
        DA=[decimal[]]@(2.17,2.15,2.10,2.03,1.97,1.95,1.95,1.96,1.97,1.98)
        Capex=[decimal[]]@(2.09,2.05,1.96,1.88,1.87)
        WC=[decimal[]]@(-2,-1.75,-1.55,-1.40,-1.30,-1.34,-1.40,-1.46,-1.52,-1.60)
        Program=[decimal[]]@(4.21,4.13,4.04,3.96,3.90,3.86,3.82,3.78,3.74,3.70)
        Restructuring=[decimal[]]@(35,50,55,45,35,28,23,21,19,18)
        Reserve=[decimal[]]@(110,100,90,65,45,35,30,28,26,25)
        JVIncome=[decimal[]]@(73,70,68,67,67,68,69,70,71,72)
        JVCash=[decimal[]]@(74,72,70,67,67,68,69,70,71,72)
        JVPurchases=[decimal[]]@(3,2,1,0,0,0,0,0,0,0)
        NCI=[decimal]0.57
        TaxFriction=[decimal[]]@(0.31,0.34,0.36,0.38,0.38,0.37,0.36,0.34,0.33,0.32)
        NOL=[decimal[]]@(7,5,4,3,2,1,0,0,0,0)
        Refi=[decimal]0.085
    },
    @{
        Id='D'; Name='JV Reset'; Probability=[decimal]0.10; G=[decimal]0.0195; MoatReturn=[decimal]0
        Content=@($revenueDriversA[0],$revenueDriversA[1],[decimal[]]@(-2.4,-3.2,-0.7,0.4,0.5,0.25,0,0,-0.1))
        Material=[decimal[]]@(0,-0.18,-0.26,-0.25,-0.22,-0.20,-0.16,-0.14,-0.12,-0.10)
        Plant=[decimal[]]@(0,0.03,0.13,0.21,0.24,0.24,0.21,0.19,0.17,0.15)
        Admin=[decimal[]]@(2.82,2.81,2.81,2.80,2.80,2.80,2.81,2.82,2.82,2.82)
        RD=[decimal]0.62; SBC=[decimal]0.22
        DA=[decimal[]]@(2.17,2.17,2.14,2.12,2.10,2.08,2.06,2.05,2.03,2.02)
        Capex=[decimal[]]@(2.09,2.13,2.14,2.15,2.14)
        WC=[decimal[]]@(-2,-1.85,-1.75,-1.78,-1.81,-1.84,-1.87,-1.90,-1.92,-1.95)
        Program=[decimal[]]@(4.21,4.23,4.24,4.21,4.17,4.12,4.07,4.02,3.99,3.95)
        Restructuring=[decimal[]]@(35,30,25,19,17,16,16,16,16,16)
        Reserve=[decimal[]]@(110,70,45,31,26,25,25,25,25,25)
        JVIncome=[decimal[]]@(73,52,38,38,40,42,44,46,48,50)
        JVCash=[decimal[]]@(74,47,28,32,34,36,38,40,42,44)
        JVPurchases=[decimal[]]@(3,4,6,5,4,2,1,0,0,0)
        NCI=[decimal]0.55
        TaxFriction=[decimal[]]@(0.31,0.32,0.32,0.31,0.30,0.29,0.28,0.27,0.26,0.25)
        NOL=[decimal[]]@(7,7,6,5,4,3,2,1,1,0)
        Refi=[decimal]0.078
    }
)
# Recovery haircuts are judgments. Balance-sheet claims are FY26 filed, or November-roll-forward.
$distress = @{
    Id='E'; Name='Creditor Restructuring'; Probability=[decimal]0.05; Year=4
    Cash=[decimal]350; ARR=[decimal]0.70; InventoryR=[decimal]0.45; PPER=[decimal]0.35
    JVR=[decimal]0.45; OtherR=[decimal]0.20; HeldForSaleR=[decimal]0.50
    OtherAssets=[decimal](495+986-267); HeldForSale=[decimal]20; PPE=[decimal]1401
    Trade=[decimal]2654; Employee=[decimal]404; PriorityAndProcess=[decimal]150
    LeaseRejection=[decimal]80; Pension=[decimal]74
}

# Known test before discounting the scenarios.
$knownFactor = [decimal]1.10 * [decimal]1.10
$knownPresent = [decimal]121 / $knownFactor
if ($knownPresent -ne [decimal]100 -or $knownPresent.GetType() -ne [decimal]) {
    throw 'Decimal discount calculation check failed.'
}
$hundred = [decimal]100
$r = $treasuryYield + $equityRiskPremium
$fy26Total = $fy26Sales[0] + $fy26Sales[1] + $fy26Sales[2] - $fy26Eliminations
$openCapital = $debtCarrying+$commonEquity+$noncontrolling+$redeemableNoncontrolling-($cash-$minimumCash)
if ($balance.NOA -ne $openCapital) { throw 'Opening balance sheet does not balance.' }
$leverageShare = $debtCarrying / $openCapital
$openingDebt = $debtPrincipal - $novemberPrincipal
$stubCash = (($historicalQuarter1Cash[0]-$historicalQuarter1Cash[1]-$historicalQuarter1Cash[2]) +
    ($historicalQuarter1Cash[3]-$historicalQuarter1Cash[4]-$historicalQuarter1Cash[5])) / [decimal]3
$excess = $cash-$minimumCash-$trappedCash-$novemberPrincipal-$novemberPremium+$stubCash
$minorityCapital = $noncontrolling+$redeemableNoncontrolling
$openingParentCapital = $openCapital-$openingDebt-$minorityCapital

$fy27Sales = for ($s=0; $s -lt 3; $s++) {
    $fy26Sales[$s] * (1+($fy27Volume[$s]+$fy27Content[$s]+$fy27Price[$s])/$hundred)
}
$fy27Total = $fy27Sales[0]+$fy27Sales[1]+$fy27Sales[2]-$fy27Eliminations
$segmentStubShare = for ($s=0; $s -lt 3; $s++) {
    $historicalQuarter1Segment[$s] / $fy26Sales[$s] * [decimal]2 / [decimal]3
}
$eliminationStub = $historicalQuarter1Eliminations / $fy26Eliminations * [decimal]2 / [decimal]3

function Get-Tax([decimal]$OperatingIncome, [decimal]$Interest, [decimal]$Sales, [decimal]$Friction, [decimal]$LossBenefit) {
    $taxable = [decimal][math]::Max([decimal]0,($OperatingIncome-$Interest))
    return [decimal][math]::Max([decimal]0,($taxRate*$taxable+$Friction*$Sales/$hundred-$LossBenefit))
}

function Invoke-Forecast($Scenario, [decimal]$DiscountRate, [switch]$NoBorrow, [switch]$HoldRatios) {
    $g = $Scenario.G
    $returnOnNew = $DiscountRate
    if ($Scenario.MoatReturn -gt 0) { $returnOnNew = $Scenario.MoatReturn }
    if ($g -ge $DiscountRate) { throw 'Discount rate must exceed terminal growth.' }
    $funding = $leverageShare
    if ($NoBorrow) { $funding = [decimal]0 }
    $fx = $price
    if ($Scenario.Id -eq 'C') { $fx = @($erosionPrice,$erosionPrice,$erosionPrice) }

    $segmentSales = [decimal[]]@(0,0,0)
    $projected = [System.Collections.Generic.List[object]]::new()
    for ($p=1; $p -le 10; $p++) {
        $i = $p-1
        $driver = [math]::Max(0,$p-2)
        $nextFiscalSegment = [decimal[]]@(0,0,0)
        for ($s=0; $s -lt 3; $s++) {
            $growth = ($marketVolume[$s][$driver]+$Scenario.Content[$s][$driver]+$fx[$s][$driver])/$hundred
            if ($p -eq 1) {
                $nextFiscalSegment[$s] = $fy27Sales[$s]*(1+$growth)
                $segmentSales[$s] = $fy27Sales[$s]*(1-$segmentStubShare[$s]) +
                    $nextFiscalSegment[$s]*$segmentStubShare[$s]
            } else {
                $segmentSales[$s] = $segmentSales[$s]*(1+$growth)
            }
        }
        $grossSales = $segmentSales[0]+$segmentSales[1]+$segmentSales[2]
        $eliminations = $grossSales*$eliminationRate
        if ($p -eq 1) {
            $nextGross = $nextFiscalSegment[0]+$nextFiscalSegment[1]+$nextFiscalSegment[2]
            $eliminations = $fy27Eliminations*(1-$eliminationStub)+$nextGross*$eliminationRate*$eliminationStub
        }
        $sales = $grossSales-$eliminations
        $grossRate = $fy27GrossMargin+$Scenario.Material[$i]+$Scenario.Plant[$i]
        $researchRate = $Scenario.RD
        if ($p -eq 1) { $researchRate = $firstResearchRate }
        $sgAdminRate = $Scenario.Admin[$i]
        $sbcRate = $Scenario.SBC
        $grossProfit = $sales*$grossRate/$hundred
        $research = $sales*$researchRate/$hundred
        $admin = $sales*$sgAdminRate/$hundred
        $sbc = $sales*$sbcRate/$hundred
        $restructuring = $Scenario.Restructuring[$i]
        $dAndA = $sales*$Scenario.DA[$i]/$hundred
        $capex = [decimal]0
        if ($p -le $fadeYear) { $capex = $sales*$Scenario.Capex[$i]/$hundred }
        $jvIncome = $Scenario.JVIncome[$i]
        $jvCash = $Scenario.JVCash[$i]
        $minority = $sales*$Scenario.NCI/$hundred
        if ($p -eq 1) {
            $lateCashFraction = $historicalQuarter1Sales/$fy26Total*[decimal]2/[decimal]3
            $restOfFiscalYear = 1-$lateCashFraction
            $nextSales = $nextGross*(1-$eliminationRate)
            $nextGrossRate = $fy27GrossMargin+$Scenario.Material[1]+$Scenario.Plant[1]
            $grossProfit = ($fy27Total*$fy27GrossMargin*$restOfFiscalYear+$nextSales*$nextGrossRate*$lateCashFraction)/$hundred
            $research = ($fy27Total*$firstResearchRate*$restOfFiscalYear+$nextSales*$Scenario.RD*$lateCashFraction)/$hundred
            $admin = ($fy27Total*$Scenario.Admin[0]*$restOfFiscalYear+$nextSales*$Scenario.Admin[1]*$lateCashFraction)/$hundred
            $dAndA = $fy27AnnualDA*$restOfFiscalYear+$nextSales*$Scenario.DA[1]/$hundred*$lateCashFraction
            $capex = $fy27AnnualCapex*$restOfFiscalYear+$nextSales*$Scenario.Capex[1]/$hundred*$lateCashFraction
            $restructuring = $firstRestructuring*$restOfFiscalYear+$Scenario.Restructuring[1]*$lateCashFraction
            $jvIncome = $fy27AnnualJVIncome*$restOfFiscalYear+$Scenario.JVIncome[1]*$lateCashFraction
            $jvCash = $fy27AnnualJVCash*$restOfFiscalYear+$Scenario.JVCash[1]*$lateCashFraction
            $minority = $fy27AnnualNCI*$restOfFiscalYear+$nextSales*$Scenario.NCI/$hundred*$lateCashFraction
        }
        $wc = $sales*$Scenario.WC[$i]/$hundred
        $program = $sales*$Scenario.Program[$i]/$hundred
        $reserve = $Scenario.Reserve[$i]
        $ebit = $grossProfit-$research-$admin-$sbc-$restructuring
        if ($HoldRatios -and $p -gt $fadeYear) {
            $pre = $projected[$fadeYear-1]
            $ebit = $sales*($pre.EBIT/$pre.Sales)
            $grossProfit = $sales*($pre.GrossProfit/$pre.Sales)
            $research = $sales*($pre.Research/$pre.Sales)
            $sbc = $sales*($pre.SBC/$pre.Sales)
            $restructuring = $sales*($pre.Restructuring/$pre.Sales)
            $admin = $grossProfit-$research-$sbc-$restructuring-$ebit
            $dAndA = $sales*($pre.DA/$pre.Sales)
            $capex = $sales*($pre.Capex/$pre.Sales)
            $wc = $sales*($pre.WC/$pre.Sales)
        }
        $base = [pscustomobject]@{
            Period=$p; Americas=$segmentSales[0]; EMEA=$segmentSales[1]; Asia=$segmentSales[2]
            Eliminations=$eliminations; Sales=$sales; GrossProfit=$grossProfit
            Admin=$admin; Research=$research; SBC=$sbc; Restructuring=$restructuring; EBIT=$ebit
            DA=$dAndA; Capex=$capex; WC=$wc; Program=$program; Reserve=$reserve
            JVIncome=$jvIncome; JVCash=$jvCash; JVPurchases=$Scenario.JVPurchases[$i]; NCIIncome=$minority
            TaxFriction=$Scenario.TaxFriction[$i]; NOL=$Scenario.NOL[$i]
            OtherLong=$balance.OtherLong*$sales/$fy26Total
        }
        $projected.Add($base)
    }

    $last = $projected[9]
    $terminalSales = $last.Sales*(1+$g)
    $terminalEBIT = $last.EBIT*(1+$g)
    $terminalNopat = $terminalEBIT-(Get-Tax $terminalEBIT 0 $terminalSales $last.TaxFriction 0)
    $terminalInvestment = $g/$returnOnNew*$terminalNopat
    $terminalWCMove = $last.WC*$g
    $terminalOther = ($last.Program+$last.OtherLong-$last.Reserve)*$g+($last.JVIncome-$last.JVCash)*(1+$g)
    $terminalDA = $last.DA*(1+$g)
    $terminalCapex = $terminalDA+$terminalInvestment-$terminalWCMove-$terminalOther
    $fadeCapex = $terminalCapex/$terminalSales
    if ($HoldRatios) {
        # Preserve the stated gross ratios and required total terminal investment.
        # This sensitivity moves the difference into unallocated other investment.
        $terminalCapex = $last.Capex*(1+$g)
        $terminalOther = $terminalInvestment-($terminalCapex-$terminalDA+$terminalWCMove)
    } else {
        $preCapex = $projected[$fadeYear-1].Capex/$projected[$fadeYear-1].Sales
        for ($i=$fadeYear; $i -lt 10; $i++) {
            $fadeWeight = ([decimal]($i+1)-$fadeYear)/[decimal](10-$fadeYear)
            $capexRate = $preCapex+($fadeCapex-$preCapex)*$fadeWeight
            $projected[$i].Capex = $projected[$i].Sales*$capexRate
        }
    }
    $terminalCashInvestment = $terminalCapex-$terminalDA+$terminalWCMove+$terminalOther
    if ([math]::Abs($terminalCashInvestment-$terminalInvestment) -gt [decimal]0.000001) {
        throw "Terminal reinvestment does not tie for $($Scenario.Id)."
    }

    $lines = [System.Collections.Generic.List[object]]::new()
    $debt = $openingDebt
    $wcPrevious = $balance.WC
    $programPrevious = $balance.Program
    $longPrevious = $balance.OtherLong
    $reservePrevious = $balance.Reserve
    $fixed = $balance.Fixed
    $affiliate = $balance.JV
    $parentCapital = $openingParentCapital
    $factor = [decimal]1
    $pv = [decimal]0
    $salesPrevious = $fy26Total
    foreach ($row in $projected) {
        $interestRate = $firstInterest
        if ($row.Period -gt 4) { $interestRate = $Scenario.Refi }
        $interest = $debt*$interestRate
        $tax = Get-Tax $row.EBIT $interest $row.Sales $row.TaxFriction $row.NOL
        $net = $row.EBIT-$interest-$tax+$row.JVIncome-$row.NCIIncome
        $wcDelta = $row.WC-$wcPrevious
        $affiliateDelta = $row.JVIncome-$row.JVCash+$row.JVPurchases
        $other = ($row.Program-$programPrevious)+($row.OtherLong-$longPrevious)+
            ($reservePrevious-$row.Reserve)+$affiliateDelta
        $netInvest = $row.Capex-$row.DA+$wcDelta+$other
        $borrow = $funding*$netInvest
        $owner = $net-$netInvest+$borrow
        $fixed += $row.Capex-$row.DA
        $affiliate += $affiliateDelta
        $debt += $borrow
        $parentCapital += $net-$owner
        $noa = $row.WC+$row.Program+$fixed+$balance.Goodwill+$affiliate-$row.Reserve+
            $balance.LeaseAsset-$balance.LeaseLiability+$balance.Pension+$row.OtherLong
        $capitalCheck = $noa-$debt-$minorityCapital-$parentCapital
        if ([math]::Abs($capitalCheck) -gt [decimal]0.000001) {
            throw "Balance does not tie for $($Scenario.Id), period $($row.Period)."
        }
        $factor *= 1+$DiscountRate
        $discountedOwner = $owner/$factor
        $pv += $discountedOwner
        $line = [pscustomobject]@{
            P=$row.Period; Ends=$valuationDate.AddYears($row.Period).ToString('yyyy-MM-dd')
            Am=$row.Americas; EM=$row.EMEA; As=$row.Asia; Elim=$row.Eliminations; Sales=$row.Sales
            Growth=($row.Sales/$salesPrevious-1)*$hundred
            Gross=$row.GrossProfit; Admin=$row.Admin; RD=$row.Research; SBC=$row.SBC
            ResCharge=$row.Restructuring; ResCash=$row.Restructuring+$reservePrevious-$row.Reserve
            EBIT=$row.EBIT; Margin=$row.EBIT/$row.Sales*$hundred; Int=$interest
            Tax=$tax; JVNI=$row.JVIncome; JVCash=$row.JVCash; NCINI=$row.NCIIncome; NI=$net
            DA=$row.DA; Capex=$row.Capex; WCMove=$wcDelta; Other=$other; NetInvest=$netInvest
            Borrow=$borrow; Owner=$owner; PV=$discountedOwner
            OpCash=$row.Sales*$minimumCashRate
            AR=$row.Sales*$receivablesRate
            Inv=$row.Sales*$inventoryRate
            AP=$row.Sales*$payablesRate
            OtherWC=$row.WC-$row.Sales*($minimumCashRate+$receivablesRate+$inventoryRate-$payablesRate)
            WC=$row.WC; Program=$row.Program; Fixed=$fixed; JVBook=$affiliate
            OtherLT=$row.OtherLong; Reserve=$row.Reserve; NOA=$noa
            Debt=$debt; NCIEquity=$minorityCapital; Equity=$parentCapital; Check=$capitalCheck
        }
        $lines.Add($line)
        $wcPrevious=$row.WC
        $programPrevious=$row.Program
        $longPrevious=$row.OtherLong
        $reservePrevious=$row.Reserve
        $salesPrevious=$row.Sales
    }

    $p11Interest = $debt*$Scenario.Refi
    if ([math]::Abs(($lines[9].Growth/$hundred)-$g) -gt [decimal]0.02) {
        throw "Period 10 growth has not converged for $($Scenario.Id)."
    }
    $p11Tax = Get-Tax $terminalEBIT $p11Interest $terminalSales $last.TaxFriction 0
    $p11Net = $terminalEBIT-$p11Interest-$p11Tax+($last.JVIncome-$last.NCIIncome)*(1+$g)
    $terminalBorrow = $terminalInvestment*$funding
    $terminalOwner = $p11Net-$terminalInvestment+$terminalBorrow
    $terminal = $terminalOwner/($DiscountRate-$g)
    $terminalPV = $terminal/$factor
    $equity = $pv+$terminalPV+$excess
    return [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=$Scenario.Probability; Periods=$lines
        R=$returnOnNew; ReinvestPct=$g/$returnOnNew*$hundred; G=$g; P11Sales=$terminalSales
        P11EBIT=$terminalEBIT; P11NOPAT=$terminalNopat; P11NI=$p11Net; P11Capex=$terminalCapex
        P11DA=$terminalDA; P11WC=$terminalWCMove; P11Other=$terminalOther
        P11Invest=$terminalInvestment; P11Borrow=$terminalBorrow; P11Owner=$terminalOwner
        PVAnnual=$pv; TV=$terminal; PVTV=$terminalPV; Excess=$excess; Equity=$equity
        RawPerShare=$equity/$dilutedShares; PerShare=[decimal][math]::Max([decimal]0,($equity/$dilutedShares))
    }
}

function Get-Recovery([decimal]$DiscountRate) {
    $assets = $distress.Cash+$balance.AR*$distress.ARR+$balance.Inventory*$distress.InventoryR+
        $distress.PPE*$distress.PPER+$balance.JV*$distress.JVR+
        $distress.OtherAssets*$distress.OtherR+$distress.HeldForSale*$distress.HeldForSaleR
    $claims = $openingDebt+$distress.Trade+$distress.Employee+$distress.PriorityAndProcess+
        $distress.LeaseRejection+$distress.Pension
    $raw = $assets-$claims
    $factor = [decimal]1
    for ($p=1; $p -le $distress.Year; $p++) { $factor *= 1+$DiscountRate }
    $rawPS = $raw/$factor/$dilutedShares
    return [pscustomobject]@{
        Id=$distress.Id; Name=$distress.Name; Probability=$distress.Probability; Assets=$assets
        Claims=$claims; RawResidual=$raw; RawPerShare=$rawPS
        PerShare=[decimal][math]::Max([decimal]0,$rawPS)
    }
}

function Write-MarkdownRows($Rows, [string[]]$Columns, [int]$Decimals=1) {
    '| ' + ($Columns -join ' | ') + ' |'
    '| ' + (($Columns | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($row in $Rows) {
        $cells = foreach ($col in $Columns) {
            $value = $row.$col
            if ($value -is [decimal]) { $value.ToString("F$Decimals",[System.Globalization.CultureInfo]::InvariantCulture) }
            else { [string]$value }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

$rates = [decimal[]]@(($r-[decimal]0.01),($r+[decimal]0.01))
$results = [System.Collections.Generic.List[object]]::new()
$weighted = [decimal]0
$probabilities = [decimal]0
"Decimal check passed: $knownPresent"
"r=$r  L=$leverageShare  September invested capital=$openCapital  November opening debt=$openingDebt  opening common capital=$openingParentCapital  excess=$excess  unreported stub cash proxy=$stubCash"
"FY27 pre-splice sales Am=$($fy27Sales[0]) EMEA=$($fy27Sales[1]) Asia=$($fy27Sales[2]) total=$fy27Total"
$annualProxy = $fy27Total*($fy27GrossMargin-$scenarios[0].Admin[0]-$firstResearchRate)/$hundred+$fy27AnnualDA+$fy27AnnualJVIncome
"FY27 adjusted EBITDA proxy=$annualProxy; FY26 reported adjusted EBITDA=$fy26AdjustedEBITDA; annualized FY26 Q4 sales and adjusted EBITDA=$($fy26Quarter4Sales*4) and $($fy26Quarter4AdjustedEBITDA*4)"
$pastROIC = $fy26CoreROICInputs[0]*(1-$taxRate)/$fy26CoreROICInputs[2]
$pastROICPreCharge = $fy26CoreROICInputs[1]*(1-$taxRate)/$fy26CoreROICInputs[2]
"FY26 core after-tax book ROIC=$pastROIC; before separate charge=$pastROICPreCharge; gross profit=$fy26GrossProfit; SG&A=$fy26SGA including net research=$fy26NetResearch and SBC bridge=$fy26SBC; D&A=$fy26DA; capex=$fy26Capex"
"FY26 provision=$fy26Provision on pretax income=$fy26Pretax; FY26/25/24 cash taxes=$fy26CashTax/$fy25CashTax/$fy24CashTax"
foreach ($scenario in $scenarios) {
    $base = Invoke-Forecast $scenario $r
    $minus = Invoke-Forecast $scenario $rates[0]
    $plus = Invoke-Forecast $scenario $rates[1]
    $no = Invoke-Forecast $scenario $r -NoBorrow
    $hold = Invoke-Forecast $scenario $r -HoldRatios
    $weighted += $base.PerShare*$scenario.Probability
    $probabilities += $scenario.Probability
    $results.Add([pscustomobject]@{
        ID=$base.Id; Name=$base.Name; Prob=$base.Probability; Share=$base.PerShare; Raw=$base.RawPerShare
        Minus100=$minus.PerShare; Plus100=$plus.PerShare; NoBorrow=$no.PerShare; Held=$hold.PerShare
    })
    ''
    "## $($base.Id) $($base.Name)"
    if ($Markdown) {
        Write-MarkdownRows $base.Periods @('P','Am','EM','As','Elim','Sales','Growth','Gross','Admin','RD','SBC','ResCharge','EBIT','Margin','Int','Tax','JVNI','NCINI','NI')
        ''
        Write-MarkdownRows $base.Periods @('P','DA','Capex','WCMove','Other','NetInvest','Borrow','Owner','PV','JVCash','ResCash')
        ''
        Write-MarkdownRows $base.Periods @('P','OpCash','AR','Inv','AP','OtherWC','WC','Program','Fixed','JVBook','OtherLT','Reserve','NOA','Debt','NCIEquity','Equity','Check')
        "Frozen-ratios terminal capex=$($hold.P11Capex); required terminal other investment=$($hold.P11Other)"
    } else {
        $base.Periods | Format-Table P,Sales,EBIT,NI,DA,Capex,WCMove,Other,Borrow,Owner,NOA,Debt,Equity -AutoSize | Out-String -Width 420
    }
    $base | Select-Object Id,R,ReinvestPct,G,P11Sales,P11EBIT,P11NOPAT,P11NI,P11DA,P11Capex,P11WC,P11Other,
        P11Invest,P11Borrow,P11Owner,PVAnnual,TV,PVTV,Excess,Equity,RawPerShare,PerShare | Format-List | Out-String
}
$recovery = Get-Recovery $r
$recovery | Format-List | Out-String
$weighted += $recovery.PerShare*$recovery.Probability
$probabilities += $recovery.Probability
$results.Add([pscustomobject]@{
    ID=$recovery.Id; Name=$recovery.Name; Prob=$recovery.Probability; Share=$recovery.PerShare
    Raw=$recovery.RawPerShare; Minus100=(Get-Recovery $rates[0]).PerShare
    Plus100=(Get-Recovery $rates[1]).PerShare; NoBorrow=$recovery.PerShare; Held=$recovery.PerShare
})
if ($probabilities -ne [decimal]1) { throw "Probabilities sum to $probabilities." }
Write-MarkdownRows $results @('ID','Name','Prob','Share','Raw','Minus100','Plus100','NoBorrow','Held') 2
"Probability-weighted USD per share: $weighted"
