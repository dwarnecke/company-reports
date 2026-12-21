# Share counts in Class A economic equivalents; liquidity in USD millions.
# Anthropic 424B4, The Offering dilution table, Capitalization, MD&A Liquidity; Nov 25 8-K Items 3.02, 8.01.
$inputs = [ordered]@{
    ClassA_BaseClose         = [decimal]7583103996
    ClassN_BaseClose         = [decimal]4789697318
    FullUnderwriterOption    = [decimal]147000000
    ClassA_Acquisitions      = [decimal]561963
    ClassN_Acquisitions      = [decimal]848882
    IssuedClassN_Match       = [decimal]27991850
    GrossOptions             = [decimal]1774342693
    OptionWeightedStrike     = [decimal]2.91
    SepUnsettledRSUs          = [decimal]1026660010
    LaterRSUs                = [decimal]47041287
    AcquisitionHoldback      = [decimal]1590190
    AmazonRolloverEquiv      = [decimal]1547676309
    VestedMatchingEquivalent = [decimal]553441297
    PublicBenefitSubsidiary  = [decimal]846840960
    SepCash                  = [decimal]95562
    SepShortTermInvestments  = [decimal]36283
    BaseClosingCashProForma  = [decimal]232351
    AddedGreenshoeProceeds   = [decimal]12201
    RevolverCommitment       = [decimal]15000
    StandbyLettersOfCredit   = [decimal]205
    FY25RepurchaseCash       = [decimal]149
    FY25RepurchaseCount      = [decimal]27.9
    PurchaseCommitments      = [decimal]313819
    CommencedOperatingLeases = [decimal]4224
    CommencedFinanceLeases   = [decimal]1950
    UncommencedLeases        = [decimal]451200
    SubsequentMinimums       = [decimal]105700
    ExpectedTerminationsSep  = [decimal]17400
    ExpectedTerminationsPost = [decimal]6600
    DueTwelveMonths          = [decimal]70700
    DueTwelveMonthsWithRights = [decimal]4200
}
if (([decimal]5 / [decimal]4) -ne [decimal]1.25) { throw 'Decimal check failed' }
$basic = $inputs.ClassA_BaseClose + $inputs.ClassN_BaseClose + $inputs.FullUnderwriterOption +
    $inputs.ClassA_Acquisitions + $inputs.ClassN_Acquisitions + $inputs.IssuedClassN_Match
$grossDilutedBeforeFund = $basic + $inputs.GrossOptions + $inputs.SepUnsettledRSUs +
    $inputs.LaterRSUs + $inputs.AcquisitionHoldback + $inputs.AmazonRolloverEquiv + $inputs.VestedMatchingEquivalent
$commitments = $inputs.PurchaseCommitments + $inputs.CommencedOperatingLeases + $inputs.CommencedFinanceLeases +
    $inputs.UncommencedLeases + $inputs.SubsequentMinimums + $inputs.ExpectedTerminationsSep +
    $inputs.ExpectedTerminationsPost
[pscustomobject][ordered]@{
    BasicPostClosingApprox        = $basic
    GrossDilutedBeforeBenefitFund = $grossDilutedBeforeFund
    GrossPotentialAfterFund       = $grossDilutedBeforeFund + $inputs.PublicBenefitSubsidiary
    GrossOptionExercise_USDm     = $inputs.GrossOptions * $inputs.OptionWeightedStrike / [decimal]1000000
    SeptUnrestrictedCashPlusSTI  = $inputs.SepCash + $inputs.SepShortTermInvestments
    ProFormaFullCloseCashPlusSTI = $inputs.BaseClosingCashProForma + $inputs.AddedGreenshoeProceeds
    RevolverAvailableSep         = $inputs.RevolverCommitment - $inputs.StandbyLettersOfCredit
    FY25RepurchaseUSDPerShare    = $inputs.FY25RepurchaseCash / $inputs.FY25RepurchaseCount
    CommitmentsReconciled        = $commitments
    NearTermWithoutRights        = $inputs.DueTwelveMonths - $inputs.DueTwelveMonthsWithRights
} | Format-List
'The public benefit fund share count is prospective economic dilution. It is excluded from consolidated basic shares while held within the group.'
'Gross option exercise value can be added if counting all options as shares; an option-claim method is an alternative. Do not add option proceeds to a treasury-stock count.'
'The rollover count uses the prospectus split; any change in initial conversion changes that split, not the aggregate if-converted share economics.'

