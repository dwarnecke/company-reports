# Changes from initial assumptions in decimal percentage points unless noted.
# Ranges are one-at-a-time, and the signed endpoints are inputs, not target values.
$ranges = @(
    @{Key='Growth'; Low=-0.010; High=0.005}
    @{Key='Yield'; Low=-0.010; High=0.008}
    @{Key='DeliveryCost'; Low=-0.014; High=0.026}
    @{Key='Capex'; Low=-0.007; High=0.017}
    @{Key='Return'; Low=-0.028; High=0.020}
    @{Key='Tax'; Low=-0.025; High=0.025}
    @{Key='DebtCost'; Low=-0.004; High=0.011}
    @{Key='PaymentVolume'; Low=-0.010; High=0.012}
    @{Key='CoreAccounts'; Low=-0.018; High=0.019}
    @{Key='CapitalClients'; Low=-0.013; High=0.017}
    @{Key='ContractSpend'; Low=-0.006; High=0.007}
    @{Key='WorkingCapital'; Low=-0.016; High=0.027}
    @{Key='ProgramCost'; Low=-0.004; High=0.010}
    @{Key='PlantAmort'; Low=-0.009; High=0.010}
    @{Key='PPA'; Low=-0.16; High=0.09}
    @{Key='RecoveryMultiple'; Low=-2.0; High=2.5}
)
$finalChanges = @{ PaymentYield=-0.0030; DeliveryCost=0.008 }
