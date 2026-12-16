param([ValidateSet('Base','Screen','All')][string]$Mode = 'All', [switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# USD billions. Shares in billions. Rates and arithmetic are decimal.
$tenYear = 0.0484d
$erp = 0.0462d
$valuationDate = [datetime]'2026-12-15'
$shares = 0.791562972d
$paidCommonQ4PerShare = 0.75d
$excess = 0d
$balance = @{
    Assets=146.147474d; Liabilities=130.253088d; ConsolidatedEquity=15.894386d
    Agency=85.294151d; Credit=50.932981d; MSR=4.310173d; MSRUPB=267d; TBA=6.488723d
    AgencyRepo=78.524363d; Warehouse=7.000702d; Securitized=38.380269d; Participations=2.200562d; MSRLine=1.125d
    PrefBefore=1.8625d; PrefRedeem=0.4425d; NCI=0.074463d; OtherDebt=0d
    Q3DividendPayable=0.588505d; UnencumberedCash=0.410551d; UnencumberedAgency=3.810980d
    SettlementWC=(0.705160d+0.882299d-1.108206d-0.319589d)
    TangibleEquipment=0.030d; BookIntangibles=0.004708d; VIEPool=42.459566d
    OctNewShares=(0.787862972d-0.784673349d); ATMIssuePrice=(0.7577d/0.0341d)
    PrefAccrual=0.001d; StubCommonIncome=0.470d; Section382Available=0d; OtherNOL=0.0122d
}
$initial = [ordered]@{
    Growth=0.03d; AgencyFunding=0.0400d; CreditTermFunding=0.0525d; CreditLoss=0.0022d
    MSRRunoff=0.0875d; ServicingFee=0.0025d; AgencyAdvance=0.920d; CreditAdvance=0.927d
    MSRPrice=0.0155d; TRSRate=0.25d; FundingStress=0.0055d; PartnerFee=0.0030d
    PortfolioScale=1d; ServicingScale=1d; GA=0.220d; ConventionalCapex=0.035d; WCIntensity=0.00115d
    DefaultAgencyDiscount=0.065d; DefaultOtherCreditDiscount=0.15d; DefaultVIEDiscount=0.14d
    DefaultMSRDiscount=0.30d; DefaultExitCost=0.90d; DefaultOtherHaircut=0.375292d; DefaultYear=5d
}
# These final values can be changed without editing the forecast engine.
$revisions = @{ AgencyFunding=0.0390d; CreditTermFunding=0.0540d; MSRRunoff=0.0950d }
$ranges = [ordered]@{
    Growth=@(0.020d,0.035d); AgencyFunding=@(0.0360d,0.0440d); CreditTermFunding=@(0.0480d,0.0570d)
    CreditLoss=@(0.0012d,0.0045d); MSRRunoff=@(0.065d,0.125d); ServicingFee=@(0.00235d,0.00275d)
    AgencyAdvance=@(0.88d,0.935d); CreditAdvance=@(0.900d,0.944d); MSRPrice=@(0.0140d,0.0175d)
    TRSRate=@(0.21d,0.29d); FundingStress=@(0.0030d,0.0090d); PartnerFee=@(0.0010d,0.0045d)
    PortfolioScale=@(0.94d,1.09d); ServicingScale=@(0.90d,1.15d); GA=@(0.185d,0.270d)
    ConventionalCapex=@(0.015d,0.055d); WCIntensity=@(0.0005d,0.0025d)
    DefaultAgencyDiscount=@(0.032d,0.095d); DefaultOtherCreditDiscount=@(0.10d,0.25d)
    DefaultVIEDiscount=@(0.08d,0.20d); DefaultMSRDiscount=@(0.20d,0.40d); DefaultExitCost=@(0.55d,1.45d); DefaultYear=@(2d,7d)
}
$outcomes = [ordered]@{
    A=@{Name='Portfolio Reinvestment'; P=0.60d; Agency=@(88.5d,92d,87d,90d,99d,102d,108d,110d,112d,115d); Credit=@(54d,57d,53d,55d,62d,64d,66d,68d,70d,73d); UPB=@(278d,300d,285d,310d,347d,370d,398d,421d,442d,457d); Fundings=@(21d,23d,13d,8d,18d,22d,24d,25d,26d,27d); AgencyMix=0d; CreditMix=0d; AdvanceA=0d; AdvanceC=0d; MSRAdvance=0.26d; FeeMix=0.0007d; LossMix=0d; Overhead=1d; Exit=@(0d,0d,0.32d,0.28d,0.03d,0d,0d,0d,0d,0d) }
    B=@{Name='Institutional Expansion'; P=0.20d; Agency=@(88.5d,94d,91d,102d,108d,116d,122d,128d,134d,138d); Credit=@(54d,62d,57d,61d,72d,81d,88d,91d,94d,97d); UPB=@(278d,342d,350d,427d,487d,530d,567d,605d,633d,655d); Fundings=@(21d,31d,19d,10.5d,26d,34d,39d,42d,44d,46d); AgencyMix=0d; CreditMix=0.0020d; AdvanceA=0d; AdvanceC=0.008d; MSRAdvance=0.29d; FeeMix=0.0007d; LossMix=0.0003d; Overhead=1.18d; Exit=@(0d,0d,0.40d,0.36d,0.03d,0d,0d,0d,0d,0d) }
    C=@{Name='Funding Retrenchment'; P=0.10d; Agency=@(88.5d,74d,64d,67d,72d,74d,77d,79d,81d,83d); Credit=@(54d,40d,31d,28d,33d,34d,36d,37d,39d,41d); UPB=@(278d,219d,163d,151d,171d,183d,193d,203d,212d,222d); Fundings=@(21d,15d,8d,5d,12d,15d,16d,17d,18d,19d); AgencyMix=0d; CreditMix=-0.0008d; AdvanceA=-0.049d; AdvanceC=-0.033d; MSRAdvance=0.19d; FeeMix=0.00055d; LossMix=0.0002d; Overhead=0.96d; Exit=@(0d,1.45d,0.55d,0.25d,0.06d,0d,0d,0d,0d,0d) }
    D=@{Name='Collateral Default'; P=0.05d}
    E=@{Name='Guarantee Retrenchment'; P=0.05d; Agency=@(88.5d,90d,75d,73d,75d,78d,80d,82d,83d,85d); Credit=@(54d,55d,51d,52d,60d,63d,67d,70d,74d,77d); UPB=@(278d,298d,268d,277d,301d,313d,324d,335d,345d,356d); Fundings=@(21d,23d,13d,8d,17d,20d,22d,23d,24d,25d); AgencyMix=0.0018d; CreditMix=0.0012d; AdvanceA=-0.030d; AdvanceC=-0.013d; MSRAdvance=0.24d; FeeMix=0.00065d; LossMix=0.0007d; Overhead=1.06d; Exit=@(0d,0d,1.05d,0.36d,0.06d,0d,0d,0d,0d,0d) }
}
# Shared paths. Period 3 begins the reset and period 4 is the volume trough.
$agencyYields = @(0.0520d,0.0530d,0.0540d,0.0550d,0.0525d,0.0515d,0.0510d,0.0505d,0.0500d,0.0495d)
$agencyRateOffsets = @(0.0001d,0.0022d,0.0030d,0.0020d,-0.0006d,-0.0018d,-0.0010d,-0.0005d,-0.0001d,0d)
$creditYields = @(0.0618d,0.0635d,0.0660d,0.0680d,0.0650d,0.0640d,0.0635d,0.0630d,0.0625d,0.0625d)
$creditTermOffsets = @(0.0015d,0.0020d,0.0035d,0.0030d,0.0010d,-0.0005d,-0.0003d,0d,0d,0d)
$creditLossAdd = @(0d,0.0008d,0.0032d,0.0048d,0.0015d,0.0004d,0d,0d,0d,0d)
$termSofr = @(0.0430d,0.0450d,0.0480d,0.0440d,0.0390d,0.0340d,0.0335d,0.0330d,0.0325d,0.0325d)
$msrSeasoning = @(0d,0.005d,0d,-0.005d,0.005d,0.014d,0.008d,0.004d,0d,0d)
$tbaShare = 0.070d
$tbaCarry = 0.0090d
$directServiceBps = 0.00026d
$processingCost = 0.0011d
$sbcInGA = 0.029d
$baseDep = 0.033d
$prefFixedShares = 0.0115d
$bufferRate = 0.0185d
$commonDistributionProxy = $paidCommonQ4PerShare * ($shares - 0.0037d)
$stub = 16d/365d
$stressDuty = 0.25d
$normalizedCreditCycleLoss = 0.0012d
$normalizedExitLoss = 0.075d
$openingFunding = $balance.AgencyRepo+$balance.Warehouse+$balance.Securitized+$balance.Participations+$balance.MSRLine
$openingPortfolio = $balance.Agency+$balance.Credit+$balance.MSR
$pref = $balance.PrefBefore-$balance.PrefRedeem
$openingOtherNet = $balance.ConsolidatedEquity - ($openingPortfolio-$openingFunding) - $balance.PrefRedeem - $balance.PrefAccrual + $balance.StubCommonIncome + $balance.OctNewShares*$balance.ATMIssuePrice
$openingCommon = $openingPortfolio-$openingFunding+$openingOtherNet-$pref-$balance.NCI
$investedCapital = $balance.ConsolidatedEquity - $balance.NCI + $balance.OtherDebt - $excess
$L = $balance.OtherDebt / $investedCapital
$r = $tenYear + $erp

function Smaller([decimal]$A,[decimal]$B) { [math]::Min($A,$B) }
function Positive([decimal]$A) { [math]::Max(0d,$A) }
function Format-Number([decimal]$A) { $A.ToString('0.000',[cultureinfo]::InvariantCulture) }

if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21 -or (121d/1.21d) -ne 100d) { throw 'Calculation check failed' }
if ($balance.Assets-$balance.Liabilities -ne $balance.ConsolidatedEquity) { throw 'Filed balance sheet does not balance' }
if (($outcomes.A.P+$outcomes.B.P+$outcomes.C.P+$outcomes.D.P+$outcomes.E.P) -ne 1d) { throw 'Probabilities must sum to 1' }

function Invoke-Outcome($Id,$Case,$Inputs,[decimal]$Rate,[string]$Variant='Base') {
    $rows = @()
    $df = 1d
    if ($Id -eq 'D') {
        $fAgency = $balance.Agency*(1d-$Inputs.DefaultAgencyDiscount)-$balance.AgencyRepo
        $fVIE = Positive ($balance.VIEPool*(1d-$Inputs.DefaultVIEDiscount)-$balance.Securitized)
        # The participation owner's pool interest and its debt are removed together.
        $fCredit = ($balance.Credit-$balance.VIEPool-$balance.Participations)*(1d-$Inputs.DefaultOtherCreditDiscount)-$balance.Warehouse
        $fMSR = $balance.MSR*(1d-$Inputs.DefaultMSRDiscount)-$balance.MSRLine
        $other = $openingOtherNet-$balance.BookIntangibles-$Inputs.DefaultOtherHaircut
        $unfloored = $fAgency+$fVIE+$fCredit+$fMSR+$other-$Inputs.DefaultExitCost-$pref-$balance.NCI
        for ($year=1; $year -le $Inputs.DefaultYear; $year++) { $df *= 1d+$Rate }
        return [pscustomobject]@{ ID=$Id; Value=(Positive ($unfloored/$df/$shares)); Unfloored=$unfloored/$df/$shares; Years=$Inputs.DefaultYear; PVExplicit=$unfloored/$df; PVTerminal=0d; Recovery=$unfloored; AgencyResidual=$fAgency; VIEResidual=$fVIE; CreditResidual=$fCredit; MSRResidual=$fMSR; OtherRealizable=$other; Rows=@() }
    }

    $agency = $balance.Agency
    $credit = $balance.Credit
    $upb = $balance.MSRUPB
    $msr = $balance.MSR
    $repo = $balance.AgencyRepo
    $warehouse = $balance.Warehouse
    $securitized = $balance.Securitized
    $participations = $balance.Participations
    $msrLine = $balance.MSRLine
    $wc = $balance.SettlementWC
    $ppe = $balance.TangibleEquipment
    $buffer = $openingOtherNet-$ppe-$wc
    $common = $openingCommon
    $nol = $balance.OtherNOL + $balance.Section382Available
    $pv = 0d
    $priorRev = 0d
    $baseFundedGross = $balance.Agency+$balance.Credit
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $active = 1d
        if ($i -eq 0 -or ($Id -eq 'E' -and $i -eq 1)) { $active = 0d }
        $sizeScale = 1d+($Inputs.PortfolioScale-1d)*$i/9d
        $serviceScale = 1d+($Inputs.ServicingScale-1d)*$i/9d
        $nextA = $Case.Agency[$i]*$sizeScale
        $nextC = $Case.Credit[$i]*$sizeScale
        $nextUPB = $Case.UPB[$i]*$serviceScale
        $nextM = $nextUPB * $Inputs.MSRPrice
        $avgA = ($agency+$nextA)/2d
        $avgC = ($credit+$nextC)/2d
        $avgUPB = ($upb+$nextUPB)/2d
        $avgM = ($msr+$nextM)/2d

        $repoTarget = $Inputs.AgencyAdvance + $active*$Case.AdvanceA
        $creditTarget = $Inputs.CreditAdvance + $active*$Case.AdvanceC
        if ($i -in 2,3) { $repoTarget -= 0.004d; $creditTarget -= 0.009d }
        $newRepo = $nextA*$repoTarget
        $totalFundCredit = $nextC*$creditTarget
        $newSecuritized = 0.807d*$totalFundCredit
        $newParticipations = 0.046d*$totalFundCredit
        $newWarehouse = $totalFundCredit-$newSecuritized-$newParticipations
        $msrAdvance = $Case.MSRAdvance
        if ($i -eq 0) { $msrAdvance = $outcomes.A.MSRAdvance }
        $newLine = $nextM*$msrAdvance
        if ($Variant -eq 'FreezeDebt') {
            $newRepo = Smaller $newRepo $repo
            $newWarehouse = Smaller $newWarehouse $warehouse
            $newSecuritized = Smaller $newSecuritized $securitized
            $newParticipations = Smaller $newParticipations $participations
            $newLine = Smaller $newLine $msrLine
        }
        $newFunding = $newRepo+$newWarehouse+$newSecuritized+$newParticipations+$newLine
        $priorFunding = $repo+$warehouse+$securitized+$participations+$msrLine

        $runA = $agencyYields[$i]+$active*$Case.AgencyMix
        $runC = $creditYields[$i]+$active*$Case.CreditMix
        $aRevenue = $avgA*$runA
        $cRevenue = $avgC*$runC
        $mRevenue = $avgUPB*$Inputs.ServicingFee
        $fundingA = $Inputs.AgencyFunding+$agencyRateOffsets[$i]
        if ($i -in 2,3) { $fundingA += $Inputs.FundingStress }
        if ($Id -eq 'C') { $fundingA += 0.0020d*$active }
        if ($Id -eq 'E') { $fundingA += 0.0017d*$active }
        $fundCostA = $repo*$fundingA
        $termRate = $Inputs.CreditTermFunding+$creditTermOffsets[$i]
        $warehouseRate = $termSofr[$i]+0.0125d
        if ($Id -eq 'C') { $warehouseRate += 0.0035d*$active }
        if ($Id -eq 'E') { $termRate += 0.0014d*$active }
        $fundCostC = $securitized*$termRate+$warehouse*$warehouseRate+$participations*($termRate+0.009d)
        $fundCostM = $msrLine*($termSofr[$i]+0.023d)
        $tbaNet = $avgA*$tbaShare*$tbaCarry
        $feeRate = $Case.FeeMix
        if ($i -eq 0) { $feeRate = $outcomes.A.FeeMix }
        $netFees = $Case.Fundings[$i]*($feeRate-$processingCost)
        if ($Id -eq 'B') { $netFees += $Case.Fundings[$i] * $Inputs.PartnerFee*$i/9d }
        $loss = $avgC*($Inputs.CreditLoss+$creditLossAdd[$i]+$active*$Case.LossMix)
        $service = $avgUPB*$directServiceBps
        if ($i -in 2,3) { $service += $avgUPB*0.000035d }
        $msrAmort = $avgM*($Inputs.MSRRunoff+$msrSeasoning[$i])
        $exitLoss = $Case.Exit[$i]
        if ($year -eq 10) {
            # Translate the modeled portfolio cycle into expected annual costs.
            $fundCostA += $repo*$Inputs.FundingStress*$stressDuty
            $loss += $avgC*$normalizedCreditCycleLoss
            $service += $avgUPB*0.000035d*$stressDuty
            $exitLoss += $normalizedExitLoss*($avgA+$avgC)/$baseFundedGross
        }
        if ($i -eq 0) {
            # December 16-31 uses an annualized Q4 budget. Remaining 349 days use modeled 2027.
            $aRevenue = (1d-$stub)*$aRevenue + $stub*4.62d
            $cRevenue = (1d-$stub)*$cRevenue + $stub*3.20d
            $mRevenue = (1d-$stub)*$mRevenue + $stub*0.70d
            $fundCostA = (1d-$stub)*$fundCostA + $stub*2.92d
            $fundCostC = (1d-$stub)*$fundCostC + $stub*2.54d
            $fundCostM = (1d-$stub)*$fundCostM + $stub*0.072d
            $tbaNet = (1d-$stub)*$tbaNet + $stub*0.070d
            $service = (1d-$stub)*$service + $stub*0.069d
            $msrAmort = (1d-$stub)*$msrAmort + $stub*0.36d
        }
        $revenue = $aRevenue+$cRevenue+$mRevenue
        $scale = $revenue/8.52d
        $ga = $Inputs.GA*$Case.Overhead*(0.60d+0.40d*$scale)
        if ($i -eq 0) { $ga = $Inputs.GA*(0.60d+0.40d*$scale) }
        $sbc = $sbcInGA*(0.60d+0.40d*$scale)
        $dep = $baseDep*$scale
        $capex = $Inputs.ConventionalCapex*$scale
        $newWC = ($nextA+$nextC)*$Inputs.WCIntensity
        $newBuffer = ($nextA+$nextC)*($bufferRate+0.0007d)
        if ($Id -eq 'C') { $newBuffer += $active*0.003d*($nextA+$nextC) }
        if ($Id -eq 'E') { $newBuffer += $active*0.001d*($nextA+$nextC) }
        if ($i -in 2,3) { $newBuffer += 0.15d }

        $agencyOperating = $aRevenue-$fundCostA+$tbaNet-0.34d*$ga
        $creditOperating = $cRevenue-$fundCostC+$netFees-$loss-0.33d*$ga
        $msrOperating = $mRevenue-$fundCostM-$service-$msrAmort-0.19d*$ga
        $corporateOperating = -0.14d*$ga-$dep-$exitLoss
        $pretax = $agencyOperating+$creditOperating+$msrOperating+$corporateOperating
        if ($Variant -eq 'HoldRatios' -and $year -gt 7) {
            $ref = $rows[6]
            $heldPretax = $ref.Margin*$revenue
            $corporateOperating += $heldPretax-$pretax
            $pretax = $heldPretax
            $dep = $ref.Dep/$ref.Revenue*$revenue
            $capex = $ref.Capex/$ref.Revenue*$revenue
            $msrAmort = $ref.MSRAmort/$ref.Revenue*$revenue
            $newWC = $ref.WC/$ref.Revenue*$revenue
        }
        $trsIncome = 0.24d*(Positive $creditOperating)+0.36d*(Positive $msrOperating)
        $nolUse = Smaller $nol (0.80d*$trsIncome)
        $nol -= $nolUse
        $tax = ($trsIncome-$nolUse)*$Inputs.TRSRate
        $tax += 0.002d*$scale
        $preferredDividend = 0.720d*($termSofr[$i]+0.04993d+0.0026161d)+0.425d*($termSofr[$i]+0.04172d+0.0026161d)+$prefFixedShares*25d*0.08875d
        $minority = 0.020d*($avgC/$balance.Credit)
        $nopat = $pretax-$tax
        $net = $nopat-$preferredDividend-$minority

        $newPP = $ppe+$capex-$dep
        $grossChange = ($nextA+$nextC+$nextM)-($agency+$credit+$msr)
        $fundingChange = $newFunding-$priorFunding
        $wcInvestment = ($newWC-$wc)+($newBuffer-$buffer)
        $otherInvestment = $grossChange-$fundingChange+$msrAmort
        $da = $dep+$msrAmort
        $netInvestment = $capex-$da+$wcInvestment+$otherInvestment
        $borrow = if ($Variant -eq 'NoFinancingDebt') { 0d } else { $L*$netInvestment }
        $flow = $net-$netInvestment+$borrow
        $newCommon = $nextA+$nextC+$nextM+$newWC+$newBuffer+$newPP-$newFunding-$pref-$balance.NCI
        if ([math]::Abs($newCommon-($common+$net-$flow-$borrow)) -gt 0.000000001d) { throw "$Id year $year balance check failed" }
        $df *= 1d+$Rate
        $growthRate = if ($priorRev -gt 0d) { $revenue/$priorRev-1d } else { 0d }
        $pv += $flow/$df
        $rows += [pscustomobject][ordered]@{
            ID=$Id; P=$year; Revenue=$revenue; Growth=$growthRate; AgencyRevenue=$aRevenue; CreditRevenue=$cRevenue; ServicingRevenue=$mRevenue
            RepoCost=$fundCostA; CreditFundingCost=$fundCostC; MSRFundingCost=$fundCostM; TBACarry=$tbaNet; NetConduit=$netFees
            CreditLoss=$loss; ServicingCost=$service; GA=$ga; SBC=$sbc; MSRAmort=$msrAmort; Dep=$dep; ExitLoss=$exitLoss
            AgencyOp=$agencyOperating; CreditOp=$creditOperating; MSROp=$msrOperating; CorporateOp=$corporateOperating
            Pretax=$pretax; Margin=$pretax/$revenue; Tax=$tax; NOPAT=$nopat; PrefDividend=$preferredDividend; NCIncome=$minority; CommonIncome=$net
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; NetBorrowing=$borrow; OwnerCF=$flow; PV=$flow/$df
            DeclaredDividend=$(if ($year -eq 1) { $commonDistributionProxy } else { 0d })
            Agency=$nextA; Credit=$nextC; MSR=$nextM; UPB=$nextUPB; Funding=$newFunding; Repo=$newRepo; Warehouse=$newWarehouse; Securitized=$newSecuritized; Participations=$newParticipations; MSRLine=$newLine
            GrossPortfolioChange=$grossChange; OperatingFundingChange=$fundingChange; WC=$newWC; Buffer=$newBuffer; PPandE=$newPP; Pref=$pref; NCI=$balance.NCI; Common=$newCommon
        }
        $agency=$nextA; $credit=$nextC; $msr=$nextM; $upb=$nextUPB
        $repo=$newRepo; $warehouse=$newWarehouse; $securitized=$newSecuritized; $participations=$newParticipations; $msrLine=$newLine
        $wc=$newWC; $buffer=$newBuffer; $ppe=$newPP; $common=$newCommon; $priorRev=$revenue
    }

    $g = $Inputs.Growth
    $last = $rows[-1]
    $terminalNOPAT = $last.NOPAT*(1d+$g)
    $terminalNet = $terminalNOPAT-$last.PrefDividend-$last.NCIncome*(1d+$g)
    $terminalInv = $g/$Rate*$terminalNOPAT
    $terminalBorrow = if ($Variant -eq 'NoFinancingDebt') { 0d } else { $L*$terminalInv }
    $terminalCF = $terminalNet-$terminalInv+$terminalBorrow
    $terminalValue = $terminalCF/($Rate-$g)
    $pvTerminal = $terminalValue/$df
    $unfloored = ($pv+$pvTerminal+$excess)/$shares
    [pscustomobject]@{ ID=$Id; Value=(Positive $unfloored); Unfloored=$unfloored; Rows=$rows; PVExplicit=$pv; PVTerminal=$pvTerminal; TerminalValue=$terminalValue; TerminalRevenue=$last.Revenue*(1d+$g); TerminalNOPAT=$terminalNOPAT; TerminalNet=$terminalNet; TerminalInvestment=$terminalInv; TerminalCommon=$last.Common+$terminalInv-$terminalBorrow; TerminalCF=$terminalCF; ReinvestRate=$g/$Rate; R=$Rate }
}

function Get-Portfolio($Inputs,[decimal]$Rate,[string]$Variant='Base') {
    $result = [ordered]@{}
    $weighted = 0d
    foreach ($id in $outcomes.Keys) {
        $outcome = Invoke-Outcome $id $outcomes[$id] $Inputs $Rate $Variant
        $result[$id] = $outcome
        $weighted += $outcomes[$id].P*$outcome.Value
    }
    [pscustomobject]@{ Cases=$result; Weighted=$weighted }
}

$finalInputs = [ordered]@{}
foreach ($key in $initial.Keys) { $finalInputs[$key] = $initial[$key] }
foreach ($key in $revisions.Keys) { $finalInputs[$key] = $revisions[$key] }
$base = Get-Portfolio $finalInputs $r
'r {0}, L {1}, shares {2}bn, excess {3}, opening common {4}, opening net other {5}, Q4 dividend reserve {6}' -f $r,$L,$shares,$excess,$openingCommon,$openingOtherNet,$commonDistributionProxy
'Weighted base: {0}' -f (Format-Number $base.Weighted)
$revenueAnchors = @{ A=@(9d,10.9d); B=@(10.5d,14.6d); C=@(5.6d,6.9d); E=@(7.9d,9.7d) }
foreach ($id in $outcomes.Keys) {
    $case = $base.Cases[$id]
    if ($id -eq 'D') {
        $case | Select-Object ID,Value,Unfloored,Years,Recovery,AgencyResidual,VIEResidual,CreditResidual,MSRResidual,OtherRealizable,PVExplicit | Format-List
    } else {
        foreach ($pair in @(@(4,0),@(9,1))) {
            $gap = $case.Rows[$pair[0]].Revenue/$revenueAnchors[$id][$pair[1]]-1d
            if ([math]::Abs($gap) -gt 0.25d) { throw "$id revenue outside size tolerance: $gap" }
        }
        $case | Select-Object ID,Value,Unfloored,PVExplicit,PVTerminal,TerminalRevenue,TerminalNOPAT,TerminalNet,TerminalInvestment,TerminalCommon,TerminalCF,TerminalValue,R,ReinvestRate | Format-List
    }
}

if ($Mode -ne 'Base') {
    $original = Get-Portfolio $initial $r
    'Before investment-assumption revisions, same structure: {0}' -f (Format-Number $original.Weighted)
    foreach ($id in $outcomes.Keys) {
        'Before revisions {0}: {1}' -f $id,(Format-Number $original.Cases[$id].Value)
    }
    $screen = foreach ($key in $ranges.Keys) {
        $test = [ordered]@{}
        foreach ($name in $initial.Keys) { $test[$name] = $initial[$name] }
        $test[$key] = $ranges[$key][0]
        $low = (Get-Portfolio $test $r).Weighted
        $test[$key] = $ranges[$key][1]
        $high = (Get-Portfolio $test $r).Weighted
        [pscustomobject]@{ Key=$key; Initial=$initial[$key]; Low=$ranges[$key][0]; High=$ranges[$key][1]; LowValue=$low; HighValue=$high; Swing=[math]::Abs($high-$low); Final=$finalInputs[$key] }
    }
    $screen | Sort-Object Swing -Descending | Format-Table -AutoSize
}
if ($Mode -eq 'All') {
    $s1 = Get-Portfolio $finalInputs ($r-0.01d)
    $s2 = Get-Portfolio $finalInputs ($r+0.01d)
    # Under the prescribed classification, all borrowed balances finance specific operating assets.
    $s3 = Get-Portfolio $finalInputs $r 'NoFinancingDebt'
    $s4 = Get-Portfolio $finalInputs $r 'HoldRatios'
    foreach ($id in $outcomes.Keys) {
        '{0}: base {1}; rate down {2}; rate up {3}; zero new financing debt {4}; hold ratios {5}' -f $id,(Format-Number $base.Cases[$id].Value),(Format-Number $s1.Cases[$id].Value),(Format-Number $s2.Cases[$id].Value),(Format-Number $s3.Cases[$id].Value),(Format-Number $s4.Cases[$id].Value)
    }
    'Weighted: rate down {0}; rate up {1}; zero new financing debt {2}; hold ratios {3}' -f (Format-Number $s1.Weighted),(Format-Number $s2.Weighted),(Format-Number $s3.Weighted),(Format-Number $s4.Weighted)
    $freeze = Get-Portfolio $finalInputs $r 'FreezeDebt'
    'Separate operating scenario, no incremental collateral advances: {0}' -f (Format-Number $freeze.Weighted)
    foreach ($id in $outcomes.Keys) {
        'No incremental collateral advances {0}: {1} floored, {2} raw' -f $id,(Format-Number $freeze.Cases[$id].Value),(Format-Number $freeze.Cases[$id].Unfloored)
    }
}
if ($WriteSchedules) {
    $schedule = foreach ($id in $outcomes.Keys) { $base.Cases[$id].Rows }
    $schedule | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
    foreach ($id in $outcomes.Keys) {
        if ($id -ne 'D') {
            $base.Cases[$id].Rows | Select-Object P,Revenue,Margin,Pretax,CommonIncome,NetInvestment,OwnerCF,Agency,Credit,MSR,Funding,Common | Format-Table -AutoSize
        }
    }
}
