# Micron (MU) probability-outcome owner-cash-flow valuation
# All monetary amounts are USD millions; shares are millions.
# Inputs are deliberately collected at the top so later stages can alter and rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Valuation constants
[decimal]$Treasury10Y = [decimal]0.0492              # U.S. Treasury, 2026-11-23 nominal 10-year par yield
[decimal]$EquityRiskPremium = [decimal]0.0441        # Damodaran, 2026-11-01 TTM adjusted-payout ERP
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = [decimal]0.0400
[decimal]$DilutedShares = [decimal]1150

# September 3, 2026 balance-sheet inputs
[decimal]$CashAndMarketableInvestments = [decimal]73453
[decimal]$MinimumOperatingCash = [decimal]12000
[decimal]$RefundableCustomerDepositCash = [decimal]12747
[decimal]$ExcessAssets = $CashAndMarketableInvestments - $MinimumOperatingCash - $RefundableCustomerDepositCash
[decimal]$OpeningDebt = [decimal]5179                 # Notes plus finance leases; operating leases excluded
[decimal]$BookEquity = [decimal]138378
[decimal]$InvestedCapital = $BookEquity + $OpeningDebt - $ExcessAssets
[decimal]$DebtShare = $OpeningDebt / $InvestedCapital

# Opening operating balance sheet. Marketable investments and excess cash are outside operations.
[decimal]$OpeningReceivables = [decimal]36197
[decimal]$OpeningInventory = [decimal]10372
[decimal]$OpeningOtherCurrentAssets = [decimal]1067
[decimal]$OpeningPPandE = [decimal]63310
[decimal]$OpeningGoodwill = [decimal]1150
[decimal]$OpeningOtherNoncurrentAssets = [decimal]10339
[decimal]$OpeningAPAccrued = [decimal]22605
[decimal]$OpeningOtherCurrentLiabilities = [decimal]4386
[decimal]$OpeningCustomerContractLiabilities = [decimal]12895
[decimal]$OpeningOtherNoncurrentLiabilities = [decimal]12445 # unearned incentives 786 + other noncurrent 11,659
[decimal]$OpeningNWC = $OpeningReceivables + $OpeningInventory + $OpeningOtherCurrentAssets - $OpeningAPAccrued - $OpeningOtherCurrentLiabilities - $OpeningCustomerContractLiabilities

# Constant balance-sheet/model conventions
[decimal]$Goodwill = [decimal]1150
[decimal]$OtherNoncurrentAssetRatio = [decimal]0.040
[decimal]$OtherNoncurrentLiabilityRatio = [decimal]0.040
[decimal]$SBCExpenseRatio = [decimal]0.010            # already included in operating margin; never added back
[decimal]$FY2026TaxRate = [decimal]0.148
[decimal]$FY2026OperatingIncome = [decimal]99340
[decimal]$FY2025InvestedCapital = [decimal]68742      # equity 54,165 + debt 14,577; no cash above $12bn reserve
[decimal]$FY2026ROIC = ($FY2026OperatingIncome * ([decimal]1 - $FY2026TaxRate)) / (($FY2025InvestedCapital + $InvestedCapital) / [decimal]2)

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }

# Scenario inputs. P1 ends 2027-11-24. P1 revenue is built from the 2026-12 quarter guide and
# the following three quarters, not by growing the FY2026 annual total. Growth arrays are P2-P10.
$Scenarios = @(
    [ordered]@{
        Id='A'; Name='Architectural memory'; Probability=[decimal]0.25
        P1=@([decimal]92000,[decimal]88000,[decimal]60000,[decimal]30000,[decimal]0)
        Growth=@(
            @((D '.18'),(D '.20'),(D '.05'),(D '.06'),[decimal]0),
            @((D '.16'),(D '.18'),(D '.04'),(D '.05'),[decimal]0),
            @((D '.12'),(D '.14'),(D '.03'),(D '.05'),[decimal]0),
            @((D '.10'),(D '.11'),(D '.03'),(D '.045'),[decimal]0),
            @((D '.08'),(D '.09'),(D '.03'),(D '.04'),[decimal]0),
            @((D '.07'),(D '.075'),(D '.035'),(D '.04'),[decimal]0),
            @((D '.06'),(D '.065'),(D '.035'),(D '.04'),[decimal]0),
            @((D '.055'),(D '.055'),(D '.04'),(D '.04'),[decimal]0),
            @((D '.05'),(D '.05'),(D '.04'),(D '.04'),[decimal]0)
        )
        OpMargin=@((D '.76'),(D '.70'),(D '.60'),(D '.50'),(D '.44'),(D '.40'),(D '.37'),(D '.35'),(D '.33'),(D '.32'))
        CapexRatio=@((D '.23'),(D '.22'),(D '.19'),(D '.17'),(D '.15'),(D '.14'),(D '.13'),(D '.12'),(D '.115'),(D '.11'))
        DARatio=@((D '.05'),(D '.055'),(D '.06'),(D '.065'),(D '.07'),(D '.075'),(D '.08'),(D '.085'),(D '.09'),(D '.095'))
        OtherReinvestRatio=@((D '.004'),(D '.004'),(D '.0035'),(D '.003'),(D '.003'),(D '.0025'),(D '.0025'),(D '.002'),(D '.002'),(D '.002'))
        TaxRate=@((D '.15'),(D '.16'),(D '.17'),(D '.18'),(D '.19'),(D '.20'),(D '.205'),(D '.21'),(D '.21'),(D '.21'))
        ARRatio=@((D '.16'),(D '.155'),(D '.15'),(D '.145'),(D '.14'),(D '.135'),(D '.13'),(D '.13'),(D '.13'),(D '.13'))
        InventoryRatio=@((D '.05'),(D '.052'),(D '.055'),(D '.058'),(D '.06'),(D '.062'),(D '.065'),(D '.067'),(D '.069'),(D '.07'))
        OCARatio=@((D '.01'),(D '.011'),(D '.012'),(D '.013'),(D '.014'),(D '.015'),(D '.016'),(D '.018'),(D '.019'),(D '.02'))
        APRatio=@((D '.10'),(D '.098'),(D '.096'),(D '.094'),(D '.092'),(D '.09'),(D '.09'),(D '.09'),(D '.09'),(D '.09'))
        OCLRatio=@((D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'))
        CustomerDepositRatio=@((D '.05'),(D '.05'),(D '.045'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.022'),(D '.02'),(D '.02'))
        InterestRate=(D '.06'); ReturnOnNewCapital=(D '.18'); HasTerminalMoat=$true
    },
    [ordered]@{
        Id='B'; Name='Contracted oligopoly'; Probability=[decimal]0.40
        P1=@([decimal]84000,[decimal]78000,[decimal]63000,[decimal]30000,[decimal]0)
        Growth=@(
            @((D '.12'),(D '.14'),(D '.03'),(D '.04'),[decimal]0),
            @((D '.08'),(D '.10'),(D '-.03'),(D '.02'),[decimal]0),
            @((D '.06'),(D '.07'),(D '.02'),(D '.03'),[decimal]0),
            @((D '.05'),(D '.055'),(D '.03'),(D '.035'),[decimal]0),
            @((D '.045'),(D '.045'),(D '.035'),(D '.04'),[decimal]0),
            @((D '.04'),(D '.04'),(D '.04'),(D '.04'),[decimal]0),
            @((D '.04'),(D '.04'),(D '.04'),(D '.04'),[decimal]0),
            @((D '.04'),(D '.04'),(D '.04'),(D '.04'),[decimal]0),
            @((D '.04'),(D '.04'),(D '.04'),(D '.04'),[decimal]0)
        )
        OpMargin=@((D '.73'),(D '.60'),(D '.45'),(D '.36'),(D '.31'),(D '.29'),(D '.28'),(D '.27'),(D '.26'),(D '.25'))
        CapexRatio=@((D '.235'),(D '.20'),(D '.16'),(D '.14'),(D '.12'),(D '.11'),(D '.105'),(D '.10'),(D '.10'),(D '.10'))
        DARatio=@((D '.055'),(D '.065'),(D '.075'),(D '.08'),(D '.085'),(D '.09'),(D '.09'),(D '.09'),(D '.09'),(D '.09'))
        OtherReinvestRatio=@((D '.004'),(D '.0035'),(D '.003'),(D '.003'),(D '.0025'),(D '.0025'),(D '.002'),(D '.002'),(D '.002'),(D '.002'))
        TaxRate=@((D '.15'),(D '.16'),(D '.17'),(D '.18'),(D '.19'),(D '.20'),(D '.205'),(D '.21'),(D '.21'),(D '.21'))
        ARRatio=@((D '.16'),(D '.155'),(D '.15'),(D '.145'),(D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.14'))
        InventoryRatio=@((D '.05'),(D '.055'),(D '.06'),(D '.065'),(D '.07'),(D '.075'),(D '.08'),(D '.08'),(D '.08'),(D '.08'))
        OCARatio=@((D '.01'),(D '.011'),(D '.012'),(D '.014'),(D '.016'),(D '.018'),(D '.02'),(D '.02'),(D '.02'),(D '.02'))
        APRatio=@((D '.10'),(D '.098'),(D '.096'),(D '.094'),(D '.092'),(D '.09'),(D '.09'),(D '.09'),(D '.09'),(D '.09'))
        OCLRatio=@((D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'))
        CustomerDepositRatio=@((D '.05'),(D '.05'),(D '.04'),(D '.03'),(D '.025'),(D '.02'),(D '.015'),(D '.012'),(D '.01'),(D '.01'))
        InterestRate=(D '.065'); ReturnOnNewCapital=(D '.125'); HasTerminalMoat=$true
    },
    [ordered]@{
        Id='C'; Name='Commodity reset'; Probability=[decimal]0.25
        P1=@([decimal]70000,[decimal]62000,[decimal]60000,[decimal]28000,[decimal]0)
        Growth=@(
            @((D '-.30'),(D '-.35'),(D '-.22'),(D '-.15'),[decimal]0),
            @((D '-.15'),(D '-.20'),(D '-.10'),(D '-.08'),[decimal]0),
            @((D '.08'),(D '.10'),(D '.06'),(D '.05'),[decimal]0),
            @((D '.10'),(D '.12'),(D '.08'),(D '.06'),[decimal]0),
            @((D '.08'),(D '.08'),(D '.06'),(D '.05'),[decimal]0),
            @((D '.06'),(D '.06'),(D '.05'),(D '.05'),[decimal]0),
            @((D '.05'),(D '.05'),(D '.045'),(D '.045'),[decimal]0),
            @((D '.045'),(D '.045'),(D '.04'),(D '.04'),[decimal]0),
            @((D '.04'),(D '.04'),(D '.04'),(D '.04'),[decimal]0)
        )
        OpMargin=@((D '.55'),(D '.10'),(D '-.08'),(D '.08'),(D '.16'),(D '.20'),(D '.21'),(D '.20'),(D '.19'),(D '.18'))
        CapexRatio=@((D '.25'),(D '.18'),(D '.12'),(D '.10'),(D '.09'),(D '.09'),(D '.09'),(D '.09'),(D '.09'),(D '.09'))
        DARatio=@((D '.06'),(D '.10'),(D '.14'),(D '.13'),(D '.11'),(D '.10'),(D '.09'),(D '.085'),(D '.085'),(D '.085'))
        OtherReinvestRatio=@((D '.004'),(D '.003'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'))
        TaxRate=@((D '.16'),(D '.17'),(D '.18'),(D '.19'),(D '.20'),(D '.21'),(D '.21'),(D '.21'),(D '.21'),(D '.21'))
        ARRatio=@((D '.16'),(D '.15'),(D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.14'))
        InventoryRatio=@((D '.055'),(D '.08'),(D '.10'),(D '.10'),(D '.095'),(D '.09'),(D '.09'),(D '.09'),(D '.09'),(D '.09'))
        OCARatio=@((D '.01'),(D '.015'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'))
        APRatio=@((D '.10'),(D '.09'),(D '.08'),(D '.08'),(D '.08'),(D '.08'),(D '.08'),(D '.08'),(D '.08'),(D '.08'))
        OCLRatio=@((D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'))
        CustomerDepositRatio=@((D '.05'),(D '.03'),(D '.01'),[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        InterestRate=(D '.075'); ReturnOnNewCapital=$DiscountRate; HasTerminalMoat=$false
    },
    [ordered]@{
        Id='D'; Name='Execution displacement'; Probability=[decimal]0.08
        P1=@([decimal]72000,[decimal]65000,[decimal]60000,[decimal]28000,[decimal]0)
        Growth=@(
            @((D '-.10'),(D '-.15'),(D '.05'),(D '.03'),[decimal]0),
            @((D '-.05'),(D '-.08'),(D '.03'),(D '.03'),[decimal]0),
            @([decimal]0,(D '.02'),(D '.03'),(D '.03'),[decimal]0),
            @((D '.04'),(D '.05'),(D '.03'),(D '.03'),[decimal]0),
            @((D '.05'),(D '.05'),(D '.035'),(D '.035'),[decimal]0),
            @((D '.05'),(D '.05'),(D '.04'),(D '.04'),[decimal]0),
            @((D '.045'),(D '.045'),(D '.04'),(D '.04'),[decimal]0),
            @((D '.04'),(D '.04'),(D '.04'),(D '.04'),[decimal]0),
            @((D '.04'),(D '.04'),(D '.04'),(D '.04'),[decimal]0)
        )
        OpMargin=@((D '.55'),(D '.30'),(D '.18'),(D '.17'),(D '.18'),(D '.19'),(D '.20'),(D '.20'),(D '.20'),(D '.20'))
        CapexRatio=@((D '.27'),(D '.23'),(D '.18'),(D '.15'),(D '.13'),(D '.12'),(D '.11'),(D '.10'),(D '.10'),(D '.10'))
        DARatio=@((D '.06'),(D '.08'),(D '.10'),(D '.11'),(D '.11'),(D '.105'),(D '.10'),(D '.095'),(D '.095'),(D '.095'))
        OtherReinvestRatio=@((D '.005'),(D '.005'),(D '.004'),(D '.004'),(D '.003'),(D '.003'),(D '.0025'),(D '.002'),(D '.002'),(D '.002'))
        TaxRate=@((D '.16'),(D '.17'),(D '.18'),(D '.19'),(D '.20'),(D '.21'),(D '.21'),(D '.21'),(D '.21'),(D '.21'))
        ARRatio=@((D '.16'),(D '.16'),(D '.15'),(D '.15'),(D '.15'),(D '.145'),(D '.14'),(D '.14'),(D '.14'),(D '.14'))
        InventoryRatio=@((D '.055'),(D '.07'),(D '.09'),(D '.10'),(D '.10'),(D '.095'),(D '.09'),(D '.09'),(D '.09'),(D '.09'))
        OCARatio=@((D '.01'),(D '.015'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'))
        APRatio=@((D '.10'),(D '.095'),(D '.09'),(D '.085'),(D '.08'),(D '.08'),(D '.08'),(D '.08'),(D '.08'),(D '.08'))
        OCLRatio=@((D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'))
        CustomerDepositRatio=@((D '.05'),(D '.04'),(D '.025'),(D '.015'),(D '.01'),[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        InterestRate=(D '.08'); ReturnOnNewCapital=$DiscountRate; HasTerminalMoat=$false
    }
)

function Invoke-Model {
    param(
        [Parameter(Mandatory=$true)]$Scenario,
        [decimal]$Rate = $DiscountRate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    $Rows = @()
    [decimal[]]$PriorSegments = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
    [decimal]$PriorDebt = $OpeningDebt
    [decimal]$PriorNWC = $OpeningNWC
    [decimal]$PriorPPandE = $OpeningPPandE
    [decimal]$NOL = [decimal]0
    [decimal]$DiscountFactor = [decimal]1
    [decimal]$PVExplicit = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        [decimal[]]$Segments = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        if ($i -eq 0) {
            for ($s = 0; $s -lt 5; $s++) { $Segments[$s] = [decimal]$Scenario.P1[$s] }
        } else {
            for ($s = 0; $s -lt 5; $s++) { $Segments[$s] = $PriorSegments[$s] * ([decimal]1 + [decimal]$Scenario.Growth[$i-1][$s]) }
        }
        [decimal]$Revenue = ($Segments | Measure-Object -Sum).Sum
        $ratioIndex = if ($HoldPreFadeRatios -and $i -gt 2) { 2 } else { $i }
        [decimal]$OpMargin = $Scenario.OpMargin[$ratioIndex]
        [decimal]$CapexRatio = $Scenario.CapexRatio[$ratioIndex]
        [decimal]$DARatio = $Scenario.DARatio[$ratioIndex]
        [decimal]$ARRatio = $Scenario.ARRatio[$ratioIndex]
        [decimal]$InventoryRatio = $Scenario.InventoryRatio[$ratioIndex]
        [decimal]$OCARatio = $Scenario.OCARatio[$ratioIndex]
        [decimal]$APRatio = $Scenario.APRatio[$ratioIndex]
        [decimal]$OCLRatio = $Scenario.OCLRatio[$ratioIndex]
        [decimal]$CustomerDepositRatio = $Scenario.CustomerDepositRatio[$ratioIndex]

        [decimal]$OperatingIncome = $Revenue * $OpMargin
        [decimal]$SBCExpense = $Revenue * $SBCExpenseRatio
        [decimal]$DA = $Revenue * $DARatio
        [decimal]$Capex = $Revenue * $CapexRatio
        [decimal]$OtherReinvestment = $Revenue * [decimal]$Scenario.OtherReinvestRatio[$i]

        [decimal]$Receivables = $Revenue * $ARRatio
        [decimal]$Inventory = $Revenue * $InventoryRatio
        [decimal]$OtherCurrentAssets = $Revenue * $OCARatio
        [decimal]$APAccrued = $Revenue * $APRatio
        [decimal]$OtherCurrentLiabilities = $Revenue * $OCLRatio
        [decimal]$CustomerDeposits = $Revenue * $CustomerDepositRatio
        [decimal]$NWC = $Receivables + $Inventory + $OtherCurrentAssets - $APAccrued - $OtherCurrentLiabilities - $CustomerDeposits
        [decimal]$WorkingCapitalInvestment = $NWC - $PriorNWC
        [decimal]$NetInvestment = $Capex - $DA + $WorkingCapitalInvestment + $OtherReinvestment
        [decimal]$Borrowing = if ($NoNewBorrowing) { [decimal]0 } else { $DebtShare * $NetInvestment }
        if (($PriorDebt + $Borrowing) -lt [decimal]0) { $Borrowing = -$PriorDebt }

        [decimal]$Interest = $PriorDebt * [decimal]$Scenario.InterestRate
        [decimal]$PretaxIncome = $OperatingIncome - $Interest
        [decimal]$TaxableIncome = [decimal]0
        if ($PretaxIncome -lt [decimal]0) {
            $NOL += -$PretaxIncome
        } else {
            [decimal]$NOLUsed = if ($NOL -lt $PretaxIncome) { $NOL } else { $PretaxIncome }
            $NOL -= $NOLUsed
            $TaxableIncome = $PretaxIncome - $NOLUsed
        }
        [decimal]$Taxes = $TaxableIncome * [decimal]$Scenario.TaxRate[$i]
        [decimal]$NetIncome = $PretaxIncome - $Taxes
        [decimal]$OwnerCashFlow = $NetIncome + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $Borrowing
        [decimal]$EndDebt = $PriorDebt + $Borrowing
        [decimal]$EndPPandE = $PriorPPandE + $Capex - $DA

        # Operating balance sheet and owner-capital plug. Finance leases are in debt;
        # operating leases, incentives, pension/other operating obligations are in operating liabilities.
        [decimal]$OtherNoncurrentAssets = $Revenue * $OtherNoncurrentAssetRatio
        [decimal]$OtherNoncurrentLiabilities = $Revenue * $OtherNoncurrentLiabilityRatio
        [decimal]$OperatingAssets = $MinimumOperatingCash + $Receivables + $Inventory + $OtherCurrentAssets + $EndPPandE + $Goodwill + $OtherNoncurrentAssets
        [decimal]$OperatingLiabilities = $APAccrued + $OtherCurrentLiabilities + $CustomerDeposits + $OtherNoncurrentLiabilities
        [decimal]$OwnerCapital = $OperatingAssets - $OperatingLiabilities - $EndDebt
        [decimal]$BalanceCheck = $OperatingAssets - $OperatingLiabilities - $EndDebt - $OwnerCapital

        $DiscountFactor = $DiscountFactor / ([decimal]1 + $Rate)
        [decimal]$PV = $OwnerCashFlow * $DiscountFactor
        $PVExplicit += $PV
        [decimal]$Growth = if ($i -eq 0) { ($Revenue / [decimal]216916) - [decimal]1 } else { ($Revenue / (($PriorSegments | Measure-Object -Sum).Sum)) - [decimal]1 }

        $Rows += [pscustomobject]@{
            Period=$i+1; EndDate=(Get-Date '2027-11-24').AddYears($i).ToString('yyyy-MM-dd')
            CMBU=$Segments[0]; CDBU=$Segments[1]; MCBU=$Segments[2]; AEBU=$Segments[3]; Other=$Segments[4]
            Revenue=$Revenue; Growth=$Growth; OpMargin=$OpMargin; OperatingIncome=$OperatingIncome; SBC=$SBCExpense
            DA=$DA; Capex=$Capex; WCInvestment=$WorkingCapitalInvestment; OtherReinvestment=$OtherReinvestment
            OpeningDebt=$PriorDebt; Interest=$Interest; Taxes=$Taxes; NetIncome=$NetIncome; Borrowing=$Borrowing
            OwnerCashFlow=$OwnerCashFlow; EndDebt=$EndDebt; NOL=$NOL; NWC=$NWC; EndPPandE=$EndPPandE
            OperatingAssets=$OperatingAssets; OperatingLiabilities=$OperatingLiabilities; OwnerCapital=$OwnerCapital
            BalanceCheck=$BalanceCheck; DiscountFactor=$DiscountFactor; PV=$PV
        }
        $PriorSegments = $Segments
        $PriorDebt = $EndDebt
        $PriorNWC = $NWC
        $PriorPPandE = $EndPPandE
    }

    $last = $Rows[-1]
    [decimal]$TerminalR = if ($Scenario.HasTerminalMoat) { [decimal]$Scenario.ReturnOnNewCapital } else { $Rate }
    [decimal]$P11Revenue = $last.Revenue * ([decimal]1 + $TerminalGrowth)
    [decimal]$P11OperatingIncome = $P11Revenue * $last.OpMargin
    [decimal]$P11NOPAT = $P11OperatingIncome * ([decimal]1 - [decimal]$Scenario.TaxRate[9])
    [decimal]$P11Interest = $last.EndDebt * [decimal]$Scenario.InterestRate
    [decimal]$P11Pretax = $P11OperatingIncome - $P11Interest
    [decimal]$PositiveP11Pretax = if ($P11Pretax -gt [decimal]0) { $P11Pretax } else { [decimal]0 }
    [decimal]$P11Taxes = $PositiveP11Pretax * [decimal]$Scenario.TaxRate[9]
    [decimal]$P11NetIncome = $P11Pretax - $P11Taxes
    [decimal]$P11NetInvestment = ($TerminalGrowth / $TerminalR) * $P11NOPAT
    [decimal]$P11Borrowing = if ($NoNewBorrowing) { [decimal]0 } else { $DebtShare * $P11NetInvestment }
    [decimal]$P11OwnerCashFlow = $P11NetIncome - $P11NetInvestment + $P11Borrowing
    [decimal]$TerminalValue = $P11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PVTerminal = $TerminalValue * $last.DiscountFactor
    [decimal]$OperatingEquityValue = $PVExplicit + $PVTerminal
    [decimal]$UnflooredEquityValue = $OperatingEquityValue + $ExcessAssets
    [decimal]$FlooredEquityValue = if ($UnflooredEquityValue -gt [decimal]0) { $UnflooredEquityValue } else { [decimal]0 }
    [decimal]$PerShare = $FlooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$Rows; Rate=$Rate; NoNewBorrowing=$NoNewBorrowing; HoldPreFadeRatios=$HoldPreFadeRatios
        TerminalR=$TerminalR; P11Revenue=$P11Revenue; P11OperatingIncome=$P11OperatingIncome; P11NOPAT=$P11NOPAT
        P11NetIncome=$P11NetIncome; P11NetInvestment=$P11NetInvestment; P11Borrowing=$P11Borrowing
        P11OwnerCashFlow=$P11OwnerCashFlow; TerminalValue=$TerminalValue; PVExplicit=$PVExplicit; PVTerminal=$PVTerminal
        OperatingEquityValue=$OperatingEquityValue; UnflooredEquityValue=$UnflooredEquityValue
        FlooredEquityValue=$FlooredEquityValue; PerShare=$PerShare
    }
}

# Required small known calculation: $100 discounted two years at 10%, using repeated division.
[decimal]$KnownDF = [decimal]1
$KnownDF = $KnownDF / [decimal]1.10
$KnownDF = $KnownDF / [decimal]1.10
[decimal]$KnownPV = [decimal]100 * $KnownDF
[decimal]$KnownDifference = $KnownPV - [decimal]::Parse('82.64462809917355371900826446', [Globalization.CultureInfo]::InvariantCulture)
if ($KnownDifference -lt [decimal]0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]0.0000000000000000000001) {
    throw 'Repeated-multiplication discount check failed.'
}

$BaseResults = @()
$SensitivityResults = @()
foreach ($Scenario in $Scenarios) {
    $Base = Invoke-Model -Scenario $Scenario -Rate $DiscountRate
    $BaseResults += $Base
    $SensitivityResults += [pscustomobject]@{
        Id=$Scenario.Id
        Minus100bp=(Invoke-Model -Scenario $Scenario -Rate ($DiscountRate - [decimal]0.01)).PerShare
        Plus100bp=(Invoke-Model -Scenario $Scenario -Rate ($DiscountRate + [decimal]0.01)).PerShare
        NoBorrowing=(Invoke-Model -Scenario $Scenario -Rate $DiscountRate -NoNewBorrowing $true).PerShare
        HoldPreFade=(Invoke-Model -Scenario $Scenario -Rate $DiscountRate -HoldPreFadeRatios $true).PerShare
    }
}

# Restructuring recovery waterfall (outcome E). These are model judgments, not going-concern DCF inputs.
[decimal]$ERemainingCashInvestments = [decimal]30000
[decimal]$EReceivablesRecovery = $OpeningReceivables * [decimal]0.50
[decimal]$EInventoryRecovery = $OpeningInventory * [decimal]0.20
[decimal]$EPPandERecovery = $OpeningPPandE * [decimal]0.20
[decimal]$EOtherAssetRecovery = ($OpeningOtherCurrentAssets + $OpeningGoodwill + $OpeningOtherNoncurrentAssets) * [decimal]0.05
[decimal]$ERecordedLiabilities = [decimal]57510
[decimal]$EPurchaseObligations = [decimal]10800
[decimal]$EAdditionalClaimsAndShutdown = [decimal]15000
[decimal]$EUnflooredEquity = $ERemainingCashInvestments + $EReceivablesRecovery + $EInventoryRecovery + $EPPandERecovery + $EOtherAssetRecovery - $ERecordedLiabilities - $EPurchaseObligations - $EAdditionalClaimsAndShutdown
[decimal]$EFlooredEquity = if ($EUnflooredEquity -gt [decimal]0) { $EUnflooredEquity } else { [decimal]0 }
[decimal]$EPerShare = $EFlooredEquity / $DilutedShares

Write-Output ('KNOWN_CHECK_PV=' + $KnownPV.ToString('0.00000000000000000000000000'))
Write-Output ('r=' + $DiscountRate.ToString('0.0000') + '; g=' + $TerminalGrowth.ToString('0.0000') + '; excess_assets=' + $ExcessAssets.ToString('0.0') + '; invested_capital=' + $InvestedCapital.ToString('0.0') + '; L=' + $DebtShare.ToString('0.000000') + '; FY2026_ROIC=' + $FY2026ROIC.ToString('0.000000'))

foreach ($Result in $BaseResults) {
    Write-Output ('SCENARIO|' + $Result.Scenario.Id + '|' + $Result.Scenario.Name)
    Write-Output 'P|End|CMBU|CDBU|MCBU|AEBU|Revenue|Growth|OpMargin|OpIncome|SBC|DA|Capex|WCInv|OtherReinv|Interest|Taxes|NetIncome|Borrowing|OwnerCF|EndDebt|NWC|PP&E|OpAssets|OpLiabs|OwnerCapital|Check|DF|PV'
    foreach ($Row in $Result.Rows) {
        Write-Output (($Row.Period,$Row.EndDate,$Row.CMBU,$Row.CDBU,$Row.MCBU,$Row.AEBU,$Row.Revenue,$Row.Growth,$Row.OpMargin,$Row.OperatingIncome,$Row.SBC,$Row.DA,$Row.Capex,$Row.WCInvestment,$Row.OtherReinvestment,$Row.Interest,$Row.Taxes,$Row.NetIncome,$Row.Borrowing,$Row.OwnerCashFlow,$Row.EndDebt,$Row.NWC,$Row.EndPPandE,$Row.OperatingAssets,$Row.OperatingLiabilities,$Row.OwnerCapital,$Row.BalanceCheck,$Row.DiscountFactor,$Row.PV) -join '|')
    }
    Write-Output ('TERMINAL|R=' + $Result.TerminalR + '|P11Rev=' + $Result.P11Revenue + '|P11NOPAT=' + $Result.P11NOPAT + '|P11NI=' + $Result.P11NetIncome + '|P11NetInv=' + $Result.P11NetInvestment + '|P11Borrow=' + $Result.P11Borrowing + '|P11OwnerCF=' + $Result.P11OwnerCashFlow + '|TV=' + $Result.TerminalValue)
    Write-Output ('VALUE|PVExplicit=' + $Result.PVExplicit + '|PVTerminal=' + $Result.PVTerminal + '|OperatingEquity=' + $Result.OperatingEquityValue + '|Excess=' + $ExcessAssets + '|Unfloored=' + $Result.UnflooredEquityValue + '|PerShare=' + $Result.PerShare)
}

Write-Output 'SENSITIVITIES|Id|Minus100bp|Plus100bp|NoBorrowing|HoldPreFade'
foreach ($S in $SensitivityResults) { Write-Output (($S.Id,$S.Minus100bp,$S.Plus100bp,$S.NoBorrowing,$S.HoldPreFade) -join '|') }
Write-Output ('RESTRUCTURING|RemainingCash=' + $ERemainingCashInvestments + '|Receivables=' + $EReceivablesRecovery + '|Inventory=' + $EInventoryRecovery + '|PP&E=' + $EPPandERecovery + '|OtherAssets=' + $EOtherAssetRecovery + '|RecordedLiabilities=' + $ERecordedLiabilities + '|PurchaseObligations=' + $EPurchaseObligations + '|AdditionalClaims=' + $EAdditionalClaimsAndShutdown + '|Unfloored=' + $EUnflooredEquity + '|PerShare=' + $EPerShare)

[decimal]$ProbabilityWeightedPerShare = [decimal]0
foreach ($Result in $BaseResults) { $ProbabilityWeightedPerShare += [decimal]$Result.Scenario.Probability * $Result.PerShare }
$ProbabilityWeightedPerShare += [decimal]0.02 * $EPerShare
Write-Output ('PROBABILITY_WEIGHTED_PER_SHARE=' + $ProbabilityWeightedPerShare)

