param([string]$Only = 'ALL')
$ErrorActionPreference = "Stop"

# CHTR model-stage calculation workbook. Dollars are billions, customers/lines are millions.
# Decimal arithmetic is used throughout; discount factors are built by multiplication.
$R = [decimal]0.0919
$Shares = [decimal]115.710
$Debt = [decimal]110.828
$TaxRate = [decimal]0.25
$CommonNciRate = [decimal]0.292
$CoxPreferred = [decimal]0.4125
$PublicPreferredDividend = [decimal]0.012572

$StartInternetCustomers = [decimal]34.547
$StartMobileLines = [decimal]12.944
$StartVideoCustomers = [decimal]13.878
$StartVoiceCustomers = [decimal]6.357
$StartPPE = [decimal]64.455
$StartCustomerIntangibles = [decimal]3.838
$StartNWC = [decimal]-9.203

$StartInternetRevenue = [decimal]28.480
$StartMobileRevenue = [decimal]4.544
$StartVideoRevenue = [decimal]14.948
$StartVoiceRevenue = [decimal]1.536
$StartCommercialRevenue = [decimal]10.840
$StartAdvertisingRevenue = [decimal]1.924
$StartOtherRevenue = [decimal]3.912

function D([string]$Text) { return [decimal]$Text }
function A([string]$Text) {
    $parts = $Text -split ','
    $answer = @()
    foreach ($part in $parts) { $answer += [decimal]$part }
    return $answer
}
function F3([decimal]$Number) { return ("{0:F3}" -f $Number) }
function F2([decimal]$Number) { return ("{0:F2}" -f $Number) }
function P1([decimal]$Number) { return ("{0:F1}%" -f ($Number * [decimal]100)) }

function Get-Config([string]$Id) {
    if ($Id -eq 'O1') {
        return @{
            Name='Converged Recovery'; Probability=(D '0.18'); Event=10; G=(D '0.01'); Ronic=(D '0.0919')
            Icg=(A '-0.008,-0.002,0.002,0.005,0.008,0.009,0.008,0.006,0.005,0.004')
            Iarpu=(A '0.005,0.010,0.015,0.015,0.015,0.013,0.012,0.010,0.010,0.010')
            Mlg=(A '0.20,0.16,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.03')
            Marpu=(A '-0.03,-0.02,-0.01,0,0.005,0.01,0.01,0.01,0.01,0.01')
            Vcg=(A '-0.05,-0.03,-0.01,0,0,0,-0.01,-0.01,-0.01,-0.01')
            Varpu=(A '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01')
            Xcg=(A '-0.08,-0.07,-0.06,-0.05,-0.04,-0.04,-0.03,-0.03,-0.03,-0.03')
            Xarpu=(A '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01')
            Cvol=(A '0.010,0.012,0.013,0.014,0.015,0.015,0.014,0.013,0.012,0.010')
            Carpu=(A '0.015,0.015,0.015,0.015,0.015,0.014,0.013,0.012,0.011,0.010')
            Adg=(A '0.00,0.02,0.03,0.03,0.03,0.025,0.02,0.02,0.02,0.02')
            Otherg=(A '0.04,0.04,0.035,0.03,0.03,0.025,0.02,0.02,0.02,0.02')
            Ebitda=(A '0.410,0.420,0.430,0.435,0.440,0.440,0.438,0.436,0.434,0.432')
            Da=(A '0.177,0.170,0.163,0.155,0.150,0.147,0.145,0.143,0.142,0.141')
            Capex=(A '0.190,0.170,0.150,0.135,0.125,0.126,0.135,0.143,0.151,0')
            Wc=(A '0.007,0.0065,0.006,0.0055,0.005,0.0045,0.004,0.0038,0.0035,0.003')
            Sbc=(A '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
            Other=(A '0.006,0.006,0.0055,0.005,0.005,0.005,0.005,0.005,0.005,0.005')
            Interest=(A '0.0555,0.0550,0.0545,0.0540,0.0535,0.0535,0.0535,0.0535,0.0535,0.0535')
            Network=(A '1,1,1,1,1,1,1,1,1,1'); Integration=(A '0,0,0,0,0,0,0,0,0,0'); Substitution=(A '0,0,0,0,0,0,0,0,0,0'); Creditor=(A '0,0,0,0,0,0,0,0,0,0')
        }
    }
    if ($Id -eq 'O2') {
        return @{
            Name='Managed Harvest'; Probability=(D '0.37'); Event=10; G=(D '0.01'); Ronic=(D '0.08')
            Icg=(A '-0.015,-0.013,-0.012,-0.010,-0.008,-0.008,-0.007,-0.006,-0.005,-0.004')
            Iarpu=(A '0.005,0.005,0.008,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
            Mlg=(A '0.18,0.14,0.10,0.08,0.06,0.05,0.04,0.03,0.02,0.02')
            Marpu=(A '-0.03,-0.02,-0.01,0,0.005,0.005,0.01,0.01,0.01,0.01')
            Vcg=(A '-0.06,-0.05,-0.04,-0.03,-0.02,-0.02,-0.02,-0.02,-0.01,-0.01')
            Varpu=(A '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01')
            Xcg=(A '-0.09,-0.08,-0.07,-0.06,-0.05,-0.05,-0.04,-0.04,-0.04,-0.04')
            Xarpu=(A '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01')
            Cvol=(A '0.005,0.006,0.007,0.008,0.009,0.010,0.010,0.010,0.010,0.010')
            Carpu=(A '0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012')
            Adg=(A '-0.01,0.01,0.02,0.02,0.02,0.02,0.015,0.015,0.015,0.015')
            Otherg=(A '0.03,0.03,0.025,0.02,0.02,0.02,0.015,0.015,0.015,0.015')
            Ebitda=(A '0.405,0.412,0.418,0.420,0.421,0.420,0.419,0.418,0.417,0.416')
            Da=(A '0.178,0.172,0.167,0.162,0.158,0.156,0.154,0.153,0.152,0.151')
            Capex=(A '0.195,0.177,0.155,0.140,0.140,0.132,0.140,0.150,0.160,0')
            Wc=(A '0.008,0.0075,0.007,0.0065,0.006,0.0055,0.005,0.0048,0.0045,0.004')
            Sbc=(A '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
            Other=(A '0.006,0.006,0.0055,0.005,0.005,0.005,0.005,0.005,0.005,0.005')
            Interest=(A '0.0555,0.0555,0.0555,0.0555,0.0560,0.0560,0.0565,0.0565,0.0570,0.0570')
            Network=(A '1,1,1,1,1,1,1,1,1,1'); Integration=(A '0,0,0,0,0,0,0,0,0,0'); Substitution=(A '0,0,0,0,0,0,0,0,0,0'); Creditor=(A '0,0,0,0,0,0,0,0,0,0')
        }
    }
    if ($Id -eq 'O3') {
        return @{
            Name='Access Displacement'; Probability=(D '0.27'); Event=10; G=(D '-0.005'); Ronic=(D '0.06')
            Icg=(A '-0.030,-0.032,-0.035,-0.035,-0.032,-0.030,-0.028,-0.025,-0.023,-0.020')
            Iarpu=(A '-0.010,-0.005,0,0,0.005,0.005,0.005,0.005,0.005,0.005')
            Mlg=(A '0.15,0.10,0.07,0.05,0.03,0.02,0.01,0,-0.01,-0.01')
            Marpu=(A '-0.04,-0.03,-0.02,-0.01,0,0,0,0,0,0')
            Vcg=(A '-0.08,-0.08,-0.07,-0.06,-0.05,-0.05,-0.04,-0.04,-0.04,-0.04')
            Varpu=(A '0,0,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005')
            Xcg=(A '-0.10,-0.10,-0.09,-0.08,-0.07,-0.07,-0.06,-0.06,-0.06,-0.06')
            Xarpu=(A '0,0,0,0,0.005,0.005,0.005,0.005,0.005,0.005')
            Cvol=(A '-0.005,-0.005,-0.005,0,0,0,0,0,0,0')
            Carpu=(A '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005')
            Adg=(A '-0.05,-0.04,-0.03,-0.02,-0.01,0,0,0,0,0')
            Otherg=(A '0.01,0.01,0,0,0,0,0,0,0,0')
            Ebitda=(A '0.390,0.375,0.355,0.340,0.330,0.325,0.320,0.315,0.310,0.305')
            Da=(A '0.180,0.178,0.176,0.174,0.172,0.170,0.168,0.166,0.164,0.162')
            Capex=(A '0.205,0.200,0.192,0.187,0.158,0.160,0.162,0.164,0.166,0')
            Wc=(A '0.010,0.010,0.009,0.009,0.008,0.008,0.007,0.007,0.006,0.006')
            Sbc=(A '0.011,0.011,0.011,0.011,0.011,0.011,0.011,0.011,0.011,0.011')
            Other=(A '0.007,0.007,0.007,0.0065,0.006,0.006,0.006,0.006,0.006,0.006')
            Interest=(A '0.057,0.058,0.059,0.060,0.061,0.062,0.063,0.064,0.065,0.065')
            Network=(A '1,1,1,1,1,1,1,1,1,1'); Integration=(A '0,0,0,0,0,0,0,0,0,0'); Substitution=(A '1,1,1,1,1,1,1,1,1,1'); Creditor=(A '0,0,0,0,0,0,0,0,0,0')
        }
    }
    if ($Id -eq 'O4') {
        return @{
            Name='Integration Breakdown'; Probability=(D '0.13'); Event=10; G=(D '0.007'); Ronic=(D '0.07')
            Icg=(A '-0.040,-0.050,-0.040,-0.020,-0.010,-0.005,0,0.002,0.002,0.002')
            Iarpu=(A '-0.005,-0.005,0,0.005,0.010,0.010,0.010,0.010,0.010,0.010')
            Mlg=(A '0.12,0.08,0.06,0.05,0.04,0.04,0.03,0.03,0.02,0.02')
            Marpu=(A '-0.04,-0.03,-0.02,-0.01,0,0.005,0.005,0.005,0.005,0.005')
            Vcg=(A '-0.09,-0.09,-0.08,-0.06,-0.04,-0.03,-0.02,-0.02,-0.02,-0.02')
            Varpu=(A '0,0,0,0.005,0.005,0.01,0.01,0.01,0.01,0.01')
            Xcg=(A '-0.11,-0.11,-0.10,-0.08,-0.06,-0.05,-0.04,-0.04,-0.04,-0.04')
            Xarpu=(A '0,0,0,0,0.005,0.005,0.005,0.005,0.005,0.005')
            Cvol=(A '-0.010,-0.010,0,0.005,0.005,0.005,0.005,0.005,0.005,0.005')
            Carpu=(A '0.005,0.005,0.005,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
            Adg=(A '-0.08,-0.05,-0.03,0,0.01,0.01,0.01,0.01,0.01,0.01')
            Otherg=(A '-0.02,-0.01,0,0.01,0.01,0.01,0.01,0.01,0.01,0.01')
            Ebitda=(A '0.360,0.340,0.350,0.360,0.370,0.380,0.390,0.395,0.400,0.405')
            Da=(A '0.183,0.185,0.180,0.175,0.170,0.166,0.162,0.159,0.157,0.155')
            Capex=(A '0.215,0.203,0.195,0.175,0.158,0.148,0.150,0.156,0.162,0')
            Wc=(A '0.012,0.012,0.011,0.010,0.009,0.008,0.007,0.0065,0.006,0.006')
            Sbc=(A '0.012,0.012,0.012,0.012,0.011,0.011,0.011,0.011,0.011,0.011')
            Other=(A '0.012,0.012,0.010,0.008,0.007,0.006,0.006,0.006,0.006,0.006')
            Interest=(A '0.057,0.062,0.063,0.062,0.061,0.060,0.060,0.060,0.060,0.060')
            Network=(A '0,0,0,0,1,1,1,1,1,1'); Integration=(A '1,1,1,0,0,0,0,0,0,0'); Substitution=(A '0,0,0,0,0,0,0,0,0,0'); Creditor=(A '0,0,0,0,0,0,0,0,0,0')
        }
    }
    if ($Id -eq 'O5') {
        return @{
            Name='Capital Restructuring'; Probability=(D '0.05'); Event=3; G=(D '0'); Ronic=(D '0')
            Icg=(A '-0.030,-0.050,-0.060,0,0,0,0,0,0,0'); Iarpu=(A '-0.010,-0.010,-0.010,0,0,0,0,0,0,0')
            Mlg=(A '0.10,0.05,0,0,0,0,0,0,0,0'); Marpu=(A '-0.05,-0.05,-0.03,0,0,0,0,0,0,0')
            Vcg=(A '-0.09,-0.11,-0.12,0,0,0,0,0,0,0'); Varpu=(A '0,0,0,0,0,0,0,0,0,0')
            Xcg=(A '-0.11,-0.13,-0.15,0,0,0,0,0,0,0'); Xarpu=(A '0,0,0,0,0,0,0,0,0,0')
            Cvol=(A '-0.01,-0.02,-0.03,0,0,0,0,0,0,0'); Carpu=(A '0,0,0,0,0,0,0,0,0,0')
            Adg=(A '-0.08,-0.10,-0.12,0,0,0,0,0,0,0'); Otherg=(A '-0.03,-0.05,-0.05,0,0,0,0,0,0,0')
            Ebitda=(A '0.370,0.320,0.280,0,0,0,0,0,0,0'); Da=(A '0.185,0.190,0.195,0,0,0,0,0,0,0')
            Capex=(A '0.205,0.205,0.200,0,0,0,0,0,0,0'); Wc=(A '0.012,0.015,0.018,0,0,0,0,0,0,0')
            Sbc=(A '0.012,0.012,0.012,0,0,0,0,0,0,0'); Other=(A '0.010,0.012,0.015,0,0,0,0,0,0,0')
            Interest=(A '0.060,0.075,0.100,0,0,0,0,0,0,0'); Network=(A '0,0,0,0,0,0,0,0,0,0'); Integration=(A '0,0,0,0,0,0,0,0,0,0'); Substitution=(A '1,1,1,0,0,0,0,0,0,0'); Creditor=(A '0,0,1,1,1,1,1,1,1,1')
        }
    }
    throw "Unknown outcome $Id"
}

function Run-Outcome([string]$Id) {
    $c = Get-Config $Id
    $internetCustomers = $StartInternetCustomers; $mobileLines = $StartMobileLines
    $videoCustomers = $StartVideoCustomers; $voiceCustomers = $StartVoiceCustomers
    $internetArpu = $StartInternetRevenue / $StartInternetCustomers
    $mobileArpu = $StartMobileRevenue / $StartMobileLines
    $videoArpu = $StartVideoRevenue / $StartVideoCustomers
    $voiceArpu = $StartVoiceRevenue / $StartVoiceCustomers
    $commercialIndex = [decimal]1; $commercialArpu = $StartCommercialRevenue
    $advertisingRevenue = $StartAdvertisingRevenue; $otherRevenue = $StartOtherRevenue
    $ppe = $StartPPE; $customerIntangibles = $StartCustomerIntangibles
    $nwc = $StartNWC; $otherAsset = [decimal]0; $cumulativeOwnerCash = [decimal]0
    $discount = [decimal]1; $pvCash = [decimal]0
    $rows = @(); $priorInternetRevenue = $StartInternetRevenue
    $amort = A '0.800,0.745,0.691,0.636,0.582,0.420,0.420,0.420,0.420,0.420'
    for ($i=0; $i -lt $c.Event; $i++) {
        $beginInternetCustomers = $internetCustomers; $beginMobileLines = $mobileLines
        $beginVideoCustomers = $videoCustomers; $beginVoiceCustomers = $voiceCustomers
        $internetCustomers = $internetCustomers * ([decimal]1 + $c.Icg[$i]); $internetArpu = $internetArpu * ([decimal]1 + $c.Iarpu[$i])
        $mobileLines = $mobileLines * ([decimal]1 + $c.Mlg[$i]); $mobileArpu = $mobileArpu * ([decimal]1 + $c.Marpu[$i])
        $videoCustomers = $videoCustomers * ([decimal]1 + $c.Vcg[$i]); $videoArpu = $videoArpu * ([decimal]1 + $c.Varpu[$i])
        $voiceCustomers = $voiceCustomers * ([decimal]1 + $c.Xcg[$i]); $voiceArpu = $voiceArpu * ([decimal]1 + $c.Xarpu[$i])
        $beginCommercialIndex = $commercialIndex; $commercialIndex = $commercialIndex * ([decimal]1 + $c.Cvol[$i]); $commercialArpu = $commercialArpu * ([decimal]1 + $c.Carpu[$i])
        $internetRevenue = (($beginInternetCustomers + $internetCustomers) / [decimal]2) * $internetArpu
        $mobileRevenue = (($beginMobileLines + $mobileLines) / [decimal]2) * $mobileArpu
        $videoRevenue = (($beginVideoCustomers + $videoCustomers) / [decimal]2) * $videoArpu
        $voiceRevenue = (($beginVoiceCustomers + $voiceCustomers) / [decimal]2) * $voiceArpu
        $commercialRevenue = (($beginCommercialIndex + $commercialIndex) / [decimal]2) * $commercialArpu
        $advertisingRevenue = $advertisingRevenue * ([decimal]1 + $c.Adg[$i]); $otherRevenue = $otherRevenue * ([decimal]1 + $c.Otherg[$i])
        $revenue = $internetRevenue + $mobileRevenue + $videoRevenue + $voiceRevenue + $commercialRevenue + $advertisingRevenue + $otherRevenue
        $ebitda = $revenue * $c.Ebitda[$i]; $sbc = $revenue * $c.Sbc[$i]; $da = $revenue * $c.Da[$i]
        $interest = $Debt * $c.Interest[$i]
        $preTaxHoldings = $ebitda - $sbc - $da - $interest
        $nciCommon = ($preTaxHoldings - $CoxPreferred) * $CommonNciRate
        $parentPretax = $preTaxHoldings - $CoxPreferred - $nciCommon
        if ($parentPretax -gt [decimal]0) { $tax = $parentPretax * $TaxRate } else { $tax = [decimal]0 }
        $netIncome = $parentPretax - $tax - $PublicPreferredDividend
        $wcInvestment = $revenue * $c.Wc[$i]; $otherInvestment = $revenue * $c.Other[$i]
        if ($i -eq 9) {
            $nopat = ($ebitda - $sbc - $da) * ([decimal]1 - $TaxRate)
            if ($c.G -ne [decimal]0) { $netReinvestment = $nopat * $c.G / $c.Ronic } else { $netReinvestment = [decimal]0 }
            $capex = $da + $netReinvestment - $wcInvestment - $otherInvestment
        } else { $capex = $revenue * $c.Capex[$i] }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherInvestment
        $amortUsed = $amort[$i]; if($amortUsed -gt $customerIntangibles){$amortUsed=$customerIntangibles}; if($amortUsed -gt $da){$amortUsed=$da}
        $depreciation = $da - $amortUsed
        $ppe = $ppe + $capex - $depreciation
        $customerIntangibles = $customerIntangibles - $amortUsed; if ($customerIntangibles -lt [decimal]0) { $customerIntangibles = [decimal]0 }
        $nwc = $nwc + $wcInvestment; $otherAsset = $otherAsset + $otherInvestment
        $investedCapital = $ppe + $customerIntangibles + $nwc + $otherAsset
        $cumulativeOwnerCash = $cumulativeOwnerCash + $ownerCash
        $discount = $discount * ([decimal]1 + $R); $pv = $ownerCash / $discount; $pvCash = $pvCash + $pv
        $rows += @{
            T=($i+1); InternetCustomers=$internetCustomers; MobileLines=$mobileLines; InternetRevenue=$internetRevenue; MobileRevenue=$mobileRevenue; VideoRevenue=$videoRevenue; VoiceRevenue=$voiceRevenue; CommercialRevenue=$commercialRevenue; AdvertisingRevenue=$advertisingRevenue; OtherRevenue=$otherRevenue; Revenue=$revenue; InternetRevenueGrowth=($internetRevenue/$priorInternetRevenue-[decimal]1); Ebitda=$ebitda; EbitdaMargin=$c.Ebitda[$i]; Sbc=$sbc; Da=$da; Interest=$interest; Preferred=$CoxPreferred; Nci=$nciCommon; Tax=$tax; NetIncome=$netIncome; Capex=$capex; Wc=$wcInvestment; OtherInvestment=$otherInvestment; OwnerCash=$ownerCash; OwnerMargin=($ownerCash/$revenue); PPE=$ppe; CustomerIntangibles=$customerIntangibles; NWC=$nwc; OtherAsset=$otherAsset; InvestedCapital=$investedCapital; Debt=$Debt; CumulativeOwnerCash=$cumulativeOwnerCash; PV=$pv; Network=$c.Network[$i]; Integration=$c.Integration[$i]; Substitution=$c.Substitution[$i]; Creditor=$c.Creditor[$i]; Icg=$c.Icg[$i]
        }
        $priorInternetRevenue = $internetRevenue
    }
    if ($Id -eq 'O5') {
        $unfloored = $pvCash / ($Shares / [decimal]1000); $reported=[decimal]0
        $rateValues=@(); foreach ($rr in @((D '0.0819'),(D '0.1019'))) {$df=[decimal]1;$pvc=[decimal]0;foreach($row in $rows){$df=$df*([decimal]1+$rr);$pvc=$pvc+$row.OwnerCash/$df};$rateValues += ($pvc/($Shares/[decimal]1000))}
        return @{ Config=$c; Rows=$rows; PVcash=$pvCash; TV=[decimal]0; PVTV=[decimal]0; EquityPV=$pvCash; PerShare=$reported; Unfloored=$unfloored; AltPerShare=$unfloored; RateLow=$rateValues[0]; RateHigh=$rateValues[1]; Terminal=@{} }
    }
    $last = $rows[9]; $g = $c.G; $ronic = $c.Ronic
    $revenue11 = $last.Revenue * ([decimal]1 + $g); $ebitda11 = $last.Ebitda * ([decimal]1 + $g); $sbc11 = $last.Sbc * ([decimal]1 + $g); $da11 = $last.Da * ([decimal]1 + $g)
    $nwcRatio = $last.NWC / $last.Revenue; $nwc11 = $last.NWC * ([decimal]1 + $g); $wc11 = $nwc11 - $last.NWC
    $other11 = $last.OtherInvestment * ([decimal]1 + $g); $nopat11 = ($ebitda11 - $sbc11 - $da11) * ([decimal]1 - $TaxRate)
    if ($g -ne [decimal]0) { $netReinvestment11 = $nopat11 * $g / $ronic } else { $netReinvestment11 = [decimal]0 }
    $capex11 = $da11 + $netReinvestment11 - $wc11 - $other11
    $interest11 = $last.Interest; $preTax11 = $ebitda11 - $sbc11 - $da11 - $interest11
    $nci11 = ($preTax11 - $CoxPreferred) * $CommonNciRate; $parentPretax11 = $preTax11 - $CoxPreferred - $nci11
    if ($parentPretax11 -gt [decimal]0) { $tax11 = $parentPretax11 * $TaxRate } else { $tax11 = [decimal]0 }
    $netIncome11 = $parentPretax11 - $tax11 - $PublicPreferredDividend
    $ownerCash11 = $netIncome11 + $da11 - $capex11 - $wc11 - $other11
    $tv = $ownerCash11 / ($R - $g); $pvTv = $tv / $discount; $equityPv = $pvCash + $pvTv; $unfloored = $equityPv / ($Shares / [decimal]1000); if($unfloored -lt [decimal]0){$perShare=[decimal]0}else{$perShare=$unfloored}
    $reinvestmentRate = if ($nopat11 -ne [decimal]0) { $netReinvestment11/$nopat11 } else { [decimal]0 }
    $balanceRonic = if ($netReinvestment11 -ne [decimal]0) { ($nopat11*$g)/$netReinvestment11 } else { [decimal]0 }

    # Terminal sensitivity: hold period-9 operating/capital ratios instead of completing the period-10 fade.
    $p9 = $rows[8]; $altRevenue11 = $last.Revenue * ([decimal]1+$g)
    $altEbitda11 = $altRevenue11 * $p9.EbitdaMargin; $altSbc11=$altRevenue11*($p9.Sbc/$p9.Revenue); $altDa11=$altRevenue11*($p9.Da/$p9.Revenue)
    $altCapex11=$altRevenue11*($p9.Capex/$p9.Revenue); $altOther11=$altRevenue11*($p9.OtherInvestment/$p9.Revenue); $altWc11=($p9.NWC/$p9.Revenue)*($altRevenue11-$last.Revenue)
    $altPreTax=$altEbitda11-$altSbc11-$altDa11-$p9.Interest; $altNci=($altPreTax-$CoxPreferred)*$CommonNciRate; $altParent=$altPreTax-$CoxPreferred-$altNci
    if ($altParent -gt [decimal]0) { $altTax=$altParent*$TaxRate } else { $altTax=[decimal]0 }
    $altNi=$altParent-$altTax-$PublicPreferredDividend; $altOc=$altNi+$altDa11-$altCapex11-$altWc11-$altOther11
    $altTv=$altOc/($R-$g); $altEquity=$pvCash+$altTv/$discount; $altPerShare=$altEquity/($Shares/[decimal]1000)

    # Discount-rate sensitivities, all operating cash flows and g unchanged.
    $rateValues=@(); foreach ($rr in @((D '0.0819'),(D '0.1019'))) {
        $df=[decimal]1; $pvc=[decimal]0; foreach($row in $rows){$df=$df*([decimal]1+$rr);$pvc=$pvc+$row.OwnerCash/$df}; $pvt=($ownerCash11/($rr-$g))/$df; $rateValues += (($pvc+$pvt)/($Shares/[decimal]1000))
    }
    return @{ Config=$c; Rows=$rows; PVcash=$pvCash; TV=$tv; PVTV=$pvTv; EquityPV=$equityPv; PerShare=$perShare; Unfloored=$unfloored; AltPerShare=$altPerShare; RateLow=$rateValues[0]; RateHigh=$rateValues[1]; Terminal=@{Revenue=$last.Revenue; EbitdaMargin=$last.EbitdaMargin; Da=$last.Da; Capex=$last.Capex; WC=$last.Wc; Other=$last.OtherInvestment; Nopat11=$nopat11; G=$g; Reinvestment=$netReinvestment11; ReinvestmentRate=$reinvestmentRate; Ronic=$ronic; BalanceRonic=$balanceRonic; OwnerCash11=$ownerCash11; NwcRatio=$nwcRatio} }
}

$ids = @('O1','O2','O3','O4','O5'); if($Only -ne 'ALL'){$ids=@($Only)}; $all=@{}
foreach($id in $ids){$all[$id]=Run-Outcome $id}

Write-Output "SANITY|100 discounted two years at 10%|82.64462809917355371900826446"
foreach($id in $ids){
    $o=$all[$id]; Write-Output ("SUMMARY|{0}|{1}|PVcash={2}|PVTV={3}|EquityPV={4}|PerShare={5}|Unfloored={6}|Rate-100={7}|Rate+100={8}|PreFade={9}" -f $id,$o.Config.Name,(F3 $o.PVcash),(F3 $o.PVTV),(F3 $o.EquityPV),(F2 $o.PerShare),(F2 $o.Unfloored),(F2 $o.RateLow),(F2 $o.RateHigh),(F2 $o.AltPerShare))
    Write-Output "DRIVERS|T|IntCust|MobileLines|Internet|Mobile|Video|Voice|Commercial|Advertising|Other|Revenue"
    foreach($row in $o.Rows){Write-Output ("DRIVERS|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}" -f $row.T,(F3 $row.InternetCustomers),(F3 $row.MobileLines),(F3 $row.InternetRevenue),(F3 $row.MobileRevenue),(F3 $row.VideoRevenue),(F3 $row.VoiceRevenue),(F3 $row.CommercialRevenue),(F3 $row.AdvertisingRevenue),(F3 $row.OtherRevenue),(F3 $row.Revenue))}
    Write-Output "CASH|T|Revenue|EBITDA|SBC|DA|Interest|CoxPref|CommonNCI|Tax|CommonNI|Capex|WC|OtherReinv|OwnerCash|OwnerMargin"
    foreach($row in $o.Rows){Write-Output ("CASH|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}" -f $row.T,(F3 $row.Revenue),(F3 $row.Ebitda),(F3 $row.Sbc),(F3 $row.Da),(F3 $row.Interest),(F3 $row.Preferred),(F3 $row.Nci),(F3 $row.Tax),(F3 $row.NetIncome),(F3 $row.Capex),(F3 $row.Wc),(F3 $row.OtherInvestment),(F3 $row.OwnerCash),(P1 $row.OwnerMargin))}
    Write-Output "BALANCE|T|NWC|PPE|CustomerIntang|OtherReinvAsset|InvestedCapital|Debt|CumOwnerCash"
    foreach($row in $o.Rows){Write-Output ("BALANCE|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $row.T,(F3 $row.NWC),(F3 $row.PPE),(F3 $row.CustomerIntangibles),(F3 $row.OtherAsset),(F3 $row.InvestedCapital),(F3 $row.Debt),(F3 $row.CumulativeOwnerCash))}
    Write-Output "TEST|T|Creditor|Integration|Network|IntCustGrowth|IntRevGrowth|Substitution|OwnerMargin"
    foreach($row in $o.Rows){Write-Output ("TEST|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $row.T,$row.Creditor,$row.Integration,$row.Network,(P1 $row.Icg),(P1 $row.InternetRevenueGrowth),$row.Substitution,(P1 $row.OwnerMargin))}
    if($id -ne 'O5'){$t=$o.Terminal;Write-Output ("TERMINAL|P10Revenue={0}|Margin={1}|DA={2}|Capex={3}|WC={4}|Other={5}|g={6}|NetReinv11={7}|ReinvRate={8}|gOverRate={9}|BalanceRonic={10}|OwnerCash11={11}" -f (F3 $t.Revenue),(P1 $t.EbitdaMargin),(F3 $t.Da),(F3 $t.Capex),(F3 $t.WC),(F3 $t.Other),(P1 $t.G),(F3 $t.Reinvestment),(P1 $t.ReinvestmentRate),(P1 $t.Ronic),(P1 $t.BalanceRonic),(F3 $t.OwnerCash11))}
}
if($Only -eq 'ALL'){$weighted=[decimal]0;foreach($id in $ids){$weighted=$weighted+$all[$id].Config.Probability*$all[$id].PerShare};Write-Output ("WEIGHTED|{0}" -f (F2 $weighted))}

# Historical invested-capital checks against the terminal RONIC assumptions.
$histNwc24=(D '3.097')+(D '0.677')-(D '11.687'); $histNwc25=(D '3.680')+(D '0.987')-(D '12.556')
$histIc24=(D '42.913')+(D '0.975')+$histNwc24; $histIc25=(D '46.444')+(D '0.440')+$histNwc25
$histNopat24=(D '13.118')*((D '1')-$TaxRate); $histNopat25=(D '12.908')*((D '1')-$TaxRate)
$histMarginal=($histNopat25-$histNopat24)/($histIc25-$histIc24); $histTangibleLevel=$histNopat25/(($histIc24+$histIc25)/(D '2'))
$histFull24=$histIc24+(D '67.462')+(D '29.674'); $histFull25=$histIc25+(D '67.471')+(D '29.710'); $histFullLevel=$histNopat25/(($histFull24+$histFull25)/(D '2'))
if($Only -eq 'ALL'){Write-Output ("HISTORY|IC24={0}|IC25={1}|NOPAT24={2}|NOPAT25={3}|Marginal={4}|TangibleLevel={5}|FullLevel={6}" -f (F3 $histIc24),(F3 $histIc25),(F3 $histNopat24),(F3 $histNopat25),(P1 $histMarginal),(P1 $histTangibleLevel),(P1 $histFullLevel))}
