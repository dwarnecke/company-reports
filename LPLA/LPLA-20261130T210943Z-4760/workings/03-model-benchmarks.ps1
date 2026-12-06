$ErrorActionPreference = 'Stop'

# Filed USD millions. LPL FY2023 and FY2025 Forms 10-K; September 2025 and 2026 Forms 10-Q.
$cashFloor = [decimal]450
$book = [ordered]@{
    FY22 = @(2167.552D,2717.444D,105.660D,459.387D)
    FY23 = @(2078.979D,3734.111D,105.465D,183.685D)
    FY24 = @(2930.602D,5494.724D,105.123D,479.438D)
    FY25 = @(5344.485D,7258.694D,0D,469.715D)
    Sep25 = @(5042.938D,7521.468D,0D,568.4D)
    Sep26 = @(5812.318D,7802.917D,0D,562.759D)
}
# Opening snapshot, ending snapshot, revenue, pretax, borrowing interest and financing lease interest, book tax, cash paid.
$historical = [ordered]@{
    FY2023 = @('FY22','FY23',10052.848D,1444.775D,186.804D,8.382D,378.525D,535.959D)
    FY2024 = @('FY23','FY24',12385.107D,1392.892D,274.181D,8.385D,334.276D,320.259D)
    FY2025 = @('FY24','FY25',16989.479D,1149.507D,403.406D,2.057D,286.483D,328.560D)
    TTMSep26 = @('Sep25','Sep26',20401.557D,1882.775D,413.241D,0D,489.830D,(328.560D+341.735D-314.204D))
}

# Raymond James FY2026 Form 10-K: statements of financial condition and income, Note 22.
$rjPretax = [decimal]3075
$rjTax = [decimal]707
$rjFinancingInterest = [decimal]172
$rjBeginningEquity = [decimal]12504
$rjEndingEquity = [decimal]13204
$rjBeginningSeniorNotes = [decimal]3520
$rjEndingSeniorNotes = [decimal]3522

function Get-Capital([decimal]$Equity,[decimal]$Debt,[decimal]$Lease,[decimal]$Cash,[decimal]$Floor) {
    $Equity + $Debt + $Lease - [math]::Max([decimal]0, ($Cash - $Floor))
}

if ((Get-Capital 20 30 5 10 4) -ne [decimal]49) { throw 'Known invested capital test failed.' }

$capital = @{}
foreach ($year in $book.Keys) {
    $line = $book[$year]
    $capital[$year] = Get-Capital $line[0] $line[1] $line[2] $line[3] $cashFloor
}

$historicalRows = foreach ($year in $historical.Keys) {
    $line = $historical[$year]
    [decimal]$avgIC = ($capital[$line[0]] + $capital[$line[1]]) / 2
    [decimal]$taxRate = $line[6] / $line[3]
    [decimal]$op = $line[3] + $line[4] + $line[5]
    [decimal]$nopat = $op * (1 - $taxRate)
    [pscustomobject]@{Period=$year; CapitalStart=$capital[$line[0]]; CapitalEnd=$capital[$line[1]]; AvgBookIC=$avgIC; Operating=$op; OpMarginPct=$op/$line[2]*100; BookTaxPct=$taxRate*100; CashTaxPct=$line[7]/$line[3]*100; NOPAT=$nopat; ROICPct=$nopat/$avgIC*100}
}
$historicalRows | Format-Table -AutoSize

[decimal]$rjIC = ($rjBeginningEquity + $rjEndingEquity + $rjBeginningSeniorNotes + $rjEndingSeniorNotes) / 2
[decimal]$rjNOPAT = ($rjPretax + $rjFinancingInterest) * (1 - $rjTax/$rjPretax)
[pscustomobject]@{RaymondJamesAverageBookIC=$rjIC; RaymondJamesNOPAT=$rjNOPAT; RaymondJamesROICPercent=$rjNOPAT/$rjIC*100} | Format-List
