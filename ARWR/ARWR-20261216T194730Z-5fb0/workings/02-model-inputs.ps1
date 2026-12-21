# USD millions, except prices in USD thousands and patient counts in thousands.
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$g = [decimal]0.030
$shares = [decimal]150.544297
$reportedParentLiquidity = [decimal]1159.526
$refinanceCash = [decimal]-12.4
$unreportedCashUse = [decimal]145
$minimumCash = [decimal]125
$restrictedCash = [decimal]4.2
$voucher = [decimal]210
$initialDebt = [decimal]1100
$oldBookDebt = [decimal]878.884
$oldLease = [decimal]121.313
$oldRou = [decimal]58.341
$openingAssets = @{ AR=9.933d; Inventory=9.075d; Prepaid=31.576d; Contract=22.2d; Other=23.451d; AP=30.149d; Accrual=104.021d; Payroll=33.016d; OtherLiability=0.207d; DeferredSeptember=112.985d; DeferredDecember=98d; Equipment=371.311d; IP=5.161d }
$historicalCapital = @{
    2024=@(125d,2.6d,386.032d,8.562d,45.255d,9.537d,4.973d,-11.388d,-63.017d,-21.989d,-0.432d,-117.369d);
    2025=@(125d,1.9d,382.515d,6.861d,43.891d,6.824d,10.933d,13.516d,-17.674d,-69.620d,-26.895d,-2.399d,-111.401d)
}
$sellerRoyaltyCost = [decimal]0.12
$liabilityRoyaltyTermFeb2034 = [decimal]0.14
$post2017NOL = [decimal]614.8
$pre2018NOL = [decimal]20.6
$credits = [decimal]110.2
$taxFederal = [decimal]0.21
$taxStateForeign = [decimal]0.035
$sofrProxy = [decimal]0.042
$spread = [decimal]0.055
$matureInterest = [decimal]0.080
$refiFees = [decimal]0.02
$minority = [decimal]0.4362
# First-period bridge. Stub is Dec 17-31, 2026; the next fiscal year runs Jan 1-Dec 16, 2027 here.
$periodOneStub = @{ US=0d; Foreign=0d; Fcs=1.5d; Contract=1.8d; Novartis=4d; Research=28d; Field=8.5d; Capex=1.4d }
$periodOne2027 = @{
 A=@{US=1.2d;Foreign=0d;Fcs=22.5d;Contract=35.2d;Novartis=66d;Research=647d;Field=196.5d;Capex=33.6d};
 B=@{US=0.55d;Foreign=0d;Fcs=20.5d;Contract=35.2d;Novartis=66d;Research=632d;Field=191.5d;Capex=30.6d};
 D=@{US=0d;Foreign=0d;Fcs=19.5d;Contract=36.2d;Novartis=66d;Research=507d;Field=142.5d;Capex=18.6d}
}
$ranges = [ordered]@{
    BroadPaid=@(1d,0.63d,1.35d); BroadPrice=@(1d,0.73d,1.14d);
    RestrictedPaid=@(1d,0.60d,1.50d); RestrictedPrice=@(1d,0.70d,1.20d);
    LaunchPaid=@(1d,0.50d,1.50d); ExUSScale=@(1d,0.55d,1.35d); FcsScale=@(1d,0.72d,1.28d);
    UnitCost=@(1d,0.80d,1.30d); CashResearch=@(1d,0.80d,1.23d); FieldCost=@(1d,0.82d,1.24d);
    PartnerPayments=@(1d,0.50d,1.50d); PartnerRoyalty=@(1d,0.60d,1.45d);
    ObesityNet=@(9d,5d,11d); ObesityPaid=@(1d,0.50d,1.55d);
    PostCliffSales=@(1d,0.65d,1.40d); LegalPayment=@(100d,25d,240d); RescueLicenses=@(1d,0.55d,1.25d);
    CapitalSpend=@(1d,0.68d,1.35d); ReceivableDays=@(55d,30d,75d); InventoryMonths=@(4.5d,3d,8d);
    RefinancingRate=@(0.08d,0.064d,0.111d); TaxAssetUsage=@(1d,0.35d,1d); Growth=@(0.03d,0.02d,0.039d);
    StubBurn=@(145d,95d,205d); VoucherCash=@(210d,0d,210d); EquityComp=@(1d,0.78d,1.29d)
}
# Switches are separate from the original inputs so the unresearched run remains reproducible.
$revisions = @{ TransferSpend=$true; ContractFees=$true; ObesityPaid=0.80d }

# Cash research after sponsored trial handovers, retaining owned lipid and discovery work.
$transferResearch = @{
 A=@{1=675d;2=500d;3=390d;5=350d;7=380d;10=435d;11=450d;12=440d;13=315d;15=282d;17=290d;19=300d}
 B=@{1=660d;2=298d;3=183d;5=125d;7=133d;10=151d;12=147d;13=118d;16=105d;19=115d}
 E=@{5=350d;6=310d;7=220d;8=138d;9=118d;10=120d}
 G=@{5=350d;6=335d;7=285d;8=210d;9=170d;10=150d;13=120d;16=120d;19=130d}
}

$profiles = @{
 A=@{
   Name='Shared Coverage'; Probability=0.40d; Horizon=20; Fade=16;
   US=@{1=1.2d;2=4.4d;3=10.5d;4=17.5d;5=24d;6=30d;7=35d;8=40d;9=44.5d;10=48d;11=51d;12=45d;13=28d;14=24d;16=20d;19=18d};
   Price=@{1=34d;3=33.5d;5=32.5d;10=30d;11=29.5d;12=23d;13=12d;16=11d;19=11d};
   Foreign=@{1=0d;2=0.35d;3=2.6d;4=6.3d;5=10d;7=15d;10=22d;11=24d;12=24d;13=19d;15=16d;19=14d};
   ForeignPrice=@{1=21d;5=20d;10=19.1d;11=18.5d;13=14d;16=12d;19=12d};
   Fcs=@{1=24d;2=35d;3=48d;5=70d;8=84d;10=90d;11=88d;13=50d;16=42d;19=40d};
   Contract=@{1=37d;2=65d;3=125d;4=71d;5=49d;6=45d;7=40d;8=35d;9=30d;10=26d;13=24d;16=22d;19=20d};
   Program=@{1=1d;19=1d}; Research=@{1=675d;2=650d;3=525d;5=470d;7=520d;10=600d;11=620d;12=610d;13=425d;15=368d;17=370d;19=390d};
   Field=@{1=205d;2=216d;4=225d;6=216d;10=198d;11=200d;13=161d;16=145d;19=147d};
   Capex=@{1=35d;3=48d;5=60d;8=74d;11=82d;13=56d;16=53d;19=57d};
   Debt=@{1=1100d;11=1100d;12=950d;13=790d;14=690d;15=620d;16=560d;17=500d;19=500d};
 }
 B=@{
   Name='Restricted Access'; Probability=0.30d; Horizon=20; Fade=16;
   US=@{1=0.55d;2=1.4d;3=3d;4=5d;5=7d;6=8.5d;7=10d;8=11.5d;9=13d;10=14d;11=15d;12=14d;13=10d;16=9d;19=8.6d};
   Price=@{1=32d;5=30d;10=27.5d;11=27d;12=21d;13=13d;16=12d;19=12d};
   Foreign=@{1=0d;2=0.1d;3=0.8d;4=2.2d;5=4d;7=5.4d;10=8d;11=8.5d;12=9d;13=8d;16=7d;19=7d};
   ForeignPrice=@{1=19d;5=17.5d;10=16.875d;12=15d;14=11d;19=11d};
   Fcs=@{1=22d;3=36d;5=50d;8=60d;10=70d;12=60d;14=36d;19=35d};
   Contract=@{1=37d;2=94d;3=98d;4=58d;5=25d;6=25d;9=22d;12=19d;19=16d};
   Program=@{1=1d;3=0.88d;5=0.50d;10=0.48d;19=0.55d};
   Research=@{1=660d;2=430d;3=256d;5=155d;7=165d;10=193d;12=188d;13=150d;16=138d;19=150d};
   Field=@{1=200d;2=167d;3=132d;5=101d;10=120d;12=109d;14=86d;19=88d};
   Capex=@{1=32d;3=23d;5=25d;8=33d;11=37d;13=24d;19=28d};
   Debt=@{1=1100d;4=1100d;5=1000d;6=750d;9=720d;10=690d;11=650d;12=575d;13=500d;14=410d;15=350d;19=350d};
 }
 D=@{
   Name='Expansion Blocked'; Probability=0.08d; Horizon=20; Fade=16;
   US=@{1=0d;19=0d}; Price=@{1=30d;19=30d}; Foreign=@{1=0d;19=0d}; ForeignPrice=@{1=18d;19=18d};
   Fcs=@{1=21d;2=32d;3=42d;5=55d;8=67d;10=75d;11=77d;12=67d;13=45d;16=40d;19=40d};
   Contract=@{1=38d;2=38d;3=30d;4=22d;5=14d;7=14d;10=14d;11=14d;15=13d;19=13d};
   Program=@{1=1d;3=0.36d;5=0.21d;10=0.213d;11=0.25d;14=0.26d;16=0.29d;19=0.32d};
   Research=@{1=535d;2=174d;3=58d;4=39d;5=32d;10=29d;13=28d;19=31d};
   Field=@{1=151d;2=76d;3=33d;5=24d;10=27d;13=23d;19=26d};
   Capex=@{1=20d;2=9d;4=7d;11=7d;19=7d};
   Debt=@{1=1100d;4=1100d;5=780d;6=260d;7=235d;8=210d;9=185d;10=160d;11=145d;12=125d;13=115d;19=115d};
   Rescue=@{1=0d;2=240d;3=220d;4=180d;5=0d;19=0d};
 }
 E=@{
   Name='Early Substitution'; Probability=0.03d; Horizon=10; Fade=8;
   US=@{5=24d;6=28d;7=23d;8=15d;9=12.3d;10=12d}; Price=@{5=32.5d;6=32d;7=29d;8=24d;9=22.5d;10=22.5d};
   Foreign=@{5=10d;6=11d;7=10d;8=8.6d;9=8.1d;10=8.5d}; ForeignPrice=@{5=20d;6=19.5d;8=17.5d;10=17.06d};
   Fcs=@{5=70d;6=73d;7=58d;8=40d;9=34d;10=35d}; Contract=@{5=49d;6=32d;7=25d;8=15d;9=14d;10=14d};
   Program=@{5=1d;6=0.84d;7=0.64d;8=0.47d;9=0.40d;10=0.40d};
   Research=@{5=470d;6=430d;7=290d;8=168d;9=135d;10=137d}; Field=@{5=220.5d;6=210d;7=160d;8=106d;9=84d;10=86d};
   Capex=@{5=60d;6=52d;7=36d;8=29d;9=25d;10=26d}; Debt=@{5=1100d;6=950d;7=850d;8=780d;9=710d;10=650d};
 }
 G=@{
   Name='One-Time Displacement'; Probability=0.03d; Horizon=20; Fade=16;
   US=@{5=24d;6=28d;7=23d;8=16d;9=11.5d;10=10d;11=10d;12=9d;13=7d;16=6d;19=6d};
   Price=@{5=32.5d;10=30d;11=29d;12=22d;13=13d;19=13d};
   Foreign=@{5=10d;6=12d;7=11d;8=9.8d;10=9d;11=9d;12=8.8d;13=8d;19=7d};
   ForeignPrice=@{5=20d;10=18.3333d;12=16d;13=13d;19=12d};
   Fcs=@{5=70d;7=82d;10=75d;12=67d;14=45d;19=42d}; Contract=@{5=49d;6=45d;8=36d;10=24d;16=19d;19=18d};
   Program=@{5=1d;7=0.80d;10=0.64d;13=0.66d;15=0.71d;19=0.81d};
   Research=@{5=470d;6=450d;7=395d;8=279d;9=200d;10=179d;13=142d;16=144d;19=160d};
   Field=@{5=220.5d;6=214d;8=154d;10=102d;13=78d;19=84d};
   Capex=@{5=60d;6=57d;9=34d;12=29d;19=30d}; Debt=@{5=1100d;6=990d;8=880d;10=720d;12=600d;13=540d;15=440d;19=440d};
 }
 C=@{Name='Obesity Adjunct';Probability=0.10d;Horizon=20;Fade=16}
 H=@{Name='Adverse License';Probability=0.05d;Horizon=20;Fade=16}
 F=@{Name='Creditor Restructuring';Probability=0.01d;Horizon=0;Fade=0}
}
$programs = @{
 DM1=@{1=0d;3=0d;4=45d;5=100d;7=280d;10=550d;12=690d;15=740d;19=760d};
 TakedaUS=@{1=0d;3=0d;4=60d;5=120d;7=154d;10=160d;12=218d;15=205d;19=165d};
 TakedaForeign=@{1=0d;3=0d;4=30d;5=60d;7=72d;10=82d;12=103d;15=115d;19=105d};
 China=@{1=28d;3=55d;5=75d;10=150d;12=175d;15=137d;19=125d};
 Zodasiran=@{1=0d;2=0d;3=8d;4=24d;5=35d;7=53d;10=80d;12=91d;15=83d;19=69d};
 Replacement=@{1=0d;10=0d;11=45d;12=105d;13=165d;14=222d;15=280d;16=330d;19=430d};
}
$obesity = @{
 US=@{1=0d;6=0d;7=9d;8=38d;9=81d;10=125d;11=151d;12=172d;13=184d;16=181d;19=156d};
 PriceFactor=@{1=1d;10=1d;12=0.92d;16=0.74d;18=0.63d;19=0.57d};
 ExUS=@{1=0d;6=0d;7=10d;8=37d;9=80d;10=125d;12=155d;16=142d;19=95d};
 License=@{1=0d;2=0d;3=60d;4=85d;5=150d;6=90d;7=30d;8=0d;19=0d};
 Research=@{1=0d;2=25d;3=70d;5=135d;6=160d;8=145d;10=135d;13=144d;16=137d;19=110d};
 Field=@{1=0d;5=0d;6=22d;7=48d;8=70d;10=100d;13=103d;19=81d};
 Capex=@{1=0d;4=8d;6=21d;8=32d;10=46d;13=44d;19=36d};
}
$sizeBenchmark=@{A=@(1200d,2200d);B=@(400d,720d);C=@(1350d,3450d);D=@(90d,135d);E=@(1200d,550d);G=@(1200d,700d);H=@(1200d,2200d)}
