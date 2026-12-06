param(
    [hashtable]$Override = @{},
    [switch]$WriteFiles,
    [switch]$Screen
)
$ErrorActionPreference = 'Stop'

# December 4 as-of. Money in USD billions, except the output in dollars per share.
$inputs = @{
    RiskFree = [decimal]0.0508; ERP = [decimal]0.0462; G = [decimal]0.036
    Shares = [decimal]4.894629865
    ReportedCash = [decimal]23.975; ReportedDebt = [decimal]61.079
    BookDebt = [decimal]59.419; Equity = [decimal]99.690; OperatingCash = [decimal]4.0
    Q4Revenue = [decimal]34.8; Q4AI = [decimal]21.7
    Q4CFO = [decimal]16.8; Q4Capex = [decimal]0.55; Q4Dividends = [decimal]3.103
    StubCFO = [decimal]18.0; StubCapex = [decimal]0.60
    StubBuybacks = [decimal]4.0
    FirstStub = [decimal]33 / 91; NextStub = [decimal]34 / 91
    FY27AI = [decimal[]]@([decimal]24.5,[decimal]26.5,28,[decimal]29.5); FY28Q1AI = [decimal]31
    FY27Other = [decimal[]]@([decimal]4.45,[decimal]4.35,[decimal]4.55,[decimal]5.05); FY28Q1Other = [decimal]4.65
    FY27Software = [decimal[]]@([decimal]8.65,[decimal]8.25,[decimal]8.40,[decimal]8.95); FY28Q1Software = [decimal]8.80
    FirstContent = [decimal]5.35; Volume = [decimal]1; Content = [decimal]1
    AICost = [decimal]0; RackCostB = [decimal]0.030; SoftwarePrice = [decimal]1; ROICSpread = [decimal]0.043
    WCDays = [decimal]0; CapexAdj = [decimal]0; TaxAdj = [decimal]0
    DebtAdj = [decimal]0; LeaseLoss = [decimal]20; RecoveryAssets = [decimal]72
    AssetAdj = [decimal]0
}
foreach ($key in $Override.Keys) {
    if (-not $inputs.ContainsKey($key)) { throw "Unknown override $key" }
    $inputs[$key] = [decimal]$Override[$key]
}
$scenarios = [ordered]@{
    A = @{Weight=[decimal]0.35; Title='Custom Silicon Compounds'; P5=195; P10=250
          GW=@(0,24,26,0,0,[decimal]28.8,[decimal]31.1,[decimal]32.9,[decimal]34.4,[decimal]35.3)
          Content=@(0,[decimal]5.4,[decimal]5.5,[decimal]5.35,[decimal]5.5,[decimal]5.55,[decimal]5.5,[decimal]5.43,[decimal]5.36,[decimal]5.38)
          XCost=@([decimal]0.355,[decimal]0.367,[decimal]0.383,[decimal]0.435,[decimal]0.400,[decimal]0.404,[decimal]0.415,[decimal]0.425,[decimal]0.433,[decimal]0.440)}
    B = @{Weight=[decimal]0.20; Title='Rack Platform Wins'; P5=285; P10=450
          GW=@(0,[decimal]29.5,34,0,0,39,45,49,[decimal]52.6,55)
          Content=@(0,[decimal]5.95,[decimal]6.6,[decimal]6.7,[decimal]7.0,[decimal]7.0,[decimal]7.03,[decimal]7.04,[decimal]7.04,[decimal]7.07)
          XCost=@([decimal]0.355,[decimal]0.422,[decimal]0.508,[decimal]0.568,[decimal]0.536,[decimal]0.528,[decimal]0.535,[decimal]0.540,[decimal]0.545,[decimal]0.550)}
    C = @{Weight=[decimal]0.15; Title='Design Wins Erode'; P5=110; P10=110
          GW=@(0,21,18,0,0,[decimal]15.6,[decimal]13.9,[decimal]12.9,[decimal]12.4,[decimal]12.55)
          Content=@(0,[decimal]4.9,[decimal]4.65,[decimal]4.45,[decimal]4.2,[decimal]4.2,[decimal]4.10,[decimal]4.06,[decimal]4.04,[decimal]4.12)
          XCost=@([decimal]0.355,[decimal]0.416,[decimal]0.470,[decimal]0.532,[decimal]0.505,[decimal]0.500,[decimal]0.505,[decimal]0.511,[decimal]0.516,[decimal]0.520)}
    D = @{Weight=[decimal]0.10; Title='VMware Renewals Break'; P5=185; P10=230}
    E = @{Weight=[decimal]0.10; Title='Lease Credit Breaks'; P5=125; P10=160
          GW=@(0,19,15,0,0,[decimal]16.1,[decimal]18.5,[decimal]20.4,[decimal]21.6,[decimal]22.4)
          Content=@(0,[decimal]5.0,[decimal]4.9,[decimal]4.8,[decimal]4.8,[decimal]4.68,[decimal]4.58,[decimal]4.54,[decimal]4.52,[decimal]4.56)
          XCost=@([decimal]0.355,[decimal]0.433,[decimal]0.485,[decimal]0.537,[decimal]0.496,[decimal]0.464,[decimal]0.449,[decimal]0.447,[decimal]0.452,[decimal]0.454)}
    F = @{Weight=[decimal]0.02; Title='Broadcom Restructures'}
    G = @{Weight=[decimal]0.08; Title='Compute Payback Fails'; P5=115; P10=145
          GW=@(0,19,[decimal]14.4,0,0,[decimal]14.55,[decimal]16.1,[decimal]17.5,[decimal]18.3,[decimal]18.9)
          Content=@(0,[decimal]5.1,[decimal]4.9,[decimal]4.68,[decimal]4.8,[decimal]4.7,[decimal]4.55,[decimal]4.51,[decimal]4.50,[decimal]4.56)
          XCost=@([decimal]0.355,[decimal]0.413,[decimal]0.480,[decimal]0.541,[decimal]0.500,[decimal]0.487,[decimal]0.483,[decimal]0.480,[decimal]0.480,[decimal]0.480)}
}
$common = @{
    OtherUnits = [decimal[]]@(1,[decimal]1.03,[decimal]1.09,0,0,[decimal]1.16,[decimal]1.20,[decimal]1.245,[decimal]1.28,[decimal]1.32)
    OtherContent = [decimal[]]@(1,[decimal]1.01,[decimal]1.04,[decimal]1.00,[decimal]1.02,[decimal]1.04,[decimal]1.06,[decimal]1.073,[decimal]1.080,[decimal]1.093)
    VCFUnits = [decimal[]]@(0,[decimal]1.035,[decimal]1.067,[decimal]1.077,[decimal]1.113,[decimal]1.155,[decimal]1.19,[decimal]1.24,[decimal]1.274,[decimal]1.314)
    VCFPrice = [decimal[]]@(1,[decimal]1.01,[decimal]1.015,[decimal]1.02,[decimal]1.025,[decimal]1.028,[decimal]1.03,[decimal]1.038,[decimal]1.045,[decimal]1.05)
    VCFBase = [decimal]24; LegacyBase = [decimal]8.8
    BaseTiming = [decimal[]]@(0,[decimal]0.80,[decimal]0.40,[decimal]0.20,0,0,0,0,0,0)
    BadVCFUnits = [decimal[]]@(0,[decimal]0.96,[decimal]0.85,[decimal]0.72,[decimal]0.64,[decimal]0.59,[decimal]0.52,[decimal]0.50,[decimal]0.502,[decimal]0.510)
    BadVCFPrice = [decimal[]]@(1,[decimal]1.02,[decimal]1.02,[decimal]0.99,[decimal]0.965,[decimal]0.95,[decimal]0.92,[decimal]0.91,[decimal]0.91,[decimal]0.918)
    ChipAR = [decimal[]]@(46,48,50,56,52,49,48,48,48,48)
    InvDays = [decimal[]]@(62,64,66,82,70,62,60,60,60,60)
    APDays = [decimal[]]@(48,47,48,50,49,49,49,49,49,49)
    Amort = [decimal[]]@([decimal]6.88,[decimal]5.73,[decimal]4.58,[decimal]3.38,[decimal]2.05,[decimal]0.75,[decimal]0.27,0,0,0)
    RFCapex = [decimal[]]@([decimal]0.35,[decimal]0.55,[decimal]0.60,0,0,0,0,0,0,0)
    Tax = [decimal[]]@([decimal]0.155,[decimal]0.165,[decimal]0.175,[decimal]0.18,[decimal]0.18,[decimal]0.18,[decimal]0.18,[decimal]0.18,[decimal]0.18,[decimal]0.18)
    DebtRate = [decimal[]]@([decimal]0.047,[decimal]0.048,[decimal]0.050,[decimal]0.052,[decimal]0.053,[decimal]0.054,[decimal]0.055,[decimal]0.055,[decimal]0.055,[decimal]0.055)
    CashFixedOther = [decimal]0.289; DepRate = [decimal]0.225
    CycleFall = [decimal]0.12; Rebound = [decimal]0.10; FadeAfter = 6
}
$screenRanges = [ordered]@{
    Volume = [decimal[]]@([decimal]0.70,[decimal]1.27)
    Content = [decimal[]]@([decimal]0.75,[decimal]1.20)
    AICost = [decimal[]]@(-[decimal]0.075,[decimal]0.105)
    G = [decimal[]]@([decimal]0.026,[decimal]0.044)
    ROICSpread = [decimal[]]@([decimal]0.020,[decimal]0.085)
    SoftwarePrice = [decimal[]]@([decimal]0.82,[decimal]1.12)
    WCDays = [decimal[]]@(-14,23)
    CapexAdj = [decimal[]]@(-[decimal]0.004,[decimal]0.010)
    TaxAdj = [decimal[]]@(-[decimal]0.025,[decimal]0.050)
    DebtAdj = [decimal[]]@(-[decimal]0.0075,[decimal]0.024)
    LeaseLoss = [decimal[]]@(7,45)
    RecoveryAssets = [decimal[]]@(49,120)
    AssetAdj = [decimal[]]@(-9,10)
}

# August balance sheet and stub adjustments. Operating classifications stay fixed.
$opening = @{
    TradeAR = [decimal]13.707; Inventory = [decimal]4.523; AP = [decimal]4
    ContractAsset = [decimal]7.187; ContractLiability = [decimal]9.501
    PPE = [decimal]3.144; Acquired = [decimal]26.325; Goodwill = [decimal]97.801
    StubAR = [decimal]3.8; StubInv = [decimal]1.7; StubAP = [decimal]1.5
    StubContractAsset = [decimal]0.7; StubContractLiab = [decimal]0.4
    MinimumTaxPayable = [decimal]2.186; StubDep = [decimal]0.25; Q4Amort = [decimal]2.008; FY27Amort = [decimal]6.98
}
[decimal]$augWC = $inputs.OperatingCash + $opening.TradeAR + $opening.Inventory -
    $opening.AP + $opening.ContractAsset - $opening.ContractLiability + $common.CashFixedOther
[decimal]$augExcess = $inputs.ReportedCash - $inputs.OperatingCash
[decimal]$augIC = $inputs.ReportedDebt + $inputs.Equity - $augExcess
[decimal]$L = $inputs.ReportedDebt / $augIC
[decimal]$residual = $augIC - $augWC - $opening.PPE - $opening.Acquired - $opening.Goodwill
[decimal]$stubCapex = $inputs.Q4Capex + $inputs.StubCapex * $inputs.FirstStub
[decimal]$asofCash = $inputs.ReportedCash + $inputs.Q4CFO + $inputs.StubCFO * $inputs.FirstStub -
    $stubCapex - $inputs.Q4Dividends - $inputs.StubBuybacks
[decimal]$excess = $asofCash - $inputs.OperatingCash + $inputs.AssetAdj
[decimal]$asofWC = $augWC + $opening.StubAR + $opening.StubInv - $opening.StubAP +
    $opening.StubContractAsset - $opening.StubContractLiab
[decimal]$asofPPE = $opening.PPE + $stubCapex - $opening.StubDep
[decimal]$asofAcquired = $opening.Acquired - $opening.Q4Amort - $opening.FY27Amort / 4 * $inputs.FirstStub
[decimal]$asofIC = $asofWC + $asofPPE + $asofAcquired + $opening.Goodwill + $residual

function Add-FiscalStub([decimal[]]$Quarters, [decimal]$NextQ1) {
    return $Quarters[0] + $Quarters[1] + $Quarters[2] + $Quarters[3] -
        $inputs.FirstStub * $Quarters[0] + $inputs.NextStub * $NextQ1
}
[decimal]$firstAI = Add-FiscalStub $inputs.FY27AI $inputs.FY28Q1AI
[decimal]$firstOther = Add-FiscalStub $inputs.FY27Other $inputs.FY28Q1Other
[decimal]$firstSoftware = Add-FiscalStub $inputs.FY27Software $inputs.FY28Q1Software
[decimal]$r = $inputs.RiskFree + $inputs.ERP
[decimal]$checkFactor = 1
for ($i = 0; $i -lt 2; $i++) { $checkFactor *= [decimal]1.10 }
if (([decimal]121 / $checkFactor) -ne 100) { throw 'Decimal check failed' }

function Get-Valuation([string]$Id, [hashtable]$Figures, [decimal]$Discount, [string]$Mode) {
    [decimal]$growth = $Figures.G
    if ($Discount -le $growth) { throw 'Terminal denominator must be positive' }
    [decimal]$factor = 1
    if ($Id -eq 'F') {
        # Year-3 liquidation/reorganization, enterprise sale proceeds net of ordinary trade balances.
        # Guaranteed rack collateral has already reduced the contingent claim.
        [decimal]$cash = 8
        [decimal]$claims = [decimal]61.079 + 32 + 12 + 5
        [decimal]$raw = $Figures.RecoveryAssets + $cash - $claims
        for ($year = 1; $year -le 3; $year++) { $factor *= 1 + $Discount }
        return [pscustomobject]@{Id=$Id; Raw=$raw / $factor / $inputs.Shares; Value=[math]::Max([decimal]0,$raw / $factor / $inputs.Shares)
            Recovery=$raw; Rows=@(); TV=$null; PVPeriods=0; PVTerminal=0; R=0
            TerminalNI=0; TerminalNOPAT=0; TerminalInvestment=0; TerminalBorrow=0; TerminalOCF=0}
    }
    $case = $scenarios[$Id]
    $chipCase = $case
    if ($Id -eq 'D') { $chipCase = $scenarios.A }
    [decimal]$capBase = $asofIC
    [decimal]$wc = $asofWC
    [decimal]$ppe = $asofPPE
    [decimal]$acquired = $asofAcquired
    [decimal]$debt = $inputs.ReportedDebt
    [decimal]$equity = $asofIC - $debt
    [decimal]$prepayment = 0
    [decimal]$pv = 0
    [decimal]$priorSales = 0
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        [decimal]$gw = $chipCase.GW[$i]
        [decimal]$content = $chipCase.Content[$i]
        [decimal]$volumeFactor = 1 + ($Figures.Volume - 1) * [decimal]([math]::Min($i,5)) / 5
        [decimal]$contentFactor = 1 + ($Figures.Content - 1) * [decimal]([math]::Min($i,5)) / 5
        if ($year -eq 1) { $gw = $firstAI / $Figures.FirstContent; $content = $Figures.FirstContent }
        if ($year -eq 4) { $gw = [decimal]$chipCase.GW[2] * (1 - $common.CycleFall) }
        if ($year -eq 5) { $gw = [decimal]$chipCase.GW[2] * (1 - $common.CycleFall) * (1 + $common.Rebound) }
        $gw *= $volumeFactor
        $content *= $contentFactor
        [decimal]$rackMix = [decimal]0.79
        if ($Id -eq 'B') { $rackMix += [decimal]0.07 * [decimal]([math]::Min($i,5)) / 5 }
        if ($Id -eq 'C') { $rackMix -= [decimal]0.18 * [decimal]([math]::Min($i,6)) / 6 }
        [decimal]$xpu = $gw * $content * $rackMix
        [decimal]$fabric = $gw * $content - $xpu
        [decimal]$otherUnits = $common.OtherUnits[$i]
        if ($year -eq 4) { $otherUnits = $common.OtherUnits[2] * (1 - $common.CycleFall) }
        if ($year -eq 5) { $otherUnits = $common.OtherUnits[2] * (1 - $common.CycleFall) * (1 + $common.Rebound) }
        if ($Id -in 'C','E','G') { $otherUnits *= 1 - [decimal]0.08 * [decimal]([math]::Min($i,9)) / 9 }
        [decimal]$other = $firstOther * $otherUnits * $common.OtherContent[$i]
        [decimal]$chips = $xpu + $fabric + $other
        [decimal]$legacy = $common.LegacyBase * (1 - [decimal]0.008 * $i)
        [decimal]$licenseUnits = $common.VCFUnits[$i]
        [decimal]$licensePrice = $common.VCFPrice[$i]
        [decimal]$timing = $common.BaseTiming[$i]
        if ($Id -eq 'D') { $licenseUnits = $common.BadVCFUnits[$i]; $licensePrice = $common.BadVCFPrice[$i] }
        if ($Id -in 'E','G') { $licenseUnits *= 1 - [decimal]0.06 * [decimal]([math]::Min($i,9)) / 9 }
        if ($year -eq 1) { $licenseUnits = ($firstSoftware - $legacy) / $common.VCFBase }
        [decimal]$vcf = $common.VCFBase * $licenseUnits * $licensePrice *
            (1 + ($Figures.SoftwarePrice - 1) * [decimal]([math]::Min($i,5)) / 5) + $timing
        [decimal]$software = $legacy + $vcf
        [decimal]$sales = $chips + $software
        [decimal]$xCostRate = [decimal]$chipCase.XCost[$i] +
            $Figures.AICost * [decimal]([math]::Min($i,4)) / 4
        if ($Id -eq 'B') { $xCostRate += $Figures.RackCostB * [decimal]([math]::Min($i,4)) / 4 }
        [decimal]$fabricRate = [decimal]0.35 + [decimal]0.04 * [decimal]([math]::Min($i,6)) / 6
        if ($Id -eq 'C' -and $year -gt 1) { $fabricRate += [decimal]0.065 }
        if ($year -eq 4) { $fabricRate += [decimal]0.035 }
        [decimal]$otherRate = [decimal]0.37 + [decimal]0.05 * [decimal]([math]::Min($i,8)) / 8
        if ($year -eq 4) { $otherRate += [decimal]0.04 }
        [decimal]$chipDirect = $xpu * $xCostRate + $fabric * $fabricRate + $other * $otherRate
        [decimal]$softwareRate = [decimal]0.082 + [decimal]0.026 * [decimal]([math]::Min($i,8)) / 8
        if ($Id -eq 'D') { $softwareRate += [decimal]0.045 * [decimal]([math]::Min($i,6)) / 6 }
        [decimal]$softDirect = $software * $softwareRate
        [decimal]$chipResearch = [decimal]3.75 + [decimal]0.020 * $chips + [decimal]0.14 * $i
        if ($Id -eq 'B') { $chipResearch += [decimal]0.012 * ($chips - $firstAI - $firstOther) }
        [decimal]$softResearch = [decimal]1.50 + [decimal]0.036 * $software + [decimal]0.04 * $i
        [decimal]$sga = [decimal]1.15 + [decimal]0.013 * $sales + [decimal]0.06 * $i
        [decimal]$sbc = [decimal]8.2 + [decimal]0.020 * ($sales - $firstAI - $firstOther - $firstSoftware) + [decimal]0.23 * $i
        [decimal]$restruct = [decimal]0.30
        if ($year -in 3,4,5 -and $Id -in 'C','D','E','G') { $restruct = [decimal]0.80 }

        [decimal]$dep = $common.DepRate * $ppe
        [decimal]$amort = [math]::Min($acquired,$common.Amort[$i])
        [decimal]$da = $dep + $amort
        [decimal]$ebit = $sales - $chipDirect - $softDirect - $chipResearch - $softResearch -
            $sga - $sbc - $restruct - $da
        [decimal]$chipCapex = [decimal]0.0165
        if ($Id -eq 'B') { $chipCapex += [decimal]0.005 }
        if ($year -eq 4) { $chipCapex -= [decimal]0.003 }
        [decimal]$capex = $chips * $chipCapex + [decimal]0.010 * $software + $common.RFCapex[$i] + $Figures.CapexAdj * $sales
        [decimal]$chipDays = $common.ChipAR[$i] + $Figures.WCDays
        if ($Id -eq 'B' -and $year -gt 1) { $chipDays += 10 }
        if ($Id -eq 'E' -and $year -in 2,3,4) { $chipDays += 14 }
        [decimal]$ar = ($chips * $chipDays + 37 * $software) / 365
        [decimal]$inv = $chipDirect * $common.InvDays[$i] / 365
        [decimal]$ap = $chipDirect * $common.APDays[$i] / 365
        [decimal]$contractAssets = $software * ([decimal]0.22 + [decimal]0.025 * $timing)
        [decimal]$contractLiab = $software * [decimal]0.265
        [decimal]$opCash = [math]::Max($inputs.OperatingCash,[decimal]0.025 * $sales)
        [decimal]$otherWC = [decimal]0.003 * $sales
        [decimal]$wcClose = $ar + $inv - $ap + $contractAssets - $contractLiab + $opCash + $otherWC
        [decimal]$prepaymentClose = 0
        if ($year -le 6) {
            $prepaymentClose = ([decimal[]]@([decimal]1.1,[decimal]2.8,[decimal]3.4,[decimal]2.1,[decimal]1.1,[decimal]0.4))[$i]
            if ($Id -eq 'B') { $prepaymentClose *= [decimal]1.8 }
            if ($Id -eq 'E') { $prepaymentClose *= [decimal]1.25 }
        }
        if ($Mode -eq 'Frozen' -and $year -gt $common.FadeAfter) {
            $reference = $rows[$common.FadeAfter - 1]
            $capex = $sales * $reference.Capex / $reference.Sales
            $da = $sales * $reference.DA / $reference.Sales
            $amort = [math]::Min($acquired,[math]::Min($da,$amort))
            $dep = $da - $amort
            $ebit = $sales * $reference.EBIT / $reference.Sales
            $ratio = $sales / $reference.Sales
            $ar = $reference.AR * $ratio; $inv = $reference.Inv * $ratio
            $ap = $reference.AP * $ratio; $contractAssets = $reference.CA * $ratio
            $contractLiab = $reference.CL * $ratio; $opCash = $reference.OpCash * $ratio
            $otherWC = $reference.OtherWC * $ratio
            $wcClose = $reference.WC * $ratio
        }
        [decimal]$leaseCashLoss = 0
        if ($Id -eq 'E' -and $year -in 2,3,4) {
            $leaseCashLoss = $Figures.LeaseLoss * ([decimal[]]@([decimal]0.20,[decimal]0.60,[decimal]0.20))[$year - 2]
        }
        [decimal]$taxRate = $common.Tax[$i] + $Figures.TaxAdj
        [decimal]$debtRate = $common.DebtRate[$i] + $Figures.DebtAdj
        if ($Id -eq 'E' -and $year -in 3,4,5,6) { $debtRate += [decimal]0.012 }
        [decimal]$interest = $debt * $debtRate
        [decimal]$tax = [math]::Max([decimal]0,($ebit - $interest) * $taxRate)
        [decimal]$ni = $ebit - $interest - $tax - $leaseCashLoss
        [decimal]$wcInvestment = $wcClose - $wc
        [decimal]$taxCashPayment = 0
        if ($year -eq 1) { $taxCashPayment = $opening.MinimumTaxPayable }
        [decimal]$otherInvestment = $prepaymentClose - $prepayment + $taxCashPayment
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$netBorrow = $L * $netInvestment
        if ($Id -eq 'E' -and $year -in 2,3,4) { $netBorrow = [math]::Min([decimal]0,$netBorrow) }
        if ($Mode -eq 'NoBorrow') { $netBorrow = [math]::Min([decimal]0,$netBorrow) }
        if ($debt + $netBorrow -lt 0) { $netBorrow = -$debt }
        [decimal]$ocf = $ni - $netInvestment + $netBorrow
        $factor *= 1 + $Discount
        $pv += $ocf / $factor
        $ppe += $capex - $dep
        $acquired -= $amort
        $debt += $netBorrow
        $equity += $ni - $ocf
        $capBase = $wcClose + $ppe + $acquired + $opening.Goodwill + $residual + $opening.MinimumTaxPayable + $prepaymentClose
        if ([math]::Abs($capBase - $debt - $equity) -gt [decimal]0.00000001) { throw "Balance failed $Id/$year/$Mode : Cap=$capBase D=$debt E=$equity WC=$wcClose PPE=$ppe A=$acquired Prep=$prepaymentClose inv=$netInvestment WCi=$wcInvestment OI=$otherInvestment Da=$da Dep=$dep Amort=$amort Capex=$capex old=$asofIC" }
        [decimal]$salesGrowth = 0
        if ($year -gt 1) { $salesGrowth = $sales / $priorSales - 1 }
        $rows.Add([pscustomobject]@{
            ID=$Id; Year=$year; GW=$gw; Content=$content; XPU=$xpu; Fabric=$fabric; OtherChip=$other
            Chips=$chips; VCF=$vcf; Legacy=$legacy; Software=$software; Sales=$sales; Growth=$salesGrowth
            ChipDirect=$chipDirect; SoftDirect=$softDirect; ChipRD=$chipResearch; SoftRD=$softResearch
            SGA=$sga; SBC=$sbc; Restruct=$restruct; EBIT=$ebit; Margin=$ebit/$sales
            Tax=$tax; Interest=$interest; CreditLoss=$leaseCashLoss; NI=$ni; Dep=$dep; Amort=$amort; DA=$da
            Capex=$capex; DeltaWC=$wcInvestment; OtherInvest=$otherInvestment; NetInvest=$netInvestment
            Borrow=$netBorrow; OCF=$ocf; PV=$ocf/$factor; AR=$ar; Inv=$inv; AP=$ap; CA=$contractAssets
            CL=$contractLiab; OpCash=$opCash; OtherWC=$otherWC; WC=$wcClose; PPE=$ppe; Acquired=$acquired
            Goodwill=$opening.Goodwill; OtherNet=$residual+$opening.MinimumTaxPayable; Prepay=$prepaymentClose; TaxAccrualPayment=$taxCashPayment
            Invested=$capBase; Debt=$debt; Equity=$equity
        })
        $wc = $wcClose
        $prepayment = $prepaymentClose
        $priorSales = $sales
    }
    $last = $rows[9]
    [decimal]$return = $Discount
    if ($Id -ne 'C') { $return = $r + $Figures.ROICSpread }
    [decimal]$terminalEBIT = $last.EBIT * (1 + $growth)
    [decimal]$terminalRate = $common.Tax[9] + $Figures.TaxAdj
    [decimal]$terminalInterest = $debt * ($common.DebtRate[9] + $Figures.DebtAdj)
    [decimal]$nopat = $terminalEBIT * (1 - $terminalRate)
    [decimal]$terminalNI = ($terminalEBIT - $terminalInterest) * (1 - $terminalRate)
    [decimal]$terminalInvestment = ($growth / $return) * $nopat
    [decimal]$terminalBorrow = $L * $terminalInvestment
    if ($Mode -eq 'NoBorrow') { $terminalBorrow = 0 }
    [decimal]$terminalOCF = $terminalNI - $terminalInvestment + $terminalBorrow
    [decimal]$pvTerminal = $terminalOCF / ($Discount - $growth) / $factor
    [decimal]$unfloored = ($pv + $pvTerminal + $excess + $Figures.AssetAdj - $inputs.AssetAdj) / $inputs.Shares
    return [pscustomobject]@{
        Id=$Id; Raw=$unfloored; Value=[math]::Max([decimal]0,$unfloored); Rows=$rows.ToArray()
        PVPeriods=$pv; PVTerminal=$pvTerminal; TerminalEBIT=$terminalEBIT; TerminalNI=$terminalNI
        TerminalNOPAT=$nopat; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow
        TerminalOCF=$terminalOCF; TerminalInterest=$terminalInterest; R=$return
        TV=$terminalOCF/($Discount-$growth); Recovery=$null
    }
}

function Get-Weighted([hashtable]$Figures) {
    [decimal]$total = 0
    foreach ($id in $scenarios.Keys) {
        $result = Get-Valuation $id $Figures $r 'Base'
        $total += $result.Value * [decimal]$scenarios[$id].Weight
    }
    return $total
}

$base = @()
[decimal]$weight = 0
foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    $main = Get-Valuation $id $inputs $r 'Base'
    $minus = Get-Valuation $id $inputs ($r - [decimal]0.01) 'Base'
    $plus = Get-Valuation $id $inputs ($r + [decimal]0.01) 'Base'
    $none = Get-Valuation $id $inputs $r 'NoBorrow'
    $frozen = Get-Valuation $id $inputs $r 'Frozen'
    $base += [pscustomobject]@{
        ID=$id; Name=$case.Title; P=[decimal]$case.Weight; Raw=$main.Raw; Value=$main.Value
        Minus=$minus.Value; Plus=$plus.Value; NoBorrow=$none.Value; Frozen=$frozen.Value
        PVPeriods=$main.PVPeriods; PVTerminal=$main.PVTerminal; TV=$main.TV
        P5=$main.Rows[4].Sales; P10=$main.Rows[9].Sales; Growth=$main.Rows[9].Growth
        Margin=$main.Rows[9].Margin; R=$main.R; TEBIT=$main.TerminalEBIT; TNI=$main.TerminalNI
        TNOPAT=$main.TerminalNOPAT; TInterest=$main.TerminalInterest
        TInvest=$main.TerminalInvestment; TBorrow=$main.TerminalBorrow; TOCF=$main.TerminalOCF
        Recovery=$main.Recovery; Target5=$case.P5; Target10=$case.P10
    }
    $weight += [decimal]$case.Weight
    if ($id -ne 'F' -and $WriteFiles) {
        $main.Rows | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedule.csv")
    }
}
if ($weight -ne 1) { throw "Weights sum to $weight" }
$constants = [pscustomobject]@{
    Discount=$r; RiskFree=$inputs.RiskFree; ERP=$inputs.ERP; Shares=$inputs.Shares
    Excess=$excess; L=$L; G=$inputs.G; AugIC=$augIC; AugWC=$augWC; DecCash=$asofCash
    DecIC=$asofIC; DecWC=$asofWC; DecPPE=$asofPPE; DecIntang=$asofAcquired
    DecDebt=$inputs.ReportedDebt; DecEquity=$asofIC-$inputs.ReportedDebt; FixedOther=$residual
    P1AI=$firstAI; P1Other=$firstOther; P1Software=$firstSoftware
    Weighted=(Get-Weighted $inputs)
}
$constants | ConvertTo-Json -Compress
$base | ConvertTo-Csv -NoTypeInformation
if ($WriteFiles) {
    $base | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
    $constants | ConvertTo-Json | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '02-model-constants.json')
}
if ($Screen) {
    $tested = foreach ($key in $screenRanges.Keys) {
        $lo = $inputs.Clone(); $hi = $inputs.Clone()
        $lo[$key] = $screenRanges[$key][0]; $hi[$key] = $screenRanges[$key][1]
        $valueLo = Get-Weighted $lo; $valueHi = Get-Weighted $hi
        [pscustomobject]@{Driver=$key; Base=$inputs[$key]; Low=$lo[$key]; High=$hi[$key]
            ValueLow=$valueLo; ValueHigh=$valueHi; Span=[math]::Abs($valueHi-$valueLo)}
    }
    $ranked = $tested | Sort-Object Span -Descending
    $ranked | ConvertTo-Csv -NoTypeInformation
    if ($WriteFiles) {
        $ranked | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv')
    }
}





