# All rates are decimals and balances are USD millions. The sale fractions are portions of the P2 book.
$Runoff = @{
    StartYear=3; EndYear=6; AddProbability=[decimal]'.10'; SourceCase='A'
    LoanFraction=[decimal[]]@('.45','.30','.20','.05'); LoanRecovery=[decimal]'.96'
    BondFraction=[decimal[]]@('.60','.25','.15','0'); BondRecovery=[decimal]'.99'
    PropertyFraction=[decimal[]]@('.15','.25','.35','.25'); PropertyRecovery=[decimal]'.95'
    OtherFraction=[decimal[]]@('.20','.30','.30','.20'); VentureRecovery=[decimal]'.80'; OtherRecovery=[decimal]'.80'
    ClaimFraction=[decimal[]]@('.40','.30','.20','.10')
    LoanYield=[decimal[]]@('.065','.063','.067','.068'); BondYield=[decimal[]]@('.046','.045','.047','.048')
    PropertyNOIYield=[decimal[]]@('.079','.073','.080','.084')
    LoanFundingRate=[decimal[]]@('.046','.046','.050','.052'); BondFundingRate=[decimal[]]@('.038','.037','.043','.045')
    OccupiedPropertyFundingRate=[decimal]'.061'; CorporateCarryRate=[decimal[]]@('.057','.059','.059','.059')
    CashYield=[decimal[]]@('.027','.024','.031','.034')
    CashCosts=[decimal[]]@(42,29,18,9); SBC=[decimal[]]@(12,7,3,1); CashTax=[decimal[]]@(3,2,1,1)
    SaleAndTrustCost=[decimal[]]@(12,12,10,6); RedemptionCost=[decimal[]]@(19,10,4,2); Holdback=[decimal[]]@(100,100,100,0)
}

function Get-WindDown([decimal]$discountRate, [bool]$restrictBorrowing, [bool]$holdRatios) {
    $continuing = Build-Operating $Runoff.SourceCase $discountRate $true $restrictBorrowing $holdRatios
    $pre = $continuing.Rows[0..1]
    $anchor = $pre[-1]
    $loans0 = $anchor.Loans + $anchor.Warehouse
    $loanDebt0 = $anchor.LoanDebt
    $loan = $loans0
    $bond = $anchor.Securities
    $property = $anchor.Property
    $restricted = $anchor.Restricted
    $miscellaneous = $anchor.OtherAssets
    $venture = $anchor.JV
    $cashReserve = $anchor.Cash
    $claims = $anchor.OtherClaims
    $corporate = $anchor.Corporate
    $rows = foreach ($year in $Runoff.StartYear..$Runoff.EndYear) {
        $i = $year - $Runoff.StartYear
        $loanMatured = $loans0 * $Runoff.LoanFraction[$i]
        $bondSold = $anchor.Securities * $Runoff.BondFraction[$i]
        $propertySold = $anchor.Property * $Runoff.PropertyFraction[$i]
        $ventureSold = $anchor.JV * $Runoff.OtherFraction[$i]
        $miscellaneousSold = $anchor.OtherAssets * $Runoff.OtherFraction[$i]
        $restrictedReleased = $anchor.Restricted * $Runoff.OtherFraction[$i]
        $loanRepayment = $loanDebt0 * $Runoff.LoanFraction[$i]
        $bondRepayment = $anchor.SecuritiesDebt * $Runoff.BondFraction[$i]
        $propertyRepayment = $anchor.PropertyDebt * $Runoff.PropertyFraction[$i]
        $claimPayment = $anchor.OtherClaims * $Runoff.ClaimFraction[$i]
        $gross = $loanMatured * $Runoff.LoanRecovery + $bondSold * $Runoff.BondRecovery + $propertySold * $Runoff.PropertyRecovery
        $gross += $ventureSold * $Runoff.VentureRecovery + $miscellaneousSold * $Runoff.OtherRecovery + $restrictedReleased
        $linkedPaydown = $loanRepayment + $bondRepayment + $propertyRepayment
        $operatingCarry = ($loan - $loanMatured / 2) * $Runoff.LoanYield[$i] + ($bond - $bondSold / 2) * $Runoff.BondYield[$i]
        $operatingCarry += ($property - $propertySold / 2) * $Runoff.PropertyNOIYield[$i] + $cashReserve * $Runoff.CashYield[$i]
        $fundingCarry = ($loan * $loanDebt0 / $loans0 - $loanRepayment / 2) * $Runoff.LoanFundingRate[$i]
        $fundingCarry += ($bond * $anchor.SecuritiesDebt / $anchor.Securities - $bondRepayment / 2) * $Runoff.BondFundingRate[$i]
        $fundingCarry += ($property * $anchor.PropertyDebt / $anchor.Property - $propertyRepayment / 2) * $Runoff.OccupiedPropertyFundingRate
        $fundingCarry += $corporate * $Runoff.CorporateCarryRate[$i]
        $netCarry = $operatingCarry - $fundingCarry - $Runoff.CashCosts[$i] - $Runoff.SBC[$i] - $Runoff.CashTax[$i]
        $saleCosts = $Runoff.SaleAndTrustCost[$i] + $Runoff.RedemptionCost[$i]
        $available = $cashReserve + $gross - $linkedPaydown - $claimPayment + $netCarry - $saleCosts
        $reserveAtClose = [math]::Min([math]::Max([decimal]0, $available), $Runoff.Holdback[$i])
        $corporatePaydown = [math]::Min($corporate, [math]::Max([decimal]0, $available - $reserveAtClose))
        $paidToOwners = $available - $corporatePaydown - $reserveAtClose
        $loan -= $loanMatured
        $bond -= $bondSold
        $property -= $propertySold
        $venture -= $ventureSold
        $restricted -= $restrictedReleased
        $miscellaneous -= $miscellaneousSold
        $claims -= $claimPayment
        $corporate -= $corporatePaydown
        $cashReserve = $reserveAtClose
        $bookAssets = $loan + $bond + $property + $venture + $restricted + $miscellaneous + $cashReserve
        $attached = $loan * $loanDebt0 / $loans0 + $bond * $anchor.SecuritiesDebt / $anchor.Securities + $property * $anchor.PropertyDebt / $anchor.Property
        $equity = $bookAssets - $corporate - $attached - $claims
        if ([math]::Abs($available - $corporatePaydown - $paidToOwners - $cashReserve) -gt [decimal]'.00000001') { throw "E P$year cash waterfall failed." }
        [pscustomobject]@{P=$year; LoanGross=$loanMatured*$Runoff.LoanRecovery; SecuritiesGross=$bondSold*$Runoff.BondRecovery; PropertyGross=$propertySold*$Runoff.PropertyRecovery
            OtherGross=$gross-$loanMatured*$Runoff.LoanRecovery-$bondSold*$Runoff.BondRecovery-$propertySold*$Runoff.PropertyRecovery
            Gross=$gross; NetCarry=$netCarry; LinkedPaydown=$linkedPaydown; OtherClaimsPaid=$claimPayment; CorpPaydown=$corporatePaydown
            Costs=$saleCosts; HeldCash=$cashReserve; CashToOwners=$paidToOwners; PV=$paidToOwners*(New-Discount $discountRate $year)
            LoansLeft=$loan; SecuritiesLeft=$bond; PropertyLeft=$property; EndAssets=$bookAssets; AttachedDebt=$attached; CorporateDebt=$corporate; OtherClaims=$claims; Equity=$equity}
    }
    $last = $rows[-1]
    if ([math]::Abs($last.EndAssets) -gt [decimal]'.00000001' -or [math]::Abs($last.CorporateDebt) -gt [decimal]'.00000001') { throw 'E did not wind down within the plan.' }
    [decimal]$pv = $pre[0].PV + $pre[1].PV
    foreach ($row in $rows) { $pv += $row.PV }
    $raw = $pv / $Shares
    [pscustomobject]@{ID='E'; PriorOperation=$pre; Rows=$rows; PV=$pv; Raw=$raw; Floored=[math]::Max([decimal]0, $raw)}
}
