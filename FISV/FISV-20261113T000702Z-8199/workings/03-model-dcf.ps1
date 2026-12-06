$ErrorActionPreference = 'Stop'

# Fiserv model-stage DCF. Dollar amounts are USD millions except per-share values.
# Period 1 is 2026-11-13 through 2027-11-12; all receipts occur at period end.
# Primary inputs: 2025 Form 10-K, Q3 2026 Form 10-Q and earnings release,
# May 2026 Investor Day, U.S. Treasury daily curve, and Damodaran monthly ERP.

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$x, [int]$places = 1) { return [math]::Round($x, $places) }
function DF([decimal]$rate, [int]$period) {
    $factor = D '1'
    foreach ($n in 1..$period) { $factor = $factor * ((D '1') + $rate) }
    return $factor
}
function Lerp([decimal]$a, [decimal]$b, [decimal]$w) { return $a + (($b - $a) * $w) }

# Required arithmetic smoke test.
$test = (D '0.1') + (D '0.2')
if ($test -ne (D '0.3')) { throw "Decimal arithmetic test failed: $test" }
Write-Output "Decimal test: 0.1 + 0.2 = $test"

# Common constants.
$treasury10Y = D '0.0510'       # U.S. Treasury, 2026-11-12
$impliedErp = D '0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10Y + $impliedErp
if ($r -ne (D '0.0951')) { throw 'Hurdle-rate addition failed' }
$shares = D '533.847720'
$excessAssets = D '45'
$openingReportedDebt = D '27063'
$assetLinkedLines = D '641'
$openingDebt = $openingReportedDebt - $assetLinkedLines
$openingTotalEquity = D '21084'
$openingInvestedCapital = $openingDebt + $openingTotalEquity - $excessAssets
$L = $openingDebt / $openingInvestedCapital
$settlementAdvanceAsset = D '1004'
$operatingFundedShare = $assetLinkedLines / $settlementAdvanceAsset
$operatingFundingRate = D '0.16548'
$taxRate = D '0.195'
$taxRates = @((D '0.195'),(D '0.200'),(D '0.205'),(D '0.210'),(D '0.210'),(D '0.210'),(D '0.210'),(D '0.210'),(D '0.210'),(D '0.210'))
$nciRevenueRate = D '0.0005'
$historicalRoic2025 = D '0.0895'
$ttmNetInterest = (D '1493') + (D '1050') - (D '1118')
$operatingFundingCostAnchor = $assetLinkedLines * $operatingFundingRate
$financingInterestAnchor = $ttmNetInterest - $operatingFundingCostAnchor
$financingInterestRateAnchor = $financingInterestAnchor / $openingDebt

Write-Output ("Constants: Treasury {0:P4} + ERP {1:P4} = r {2:P4}; shares {3}; excess assets {4}; financing debt {5}; invested capital {6}; L {7:P6}; operating-funded share {8:P4}" -f $treasury10Y,$impliedErp,$r,$shares,$excessAssets,$openingDebt,$openingInvestedCapital,$L,$operatingFundedShare)
Write-Output ("Interest anchor: TTM net interest {0:N2} - annualized operating-funding cost {1:N2} = financing interest {2:N2}; {3:P4} of opening financing debt" -f $ttmNetInterest,$operatingFundingCostAnchor,$financingInterestAnchor,$financingInterestRateAnchor)

# 2026 component base. Q4 uses management's 6%-8% Merchant and about 2% Financial
# expectation applied to Q4 2025. The result puts 2026 adjusted revenue at the
# midpoint of the company's -1.5% to -0.5% adjusted-revenue outlook.
$fy2025Merchant = D '10140'
$fy2025Financial = D '9664'
$nineMonth2025Merchant = D '7602'
$nineMonth2025Financial = D '7302'
$nineMonth2026Merchant = D '7502'
$nineMonth2026Financial = D '6988'
$q42025Merchant = $fy2025Merchant - $nineMonth2025Merchant
$q42025Financial = $fy2025Financial - $nineMonth2025Financial
$q42026Merchant = $q42025Merchant * (D '1.07')
$q42026Financial = $q42025Financial * (D '1.02')
$fy2026Merchant = $nineMonth2026Merchant + $q42026Merchant
$fy2026Financial = $nineMonth2026Financial + $q42026Financial
$q42026Postage = D '344'
$fy2026Postage = (D '1025') + $q42026Postage
$fy2026AdjustedRevenue = $fy2026Merchant + $fy2026Financial
$adjustedGrowth2026 = ($fy2026AdjustedRevenue / (($fy2025Merchant + $fy2025Financial))) - (D '1')
if ($adjustedGrowth2026 -lt (D '-0.015') -or $adjustedGrowth2026 -gt (D '-0.005')) { throw "2026 guidance-range check failed: $adjustedGrowth2026" }

# Future period fractions: 49 days of Q4 2026 and 316 days of calendar 2027.
$q4StubFraction = (D '49') / (D '92')
$calendar2027Fraction = (D '316') / (D '365')
if ([math]::Abs([double](($q4StubFraction * (D '92')) - (D '49'))) -gt 0.000000001) { throw 'Stub fraction check failed' }

$interestRates = @((D '0.0500'),(D '0.0525'),(D '0.0550'),(D '0.0550'),(D '0.0550'),(D '0.0550'),(D '0.0550'),(D '0.0550'),(D '0.0550'),(D '0.0550'))
$acqAmortRatios = @((D '0.057'),(D '0.050'),(D '0.043'),(D '0.036'),(D '0.030'),(D '0.024'),(D '0.018'),(D '0.013'),(D '0.008'),(D '0.005'))

function A([string[]]$items) { return @($items | ForEach-Object { D $_ }) }

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Converged renewal'; Probability=D '0.38'; G=D '0.025'; PreFadePeriod=6
        MerchantGrowth=A @('0.07','0.07','0.065','0.06','0.055','0.05','0.045','0.04','0.035','0.03')
        FinancialGrowth=A @('0.03','0.035','0.035','0.03','0.03','0.028','0.026','0.025','0.025','0.025')
        PostageGrowth=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')
        AdjustedMargin=A @('0.325','0.340','0.355','0.370','0.375','0.375','0.370','0.365','0.360','0.355')
        DA=A @('0.160','0.152','0.144','0.135','0.125','0.115','0.105','0.095','0.087','0.080')
        Capex=A @('0.085','0.083','0.081','0.080','0.080','0.080','0.080','0.080','0.080','0.080')
        WC=A @('0.008','0.008','0.008','0.008','0.008','0.008','0.009','0.009','0.010','0.010')
        Other=A @('0.005','0.007','0.010','0.015','0.020','0.025','0.028','0.030','0.032','0.035')
        Elevate=A @('400','350','250','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        ID='O2'; Name='Core-led recovery'; Probability=D '0.17'; G=D '0.020'; PreFadePeriod=6
        MerchantGrowth=A @('0.00','0.00','0.00','0.005','0.010','0.015','0.015','0.017','0.018','0.020')
        FinancialGrowth=A @('0.03','0.035','0.035','0.032','0.030','0.028','0.026','0.024','0.022','0.020')
        PostageGrowth=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')
        AdjustedMargin=A @('0.318','0.330','0.340','0.350','0.355','0.355','0.350','0.345','0.340','0.335')
        DA=A @('0.160','0.153','0.146','0.139','0.130','0.120','0.110','0.100','0.090','0.080')
        Capex=A @('0.0875','0.087','0.086','0.085','0.085','0.085','0.085','0.085','0.085','0.085')
        WC=A @('0.005','0.005','0.005','0.005','0.006','0.006','0.006','0.007','0.007','0.007')
        Other=A @('0.005','0.007','0.010','0.014','0.018','0.021','0.023','0.025','0.026','0.026')
        Elevate=A @('450','400','300','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        ID='O3'; Name='Commerce-led recovery'; Probability=D '0.22'; G=D '0.015'; PreFadePeriod=6
        MerchantGrowth=A @('0.07','0.07','0.065','0.06','0.055','0.05','0.045','0.04','0.032','0.025')
        FinancialGrowth=A @('0.00','-0.005','0.00','0.005','0.010','0.010','0.012','0.013','0.014','0.015')
        PostageGrowth=A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')
        AdjustedMargin=A @('0.315','0.320','0.330','0.340','0.345','0.345','0.340','0.335','0.330','0.325')
        DA=A @('0.160','0.152','0.144','0.136','0.128','0.120','0.110','0.100','0.090','0.080')
        Capex=A @('0.090','0.088','0.086','0.085','0.085','0.085','0.085','0.085','0.085','0.085')
        WC=A @('0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008')
        Other=A @('0.007','0.008','0.010','0.012','0.014','0.016','0.018','0.020','0.023','0.025')
        Elevate=A @('450','400','300','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        ID='O4'; Name='Dual erosion'; Probability=D '0.21'; G=D '0.005'; PreFadePeriod=5
        MerchantGrowth=A @('-0.01','-0.01','-0.01','-0.005','0.00','0.002','0.005','0.005','0.005','0.005')
        FinancialGrowth=A @('-0.01','-0.01','-0.01','-0.005','0.00','0.002','0.005','0.005','0.005','0.005')
        PostageGrowth=A @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
        AdjustedMargin=A @('0.290','0.275','0.260','0.250','0.240','0.230','0.220','0.215','0.210','0.205')
        DA=A @('0.160','0.155','0.150','0.145','0.140','0.130','0.120','0.110','0.100','0.090')
        Capex=A @('0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100')
        WC=A @('0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000')
        Other=A @('0.005','0.007','0.008','0.009','0.010','0.010','0.010','0.010','0.010','0.010')
        Elevate=A @('500','500','400','300','200','0','0','0','0','0')
    }
)

function PeriodOneRevenue([pscustomobject]$o) {
    $m2027 = $fy2026Merchant * ((D '1') + $o.MerchantGrowth[0])
    $f2027 = $fy2026Financial * ((D '1') + $o.FinancialGrowth[0])
    $p2027 = $fy2026Postage * ((D '1') + $o.PostageGrowth[0])
    return [pscustomobject]@{
        Merchant = ($q42026Merchant * $q4StubFraction) + ($m2027 * $calendar2027Fraction)
        Financial = ($q42026Financial * $q4StubFraction) + ($f2027 * $calendar2027Fraction)
        Postage = ($q42026Postage * $q4StubFraction) + ($p2027 * $calendar2027Fraction)
    }
}

function Compute-Outcome([pscustomobject]$o, [decimal]$discountRate, [bool]$zeroBorrowing) {
    $rows = @()
    $p1 = PeriodOneRevenue $o
    $merchant = $p1.Merchant
    $financial = $p1.Financial
    $postage = $p1.Postage
    $debt = $openingDebt
    $ic = $openingInvestedCapital
    $pv = D '0'
    $lastNopat = D '0'
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $merchant = $merchant * ((D '1') + $o.MerchantGrowth[$i])
            $financial = $financial * ((D '1') + $o.FinancialGrowth[$i])
            $postage = $postage * ((D '1') + $o.PostageGrowth[$i])
        }
        $adjustedRevenue = $merchant + $financial
        $totalRevenue = $adjustedRevenue + $postage
        $fundedLiability = $assetLinkedLines * ($merchant / $fy2026Merchant)
        $operatingFundingCost = $fundedLiability * $operatingFundingRate
        $companyAdjustedOpIncome = $adjustedRevenue * $o.AdjustedMargin[$i]
        $acqAmort = $totalRevenue * $acqAmortRatios[$i]
        $policyOperatingIncome = $companyAdjustedOpIncome - $acqAmort - $operatingFundingCost
        $openingDebtForInterest = $debt
        $interest = $openingDebtForInterest * $interestRates[$i]
        $pretax = $policyOperatingIncome - $interest
        $tax = if ($pretax -gt (D '0')) { $pretax * $taxRates[$i] } else { D '0' }
        $nci = if ($pretax -gt (D '0')) { $totalRevenue * $nciRevenueRate } else { D '0' }
        $niCommon = $pretax - $tax - $nci
        $da = $totalRevenue * $o.DA[$i]
        $capex = $totalRevenue * $o.Capex[$i]
        $wc = $totalRevenue * $o.WC[$i]
        $other = ($totalRevenue * $o.Other[$i]) + $o.Elevate[$i]
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = if ($zeroBorrowing) { D '0' } else { $L * $netInvestment }
        $ownerCash = $niCommon + $da - $capex - $wc - $other + $netBorrowing
        $debt = $debt + $netBorrowing
        $ic = $ic + $netInvestment
        $nopat = $policyOperatingIncome * ((D '1') - $taxRates[$i])
        $lastNopat = $nopat
        $period = $i + 1
        $df = DF $discountRate $period
        $pvCash = $ownerCash / $df
        $pv = $pv + $pvCash
        $rows += [pscustomobject]@{
            Period=$period; EndDate=(Get-Date '2026-11-12').AddYears($period).ToString('yyyy-MM-dd')
            Merchant=$merchant; Financial=$financial; Postage=$postage; AdjustedRevenue=$adjustedRevenue; Revenue=$totalRevenue
            AdjustedMargin=$o.AdjustedMargin[$i]; CompanyAdjustedOpIncome=$companyAdjustedOpIncome; AcqAmort=$acqAmort
            OperatingFundingCost=$operatingFundingCost; PolicyOperatingIncome=$policyOperatingIncome
            Interest=$interest; Pretax=$pretax; Tax=$tax; NCI=$nci; NI=$niCommon
            DA=$da; Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OpeningDebt=$openingDebtForInterest; EndingDebt=$debt; EndingIC=$ic; EndingOperatingEquity=($ic-$debt); DF=$df; PVCash=$pvCash; NOPAT=$nopat
        }
    }
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ((D '1') + $o.G)
    $terminalAdjustedRevenue = $last.AdjustedRevenue * ((D '1') + $o.G)
    $terminalMerchant = $last.Merchant * ((D '1') + $o.G)
    $terminalFundedLiability = $assetLinkedLines * ($terminalMerchant / $fy2026Merchant)
    $terminalFundingCost = $terminalFundedLiability * $operatingFundingRate
    $terminalAcqAmort = $terminalRevenue * $acqAmortRatios[9]
    $terminalAdjustedOpIncome = $terminalAdjustedRevenue * $o.AdjustedMargin[9]
    $terminalPolicyOpIncome = $terminalAdjustedOpIncome - $terminalAcqAmort - $terminalFundingCost
    $terminalInterest = $last.EndingDebt * $interestRates[9]
    $terminalPretax = $terminalPolicyOpIncome - $terminalInterest
    $terminalTax = if ($terminalPretax -gt (D '0')) { $terminalPretax * $taxRates[9] } else { D '0' }
    $terminalNci = if ($terminalPretax -gt (D '0')) { $terminalRevenue * $nciRevenueRate } else { D '0' }
    $terminalNi = $terminalPretax - $terminalTax - $terminalNci
    $terminalDA = $terminalRevenue * $o.DA[9]
    $terminalCapex = $terminalRevenue * $o.Capex[9]
    $terminalWC = $terminalRevenue * $o.WC[9]
    $terminalOther = $terminalRevenue * $o.Other[9]
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    $terminalNetBorrowing = if ($zeroBorrowing) { D '0' } else { $L * $terminalNetInvestment }
    $terminalOwnerCash = $terminalNi + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($discountRate - $o.G)
    $pvTerminal = $terminalValue / (DF $discountRate 10)
    $equityValue = $pv + $pvTerminal + $excessAssets
    $perShare = $equityValue / $shares

    # Pre-fade sensitivity: hold period PreFadePeriod growth and all operating ratios indefinitely.
    $pfIndex = $o.PreFadePeriod - 1
    $pfGrowth = (($o.MerchantGrowth[$pfIndex] * $rows[$pfIndex].Merchant) + ($o.FinancialGrowth[$pfIndex] * $rows[$pfIndex].Financial) + ($o.PostageGrowth[$pfIndex] * $rows[$pfIndex].Postage)) / $rows[$pfIndex].Revenue
    $pfRevenue = $last.Revenue * ((D '1') + $pfGrowth)
    $pfAdjustedRevenue = $last.AdjustedRevenue * ((D '1') + $pfGrowth)
    $pfMerchant = $last.Merchant * ((D '1') + $pfGrowth)
    $pfFundedLiability = $assetLinkedLines * ($pfMerchant / $fy2026Merchant)
    $pfFundingCost = $pfFundedLiability * $operatingFundingRate
    $pfPolicyOp = ($pfAdjustedRevenue * $o.AdjustedMargin[$pfIndex]) - ($pfRevenue * $acqAmortRatios[$pfIndex]) - $pfFundingCost
    $pfPretax = $pfPolicyOp - ($last.EndingDebt * $interestRates[$pfIndex])
    $pfTax = if ($pfPretax -gt (D '0')) { $pfPretax * $taxRates[$pfIndex] } else { D '0' }
    $pfNci = if ($pfPretax -gt (D '0')) { $pfRevenue * $nciRevenueRate } else { D '0' }
    $pfNi = $pfPretax - $pfTax - $pfNci
    $pfDA = $pfRevenue * $o.DA[$pfIndex]
    $pfCapex = $pfRevenue * $o.Capex[$pfIndex]
    $pfWC = $pfRevenue * $o.WC[$pfIndex]
    $pfOther = $pfRevenue * $o.Other[$pfIndex]
    $pfNetInvestment = $pfCapex - $pfDA + $pfWC + $pfOther
    $pfNetBorrowing = if ($zeroBorrowing) { D '0' } else { $L * $pfNetInvestment }
    $pfOwnerCash = $pfNi + $pfDA - $pfCapex - $pfWC - $pfOther + $pfNetBorrowing
    $pfTerminalValue = $pfOwnerCash / ($discountRate - $pfGrowth)
    $pfEquityValue = $pv + ($pfTerminalValue / (DF $discountRate 10)) + $excessAssets
    $pfPerShare = $pfEquityValue / $shares

    $terminalNopat = $terminalPolicyOpIncome * ((D '1') - $taxRates[9])
    $reinvestmentRate = $terminalNetInvestment / $terminalNopat
    $flowRonc = $o.G / $reinvestmentRate
    $incrementalRonc = ($terminalNopat - $lastNopat) / $terminalNetInvestment
    $terminalEndingIC = $last.EndingIC + $terminalNetInvestment
    $stockRoic = $terminalNopat / (($last.EndingIC + $terminalEndingIC) / (D '2'))

    return [pscustomobject]@{
        Outcome=$o; Rows=$rows; PVExplicit=$pv; TerminalRevenue=$terminalRevenue; TerminalAdjustedRevenue=$terminalAdjustedRevenue
        TerminalAdjustedMargin=$o.AdjustedMargin[9]; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC
        TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare
        PreFadeGrowth=$pfGrowth; PreFadePerShare=$pfPerShare; ReinvestmentRate=$reinvestmentRate; FlowRONC=$flowRonc
        IncrementalRONC=$incrementalRonc; StockROIC=$stockRoic; TerminalNOPAT=$terminalNopat; TerminalEndingIC=$terminalEndingIC
    }
}

$results = @()
$zeroBorrowResults = @{}
foreach ($o in $outcomes) {
    $base = Compute-Outcome $o $r $false
    $zero = Compute-Outcome $o $r $true
    $low = Compute-Outcome $o ($r - (D '0.01')) $false
    $high = Compute-Outcome $o ($r + (D '0.01')) $false
    Add-Member -InputObject $base -NotePropertyName LowRatePerShare -NotePropertyValue $low.PerShare
    Add-Member -InputObject $base -NotePropertyName HighRatePerShare -NotePropertyValue $high.PerShare
    $results += $base
    $zeroBorrowResults[$o.ID] = $zero
}

# O5 is a restructuring mechanism, not a terminal DCF.
$o5Probability = D '0.02'
$o5Name = 'Balance-sheet break'
$o5MerchantGrowth = A @('-0.05','-0.07','-0.10')
$o5FinancialGrowth = A @('-0.05','-0.07','-0.10')
$o5Margins = A @('0.03','0.00','-0.05')
$o5DA = A @('0.16','0.16','0.16')
$o5Capex = A @('0.12','0.12','0.12')
$o5WC = A @('0.01','0.01','0.01')
$o5Other = A @('0.01','0.01','0.01')
$o5Interest = A @('0.05','0.06','0.08')
$o5Rows = @()
$o5P1 = [pscustomobject]@{
    Merchant=($q42026Merchant*$q4StubFraction)+(($fy2026Merchant*(D '0.95'))*$calendar2027Fraction)
    Financial=($q42026Financial*$q4StubFraction)+(($fy2026Financial*(D '0.95'))*$calendar2027Fraction)
    Postage=($q42026Postage*$q4StubFraction)+(($fy2026Postage*(D '0.95'))*$calendar2027Fraction)
}
$m=$o5P1.Merchant; $f=$o5P1.Financial; $p=$o5P1.Postage; $o5Debt=$openingDebt; $o5Ic=$openingInvestedCapital; $o5Unfloored=D '0'
for ($i=0; $i -lt 3; $i++) {
    if ($i -gt 0) { $m=$m*((D '1')+$o5MerchantGrowth[$i]); $f=$f*((D '1')+$o5FinancialGrowth[$i]); $p=$p*((D '1')+$o5FinancialGrowth[$i]) }
    $adj=$m+$f; $rev=$adj+$p
    $fundingCost=($assetLinkedLines*($m/$fy2026Merchant))*$operatingFundingRate
    $acq=$rev*$acqAmortRatios[$i]
    $companyOp=$adj*$o5Margins[$i]
    $policyOp=$companyOp-$acq-$fundingCost
    $interest=$o5Debt*$o5Interest[$i]
    $pretax=$policyOp-$interest
    $tax=if($pretax -gt (D '0')){$pretax*$taxRates[$i]}else{D '0'}
    $ni=$pretax-$tax
    $da=$rev*$o5DA[$i]; $capex=$rev*$o5Capex[$i]; $wc=$rev*$o5WC[$i]; $other=$rev*$o5Other[$i]
    $netInvestment=$capex-$da+$wc+$other
    $ownerCash=$ni+$da-$capex-$wc-$other # no refinancing; negative amounts are owner funding
    $o5Ic=$o5Ic+$netInvestment
    $pv=$ownerCash/(DF $r ($i+1)); $o5Unfloored=$o5Unfloored+$pv
    $o5Rows += [pscustomobject]@{Period=($i+1);EndDate=(Get-Date '2026-11-12').AddYears($i+1).ToString('yyyy-MM-dd');Merchant=$m;Financial=$f;Postage=$p;AdjustedRevenue=$adj;Revenue=$rev;AdjustedMargin=$o5Margins[$i];CompanyAdjustedOpIncome=$companyOp;AcqAmort=$acq;OperatingFundingCost=$fundingCost;PolicyOperatingIncome=$policyOp;Interest=$interest;Pretax=$pretax;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=(D '0');OwnerCash=$ownerCash;OpeningDebt=$o5Debt;EndingDebt=$o5Debt;EndingIC=$o5Ic;EndingOperatingEquity=($o5Ic-$o5Debt);DF=(DF $r ($i+1));PVCash=$pv}
}
$o5Recovery = D '0'
$o5EquityValueUnfloored = $o5Unfloored + $o5Recovery + $excessAssets
$o5PerShareUnfloored = $o5EquityValueUnfloored / $shares
$o5PerShare = if ($o5PerShareUnfloored -gt (D '0')) { $o5PerShareUnfloored } else { D '0' }

Write-Output "`nPeriod-1 component build"
Write-Output ("2026 M {0:N2}; F {1:N2}; adjusted {2:N2}; adjusted growth {3:P2}; Q4 stub {4:N6}; 2027 fraction {5:N6}" -f $fy2026Merchant,$fy2026Financial,$fy2026AdjustedRevenue,$adjustedGrowth2026,$q4StubFraction,$calendar2027Fraction)

foreach ($result in $results) {
    $o=$result.Outcome
    Write-Output ("`n{0} {1}" -f $o.ID,$o.Name)
    Write-Output 'P | End | Merchant | Financial | Total revenue | Adj margin | Policy op income | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrow | Owner cash | End debt | End IC | PV owner cash'
    foreach ($x in $result.Rows) {
        '{0} | {1} | {2:N1} | {3:N1} | {4:N1} | {5:P2} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N1} | {18:N1}' -f $x.Period,$x.EndDate,$x.Merchant,$x.Financial,$x.Revenue,$x.AdjustedMargin,$x.PolicyOperatingIncome,$x.Interest,$x.Tax,$x.NI,$x.DA,$x.Capex,$x.WC,$x.Other,$x.NetBorrowing,$x.OwnerCash,$x.EndingDebt,$x.EndingIC,$x.PVCash
    }
    Write-Output ("Terminal: revenue {0:N1}; adjusted margin {1:P2}; D&A {2:N1}; capex {3:N1}; WC {4:N1}; other {5:N1}; net investment {6:N1}; net borrowing {7:N1}; owner cash {8:N1}; TV {9:N1}; PV explicit {10:N1}; PV terminal {11:N1}; equity {12:N1}; per share {13:N2}" -f $result.TerminalRevenue,$result.TerminalAdjustedMargin,$result.TerminalDA,$result.TerminalCapex,$result.TerminalWC,$result.TerminalOther,$result.TerminalNetInvestment,$result.TerminalNetBorrowing,$result.TerminalOwnerCash,$result.TerminalValue,$result.PVExplicit,$result.PVTerminal,$result.EquityValue,$result.PerShare)
    Write-Output ("Checks: zero-borrow per share {0:N2}; r-100bp {1:N2}; r+100bp {2:N2}; pre-fade growth {3:P2}; pre-fade-ratios value {4:N2}; reinvestment rate {5:P2}; flow RONC {6:P2}; balance-sheet incremental RONC {7:P2}; stock ROIC {8:P2}" -f $zeroBorrowResults[$o.ID].PerShare,$result.LowRatePerShare,$result.HighRatePerShare,$result.PreFadeGrowth,$result.PreFadePerShare,$result.ReinvestmentRate,$result.FlowRONC,$result.IncrementalRONC,$result.StockROIC)
}

Write-Output "`nO5 Balance-sheet break"
Write-Output 'P | End | Merchant | Financial | Total revenue | Adj margin | Policy op income | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrow | Owner cash | End debt | End IC | PV owner cash'
foreach ($x in $o5Rows) {
    '{0} | {1} | {2:N1} | {3:N1} | {4:N1} | {5:P2} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N1} | {18:N1}' -f $x.Period,$x.EndDate,$x.Merchant,$x.Financial,$x.Revenue,$x.AdjustedMargin,$x.PolicyOperatingIncome,$x.Interest,$x.Tax,$x.NI,$x.DA,$x.Capex,$x.WC,$x.Other,$x.NetBorrowing,$x.OwnerCash,$x.EndingDebt,$x.EndingIC,$x.PVCash
}
Write-Output ("O5 recovery {0}; unfloored equity {1:N1}; unfloored per share {2:N2}; floored per share {3:N2}" -f $o5Recovery,$o5EquityValueUnfloored,$o5PerShareUnfloored,$o5PerShare)

$probSum=(($outcomes|ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum)+$o5Probability
if ([math]::Abs([double]($probSum-(D '1'))) -gt 0.000000001) { throw "Probability sum failed: $probSum" }
$weighted=D '0'
foreach($result in $results){$weighted=$weighted+($result.Outcome.Probability*$result.PerShare)}
$weighted=$weighted+($o5Probability*$o5PerShare)
Write-Output "`nOutcome values"
foreach($result in $results){'{0} | {1} | {2:P2} | {3:N2}' -f $result.Outcome.ID,$result.Outcome.Name,$result.Outcome.Probability,$result.PerShare}
'O5 | Balance-sheet break | {0:P2} | {1:N2}' -f $o5Probability,$o5PerShare
Write-Output ("Probability sum {0}; weighted scenario value per share {1:N2}" -f $probSum,$weighted)
