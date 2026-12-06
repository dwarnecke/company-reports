# INTU Stage 03 model. All money amounts are USD millions except per-share values.
# The script deliberately uses [decimal] arithmetic and repeated multiplication for discounting.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$x) { return ('{0:N2}%' -f ([double](100 * $x))) }
function Num([decimal]$x) { return ('{0:N1}' -f ([double]$x)) }

# Common inputs
[decimal]$treasury10y = Dec '0.0510'       # Treasury Daily Par Yield Curve, 2026-11-12
[decimal]$impliedErp = Dec '0.0441'        # Damodaran monthly implied ERP, 2026-11-01
[decimal]$r = $treasury10y + $impliedErp
[datetime]$valuationDate = [datetime]'2026-11-12'
[decimal]$shares = Dec '268.236'
[decimal]$excessAssets = Dec '3298.21432'

# July 31 operating capital, adjusted to the valuation date. The movements cancel in invested capital:
# equity 18,992 + unsecured-notes carrying value 6,699 - July excess assets 4,448 = 21,243.
# August debt repayment lowers both unsecured debt and excess cash by 750; the dividend and buyback
# lower equity and excess cash equally. The 970 SPV facilities are operating funding against the loan book.
[decimal]$openingInvestedCapital = Dec '21243'
[decimal]$openingCorporateDebt = Dec '5949'
[decimal]$openingOperatingEquity = $openingInvestedCapital - $openingCorporateDebt
[decimal]$L = $openingCorporateDebt / $openingInvestedCapital
[decimal]$loanAssets = Dec '1679'          # 1,500 business/consumer HFI (rounded filing amount) + 179 HFS
[decimal]$spvFunding = Dec '970'
[decimal]$loanFundedShare = $spvFunding / $loanAssets

# Check decimal arithmetic before any valuation.
[decimal]$known = (Dec '100') / ((Dec '1') + (Dec '0.10'))
if ([math]::Abs([double]($known - (Dec '90.90909090909090909090909091'))) -gt 0.000000001) {
    throw 'Decimal arithmetic self-test failed.'
}

# FY2026 starting driver bases.
[decimal]$baseBusinessOnlineRevenue = Dec '8652'  # Online Ecosystem 9,918 less estimated Mailchimp 1,266
[decimal]$baseBusinessDesktopRevenue = Dec '2946'
[decimal]$baseBusinessCustomers = Dec '7.9'       # millions
[decimal]$baseBusinessArpc = $baseBusinessOnlineRevenue / $baseBusinessCustomers
# Intuit gives Consumer Platform customer and ARPC growth, and ARPC of $198, but not an absolute
# platform-customer count. Use FY2026=100 volume and ARPC indices instead of inventing a count.
[decimal]$baseConsumerCustomers = Dec '1'
[decimal]$baseConsumerArpc = Dec '8584'
[decimal]$baseConsumerPlatformRevenue = $baseConsumerCustomers * $baseConsumerArpc
[decimal]$baseConsumerResidualRevenue = Dec '0'
[decimal]$baseMailchimpRevenue = Dec '1266'

# Share of each FY2026 segment earned from Aug. 1 through Nov. 12. It is used to replace the
# expired FY2027 slice with the corresponding growing FY2028 slice in the Nov. 13-Nov. 12 period.
# Q1: GBS 2,991, Consumer 894. Q2 derived: GBS 3,164, Consumer 1,487. Mailchimp is assumed even.
[decimal]$daysOfQ2Expired = Dec '12'
[decimal]$daysInQ2 = Dec '92'
[decimal]$mailchimpQ = $baseMailchimpRevenue / (Dec '4')
[decimal]$earlyBusinessShare = ((Dec '2991') - $mailchimpQ + ($daysOfQ2Expired / $daysInQ2) * ((Dec '3164') - $mailchimpQ)) / (Dec '11598')
[decimal]$earlyConsumerShare = ((Dec '894') + ($daysOfQ2Expired / $daysInQ2) * (Dec '1487')) / (Dec '8584')
[decimal]$earlyMailchimpShare = ($mailchimpQ + ($daysOfQ2Expired / $daysInQ2) * $mailchimpQ) / $baseMailchimpRevenue

# Interest on opening corporate debt. Low-coupon notes mature and are refinanced at a sustainable
# 5.75% judgment, close to current Treasury plus Intuit's observed new-issue spread.
[decimal[]]$interestRatePath = @(
    (Dec '0.0487'), (Dec '0.0513'), (Dec '0.0513'), (Dec '0.0522'), (Dec '0.0549'),
    (Dec '0.0554'), (Dec '0.0556'), (Dec '0.0563'), (Dec '0.0563'), (Dec '0.0565')
)
[decimal[]]$daRatio = @(
    (Dec '0.0355'), (Dec '0.0325'), (Dec '0.0300'), (Dec '0.0275'), (Dec '0.0250'),
    (Dec '0.0230'), (Dec '0.0220'), (Dec '0.0210'), (Dec '0.0200'), (Dec '0.0200')
)
[decimal]$taxRate = Dec '0.24'

function A([string[]]$values) {
    [decimal[]]$a = @()
    foreach ($v in $values) { $a += (Dec $v) }
    return $a
}

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Platform flywheel'; Probability=(Dec '0.25'); G=(Dec '0.038')
        FY27Biz=(Dec '13158'); FY27Con=(Dec '9088'); FY27Mc=(Dec '1266'); FY28BizG=(Dec '0.14'); FY28ConG=(Dec '0.08'); FY28McG=(Dec '0.05')
        BizCust=(A @('0.07','0.075','0.07','0.06','0.05','0.045','0.04','0.035','0.03','0.025'))
        BizArpcTail=(A @('0.08','0.075','0.07','0.06','0.055','0.05','0.045','0.04','0.035'))
        BizDesk=(A @('-0.02','-0.03','-0.03','-0.03','-0.03','-0.03','-0.03','-0.03','-0.03','-0.03'))
        ConCust=(A @('0.02','0.02','0.02','0.018','0.015','0.012','0.01','0.01','0.008','0.008'))
        ConArpcTail=(A @('0.06','0.055','0.05','0.045','0.04','0.035','0.03','0.025','0.022'))
        ConResidual=(A @('0.02','0.03','0.03','0.025','0.025','0.02','0.02','0.02','0.02','0.02'))
        McTail=(A @('0.05','0.06','0.06','0.05','0.05','0.04','0.04','0.035','0.03'))
        Margin=(A @('0.323','0.335','0.345','0.355','0.362','0.368','0.373','0.376','0.378','0.380'))
        Capex=(A @('0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020'))
        WC=(A @('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002'))
        Other=(A @('0.013','0.013','0.013','0.013','0.013','0.013','0.013','0.013','0.013','0.013'))
    },
    [pscustomobject]@{
        ID='O2'; Name='Business-led growth'; Probability=(Dec '0.30'); G=(Dec '0.035')
        FY27Biz=(Dec '13113'); FY27Con=(Dec '9021.5'); FY27Mc=(Dec '1261'); FY28BizG=(Dec '0.11'); FY28ConG=(Dec '0.025'); FY28McG=(Dec '0')
        BizCust=(A @('0.05','0.05','0.045','0.04','0.035','0.03','0.025','0.022','0.02','0.018'))
        BizArpcTail=(A @('0.06','0.055','0.05','0.045','0.04','0.035','0.032','0.03','0.028'))
        BizDesk=(A @('-0.03','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04'))
        ConCust=(A @('0','0','0','0.005','0.005','0.005','0.005','0.005','0.005','0.005'))
        ConArpcTail=(A @('0.03','0.03','0.028','0.025','0.023','0.022','0.02','0.02','0.02'))
        ConResidual=(A @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02'))
        McTail=(A @('0','0.01','0.015','0.02','0.02','0.02','0.02','0.02','0.02'))
        Margin=(A @('0.3184','0.325','0.332','0.338','0.342','0.345','0.347','0.348','0.349','0.350'))
        Capex=(A @('0.0105','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018','0.020'))
        WC=(A @('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002'))
        Other=(A @('0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012'))
    },
    [pscustomobject]@{
        ID='O3'; Name='Consumer-led recovery'; Probability=(Dec '0.12'); G=(Dec '0.030')
        FY27Biz=(Dec '13068'); FY27Con=(Dec '9088'); FY27Mc=(Dec '1261'); FY28BizG=(Dec '0.06'); FY28ConG=(Dec '0.09'); FY28McG=(Dec '0.02')
        BizCust=(A @('0.04','0.03','0.03','0.025','0.025','0.02','0.018','0.015','0.012','0.01'))
        BizArpcTail=(A @('0.03','0.03','0.03','0.028','0.025','0.022','0.02','0.018','0.015'))
        BizDesk=(A @('-0.04','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05'))
        ConCust=(A @('0.03','0.03','0.03','0.025','0.02','0.018','0.015','0.012','0.01','0.01'))
        ConArpcTail=(A @('0.06','0.055','0.05','0.045','0.04','0.035','0.03','0.028','0.025'))
        ConResidual=(A @('0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03'))
        McTail=(A @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02'))
        Margin=(A @('0.312','0.315','0.320','0.325','0.330','0.333','0.335','0.336','0.337','0.338'))
        Capex=(A @('0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020'))
        WC=(A @('0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003'))
        Other=(A @('0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007'))
    },
    [pscustomobject]@{
        ID='O4'; Name='Installed-base harvest'; Probability=(Dec '0.25'); G=(Dec '0.020')
        FY27Biz=(Dec '13068'); FY27Con=(Dec '9049'); FY27Mc=(Dec '1261'); FY28BizG=(Dec '0.05'); FY28ConG=(Dec '0.02'); FY28McG=(Dec '-0.02')
        BizCust=(A @('0.03','0.01','0.01','0.008','0.008','0.006','0.006','0.005','0.005','0.005'))
        BizArpcTail=(A @('0.03','0.03','0.028','0.025','0.023','0.02','0.02','0.018','0.015'))
        BizDesk=(A @('-0.05','-0.06','-0.06','-0.06','-0.06','-0.06','-0.06','-0.06','-0.06','-0.06'))
        ConCust=(A @('-0.01','-0.01','-0.01','-0.008','-0.005','-0.003','0','0','0','0'))
        ConArpcTail=(A @('0.03','0.03','0.028','0.025','0.022','0.02','0.02','0.02','0.02'))
        ConResidual=(A @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'))
        McTail=(A @('-0.02','-0.02','-0.02','-0.01','-0.01','0','0','0','0'))
        Margin=(A @('0.315','0.325','0.335','0.345','0.352','0.357','0.360','0.362','0.363','0.364'))
        Capex=(A @('0.009','0.010','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018'))
        WC=(A @('0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001'))
        Other=(A @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005'))
    },
    [pscustomobject]@{
        ID='O5'; Name='Workflow displacement'; Probability=(Dec '0.08'); G=(Dec '0.015')
        FY27Biz=(Dec '12294'); FY27Con=(Dec '8927'); FY27Mc=(Dec '1266'); FY28BizG=(Dec '-0.02'); FY28ConG=(Dec '-0.04'); FY28McG=(Dec '-0.08')
        BizCust=(A @('0','-0.05','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.005','0.005'))
        BizArpcTail=(A @('0.01','0.01','0.01','0.01','0.01','0.01','0.012','0.015','0.015'))
        BizDesk=(A @('-0.08','-0.10','-0.10','-0.08','-0.05','-0.03','-0.02','-0.01','0','0'))
        ConCust=(A @('-0.03','-0.05','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.005','0.005'))
        ConArpcTail=(A @('0','0','0.01','0.01','0.01','0.015','0.015','0.02','0.02'))
        ConResidual=(A @('0','-0.05','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.01','0.01'))
        McTail=(A @('-0.10','-0.10','-0.08','-0.05','-0.03','-0.02','-0.01','0','0.01'))
        Margin=(A @('0.250','0.200','0.160','0.130','0.120','0.130','0.145','0.160','0.170','0.180'))
        # Displacement requires platform retooling; terminal reinvestment is deliberately high enough
        # that return on new capital does not exceed r when no durable moat is assumed to survive.
        Capex=(A @('0.013','0.015','0.017','0.018','0.020','0.023','0.026','0.029','0.032','0.035'))
        WC=(A @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005'))
        Other=(A @('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002'))
    }
)

function Get-ValueAtRate([object[]]$rows, [decimal]$terminalCash, [decimal]$growth, [decimal]$rate, [decimal]$extraAssets) {
    [decimal]$factor = Dec '1'
    [decimal]$pv = Dec '0'
    foreach ($row in $rows) {
        $factor = $factor * ((Dec '1') + $rate)
        $pv += $row.OwnerCash / $factor
    }
    [decimal]$tv = $terminalCash / ($rate - $growth)
    $pv += $tv / $factor
    return ($pv + $extraAssets) / $shares
}

function Build-Outcome([pscustomobject]$o) {
    [decimal]$p1Biz = $o.FY27Biz * ((Dec '1') + $earlyBusinessShare * $o.FY28BizG)
    [decimal]$p1Con = $o.FY27Con * ((Dec '1') + $earlyConsumerShare * $o.FY28ConG)
    [decimal]$p1Mc = $o.FY27Mc * ((Dec '1') + $earlyMailchimpShare * $o.FY28McG)

    [decimal]$bizCustomers = $baseBusinessCustomers
    [decimal]$bizArpc = $baseBusinessArpc
    [decimal]$bizDesktop = $baseBusinessDesktopRevenue
    [decimal]$conCustomers = $baseConsumerCustomers
    [decimal]$conArpc = $baseConsumerArpc
    [decimal]$conResidual = $baseConsumerResidualRevenue
    [decimal]$mailchimp = $baseMailchimpRevenue
    [decimal]$openDebt = $openingCorporateDebt
    [decimal]$openIC = $openingInvestedCapital
    [decimal]$discountFactorProduct = Dec '1'
    $rows = @()
    $drivers = @()

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$oldBizArpc = $bizArpc
        [decimal]$oldConArpc = $conArpc
        [decimal]$bizCustG = $o.BizCust[$i]
        [decimal]$conCustG = $o.ConCust[$i]
        [decimal]$bizDeskG = $o.BizDesk[$i]
        [decimal]$conResidualG = $o.ConResidual[$i]
        $bizCustomers = $bizCustomers * ((Dec '1') + $bizCustG)
        $bizDesktop = $bizDesktop * ((Dec '1') + $bizDeskG)
        $conCustomers = $conCustomers * ((Dec '1') + $conCustG)
        $conResidual = $conResidual * ((Dec '1') + $conResidualG)

        [decimal]$bizArpcG = Dec '0'
        [decimal]$conArpcG = Dec '0'
        if ($i -eq 0) {
            $bizArpc = ($p1Biz - $bizDesktop) / $bizCustomers
            $conArpc = ($p1Con - $conResidual) / $conCustomers
            $bizArpcG = $bizArpc / $oldBizArpc - (Dec '1')
            $conArpcG = $conArpc / $oldConArpc - (Dec '1')
            $mailchimp = $p1Mc
        } else {
            $bizArpcG = $o.BizArpcTail[$i-1]
            $conArpcG = $o.ConArpcTail[$i-1]
            $bizArpc = $bizArpc * ((Dec '1') + $bizArpcG)
            $conArpc = $conArpc * ((Dec '1') + $conArpcG)
            $mailchimp = $mailchimp * ((Dec '1') + $o.McTail[$i-1])
        }

        [decimal]$businessOnline = $bizCustomers * $bizArpc
        [decimal]$business = $businessOnline + $bizDesktop
        [decimal]$consumerPlatform = $conCustomers * $conArpc
        [decimal]$consumer = $consumerPlatform + $conResidual
        [decimal]$revenue = $business + $consumer + $mailchimp
        [decimal]$ebit = $revenue * $o.Margin[$i]
        [decimal]$interest = $openDebt * $interestRatePath[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = $pretax * $taxRate
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio[$i]
        [decimal]$capex = $revenue * $o.Capex[$i]
        [decimal]$wc = $revenue * $o.WC[$i]
        [decimal]$other = $revenue * $o.Other[$i]
        [decimal]$netInvestment = $capex - $da + $wc + $other
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $other + $netBorrowing
        [decimal]$closeDebt = $openDebt + $netBorrowing
        [decimal]$closeIC = $openIC + $netInvestment
        $discountFactorProduct = $discountFactorProduct * ((Dec '1') + $r)
        [decimal]$pv = $ownerCash / $discountFactorProduct

        $drivers += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            BizCustomers=$bizCustomers; BizCustomerGrowth=$bizCustG; BizARPC=$bizArpc; BizARPCGrowth=$bizArpcG
            BusinessOnline=$businessOnline; BusinessDesktop=$bizDesktop; BusinessRevenue=$business
            ConCustomers=(Dec '100')*$conCustomers; ConCustomerGrowth=$conCustG; ConARPC=(Dec '100')*$conArpc/$baseConsumerArpc; ConARPCGrowth=$conArpcG
            ConsumerPlatform=$consumerPlatform; ConsumerResidual=$conResidual; ConsumerRevenue=$consumer
            Mailchimp=$mailchimp
        }
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Business=$business; Consumer=$consumer; Mailchimp=$mailchimp; Revenue=$revenue
            Margin=$o.Margin[$i]; EBIT=$ebit; InterestRate=$interestRatePath[$i]; Interest=$interest
            TaxRate=$taxRate; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; WC=$wc; Other=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OpenIC=$openIC; CloseIC=$closeIC; OpenDebt=$openDebt; CloseDebt=$closeDebt; PV=$pv
        }
        $openDebt = $closeDebt
        $openIC = $closeIC
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * ((Dec '1') + $o.G)
    [decimal]$terminalEbit = $terminalRevenue * $o.Margin[9]
    [decimal]$terminalInterest = $last.CloseDebt * $interestRatePath[9]
    [decimal]$terminalNI = ($terminalEbit - $terminalInterest) * ((Dec '1') - $taxRate)
    [decimal]$terminalDA = $terminalRevenue * $daRatio[9]
    [decimal]$terminalCapex = $terminalRevenue * $o.Capex[9]
    [decimal]$terminalWC = $terminalRevenue * $o.WC[9]
    [decimal]$terminalOther = $terminalRevenue * $o.Other[9]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    [decimal]$terminalNB = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNB
    [decimal]$terminalNOPAT = $terminalEbit * ((Dec '1') - $taxRate)
    [decimal]$period10NOPAT = $last.EBIT * ((Dec '1') - $taxRate)
    [decimal]$reinvestmentRate = $terminalNetInvestment / $terminalNOPAT
    [decimal]$impliedRonic = $o.G / $reinvestmentRate
    [decimal]$balanceRonic = ($terminalNOPAT - $period10NOPAT) / $terminalNetInvestment

    # No-net-borrowing schedule: corporate debt stays at 6,000; refinancing only replaces maturities.
    $rowsNoNB = @()
    foreach ($row in $rows) {
        [decimal]$interestNoNB = $openingCorporateDebt * $row.InterestRate
        [decimal]$niNoNB = ($row.EBIT - $interestNoNB) * ((Dec '1') - $taxRate)
        [decimal]$ocfNoNB = $niNoNB + $row.DA - $row.Capex - $row.WC - $row.Other
        $rowsNoNB += [pscustomobject]@{OwnerCash=$ocfNoNB}
    }
    [decimal]$terminalInterestNoNB = $openingCorporateDebt * $interestRatePath[9]
    [decimal]$terminalNINoNB = ($terminalEbit - $terminalInterestNoNB) * ((Dec '1') - $taxRate)
    [decimal]$terminalCashNoNB = $terminalNINoNB + $terminalDA - $terminalCapex - $terminalWC - $terminalOther

    # Terminal sensitivity with all operating ratios held at period 5 instead of faded period 10.
    [decimal]$pfEbit = $terminalRevenue * $o.Margin[4]
    [decimal]$pfNI = ($pfEbit - $terminalInterest) * ((Dec '1') - $taxRate)
    [decimal]$pfDA = $terminalRevenue * $daRatio[4]
    [decimal]$pfCapex = $terminalRevenue * $o.Capex[4]
    [decimal]$pfWC = $terminalRevenue * $o.WC[4]
    [decimal]$pfOther = $terminalRevenue * $o.Other[4]
    [decimal]$pfNetInvestment = $pfCapex - $pfDA + $pfWC + $pfOther
    [decimal]$pfNB = $L * $pfNetInvestment
    [decimal]$pfTerminalCash = $pfNI + $pfDA - $pfCapex - $pfWC - $pfOther + $pfNB

    [decimal]$value = Get-ValueAtRate $rows $terminalOwnerCash $o.G $r $excessAssets
    [decimal]$valueNoNB = Get-ValueAtRate $rowsNoNB $terminalCashNoNB $o.G $r $excessAssets
    [decimal]$valueLowRate = Get-ValueAtRate $rows $terminalOwnerCash $o.G ($r - (Dec '0.01')) $excessAssets
    [decimal]$valueHighRate = Get-ValueAtRate $rows $terminalOwnerCash $o.G ($r + (Dec '0.01')) $excessAssets
    [decimal]$valuePreFade = Get-ValueAtRate $rows $pfTerminalCash $o.G $r $excessAssets

    return [pscustomobject]@{
        ID=$o.ID; Name=$o.Name; Probability=$o.Probability; G=$o.G; Rows=$rows; Drivers=$drivers
        Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; Margin=$o.Margin[9]; EBIT=$terminalEbit; NI=$terminalNI; DA=$terminalDA
            Capex=$terminalCapex; WC=$terminalWC; Other=$terminalOther; NetInvestment=$terminalNetInvestment
            NetBorrowing=$terminalNB; OwnerCash=$terminalOwnerCash; NOPAT=$terminalNOPAT
            ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRonic; BalanceRONIC=$balanceRonic
        }
        Value=$value; ValueNoNB=$valueNoNB; ValueLowRate=$valueLowRate; ValueHighRate=$valueHighRate; ValuePreFade=$valuePreFade
        P1FY27Revenue=($o.FY27Biz+$o.FY27Con+$o.FY27Mc); P1Biz=$p1Biz; P1Con=$p1Con; P1Mc=$p1Mc
    }
}

$results = @()
foreach ($o in $outcomes) { $results += (Build-Outcome $o) }

[decimal]$probabilityCheck = ($results | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
if ($probabilityCheck -ne (Dec '1')) { throw "Probability sum is $probabilityCheck, not 1." }
[decimal]$weightedValue = Dec '0'
foreach ($x in $results) { $weightedValue += $x.Probability * $x.Value }

Write-Output "DECIMAL TEST: 100 / 1.10 = $known"
Write-Output "r = $r; Treasury = $treasury10y; ERP = $impliedErp"
Write-Output "Invested capital = $openingInvestedCapital; corporate debt = $openingCorporateDebt; L = $L"
Write-Output "Loan funded share = $loanFundedShare; excess assets = $excessAssets; shares = $shares"
Write-Output "Early shares: business=$earlyBusinessShare consumer=$earlyConsumerShare mailchimp=$earlyMailchimpShare"

foreach ($x in $results) {
    Write-Output "`n=== $($x.ID) $($x.Name) ==="
    Write-Output "Drivers"
    $x.Drivers | Select-Object Period,EndDate,
        @{n='BizCustm';e={Num $_.BizCustomers}},@{n='BizCustG';e={Pct $_.BizCustomerGrowth}},@{n='BizARPC';e={Num $_.BizARPC}},@{n='BizARPCG';e={Pct $_.BizARPCGrowth}},
        @{n='ConVolIdx';e={Num $_.ConCustomers}},@{n='ConVolG';e={Pct $_.ConCustomerGrowth}},@{n='ConARPCIdx';e={Num $_.ConARPC}},@{n='ConARPCG';e={Pct $_.ConARPCGrowth}} | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
    Write-Output "Schedule"
    $x.Rows | Select-Object Period,EndDate,
        @{n='Business';e={Num $_.Business}},@{n='Consumer';e={Num $_.Consumer}},@{n='Mailchimp';e={Num $_.Mailchimp}},@{n='Revenue';e={Num $_.Revenue}},@{n='EBITm';e={Pct $_.Margin}},
        @{n='NI';e={Num $_.NetIncome}},@{n='DA';e={Num $_.DA}},@{n='Capex';e={Num $_.Capex}},@{n='WC';e={Num $_.WC}},@{n='Other';e={Num $_.Other}},@{n='NB';e={Num $_.NetBorrowing}},@{n='OCF';e={Num $_.OwnerCash}},
        @{n='OpenIC';e={Num $_.OpenIC}},@{n='CloseIC';e={Num $_.CloseIC}},@{n='OpenDebt';e={Num $_.OpenDebt}},@{n='CloseDebt';e={Num $_.CloseDebt}},@{n='PV';e={Num $_.PV}} | Format-Table -AutoSize | Out-String -Width 300 | Write-Output
    Write-Output ("Terminal: Rev={0}; margin={1}; NI={2}; DA={3}; capex={4}; WC={5}; other={6}; net investment={7}; NB={8}; OCF={9}; reinvest rate={10}; RONIC={11}; BS RONIC={12}" -f `
        (Num $x.Terminal.Revenue),(Pct $x.Terminal.Margin),(Num $x.Terminal.NI),(Num $x.Terminal.DA),(Num $x.Terminal.Capex),(Num $x.Terminal.WC),(Num $x.Terminal.Other),(Num $x.Terminal.NetInvestment),(Num $x.Terminal.NetBorrowing),(Num $x.Terminal.OwnerCash),(Pct $x.Terminal.ReinvestmentRate),(Pct $x.Terminal.ImpliedRONIC),(Pct $x.Terminal.BalanceRONIC))
    Write-Output ("Value/share={0:N2}; no NB={1:N2}; r-100bp={2:N2}; r+100bp={3:N2}; pre-fade ratios={4:N2}" -f [double]$x.Value,[double]$x.ValueNoNB,[double]$x.ValueLowRate,[double]$x.ValueHighRate,[double]$x.ValuePreFade)
}

Write-Output "`nOUTCOME VALUES"
$results | Select-Object ID,Name,@{n='Probability';e={Pct $_.Probability}},@{n='PerShare';e={'{0:N2}' -f [double]$_.Value}},@{n='NoNB';e={'{0:N2}' -f [double]$_.ValueNoNB}} | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ('Weighted per share = {0:N2}' -f [double]$weightedValue)
