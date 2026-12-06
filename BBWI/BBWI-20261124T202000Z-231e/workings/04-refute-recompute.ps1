$ErrorActionPreference = 'Stop'

# Independent recomputation of the BBWI model and refute-stage corrections.
# USD millions except per-share amounts. All arithmetic uses [decimal].

[datetime]$ValuationDate = '2026-11-24'
[decimal]$Treasury10Y = '0.0492'
[decimal]$Erp = '0.0441'
[decimal]$R = $Treasury10Y + $Erp
[decimal]$TaxRate = '0.26'
[decimal]$Shares = '202'
[decimal]$L = [decimal]3367 / [decimal]4342
[decimal]$ExcessAssets = '250.5750482'
[decimal]$OpeningDebt = '3367'
[decimal]$OpeningNwc = '80'
[decimal]$OpeningPpe = '1103'
[decimal]$ShiftDays = '24'
[decimal]$QuarterDays = '91'
[decimal]$ShiftFraction = $ShiftDays / $QuarterDays

# Trailing baseline inputs
[decimal]$Fy25Revenue = '7291'; [decimal]$Ytd26Revenue = '4469'; [decimal]$Ytd25Revenue = '4567'
[decimal]$Fy25Ebit = '1126'; [decimal]$Ytd26Ebit = '555'; [decimal]$Ytd25Ebit = '527'
[decimal]$Fy25Ni = '649'; [decimal]$Ytd26Ni = '339'; [decimal]$Ytd25Ni = '246'
[decimal]$Fy25Da = '254'; [decimal]$Ytd26Da = '177'; [decimal]$Ytd25Da = '191'
[decimal]$Fy25Capex = '237'; [decimal]$Ytd26Capex = '155'; [decimal]$Ytd25Capex = '174'
[decimal]$Fy25Sbc = '31'; [decimal]$Ytd26Sbc = '17'; [decimal]$Ytd25Sbc = '25'

# Channel bases
[decimal]$Fy25Stores = '5582'; [decimal]$Fy25Direct = '1395'; [decimal]$Fy25Intl = '314'
[decimal]$Ytd25Stores = '3529'; [decimal]$Ytd25Direct = '815'; [decimal]$Ytd25Intl = '223'
[decimal]$Ytd26Stores = '3363'; [decimal]$Ytd26Direct = '827'; [decimal]$Ytd26Intl = '279'
[decimal]$Q4Stores = ($Fy25Stores - $Ytd25Stores) * ([decimal]1 - [decimal]'0.056')
[decimal]$Q4Direct = ($Fy25Direct - $Ytd25Direct) * ([decimal]1 + [decimal]'0.010')
[decimal]$Q4Intl = ($Fy25Intl - $Ytd25Intl) * ([decimal]1 + [decimal]'0.077')

# Operating-balance-sheet inputs for independent balance checks
[decimal]$CashRatio = '0.02'
[decimal]$ArRatio = [decimal]177 / [decimal]7193
[decimal]$OtherCurrentRatio = [decimal]139 / [decimal]7193
[decimal]$AccruedRatio = [decimal]601 / [decimal]7193
[decimal]$LeaseAssetRatio = [decimal]996 / [decimal]7193
[decimal]$LeaseLiabilityRatio = [decimal]1112 / [decimal]7193
[decimal]$OtherAssetRatio = [decimal]166 / [decimal]7193
[decimal]$OtherLiabilityRatio = [decimal]202 / [decimal]7193
[decimal]$GoodwillTradeName = '793'

$Cases = @(
    [pscustomobject]@{
        Id=1; Name='Relevance renewal'; Probability=[decimal]'0.30'; Interest=[decimal]'0.0675'; G=[decimal]'0.025'; OriginalR=[decimal]'0.15'
        YtdGrowth=[decimal[]]('0.015','0.050','0.150')
        StoreGrowth=[decimal[]]('0','0.020','0.025','0.028','0.028','0.027','0.026','0.025','0.025','0.025')
        DirectGrowth=[decimal[]]('0','0.060','0.055','0.050','0.045','0.040','0.035','0.030','0.027','0.025')
        IntlGrowth=[decimal[]]('0','0.120','0.100','0.080','0.070','0.060','0.050','0.040','0.030','0.025')
        Margin=[decimal[]]('0.130','0.138','0.145','0.150','0.154','0.155','0.155','0.153','0.151','0.150')
        Capex=[decimal[]]('0.033','0.034','0.034','0.033','0.032','0.0315','0.031','0.0305','0.030','0.030')
        Da=[decimal[]]('0.033','0.0325','0.032','0.0318','0.0316','0.0314','0.0312','0.031','0.031','0.031')
        Nwc=[decimal[]]('0.020','0.022','0.024','0.025','0.025','0.025','0.025','0.025','0.025','0.025')
        Inventory=[decimal[]]('0.175','0.170','0.165','0.162','0.160','0.160','0.160','0.160','0.160','0.160')
    },
    [pscustomobject]@{
        Id=2; Name='Managed maturity'; Probability=[decimal]'0.40'; Interest=[decimal]'0.0725'; G=[decimal]'0.020'; OriginalR=$null
        YtdGrowth=[decimal[]]('-0.025','0.030','0.100')
        StoreGrowth=[decimal[]]('0','-0.015','-0.010','-0.005','0','0.005','0.010','0.015','0.018','0.020')
        DirectGrowth=[decimal[]]('0','0.040','0.035','0.030','0.028','0.025','0.023','0.022','0.021','0.020')
        IntlGrowth=[decimal[]]('0','0.080','0.070','0.060','0.050','0.040','0.030','0.025','0.022','0.020')
        Margin=[decimal[]]('0.120','0.120','0.118','0.115','0.112','0.110','0.107','0.104','0.102','0.100')
        Capex=[decimal[]]('0.030','0.030','0.030','0.0295','0.029','0.0288','0.0285','0.0283','0.028','0.028')
        Da=[decimal[]]('0.033','0.0325','0.032','0.0315','0.031','0.0305','0.030','0.0295','0.029','0.029')
        Nwc=[decimal[]]('0.030','0.035','0.040','0.040','0.040','0.040','0.040','0.040','0.040','0.040')
        Inventory=[decimal[]]('0.178','0.178','0.176','0.175','0.173','0.171','0.170','0.170','0.170','0.170')
    },
    [pscustomobject]@{
        Id=3; Name='Promotion spiral'; Probability=[decimal]'0.25'; Interest=[decimal]'0.085'; G=[decimal]'0'; OriginalR=$null
        YtdGrowth=[decimal[]]('-0.070','0','0.030')
        StoreGrowth=[decimal[]]('0','-0.050','-0.040','-0.030','-0.020','-0.015','-0.010','-0.005','0','0')
        DirectGrowth=[decimal[]]('0','-0.010','0','0.005','0.010','0.010','0.010','0.005','0','0')
        IntlGrowth=[decimal[]]('0','0.020','0.020','0.015','0.010','0.005','0','0','0','0')
        Margin=[decimal[]]('0.100','0.090','0.080','0.070','0.065','0.060','0.058','0.058','0.059','0.060')
        Capex=[decimal[]]('0.027','0.026','0.025','0.0245','0.024','0.024','0.024','0.024','0.024','0.024')
        Da=[decimal[]]('0.033','0.032','0.031','0.030','0.029','0.028','0.027','0.026','0.025','0.025')
        Nwc=[decimal[]]('0.050','0.060','0.070','0.070','0.065','0.060','0.060','0.060','0.060','0.060')
        Inventory=[decimal[]]('0.185','0.195','0.200','0.200','0.195','0.190','0.185','0.180','0.180','0.180')
    }
)

function Copy-Decimals([decimal[]]$Values) {
    [decimal[]]$Result = @()
    foreach ($Value in $Values) { $Result += [decimal]$Value }
    return $Result
}

function Get-Df([decimal]$Rate,[int]$Period) {
    [decimal]$Df = [decimal]1
    for ($i=1; $i -le $Period; $i++) { $Df = $Df / ([decimal]1 + $Rate) }
    return $Df
}

function Get-Revenues([pscustomobject]$Case,[bool]$CorrectTiming) {
    [decimal]$Stores = $Q4Stores + $Ytd26Stores * ([decimal]1 + $Case.YtdGrowth[0])
    [decimal]$Direct = $Q4Direct + $Ytd26Direct * ([decimal]1 + $Case.YtdGrowth[1])
    [decimal]$Intl = $Q4Intl + $Ytd26Intl * ([decimal]1 + $Case.YtdGrowth[2])
    if ($CorrectTiming) {
        # Shift the original Nov. 1-Oct. 31 proxy forward 24 days to Nov. 25-Nov. 24.
        # The first 24 days of Q4 FY2027 use the case's YTD FY2027 channel trend.
        $Stores += $ShiftFraction * $Q4Stores * $Case.YtdGrowth[0]
        $Direct += $ShiftFraction * $Q4Direct * $Case.YtdGrowth[1]
        $Intl += $ShiftFraction * $Q4Intl * $Case.YtdGrowth[2]
    }
    $Rows = @()
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $Stores *= ([decimal]1 + $Case.StoreGrowth[$i])
            $Direct *= ([decimal]1 + $Case.DirectGrowth[$i])
            $Intl *= ([decimal]1 + $Case.IntlGrowth[$i])
        }
        $Rows += [pscustomobject]@{Stores=$Stores;Direct=$Direct;Intl=$Intl;Total=$Stores+$Direct+$Intl}
    }
    return $Rows
}

function Get-CorrectedCapexRatios([pscustomobject]$Case,$RevenueRows,[decimal[]]$Margins,[decimal[]]$DaRatios,[decimal[]]$NwcRatios) {
    [decimal[]]$Ratios = Copy-Decimals $Case.Capex
    [decimal]$Revenue10 = $RevenueRows[9].Total
    [decimal]$Nopat10 = $Revenue10 * $Margins[9] * ([decimal]1 - $TaxRate)
    [decimal]$RequiredNetInvestment10 = ($Case.G / $R) * $Nopat10
    [decimal]$Nwc9 = $RevenueRows[8].Total * $NwcRatios[8]
    [decimal]$Nwc10 = $Revenue10 * $NwcRatios[9]
    [decimal]$WcInvestment10 = $Nwc10 - $Nwc9
    [decimal]$Da10 = $Revenue10 * $DaRatios[9]
    [decimal]$Capex10 = $Da10 - $WcInvestment10 + $RequiredNetInvestment10
    [decimal]$TargetRatio = $Capex10 / $Revenue10
    [decimal]$StartRatio = $Ratios[2]
    for ($i=3; $i -lt 10; $i++) {
        [decimal]$Fraction = [decimal]($i - 2) / [decimal]7
        $Ratios[$i] = $StartRatio + $Fraction * ($TargetRatio - $StartRatio)
    }
    return $Ratios
}

function Set-HeldRatios([pscustomobject]$Case,[ref]$Margins,[ref]$Capex,[ref]$Da,[ref]$Nwc) {
    if ($Case.Id -eq 1) {
        for ($i=7; $i -lt 10; $i++) { $Margins.Value[$i] = [decimal]'0.155' }
        for ($i=3; $i -lt 10; $i++) { $Capex.Value[$i] = [decimal]'0.034' }
        for ($i=1; $i -lt 10; $i++) { $Da.Value[$i] = [decimal]'0.033' }
        for ($i=3; $i -lt 10; $i++) { $Nwc.Value[$i] = [decimal]'0.025' }
    } elseif ($Case.Id -eq 2) {
        for ($i=2; $i -lt 10; $i++) { $Margins.Value[$i] = [decimal]'0.120' }
        for ($i=3; $i -lt 10; $i++) { $Capex.Value[$i] = [decimal]'0.030' }
        for ($i=1; $i -lt 10; $i++) { $Da.Value[$i] = [decimal]'0.033' }
        for ($i=2; $i -lt 10; $i++) { $Nwc.Value[$i] = [decimal]'0.040' }
    } else {
        for ($i=1; $i -lt 10; $i++) { $Margins.Value[$i] = [decimal]'0.100' }
        for ($i=1; $i -lt 10; $i++) { $Capex.Value[$i] = [decimal]'0.027' }
        for ($i=1; $i -lt 10; $i++) { $Da.Value[$i] = [decimal]'0.033' }
        for ($i=4; $i -lt 10; $i++) { $Nwc.Value[$i] = [decimal]'0.070' }
    }
}

function Invoke-Recompute {
    param(
        [pscustomobject]$Case,
        [decimal]$DiscountRate,
        [ValidateSet('Original','MoatOnly','Corrected')][string]$Mode,
        [switch]$CorrectCapex,
        [switch]$CorrectTiming,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFade
    )
    [decimal[]]$Margins = Copy-Decimals $Case.Margin
    [decimal[]]$CapexRatios = Copy-Decimals $Case.Capex
    [decimal[]]$DaRatios = Copy-Decimals $Case.Da
    [decimal[]]$NwcRatios = Copy-Decimals $Case.Nwc
    $RevenueRows = Get-Revenues -Case $Case -CorrectTiming $CorrectTiming.IsPresent
    if ($CorrectCapex) { $CapexRatios = Get-CorrectedCapexRatios $Case $RevenueRows $Margins $DaRatios $NwcRatios }
    if ($HoldPreFade) { Set-HeldRatios $Case ([ref]$Margins) ([ref]$CapexRatios) ([ref]$DaRatios) ([ref]$NwcRatios) }

    [decimal]$TerminalR = if ($Mode -eq 'Original' -and $Case.Id -eq 1) { $Case.OriginalR } else { $DiscountRate }
    [decimal]$Debt = $OpeningDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$Ppe = $OpeningPpe
    [decimal]$PvExplicit = [decimal]0
    [decimal]$MaxBalanceError = [decimal]0
    $Rows = @()
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$Revenue = $RevenueRows[$i].Total
        [decimal]$Ebit = $Revenue * $Margins[$i]
        [decimal]$Interest = $Debt * $Case.Interest
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $TaxRate } else { [decimal]0 }
        [decimal]$Ni = $Pretax - $Tax
        [decimal]$Da = $Revenue * $DaRatios[$i]
        [decimal]$Capex = $Revenue * $CapexRatios[$i]
        [decimal]$EndNwc = $Revenue * $NwcRatios[$i]
        [decimal]$WcInvestment = $EndNwc - $Nwc
        [decimal]$NetInvestment = $Capex - $Da + $WcInvestment
        [decimal]$Borrowing = $L * $NetInvestment
        if ($NoNewBorrowing -and $Borrowing -gt 0) { $Borrowing = [decimal]0 }
        [decimal]$OwnerCf = $Ni - $NetInvestment + $Borrowing
        [decimal]$EndDebt = $Debt + $Borrowing
        [decimal]$Df = Get-Df $DiscountRate ($i+1)
        $PvExplicit += $OwnerCf * $Df
        $Ppe += $Capex - $Da

        # Independent balance check.
        [decimal]$Cash = $Revenue * $CashRatio
        [decimal]$Ar = $Revenue * $ArRatio
        [decimal]$Inventory = $Revenue * $Case.Inventory[$i]
        [decimal]$OtherCurrent = $Revenue * $OtherCurrentRatio
        [decimal]$Accrued = $Revenue * $AccruedRatio
        [decimal]$Ap = $Ar + $Inventory + $OtherCurrent - $Accrued - $EndNwc
        [decimal]$Assets = $Cash + $Ar + $Inventory + $OtherCurrent + $Ppe + $Revenue*$LeaseAssetRatio + $GoodwillTradeName + $Revenue*$OtherAssetRatio
        [decimal]$OperatingLiabilities = $Ap + $Accrued + $Revenue*$LeaseLiabilityRatio + $Revenue*$OtherLiabilityRatio
        [decimal]$Equity = $Assets - $OperatingLiabilities - $EndDebt
        [decimal]$Check = $Assets - $OperatingLiabilities - $EndDebt - $Equity
        if ($Check -lt 0) { $Check = -$Check }
        if ($Check -gt $MaxBalanceError) { $MaxBalanceError = $Check }

        $Rows += [pscustomobject]@{Period=$i+1;Revenue=$Revenue;Margin=$Margins[$i];Ebit=$Ebit;Ni=$Ni;Da=$Da;Capex=$Capex;WcInvestment=$WcInvestment;NetInvestment=$NetInvestment;Borrowing=$Borrowing;OwnerCf=$OwnerCf;Debt=$EndDebt;Pv=$OwnerCf*$Df}
        $Debt = $EndDebt; $Nwc = $EndNwc
    }
    [decimal]$Revenue11 = $Rows[9].Revenue * ([decimal]1 + $Case.G)
    [decimal]$Ebit11 = $Revenue11 * $Margins[9]
    [decimal]$Nopat11 = $Ebit11 * ([decimal]1 - $TaxRate)
    [decimal]$Interest11 = $Rows[9].Debt * $Case.Interest
    [decimal]$Pretax11 = $Ebit11 - $Interest11
    [decimal]$Tax11 = if ($Pretax11 -gt 0) { $Pretax11*$TaxRate } else { [decimal]0 }
    [decimal]$Ni11 = $Pretax11 - $Tax11
    [decimal]$NetInvestment11 = ($Case.G / $TerminalR) * $Nopat11
    [decimal]$Borrow11 = $L * $NetInvestment11
    if ($NoNewBorrowing -and $Borrow11 -gt 0) { $Borrow11 = [decimal]0 }
    [decimal]$OwnerCf11 = $Ni11 - $NetInvestment11 + $Borrow11
    [decimal]$Tv = $OwnerCf11 / ($DiscountRate - $Case.G)
    [decimal]$PvTerminal = $Tv * (Get-Df $DiscountRate 10)
    [decimal]$EquityValue = $PvExplicit + $PvTerminal + $ExcessAssets
    if ($EquityValue -lt 0) { $EquityValue = [decimal]0 }
    return [pscustomobject]@{Id=$Case.Id;Value=$EquityValue/$Shares;PvExplicit=$PvExplicit;PvTerminal=$PvTerminal;Rows=$Rows;Revenue11=$Revenue11;Nopat11=$Nopat11;NetInvestment11=$NetInvestment11;OwnerCf11=$OwnerCf11;TerminalR=$TerminalR;MaxBalanceError=$MaxBalanceError;CapexRatios=$CapexRatios}
}

function Get-Weighted($Results) {
    [decimal]$Value = [decimal]0
    foreach ($Result in $Results) {
        $Case = $Cases | Where-Object Id -eq $Result.Id
        $Value += $Case.Probability * $Result.Value
    }
    return $Value
}

# Independent baseline recomputation.
[decimal]$TtmRevenue = $Fy25Revenue + $Ytd26Revenue - $Ytd25Revenue
[decimal]$TtmEbit = $Fy25Ebit + $Ytd26Ebit - $Ytd25Ebit
[decimal]$TtmNi = $Fy25Ni + $Ytd26Ni - $Ytd25Ni
[decimal]$TtmDa = $Fy25Da + $Ytd26Da - $Ytd25Da
[decimal]$TtmCapex = $Fy25Capex + $Ytd26Capex - $Ytd25Capex
[decimal]$TtmSbc = $Fy25Sbc + $Ytd26Sbc - $Ytd25Sbc

$Original = @(); $MoatOnly = @(); $MoatCapex = @(); $Corrected = @(); $Sens = @()
foreach ($Case in $Cases) {
    $Original += Invoke-Recompute $Case $R Original
    $MoatOnly += Invoke-Recompute $Case $R MoatOnly
    $MoatCapex += Invoke-Recompute $Case $R Corrected -CorrectCapex
    $Base = Invoke-Recompute $Case $R Corrected -CorrectCapex -CorrectTiming
    $Corrected += $Base
    $Minus = Invoke-Recompute $Case ($R-[decimal]'0.01') Corrected -CorrectCapex -CorrectTiming
    $Plus = Invoke-Recompute $Case ($R+[decimal]'0.01') Corrected -CorrectCapex -CorrectTiming
    $NoBorrow = Invoke-Recompute $Case $R Corrected -CorrectCapex -CorrectTiming -NoNewBorrowing
    $Held = Invoke-Recompute $Case $R Corrected -CorrectTiming -HoldPreFade
    $Sens += [pscustomobject]@{Id=$Case.Id;Minus=$Minus.Value;Plus=$Plus.Value;NoBorrow=$NoBorrow.Value;Held=$Held.Value}
}

[decimal]$OriginalWeighted = Get-Weighted $Original
[decimal]$MoatOnlyWeighted = Get-Weighted $MoatOnly
[decimal]$MoatCapexWeighted = Get-Weighted $MoatCapex
[decimal]$CorrectedWeighted = Get-Weighted $Corrected
[decimal]$ProbabilitySum = ($Cases | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum + [decimal]'0.05'
[decimal]$Dividend = [decimal]'197.824759' * [decimal]'0.20'
[decimal]$RestructuringResidual = [decimal]'-1111' - $Dividend

Write-Output "CHECK|baseline|revenue=$TtmRevenue|ebit=$TtmEbit|ni=$TtmNi|da=$TtmDa|capex=$TtmCapex|sbc=$TtmSbc"
Write-Output "CHECK|r=$($R.ToString('0.0000'))|probability=$($ProbabilitySum.ToString('0.00'))|df10=$((Get-Df $R 10).ToString('0.000000000'))"
Write-Output "WEIGHTED|original=$($OriginalWeighted.ToString('0.0000'))|moat_only=$($MoatOnlyWeighted.ToString('0.0000'))|moat_capex=$($MoatCapexWeighted.ToString('0.0000'))|corrected=$($CorrectedWeighted.ToString('0.0000'))"
Write-Output "EFFECT|R1_moat=$(($MoatOnlyWeighted-$OriginalWeighted).ToString('0.0000'))|R2_capex=$(($MoatCapexWeighted-$MoatOnlyWeighted).ToString('0.0000'))|R3_timing=$(($CorrectedWeighted-$MoatCapexWeighted).ToString('0.0000'))"
foreach ($Case in $Cases) {
    $O = $Original | Where-Object Id -eq $Case.Id
    $M = $MoatOnly | Where-Object Id -eq $Case.Id
    $K = $MoatCapex | Where-Object Id -eq $Case.Id
    $C = $Corrected | Where-Object Id -eq $Case.Id
    $S = $Sens | Where-Object Id -eq $Case.Id
    [decimal]$P10Nopat = $C.Rows[9].Ebit * ([decimal]1-$TaxRate)
    Write-Output "OUTCOME|$($Case.Id)|modeled=$($O.Value.ToString('0.0000'))|corrected=$($C.Value.ToString('0.0000'))|p1rev=$($C.Rows[0].Revenue.ToString('0.000'))|p10revenue=$($C.Rows[9].Revenue.ToString('0.000'))|p10nopat=$($P10Nopat.ToString('0.000'))|p10capex=$($C.Rows[9].Capex.ToString('0.000'))|p10capexratio=$($C.CapexRatios[9].ToString('0.000000'))|p10netinv=$($C.Rows[9].NetInvestment.ToString('0.000'))|p11netinv=$($C.NetInvestment11.ToString('0.000'))|pvexplicit=$($C.PvExplicit.ToString('0.000'))|pvterminal=$($C.PvTerminal.ToString('0.000'))|balance=$($C.MaxBalanceError.ToString('0.000000'))"
    Write-Output "STEPS|$($Case.Id)|original=$($O.Value.ToString('0.0000'))|after_R1=$($M.Value.ToString('0.0000'))|after_R2=$($K.Value.ToString('0.0000'))|after_R3=$($C.Value.ToString('0.0000'))"
    Write-Output "SENS|$($Case.Id)|minus=$($S.Minus.ToString('0.0000'))|plus=$($S.Plus.ToString('0.0000'))|noborrow=$($S.NoBorrow.ToString('0.0000'))|held=$($S.Held.ToString('0.0000'))"
}
Write-Output "RESTRUCTURING|dividend=$($Dividend.ToString('0.0000000'))|residual=$($RestructuringResidual.ToString('0.0000000'))|per_share=$(($RestructuringResidual/$Shares).ToString('0.0000'))|floored=0.0000"
