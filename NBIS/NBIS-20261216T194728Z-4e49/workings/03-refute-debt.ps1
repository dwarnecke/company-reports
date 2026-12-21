# Original principal in USD billions, cash coupon, then indenture Exhibit C factors per $1,000.
# June residuals are after the August 2026 exchange. Other original principal is per offering terms.
$NoteTerms = @(
    @{ Name='June 2029'; Principal=0.0875; Coupon=0.0200; First='2025-06-05'; Next='2025-12-05'; Factors=@(1000,1022,1045,1069,1094,1119,1145,1172,1200) }
    @{ Name='June 2031'; Principal=0.0875; Coupon=0.0300; First='2025-06-05'; Next='2025-12-05'; Factors=@(1000,1017,1035,1054,1073,1093,1113,1134,1156,1178,1201,1225,1250) }
    @{ Name='September 2030'; Principal=1.58125; Coupon=0.0100; First='2025-09-15'; Next='2026-03-15'; Factors=@(1000,1014,1028,1042,1057,1072,1087,1102,1118,1134,1150) }
    @{ Name='September 2032'; Principal=1.58125; Coupon=0.0275; First='2025-09-15'; Next='2026-03-15'; Factors=@(1000,1009,1019,1028,1038,1048,1059,1069,1080,1091,1102,1114,1126,1138,1150) }
    @{ Name='March 2031'; Principal=2.5875; Coupon=0.0125; First='2026-03-20'; Next='2026-09-15'; Factors=@(1000,1018,1036,1055,1074,1094,1114,1135,1156,1178,1200) }
    @{ Name='March 2033'; Principal=1.7500; Coupon=0.02625; First='2026-03-20'; Next='2026-09-15'; Factors=@(1000,1012,1024,1037,1050,1063,1077,1091,1106,1120,1135,1151,1167,1183,1200) }
    @{ Name='February 2030'; Principal=3.4500; Coupon=0.0050; First='2026-08-24'; Next='2027-02-15'; Factors=@(1000,1014,1027,1041,1056,1070,1085,1100) }
    @{ Name='February 2034'; Principal=2.3000; Coupon=0.0450; First='2026-08-24'; Next='2027-02-15'; Factors=@(1000,1013,1026,1040,1054,1069,1085,1101,1117,1134,1152,1170,1189,1209,1229,1250) }
)

foreach ($note in $NoteTerms) {
    $note.Dates = @([datetime]$note.First) + @(for ($j = 1; $j -lt $note.Factors.Count; $j++) {
        ([datetime]$note.Next).AddMonths(6 * ($j - 1))
    })
    $note.Maturity = $note.Dates[-1]
}

function Get-Accreted($Note, [datetime]$At) {
    for ($j = 1; $j -lt $Note.Dates.Count; $j++) {
        if ($At -le $Note.Dates[$j]) {
            $fraction = [decimal]($At - $Note.Dates[$j - 1]).Days / ($Note.Dates[$j] - $Note.Dates[$j - 1]).Days
            $factor = $Note.Factors[$j - 1] + $fraction * ($Note.Factors[$j] - $Note.Factors[$j - 1])
            return [decimal]$Note.Principal * $factor / 1000
        }
    }
    return [decimal]$Note.Principal * $Note.Factors[-1] / 1000
}

function Get-LegacyDebt([datetime]$From, [datetime]$To, [decimal]$RolloverRate) {
    [decimal]$opening = 0
    [decimal]$ending = 0
    [decimal]$accretion = 0
    [decimal]$coupons = 0
    [decimal]$maturityInterest = 0
    [decimal]$refinanced = 0
    foreach ($note in $NoteTerms) {
        if ($From -ge $note.Maturity) { continue }
        [decimal]$before = Get-Accreted $note $From
        [decimal]$after = Get-Accreted $note $To
        $opening += $before
        $accretion += $after - $before
        if ($To -lt $note.Maturity) { $ending += $after }
        $preMaturity = 1
        if ($To -ge $note.Maturity -and $To -gt $From) {
            $preMaturity = [decimal]($note.Maturity - $From).Days / ($To - $From).Days
            $maturityInterest += $before * (1 - $preMaturity) * $RolloverRate
            $refinanced += $after
        }
        $coupons += [decimal]$note.Principal * [decimal]$note.Coupon * $preMaturity
    }
    return [pscustomobject]@{ Opening=$opening; Ending=$ending; Accretion=$accretion; Coupons=$coupons; RolloverInterest=$maturityInterest; Refinanced=$refinanced }
}
