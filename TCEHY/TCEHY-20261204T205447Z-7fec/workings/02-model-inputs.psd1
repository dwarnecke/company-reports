@{
    # Money in USD billions except filed RMB data and per-ADS output.
    Date = '2026-12-04'
    Fx = '6.7050'
    Shares = '9.120279911'
    Treasury = '0.0508'
    ERP = '0.0462'
    G = '0.030'
    MoatReturn = '0.150'
    UnlistedRecovery = '0.62'
    ListedRecovery = '0.90'
    MinimumCash = '15.0'
    TrappedCash = '10.0'
    StubBuybacksAndDistributions = '0.25'
    Minority = '0.030'
    Interest = '0.035'
    Tax = '0.190'
    TerminalTax = '0.215'
    FifthYearAdMarginShift = '-.018'
    FifthYearGamesYieldShift = '-.010'
    FifthYearAdsYieldShift = '0'
    FifthYearCloudYieldShift = '-.025'
    TerminalCapexShift = '0'
    EarlyCapexShift = '0'
    PrepaidPersistentShift = '0'
    Distributions = @{ A='0.50'; B='0.20'; C='0.15'; D='0.10'; E='0.04'; F='0.01' }
    Opening = @{
        TotalEquity = '1297.944'
        BankAndNotes = '539.429'
        FinanceLeases = '20.210'
        CashAndTreasury = '525.727'
        PortfolioBook = @('313.537','6.397','3.214','205.180','277.492','51.459')
        ListedFairValue = '505.4'
        UnlistedBook = '397.2'
        OrdinaryOperatingAssets = @('0.727','50.062','160.469','162.901')
        OrdinaryOperatingLiabilities = @('199.176','92.438','5.474','129.400','1.994')
        ComputePrepayments = '86.0'
        OctoberNotesUSD = '1.8'
        OctoberNotesRMB = '26.0'
        QuarterEndingDays = 92
        PreValuationQuarterDays = 65
        PostValuationQuarterDays = 27
    }
    # Domestic games, overseas games, social, marketing, FinTech, business services, others.
    FY26NineMonths = @('140.3','56.3','96.25','124.785','135.826','48.0','7.118')
    Q426 = @('42.3','21.0','31.6','49.0','45.0','20.4','2.7')
    FY27Volume = @('.045','.062','.018','.115','.058','.255','.015')
    FY27Yield = @('.048','.045','.010','.041','.015','-.025','.022')
    # Q4 2026 normalized, on the same development, media and lease basis as the model.
    Q426Operating = @{ Margin='.275'; DA='3.45'; Capex='12.8'; Other='1.05'; RegularWC='-0.7'; PrepaidWC='2.0' }
    Q426Gross = @('.630','.611','.627','.505','.528','.408','-.220')
    Q426Overhead = @('.061','.146','.068')
    P3DomesticDrop = '.1033'
    P3MarketingDrop = '.070'
    P4DomesticGap = '.020'
    P4MarketingGap = '.028'
    P5DomesticGap = '.005'
    P5MarketingGap = '.010'
    # Gross margin points 1, 5, 10. Alternate named cost splits are calculated from each segment's total cost.
    Gross1 = @('.632','.614','.632','.523','.532','.425','-.160')
    # S&M, shared model/product R&D, other G&A (with equity compensation in the cost base).
    Overhead1 = @('.060','.130','.071')
    OperatingCashRatio = '.120'
    EarlyCapexRatio = '.232'
    EarlyDARatio = '.112'
    EarlyOtherRatio = '.031'
    EarlyNetWCRatio = '-.150'
    # Candidate historical evidence bounds use input-native units.
    Tests = @{
        G = @('.021','.041')
        MoatReturn = @('.110','.235')
        UnlistedRecovery = @('.40','.82')
        ListedRecovery = @('.82','.98')
        FifthYearAdMarginShift = @('-.075','.055')
        FifthYearGamesYieldShift = @('-.045','.035')
        FifthYearAdsYieldShift = @('-.055','.040')
        FifthYearCloudYieldShift = @('-.125','.090')
        TerminalCapexShift = @('-.023','.045')
        EarlyCapexShift = @('-.053','.055')
        PrepaidPersistentShift = @('-7','10')
        TerminalTax = @('.180','.250')
        MinimumCash = @('11','23')
        TrappedCash = @('4','24')
        Interest = @('.030','.052')
    }
    Recovery = @{ Cash='18'; Portfolio='23'; OperatingAssets='22'; SeniorClaims='85'; OtherClaimsAndCosts='6'; Period=3 }
    Paths = @{
        A = @{
            Name='Weixin compounds'
            Volume=@('.045','.075','.020','.082','.053','.169','.025')
            Yield=@('.060','.064','.046','.067','.044','-.018','.020')
            Gross5=@('.679','.654','.641','.577','.545','.488','.11')
            Gross10=@('.663','.631','.614','.573','.536','.479','.10')
            Overhead5=@('.055','.105','.065')
            Overhead10=@('.057','.101','.065')
            Capex5='.133'; Capex10='.103'; DA5='.110'; DA10='.084'; Other5='.030'; Other10='.026'
            Wc5='-.125'; Wc10='-.101'; Prepaid=@('12.0','9.0','8.0','7.0','7.0')
            EventMultipliers=@('1','1','1','1','1','1','1')
            AssetWriteOff='0'; DebtTransferred='0'; Proceeds='0'; PortfolioLoss='0'; CashLoss='0'
            Moat=$true
        }
        B = @{
            Name='AI utility scales'
            Volume=@('.051','.091','.023','.099','.064','.391','.031')
            Yield=@('.065','.075','.047','.075','.050','-.047','.029')
            Gross5=@('.683','.670','.643','.588','.553','.553','.15')
            Gross10=@('.668','.651','.624','.582','.546','.540','.13')
            Overhead5=@('.057','.121','.063')
            Overhead10=@('.056','.108','.063')
            Capex5='.194'; Capex10='.133'; DA5='.145'; DA10='.115'; Other5='.032'; Other10='.028'
            Wc5='-.085'; Wc10='-.060'; Prepaid=@('17.0','19.0','20.0','18.0','17.0')
            EventMultipliers=@('1','1','1','1','1','1','1')
            AssetWriteOff='0'; DebtTransferred='0'; Proceeds='0'; PortfolioLoss='0'; CashLoss='0'
            Moat=$true
        }
        C = @{
            Name='Commerce migrates'
            Volume=@('.037','.065','-.019','.018','.048','.145','.018')
            Yield=@('.043','.054','-.007','.007','.027','-.041','.018')
            Gross5=@('.653','.631','.575','.466','.489','.432','.04')
            Gross10=@('.647','.617','.562','.475','.485','.441','.05')
            Overhead5=@('.067','.117','.077')
            Overhead10=@('.064','.103','.075')
            Capex5='.124'; Capex10='.097'; DA5='.109'; DA10='.085'; Other5='.028'; Other10='.023'
            Wc5='-.086'; Wc10='-.075'; Prepaid=@('10.0','7.0','5.0','5.0','5.0')
            EventMultipliers=@('1','1','1','1','1','1','1')
            AssetWriteOff='0'; DebtTransferred='0'; Proceeds='0'; PortfolioLoss='0'; CashLoss='0'
            Moat=$false
        }
        D = @{
            Name='Foreign assets severed'
            Volume=@('.046','.050','.017','.082','.052','.139','.021')
            Yield=@('.056','.043','.040','.064','.041','-.024','.018')
            Gross5=@('.666','.601','.623','.560','.537','.463','.09')
            Gross10=@('.656','.613','.607','.566','.529','.470','.08')
            Overhead5=@('.061','.108','.072')
            Overhead10=@('.058','.103','.069')
            Capex5='.127'; Capex10='.098'; DA5='.109'; DA10='.082'; Other5='.031'; Other10='.026'
            Wc5='-.122'; Wc10='-.098'; Prepaid=@('11.0','8.0','7.0','6.0','6.0')
            EventMultipliers=@('1','.49','1','1','1','.96','.95')
            AssetWriteOff='9.0'; DebtTransferred='3.0'; Proceeds='10.5'; PortfolioLoss='3.0'; CashLoss='0'
            PrepaidTransfer='0.5'; WorkingCapitalTransfer='-0.7'
            Moat=$true
        }
        E = @{
            Name='Domestic rights curtailed'
            Volume=@('.022','.052','.017','.053','.043','.131','.016')
            Yield=@('.039','.043','.031','.044','.036','-.023','.011')
            Gross5=@('.602','.600','.522','.453','.455','.408','.05')
            Gross10=@('.598','.605','.530','.463','.457','.428','.06')
            Overhead5=@('.067','.123','.087')
            Overhead10=@('.063','.106','.080')
            Capex5='.105'; Capex10='.088'; DA5='.094'; DA10='.079'; Other5='.027'; Other10='.022'
            Wc5='-.057'; Wc10='-.054'; Prepaid=@('11.0','4.0','3.0','3.0','3.0')
            EventMultipliers=@('.45','.86','.39','.33','.39','.55','.60')
            AssetWriteOff='45.0'; DebtTransferred='14.0'; Proceeds='0'; PortfolioLoss='20.0'; CashLoss='18.0'
            PrepaidTransfer='6.0'; WorkingCapitalTransfer='-9.0'
            Moat=$false
        }
    }
}
