# Evidence updates after ranking the unchanged initial model.
# N3: The Ulta rollout proves material reach, but the disclosed assortment and
# store count do not support initial multi-partner expansion rates of 25-38%.
# N4: 25.5% reflects observed normalized BBWI and peer rates with a modest
# allowance for tax depreciation and geographic mix. The FY26 stub keeps 25%.
$finalOverrides = @{
    A = @{ Tax = [decimal]0.255 }
    B = @{ Tax = [decimal]0.255; PartnerGrowthShift = [decimal]-0.04 }
    C = @{ Tax = [decimal]0.255 }
}

