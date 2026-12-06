$ErrorActionPreference = 'Stop'

# Zscaler FY26 Form 10-K and October 2026 Form 8-K, Exhibit 99.1.
# Column order: FY26, Q1 FY27, Q1 FY26. Money is in USD millions.
$inputs = [ordered]@{
    Revenue                = @(3352.523, 949.326, 788.112)
    OperatingIncome        = @(-133.267, -33.242, -36.362)
    NetIncome              = @(-63.179, -27.435, -11.615)
    PropertyDA             = @(148.544, 38.296, 32.651)
    IntangibleAmortization = @(43.468, 12.604, 8.633)
    OperatingCashFlow      = @(1129.654, 541.043, 448.280)
    PropertyCashCapex      = @(277.304, 106.885, 17.311)
    SoftwareCashCapex      = @(73.207, 17.674, 17.673)
    SBCCashFlowAddback     = @(821.923, 233.086, 188.593)
}

# November 22, 2026 merger agreement sections 2.02, 2.04 and 4.05.
$exchangeRatio = [decimal]1.135
$crwdBasicShares = [decimal]1030.596521
$zsBasicShares = [decimal]164.128422
$zsRsuShares = [decimal]11.800990
$zsOptionShares = [decimal]0.123959
$zsTargetPsuShares = [decimal]1.118329
$zsNoteMaxShares = [decimal]5.494642
$shareCapPct = [decimal]0.20
$oneShareInMillions = [decimal]0.000001
$zsCash = [decimal]1195.326
$zsShortTermInvestments = [decimal]2695.915
$zsFaceDebt = [decimal]1725
$crwdCash = [decimal]5366.651
$crwdFaceDebt = [decimal]750
$dealAnnouncementEV = [decimal]43900
$zsOctoberARR = [decimal]3882
$crwdOctoberARR = [decimal]6260.640
$crwdTtmRevenue = [decimal]5745.320

function Get-TrailingTotal([decimal]$annual, [decimal]$currentQuarter, [decimal]$priorQuarter) {
    $annual + $currentQuarter - $priorQuarter
}

if ((Get-TrailingTotal 100 30 25) -ne [decimal]105) {
    throw 'Known trailing-total check failed.'
}

$columns = @('FY26', 'Q1 FY27', 'Q1 FY26', 'TTM')
$results = for ($index = 0; $index -lt $columns.Count; $index++) {
    $line = [ordered]@{ Period = $columns[$index] }
    foreach ($key in $inputs.Keys) {
        $series = $inputs[$key]
        $line[$key] = if ($index -eq 3) {
            Get-TrailingTotal $series[0] $series[1] $series[2]
        } else {
            [decimal]$series[$index]
        }
    }
    $line.TotalDA = $line.PropertyDA + $line.IntangibleAmortization
    $line.TotalCashCapex = $line.PropertyCashCapex + $line.SoftwareCashCapex
    $line.FreeCashFlow = $line.OperatingCashFlow - $line.TotalCashCapex
    $line.FreeCashFlowLessSBC = $line.FreeCashFlow - $line.SBCCashFlowAddback
    [pscustomobject]$line
}

$results | ConvertTo-Csv -NoTypeInformation

$issuedForBasicShares = $zsBasicShares * $exchangeRatio
$zsGrossEmployeeAwardShares = $zsRsuShares + $zsOptionShares + $zsTargetPsuShares
$zsNetCash = $zsCash + $zsShortTermInvestments - $zsFaceDebt
$zsTtm = $results[3]
[pscustomobject]@{
    CRWDSharesIssuedForZSBasicMillions = $issuedForBasicShares
    CombinedBasicSharesMillions = $crwdBasicShares + $issuedForBasicShares
    ZSBasicOwnershipPct = 100 * $issuedForBasicShares / ($crwdBasicShares + $issuedForBasicShares)
    ZSGrossEmployeeAwardSharesMillions = $zsGrossEmployeeAwardShares
    CRWDGrossSharesBasicPlusTargetAwardsMillions = ($zsBasicShares + $zsGrossEmployeeAwardShares) * $exchangeRatio
    CRWDGrossSharesIncludingMaximumNoteSharesMillions = ($zsBasicShares + $zsGrossEmployeeAwardShares + $zsNoteMaxShares) * $exchangeRatio
    IllustrativeCapAtCurrentCRWDBasicMillions = $crwdBasicShares * $shareCapPct - $oneShareInMillions
    ZSNetCashAtDebtFaceUSDMillions = $zsNetCash
    CombinedHistoricalCashAndShortTermInvestmentsUSDMillions = $crwdCash + $zsCash + $zsShortTermInvestments
    CombinedHistoricalFaceDebtUSDMillions = $crwdFaceDebt + $zsFaceDebt
    CombinedHistoricalNetCashUSDMillions = $crwdCash - $crwdFaceDebt + $zsNetCash
    CombinedHistoricalRevenueUSDMillions = $crwdTtmRevenue + $zsTtm.Revenue
    CombinedHistoricalARRUSDMillions = $crwdOctoberARR + $zsOctoberARR
    AnnouncementEVToZSTrailingRevenue = $dealAnnouncementEV / $zsTtm.Revenue
} | Format-List | Out-String -Width 180
