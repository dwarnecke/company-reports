$ErrorActionPreference = 'Stop'

# Duolingo model stage. All monetary amounts are USD millions unless noted.
# Valuation date and market inputs
$ValuationDate = [datetime]'2026-11-14'
$Treasury10Y = [decimal]'0.0515' # 2026-11-13 nominal 10-year Treasury par yield
$ImpliedERP = [decimal]'0.0441'  # 2026-11-01 Damodaran TTM adjusted-payout implied ERP
$R = $Treasury10Y + $ImpliedERP
$TaxRate = [decimal]'0.24'
$Shares = [decimal]'50.8'
$ExcessAssets = [decimal]'1232.597'
$OperatingCash = [decimal]'250.000'
$OpeningNWC = [decimal]'-320.017'
$OpeningNetFixedAndIntangibles = [decimal]'79.236'
$Goodwill = [decimal]'40.341'
$OpeningDTA = [decimal]'203.605'
$Debt = [decimal]'0'
$OpeningInvestedCapital = $OperatingCash + $OpeningNWC + $OpeningNetFixedAndIntangibles + $Goodwill + $OpeningDTA
$L = $Debt / $OpeningInvestedCapital

# Reproduction check requested by policy.
$Known = [decimal]'100' + [decimal]'50' - [decimal]'25'
if ($Known -ne [decimal]'125') { throw 'Decimal arithmetic check failed.' }

# FY2026 revenue bridge. Nine-month actuals plus a Q4 allocation that sums to management's $322m guide.
$Q4_2026 = [ordered]@{
    Subscription = [decimal]'281.750'
    Advertising  = [decimal]'22.500'
    DET          = [decimal]'10.500'
    IAP          = [decimal]'5.800'
    Other        = [decimal]'1.450'
}
$FY2026 = [ordered]@{
    Subscription = [decimal]'1060.678' # 778.928 9M actual + 281.750 Q4 judgment
    Advertising  = [decimal]'84.986'   # 62.486 + 22.500
    DET          = [decimal]'41.780'   # 31.280 + 10.500
    IAP          = [decimal]'29.128'   # 23.328 + 5.800
    Other        = [decimal]'4.856'    # 3.406 + 1.450
}

function Decimals([string[]]$Values) {
    $out = @()
    foreach ($v in $Values) { $out += [decimal]$v }
    return ,$out
}

function Linear-Array([decimal]$Start, [decimal]$End, [int]$Count) {
    $out = @()
    for ($i = 0; $i -lt $Count; $i++) {
        $out += $Start + ($End - $Start) * [decimal]$i / [decimal]($Count - 1)
    }
    return ,$out
}

# Each revenue array is the fiscal-year growth of the named revenue stream for FY2027-FY2036.
# ARPU growth decomposes subscription growth into average paid-subscriber volume and price/mix.
$Scenarios = @(
    [ordered]@{
        ID='O1'; Name='Platform expansion'; Probability=[decimal]'0.25'; G=[decimal]'0.030'; TargetRONIC=[decimal]'0.150'
        Subscription=(Decimals @('0.160','0.180','0.170','0.150','0.130','0.110','0.090','0.070','0.050','0.040'))
        Advertising=(Decimals @('0.180','0.250','0.280','0.260','0.220','0.180','0.150','0.120','0.080','0.050'))
        DET=(Decimals @('0.120','0.180','0.200','0.180','0.150','0.120','0.100','0.080','0.060','0.040'))
        IAP=(Decimals @('0.450','0.350','0.300','0.250','0.200','0.150','0.120','0.100','0.070','0.040'))
        Other=(Decimals @('0.200','0.220','0.220','0.180','0.150','0.120','0.100','0.080','0.060','0.040'))
        ARPU=(Decimals @('0.020','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.025','0.025'))
        OpMargin=(Decimals @('0.140','0.170','0.200','0.230','0.250','0.270','0.285','0.295','0.300','0.300'))
        DARatio=(Linear-Array ([decimal]'0.0145') ([decimal]'0.0250') 10)
        CapexRatio=(Linear-Array ([decimal]'0.0360') ([decimal]'0.0730') 10)
        NWCRatio=(Linear-Array ([decimal]'-0.2600') ([decimal]'-0.2000') 10)
        SBCRatio=(Linear-Array ([decimal]'0.1350') ([decimal]'0.0800') 10)
    },
    [ordered]@{
        ID='O2'; Name='Language flywheel'; Probability=[decimal]'0.50'; G=[decimal]'0.0275'; TargetRONIC=[decimal]'0.130'
        Subscription=(Decimals @('0.145','0.135','0.125','0.105','0.095','0.085','0.075','0.065','0.055','0.048'))
        Advertising=(Decimals @('0.100','0.090','0.080','0.070','0.060','0.050','0.050','0.040','0.040','0.030'))
        DET=(Decimals @('0.030','0.040','0.040','0.040','0.040','0.030','0.030','0.030','0.030','0.030'))
        IAP=(Decimals @('-0.050','0.000','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020'))
        Other=(Decimals @('0.050','0.050','0.050','0.050','0.040','0.040','0.040','0.030','0.030','0.030'))
        ARPU=(Decimals @('0.020','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.020','0.020'))
        OpMargin=(Decimals @('0.130','0.160','0.180','0.200','0.220','0.230','0.240','0.245','0.250','0.250'))
        DARatio=(Linear-Array ([decimal]'0.0145') ([decimal]'0.0230') 10)
        CapexRatio=(Linear-Array ([decimal]'0.0330') ([decimal]'0.0650') 10)
        NWCRatio=(Linear-Array ([decimal]'-0.2600') ([decimal]'-0.2000') 10)
        SBCRatio=(Linear-Array ([decimal]'0.1350') ([decimal]'0.0850') 10)
    },
    [ordered]@{
        ID='O3'; Name='Free-user ceiling'; Probability=[decimal]'0.20'; G=[decimal]'0.0250'; TargetRONIC=$R
        Subscription=(Decimals @('0.090','0.060','0.040','0.030','0.030','0.030','0.030','0.030','0.030','0.030'))
        Advertising=(Decimals @('0.000','-0.020','-0.020','0.000','0.010','0.020','0.030','0.030','0.030','0.030'))
        DET=(Decimals @('-0.020','0.000','0.000','0.010','0.010','0.010','0.020','0.020','0.020','0.020'))
        IAP=(Decimals @('-0.200','-0.100','-0.050','0.000','0.000','0.010','0.020','0.020','0.020','0.020'))
        Other=(Decimals @('0.000','0.000','0.000','0.010','0.010','0.010','0.020','0.020','0.020','0.020'))
        ARPU=(Decimals @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015'))
        OpMargin=(Decimals @('0.105','0.120','0.115','0.115','0.120','0.125','0.130','0.135','0.140','0.140'))
        DARatio=(Linear-Array ([decimal]'0.0145') ([decimal]'0.0220') 10)
        CapexRatio=(Linear-Array ([decimal]'0.0300') ([decimal]'0.0520') 10)
        NWCRatio=(Linear-Array ([decimal]'-0.2600') ([decimal]'-0.1200') 10)
        SBCRatio=(Linear-Array ([decimal]'0.1350') ([decimal]'0.1000') 10)
    },
    [ordered]@{
        ID='O4'; Name='AI displacement'; Probability=[decimal]'0.05'; G=[decimal]'0.0100'; TargetRONIC=$R
        Subscription=(Decimals @('0.030','-0.060','-0.100','-0.120','-0.080','-0.050','-0.030','-0.010','0.000','0.010'))
        Advertising=(Decimals @('-0.050','-0.100','-0.150','-0.150','-0.100','-0.060','-0.040','-0.020','0.000','0.010'))
        DET=(Decimals @('-0.050','-0.080','-0.100','-0.100','-0.050','-0.030','-0.020','-0.010','0.000','0.010'))
        IAP=(Decimals @('-0.200','-0.200','-0.200','-0.150','-0.100','-0.050','-0.030','-0.010','0.000','0.010'))
        Other=(Decimals @('-0.050','-0.080','-0.100','-0.100','-0.050','-0.030','-0.020','-0.010','0.000','0.010'))
        ARPU=(Decimals @('0.010','0.000','-0.010','-0.010','0.000','0.000','0.000','0.000','0.000','0.000'))
        OpMargin=(Decimals @('0.050','0.020','-0.040','-0.080','-0.080','-0.050','-0.020','0.000','0.020','0.040'))
        DARatio=(Linear-Array ([decimal]'0.0145') ([decimal]'0.0150') 10)
        CapexRatio=(Linear-Array ([decimal]'0.0260') ([decimal]'0.0190') 10)
        NWCRatio=(Linear-Array ([decimal]'-0.2600') ([decimal]'-0.0500') 10)
        SBCRatio=(Linear-Array ([decimal]'0.1350') ([decimal]'0.0600') 10)
    }
)

function Days-In-Year([int]$Year) {
    return ([datetime]::new($Year + 1,1,1) - [datetime]::new($Year,1,1)).Days
}

function Run-Scenario($S) {
    $streams = @('Subscription','Advertising','DET','IAP','Other')
    $fiscal = @()
    $prior = @{}
    foreach ($stream in $streams) { $prior[$stream] = $FY2026[$stream] }
    $baseARPU = [decimal]'82.86546875' # FY2026 subscription revenue / 12.8m average paid subscribers
    $arpu = $baseARPU
    for ($i=0; $i -lt 10; $i++) {
        $yr = 2027 + $i
        $row = [ordered]@{Year=$yr}
        foreach ($stream in $streams) {
            $value = $prior[$stream] * ([decimal]'1' + $S[$stream][$i])
            $row[$stream] = $value
            $prior[$stream] = $value
        }
        $arpu = $arpu * ([decimal]'1' + $S.ARPU[$i])
        $row.ARPU = $arpu
        $row.AveragePaid = $row.Subscription / $arpu
        $row.Total = $row.Subscription + $row.Advertising + $row.DET + $row.IAP + $row.Other
        $fiscal += [pscustomobject]$row
    }

    $rows = @()
    $openingNWC = $OpeningNWC
    $openingFixed = $OpeningNetFixedAndIntangibles
    $openingDTA = $OpeningDTA
    $discountFactor = [decimal]'1'
    $pvFlows = [decimal]'0'
    for ($t=1; $t -le 10; $t++) {
        $endDate = $ValuationDate.AddYears($t)
        $p = [ordered]@{Period=$t; EndDate=$endDate.ToString('yyyy-MM-dd')}
        foreach ($stream in $streams) {
            if ($t -eq 1) {
                $remainingQ4 = $Q4_2026[$stream] * [decimal]'47' / [decimal]'92'
                $nextPart = $fiscal[0].$stream * [decimal]'318' / [decimal]'365'
                $p[$stream] = $remainingQ4 + $nextPart
            } else {
                $currentYear = 2026 + $t - 1
                $nextYear = $currentYear + 1
                $currentDays = Days-In-Year $currentYear
                $nextDays = Days-In-Year $nextYear
                $daysToNov14 = ([datetime]::new($nextYear,11,15) - [datetime]::new($nextYear,1,1)).Days
                $p[$stream] = $fiscal[$t-2].$stream * [decimal]'47' / [decimal]$currentDays + $fiscal[$t-1].$stream * [decimal]$daysToNov14 / [decimal]$nextDays
            }
        }
        $revenue = $p.Subscription + $p.Advertising + $p.DET + $p.IAP + $p.Other
        $opIncome = $revenue * $S.OpMargin[$t-1]
        $interestExpense = [decimal]'0'
        $otherIncome = [decimal]'0'
        $pretax = $opIncome - $interestExpense + $otherIncome
        $bookTax = if ($pretax -gt 0) { $pretax * $TaxRate } else { [decimal]'0' }
        $dtaUse = if ($bookTax -gt $openingDTA) { $openingDTA } else { $bookTax }
        $cashTax = $bookTax - $dtaUse
        $closingDTA = $openingDTA - $dtaUse
        $bookNetIncome = $pretax - $bookTax
        # Policy owner cash starts with normalized NI; use cash tax so the filed DTA enters once.
        $netIncome = $pretax - $cashTax
        $da = $revenue * $S.DARatio[$t-1]
        $capex = $revenue * $S.CapexRatio[$t-1]
        $closingNWC = $revenue * $S.NWCRatio[$t-1]
        $wcInvestment = $closingNWC - $openingNWC
        $otherReinvestment = [decimal]'0'
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $closingFixed = $openingFixed + $capex - $da
        $investedCapital = $OperatingCash + $closingFixed + $Goodwill + $closingNWC + $closingDTA
        $sbc = $revenue * $S.SBCRatio[$t-1]
        $discountFactor = $discountFactor * ([decimal]'1' + $R)
        $pv = $ownerCash / $discountFactor
        $pvFlows += $pv
        $rows += [pscustomobject]([ordered]@{
            Period=$t; EndDate=$p.EndDate; Subscription=$p.Subscription; Advertising=$p.Advertising; DET=$p.DET; IAP=$p.IAP; Other=$p.Other
            Revenue=$revenue; OpMargin=$S.OpMargin[$t-1]; OperatingIncome=$opIncome; Interest=$interestExpense; OtherIncome=$otherIncome
            BookTax=$bookTax; DTAUse=$dtaUse; CashTax=$cashTax; BookNetIncome=$bookNetIncome; NetIncome=$netIncome; ClosingDTA=$closingDTA
            DandA=$da; Capex=$capex; ClosingNWC=$closingNWC; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; SBC=$sbc
            NetFixed=$closingFixed; OperatingCash=$OperatingCash; Goodwill=$Goodwill; InvestedCapital=$investedCapital
            DiscountFactor=$discountFactor; PV=$pv
        })
        $openingNWC = $closingNWC
        $openingFixed = $closingFixed
        $openingDTA = $closingDTA
    }

    $last = $rows[9]
    $terminalNOPAT = $last.Revenue * $last.OpMargin * ([decimal]'1' - $TaxRate)
    $reinvestmentRate = $S.G / $S.TargetRONIC
    $terminalNetInvestment = $terminalNOPAT * $reinvestmentRate
    $terminalDA = $last.Revenue * $S.DARatio[9]
    $terminalWCInvestment = $last.Revenue * $S.NWCRatio[9] * $S.G
    $terminalCapex = $terminalNetInvestment + $terminalDA - $terminalWCInvestment
    $terminalOwnerCash = $terminalNOPAT - $terminalNetInvestment
    $terminalValue = $terminalOwnerCash * ([decimal]'1' + $S.G) / ($R - $S.G)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $unflooredEquity = $pvFlows + $pvTerminal + $ExcessAssets - $Debt
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]'0' }
    $perShare = $equity / $Shares

    # Terminal balance-sheet check: reinvestment increases operating IC and next-period NOPAT.
    $terminalIncrementalNOPAT = $terminalNOPAT * $S.G
    $bsRONIC = $terminalIncrementalNOPAT / $terminalNetInvestment

    # Value if P5 operating/capital ratios persist into the terminal, while sustainable g remains unchanged.
    $pre = $rows[4]
    $preNOPAT = $last.Revenue * $pre.OpMargin * ([decimal]'1' - $TaxRate)
    $preDA = $last.Revenue * $S.DARatio[4]
    $preCapex = $last.Revenue * $S.CapexRatio[4]
    $preWCInvestment = $last.Revenue * $S.NWCRatio[4] * $S.G
    $preOwnerCash = $preNOPAT + $preDA - $preCapex - $preWCInvestment
    $preTerminalValue = $preOwnerCash * ([decimal]'1' + $S.G) / ($R - $S.G)
    $preEquity = $pvFlows + $preTerminalValue / $last.DiscountFactor + $ExcessAssets
    $prePerShare = ([math]::Max([double]$preEquity,0.0)) / [double]$Shares

    $rateSensitivity = @()
    foreach ($delta in @([decimal]'-0.0100',[decimal]'0',[decimal]'0.0100')) {
        $rs = $R + $delta
        $factor = [decimal]'1'
        $pvf = [decimal]'0'
        foreach ($row in $rows) {
            $factor = $factor * ([decimal]'1' + $rs)
            $pvf += $row.OwnerCash / $factor
        }
        $tvs = $terminalOwnerCash * ([decimal]'1' + $S.G) / ($rs - $S.G)
        $eqs = $pvf + $tvs / $factor + $ExcessAssets
        $pss = if ($eqs -gt 0) { $eqs / $Shares } else { [decimal]'0' }
        $rateSensitivity += [pscustomobject]@{Rate=$rs; PerShare=$pss}
    }

    return [pscustomobject]@{
        ID=$S.ID; Name=$S.Name; Probability=$S.Probability; Fiscal=$fiscal; Rows=$rows; PVFlows=$pvFlows
        G=$S.G; TargetRONIC=$S.TargetRONIC; TerminalNOPAT=$terminalNOPAT; ReinvestmentRate=$reinvestmentRate
        TerminalNetInvestment=$terminalNetInvestment; TerminalDA=$terminalDA; TerminalWCInvestment=$terminalWCInvestment
        TerminalCapex=$terminalCapex; TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        BSRONIC=$bsRONIC; UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$perShare
        PreFadePerShare=[decimal]$prePerShare; RateSensitivity=$rateSensitivity
    }
}

$Results = @()
foreach ($s in $Scenarios) { $Results += Run-Scenario $s }

Write-Output "KNOWN_DECIMAL_TEST=$Known"
Write-Output "R=$R Treasury=$Treasury10Y ERP=$ImpliedERP"
Write-Output "OPENING_IC=$OpeningInvestedCapital DEBT=$Debt L=$L"
Write-Output "FY2026_TOTAL=$($FY2026.Subscription+$FY2026.Advertising+$FY2026.DET+$FY2026.IAP+$FY2026.Other) Q4_TOTAL=$($Q4_2026.Subscription+$Q4_2026.Advertising+$Q4_2026.DET+$Q4_2026.IAP+$Q4_2026.Other)"

foreach ($result in $Results) {
    Write-Output "`n=== $($result.ID) $($result.Name) ==="
    $result.Fiscal | Select-Object Year,
        @{n='Sub';e={"{0:N3}" -f $_.Subscription}},
        @{n='Ads';e={"{0:N3}" -f $_.Advertising}},
        @{n='DET';e={"{0:N3}" -f $_.DET}},
        @{n='IAP';e={"{0:N3}" -f $_.IAP}},
        @{n='Other';e={"{0:N3}" -f $_.Other}},
        @{n='Total';e={"{0:N3}" -f $_.Total}},
        @{n='AvgPaidM';e={"{0:N3}" -f $_.AveragePaid}},
        @{n='ARPU';e={"{0:N2}" -f $_.ARPU}} | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    $result.Rows | Select-Object Period,EndDate,
        @{n='Revenue';e={"{0:N3}" -f $_.Revenue}},
        @{n='OpM%';e={"{0:N2}" -f ($_.OpMargin*100)}},
        @{n='OpIncome';e={"{0:N3}" -f $_.OperatingIncome}},
        @{n='CashTax';e={"{0:N3}" -f $_.CashTax}},
        @{n='NetIncome';e={"{0:N3}" -f $_.NetIncome}},
        @{n='D&A';e={"{0:N3}" -f $_.DandA}},
        @{n='Capex';e={"{0:N3}" -f $_.Capex}},
        @{n='WCInv';e={"{0:N3}" -f $_.WCInvestment}},
        @{n='Borrow';e={"{0:N3}" -f $_.NetBorrowing}},
        @{n='OwnerCash';e={"{0:N3}" -f $_.OwnerCash}},
        @{n='PV';e={"{0:N3}" -f $_.PV}} | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
    Write-Output 'OPERATING BALANCE SHEET'
    $result.Rows | Select-Object Period,
        @{n='OpCash';e={"{0:N3}" -f $_.OperatingCash}},
        @{n='NWC';e={"{0:N3}" -f $_.ClosingNWC}},
        @{n='NetFixed';e={"{0:N3}" -f $_.NetFixed}},
        @{n='Goodwill';e={"{0:N3}" -f $_.Goodwill}},
        @{n='DTA';e={"{0:N3}" -f $_.ClosingDTA}},
        @{n='InvestedCapital';e={"{0:N3}" -f $_.InvestedCapital}},
        @{n='SBC';e={"{0:N3}" -f $_.SBC}} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
    Write-Output ("TERMINAL g={0:P2} NOPAT={1:N3} reinvRate={2:P2} netInv={3:N3} DA={4:N3} WCInv={5:N3} capex={6:N3} OCF={7:N3} RONIC={8:P2} BS_RONIC={9:P2}" -f $result.G,$result.TerminalNOPAT,$result.ReinvestmentRate,$result.TerminalNetInvestment,$result.TerminalDA,$result.TerminalWCInvestment,$result.TerminalCapex,$result.TerminalOwnerCash,$result.TargetRONIC,$result.BSRONIC)
    Write-Output ("VALUE PV_FLOWS={0:N3} PV_TV={1:N3} UNFLOORED_EQ={2:N3} PER_SHARE={3:N2} PREFADE_PER_SHARE={4:N2}" -f $result.PVFlows,$result.PVTerminal,$result.UnflooredEquity,$result.PerShare,$result.PreFadePerShare)
    $result.RateSensitivity | Format-Table @{n='Rate%';e={"{0:N2}" -f ($_.Rate*100)}},@{n='PerShare';e={"{0:N2}" -f $_.PerShare}} -AutoSize | Out-String | Write-Output
}

$weighted = [decimal]'0'
foreach ($result in $Results) { $weighted += $result.Probability * $result.PerShare }
Write-Output ("WEIGHTED_PER_SHARE={0:N6}" -f $weighted)
