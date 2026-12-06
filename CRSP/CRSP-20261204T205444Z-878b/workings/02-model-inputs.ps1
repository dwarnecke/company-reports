# USD millions except per-course prices (also expressed in USD millions), shares in millions.
$Treasury = [decimal]0.0508
$ERP = [decimal]0.0462
$Growth = [decimal]0.02
$Shares = [decimal]98.982191
$StartDate = [datetime]'2026-12-04'
$Opening = @{
    Liquidity=2276.569d; Strategic=31.9d; StrategicRealization=0.50d; MinimumCash=100d
    DebtFace=600d; DebtBook=586.934d; EquityBook=1648.068d; Coupon=0.017308d
    CurrentPrepaids=12.531d; OtherOperatingAssets=0.877d
    AP=20.586d; Accruals=82.018d; DeferredRevenue=2.546d; TaxPayable=0.132d
    OtherCurrentLiabs=17d; OtherNoncurrentLiabs=6.235d; AccruedNoteInterest=0.9d
    PPandE=104.295d; LeaseAsset=122.611d; LeaseLiab=192.893d; Restricted=7.629d
    SiriusAccrued=12.5d; IPAccrued=18.2d; VertexDeferred=221.8d
    Fiscal25Liquidity=1975.828d; Fiscal25Strategic=22.6d; Fiscal25Equity=1921.813d
    Fiscal24Liquidity=1903.8d; Fiscal24Strategic=12.9d; Fiscal24Equity=1932.08d
}
$Stub = @{
    Q4Courses=80d; Q4Price=1.5625d; NextFYCourses=300d; NextFYPrice=1.50d
    Q4SharedVariable=0.20d; NextFYSharedVariable=0.197d
    Q4SharedFixed=41d; NextFYSharedFixed=155d; Q4SharedResearch=15d; NextFYSharedResearch=63d
    Q4CoreResearch=54d; NextFYCoreResearch=222d; Q4Admin=8d; NextFYAdmin=35d
    Q4Sbc=17.5d; NextFYSbc=69d; Q4Da=4.2d; NextFYDa=16d
    Q4Capex=1d; NextFYCapex=5d; Q4TradeInvestment=2d; Q4LeaseInvestment=1.2d
    Q4Tax=0.6d; Q4TreasuryIncome=18d
}
$Base = @{
    BloodVolume=1d; BloodPrice=1d; BloodVariable=1d; BloodFixed=1d; CoreResearch=1d
    LipidVolume=1d; LipidPrice=1d; LipidCost=1d
    AutoVolume=1d; AutoPrice=1d; AutoCost=1d
    SuccessorVolume=1d; SuccessorShare=0.40d
    ThrombosisVolume=1d; ThrombosisPrice=1d; ThrombosisCost=1d
    RefiShift=0d; Capex=1d; OwnNetWorking=0.11d; TaxUS=0.245d
    TaxSwiss=0.118d; Growth=$Growth; MinimumCash=$Opening.MinimumCash
    VertexCap=55d; StartDelay=0d; StrategicRealization=$Opening.StrategicRealization
}
# Tail growth is near 2% by P10 because the commercial cohorts are established
# by P8-P9 and the spending plans assume future products are replacements.
$Blood = @{
    D=@{
        Courses=0,420,550,690,800,865,910,930,938,950
        Price=0,1.47,1.43,1.39,1.35,1.32,1.292,1.27,1.25,1.25
        Unit=0,.184,.172,.162,.151,.141,.135,.130,.127,.125
        Fixed=0,155,150,144,136,128,121,117,113,114
        Research=0,62,57,50,44,38,32,29,27,27
    }
    C=@{
        Courses=0,420,550,690,800,800,770,710,666,650
        Price=0,1.47,1.43,1.39,1.35,1.31,1.26,1.22,1.16,1.15
        Unit=0,.184,.172,.162,.151,.144,.141,.141,.143,.143
        Fixed=0,155,150,144,136,120,106,93,85,84
        Research=0,62,57,50,44,36,30,26,25,25
    }
    E=@{
        Courses=0,400,490,485,425,330,245,170,150,150
        Price=0,1.44,1.36,1.27,1.20,1.10,1.00,.94,.90,.90
        Unit=0,.186,.181,.174,.168,.158,.149,.130,.120,.120
        Fixed=0,154,146,130,105,80,49,24,10,10
        Research=0,61,54,44,34,24,15,8,3,2.5
    }
    H=@{
        Courses=0,395,290,230,250,303,415,520,579,600
        Price=0,1.46,1.25,1.12,1.10,1.12,1.15,1.18,1.20,1.20
        Unit=0,.185,.185,.180,.174,.164,.157,.152,.149,.147
        Fixed=0,153,127,99,78,67,58,58,60,60
        Research=0,60,47,37,29,24,20,17,14,14
    }
}
$Profiles = [ordered]@{
    A=@{Name='Lipid franchise'; P=.20d; Blood='D'; Launch='Lipid'
        Core=0,225,235,260,265,255,248,242,235,238
        Admin=0,36,39,45,55,78,104,134,150,153
        SBC=0,70,70,73,75,78,80,82,84,86
        DA=0,16,17,18,21,28,40,53,62,65
        Capex=0,6,10,20,35,65,80,84,75,74
        FundingShare=0d; Refi=.0725d; Paydown=0,0,0,0,0,0,0,0,0,0}
    B=@{Name='Autoimmune franchise'; P=.10d; Blood='D'; Launch='Auto'
        Core=0,220,224,230,235,225,210,200,190,192
        Admin=0,35,37,41,45,56,72,88,98,100
        SBC=0,69,68,68,69,70,72,72,73,75
        DA=0,16,17,18,20,24,32,38,43,45
        Capex=0,6,10,18,28,40,52,56,53,51
        FundingShare=0d; Refi=.0775d; Paydown=0,0,0,0,0,0,0,0,0,0}
    C=@{Name='Broader blood delivery'; P=.05d; Blood='C'; Launch='Successor'
        Core=0,217,209,203,195,167,146,131,122,124
        Admin=0,35,35,35,35,37,39,42,45,46
        SBC=0,68,65,60,54,49,47,45,44,45
        DA=0,16,15,14,13,13,14,15,17,18
        Capex=0,5,7,12,17,18,22,24,22,21
        FundingShare=0d; Refi=.08d; Paydown=0,0,0,0,0,0,0,0,0,0}
    D=@{Name='Specialist franchise'; P=.40d; Blood='D'; Launch='None'
        Core=0,209,167,128,98,88,75,68,64,65
        Admin=0,35,34,32,30,29,29,29,30,31
        SBC=0,66,58,48,39,35,32,31,30,31
        DA=0,15,14,12,11,10,10,10,10,10
        Capex=0,5,6,7,8,9,10,12,12,12
        FundingShare=0d; Refi=.0825d; Paydown=0,0,0,0,0,0,0,0,0,0}
    E=@{Name='Competitive displacement'; P=.15d; Blood='E'; Launch='None'
        Core=0,199,145,88,50,31,21,13,8,8
        Admin=0,34,31,25,20,15,12,9,7,7
        SBC=0,64,53,37,25,16,10,5,3,3
        DA=0,15,14,11,9,7,5,3,2,2
        Capex=0,4,4,4,4,3,3,2,2,2
        FundingShare=0d; Refi=.095d; Paydown=0,0,0,0,0,300,300,0,0,0}
    F=@{Name='Financial restructuring'; P=.03d; Blood='None'; Launch='None'}
    G=@{Name='Thrombosis franchise'; P=.05d; Blood='D'; Launch='Thrombosis'
        Core=0,205,185,162,128,105,94,89,86,88
        Admin=0,35,37,40,44,56,65,78,90,92
        SBC=0,67,65,62,56,51,49,49,49,50
        DA=0,16,15,15,15,16,20,24,26,27
        Capex=0,6,8,13,18,22,29,34,32,32
        FundingShare=0d; Refi=.08d; Paydown=0,0,0,0,0,0,0,0,0,0}
    H=@{Name='Patent disruption'; P=.02d; Blood='H'; Launch='None'
        Core=0,204,153,111,72,50,42,35,37,38
        Admin=0,35,32,27,24,22,21,21,21,22
        SBC=0,66,54,43,32,24,20,16,14,14
        DA=0,15,14,12,11,10,10,10,10,10
        Capex=0,4,5,6,8,8,10,12,12,12
        FundingShare=0d; Refi=.091d; Paydown=0,0,0,0,0,250,0,0,0,0}
}
$Launches = @{
    None=@{Courses=(0,0,0,0,0,0,0,0,0,0); Price=(0,0,0,0,0,0,0,0,0,0)
        Unit=(0,0,0,0,0,0,0,0,0,0); Fixed=(0,0,0,0,0,0,0,0,0,0); Trial=(0,0,0,0,0,0,0,0,0,0)
        VolumeKey=''; PriceKey=''; CostKey=''; Share=0d}
    Lipid=@{Courses=0,0,0,300,1200,3600,8200,12200,14450,15000
        Price=0,0,0,.150,.144,.138,.130,.125,.122,.120
        Unit=0,0,0,.042,.038,.032,.028,.026,.025,.025
        Fixed=0,0,8,34,65,117,170,223,255,262
        Trial=0,36,62,86,91,114,145,189,215,221
        VolumeKey='LipidVolume'; PriceKey='LipidPrice'; CostKey='LipidCost'; Share=1d}
    Auto=@{Courses=0,0,0,100,500,1200,2500,3800,4700,5000
        Price=0,0,0,.26,.25,.245,.235,.23,.225,.22
        Unit=0,0,0,.125,.108,.093,.084,.079,.076,.075
        Fixed=0,0,5,18,35,55,75,103,115,120
        Trial=0,29,49,69,81,81,85,91,101,104
        VolumeKey='AutoVolume'; PriceKey='AutoPrice'; CostKey='AutoCost'; Share=1d}
    Successor=@{Courses=0,0,0,0,0,125,575,1180,1720,1800
        Price=0,0,0,0,0,1.02,.99,.95,.915,.90
        Unit=0,0,0,0,0,.32,.27,.235,.22,.215
        Fixed=0,0,0,23,52,102,139,167,178,183
        Trial=0,36,79,140,175,189,171,155,145,149
        VolumeKey='SuccessorVolume'; PriceKey=''; CostKey=''; Share=.40d}
    Thrombosis=@{Courses=0,0,0,0,0,30000,70000,117000,145000,150000
        Price=0,0,0,0,0,.009,.0087,.0083,.008,.008
        Unit=0,0,0,0,0,.0024,.002,.0018,.00165,.00165
        Fixed=0,0,0,12,25,85,145,225,272,279
        Trial=0,40,82,124,145,145,136,126,121,124
        VolumeKey='ThrombosisVolume'; PriceKey='ThrombosisPrice'; CostKey='ThrombosisCost'; Share=.50d}
}
# Ranges are underwriting envelopes; modifiers reference full scheduled curves.
$Ranges = @(
    @{Key='BloodVolume'; Low=.70d; High=1.36d; Raise='Paid infusions rising per active center and committed added slots'; Lower='Collections stall before infusion or payer denial constrains funded starts'}
    @{Key='BloodPrice'; Low=.80d; High=1.20d; Raise='Evidence of high net payment or resilient tender terms'; Lower='Deep discounts, outcome rebates, or lower priced geography mix'}
    @{Key='BloodVariable'; Low=.72d; High=1.35d; Raise='Patient-specific manufacturing, failures or logistics stay expensive'; Lower='Stable yield and lower per-course conversion or transport cost'}
    @{Key='BloodFixed'; Low=.78d; High=1.22d; Raise='New plants or center support need lasting overhead'; Lower='Commercial costs are already front-loaded or sites fill without new investment'}
    @{Key='CoreResearch'; Low=.70d; High=1.24d; Raise='Signed commitments and multiple retained late-stage programs'; Lower='Documented large reductions after focus or partner funding'}
    @{Key='LipidVolume'; Low=.45d; High=1.55d; Raise='Funded penetration for a comparable metabolic launch or a broader covered high-risk pool'; Lower='Payer restrictions and slow utilization despite demonstrated outcomes'}
    @{Key='LipidPrice'; Low=.6666666666666666666666666667d; High=1.3333333333333333333333333333d; Raise='A funded multi-year cost-offset benchmark for a durable treatment'; Lower='Low net costs for effective repeat alternatives or restrictive health technology appraisal'}
    @{Key='LipidCost'; Low=.62d; High=1.52d; Raise='Material per-course supply or long-term follow-up costs'; Lower='Published small-batch yields and low comparable drug production cost'}
    @{Key='AutoVolume'; Low=.60d; High=1.40d; Raise='Broad controlled responses and funded high-volume specialty delivery'; Lower='Restrictive target labels, slow uptake, or network limits'}
    @{Key='AutoPrice'; Low=.70d; High=1.28d; Raise='Comparable reimbursement for a donor-cell course'; Lower='Payer preference for lower-priced chronic alternatives'}
    @{Key='AutoCost'; Low=.72d; High=1.40d; Raise='More batches discarded or prolonged monitoring'; Lower='Multi-dose batch scale with reliable yield'}
    @{Key='SuccessorVolume'; Low=.50d; High=1.45d; Raise='Evidence easier dosing translates to more paid patients'; Lower='Restricted label or unchanged delivery capacity'}
    @{Key='SuccessorShare'; Low=.25d; High=.55d; Raise='Signed economics preserving a larger direct interest'; Lower='Licensing precedents showing most economics assigned to a partner'}
    @{Key='ThrombosisVolume'; Low=.50d; High=1.45d; Raise='Sizable retained secondary-prevention cohorts and adherence gains'; Lower='Slow uptake against oral standard care'}
    @{Key='ThrombosisPrice'; Low=.50d; High=1.25d; Raise='Comparable specialty reimbursement'; Lower='Payer preference for low-priced comparators'}
    @{Key='ThrombosisCost'; Low=.65d; High=1.45d; Raise='High annual acquisition and care cost'; Lower='Low-cost repeat-dose logistics'}
    @{Key='RefiShift'; Low=-.0225d; High=.025d; Raise='Secured biotech debt prices materially above projected terms'; Lower='More competitive pricing on deal close or larger recurring cash'}
    @{Key='Capex'; Low=.72d; High=1.52d; Raise='Binding dedicated commercial facility and qualification cost'; Lower='Contract suppliers absorb the capacity investment'}
    @{Key='OwnNetWorking'; Low=.055d; High=.19d; Raise='Launch stock and gross-to-net reserves tie up more cash'; Lower='Faster collections or vendor financing'}
    @{Key='TaxUS'; Low=.21d; High=.28d; Raise='U.S. state footprint and lower credit usability'; Lower='Profit moves to lower-tax activities or credits can be used faster'}
    @{Key='Growth'; Low=.01d; High=.028d; Raise='Unmet needs and viable patient cohort replenishment'; Lower='Post-exclusivity net price erosion and flat cohorts'}
    @{Key='MinimumCash'; Low=70d; High=145d; Raise='Minimum expenses and settlement timing require liquidity buffer'; Lower='Partner bears a larger share of committed spending'}
    @{Key='VertexCap'; Low=30d; High=80d; Raise='Contract discloses faster repayment from profit'; Lower='Contract constrains the annual recoupment'}
    @{Key='StartDelay'; Low=0d; High=1d; Raise='Trials, manufacturing validation or coverage push launches back a full year'; Lower='Favorable design and expedited programs remove risk of a missed launch year'}
    @{Key='StrategicRealization'; Low=.10d; High=.80d; Raise='Observable private investment exit proceeds'; Lower='Restricted or illiquid equity becomes impaired'}
)

