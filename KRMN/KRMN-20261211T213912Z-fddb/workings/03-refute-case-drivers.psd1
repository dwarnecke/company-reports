@{
    A = @{
        Name='Incumbent Production'; P=0.40d; Fy27=@(242d,330d,190d,173d)
        Strategic=@(1d,1.12d,1.25d,1.37d,1.49d,1.57d,1.63d,1.79d,2.12d,2.18d)
        Tactical=@(1d,1.15d,1.31d,1.47d,1.63d,1.71d,1.78d,1.97d,2.22d,2.28d)
        Space=@(1d,1.09d,1.18d,1.28d,1.38d,1.45d,1.49d,1.62d,1.86d,1.91d)
        Maritime=@(1d,1.08d,1.15d,1.22d,1.29d,1.36d,1.43d,1.50d,1.64d,1.68d)
        Development=@(1d,1.05d,1.10d,1.15d,1.20d,1.23d,1.26d,1.32d,1.46d,1.52d)
        Exposure=@(0.65d,0.85d,0.80d,0d); Price=0.020d; GnaVariable=0.064d; GnaFixed=76d; GnaCapacity=0.057d
        Labor=@(1d,0.989d,0.978d,0.969d,0.960d,0.970d,0.986d,0.976d,0.963d,0.960d)
        Supply=@(1d,1d,0.996d,0.991d,0.989d,1.006d,1.020d,1.009d,1.003d,1.003d)
        PriceConcession=@(0d,0d,0.001d,0.001d,0.003d,0.005d,0.007d,0.009d,0.012d,0.014d)
        Capex=@(0.078d,0.076d,0.073d,0.069d,0.065d,0.062d,0.058d,0.062d,0.058d,0.057d)
        ContractAssets=@(0.27d,0.264d,0.257d,0.249d,0.242d,0.248d,0.255d,0.247d,0.236d,0.232d)
        ContractLiabilities=0.075d; Receivables=0.154d; Inventory=0.051d; EndCoupon=0.065d
    }
    B = @{
        Name='New Platform Wins'; P=0.20d; Fy27=@(267d,355d,196d,180d)
        Strategic=@(1d,1.23d,1.48d,1.77d,2.08d,2.17d,2.29d,2.74d,3.70d,3.81d)
        Tactical=@(1d,1.26d,1.57d,1.92d,2.30d,2.41d,2.51d,3.03d,4.02d,4.14d)
        Space=@(1d,1.19d,1.41d,1.65d,1.91d,2.02d,2.14d,2.48d,3.31d,3.41d)
        Maritime=@(1d,1.17d,1.36d,1.55d,1.76d,1.93d,2.08d,2.31d,2.85d,2.93d)
        Development=@(1d,1.25d,1.48d,1.73d,1.95d,2.02d,2.10d,2.26d,2.57d,2.67d)
        Exposure=@(0.70d,0.90d,0.85d,0d); Price=0.022d; GnaVariable=0.063d; GnaFixed=81d; GnaCapacity=0.055d
        Labor=@(1.012d,1.009d,0.990d,0.970d,0.955d,0.963d,0.990d,0.972d,0.953d,0.951d)
        Supply=@(1.008d,1.010d,1.001d,0.994d,0.987d,1.009d,1.027d,1.009d,0.997d,0.995d)
        PriceConcession=@(0d,0d,0.001d,0.002d,0.002d,0.004d,0.007d,0.010d,0.014d,0.016d)
        Capex=@(0.094d,0.101d,0.098d,0.092d,0.086d,0.083d,0.070d,0.081d,0.074d,0.068d)
        ContractAssets=@(0.283d,0.285d,0.281d,0.276d,0.264d,0.270d,0.278d,0.263d,0.249d,0.240d)
        ContractLiabilities=0.082d; Receivables=0.156d; Inventory=0.060d; EndCoupon=0.067d
    }
    C = @{
        Name='Incumbency Erodes'; P=0.20d; Fy27=@(232d,310d,184d,170d)
        Strategic=@(1d,1.05d,1.07d,1.06d,1.08d,1.11d,1.14d,1.19d,1.31d,1.35d)
        Tactical=@(1d,1.08d,1.08d,1.05d,1.06d,1.10d,1.13d,1.17d,1.28d,1.32d)
        Space=@(1d,1.04d,1.07d,1.10d,1.13d,1.17d,1.20d,1.25d,1.31d,1.35d)
        Maritime=@(1d,1.04d,1.08d,1.12d,1.16d,1.20d,1.23d,1.26d,1.30d,1.33d)
        Development=@(1d,1.03d,1.04d,1.05d,1.05d,1.06d,1.07d,1.10d,1.15d,1.19d)
        Exposure=@(0.70d,0.85d,0.80d,0d); Price=0.005d; GnaVariable=0.068d; GnaFixed=76d; GnaCapacity=0.046d
        Labor=@(1.009d,1.025d,1.050d,1.065d,1.067d,1.083d,1.105d,1.094d,1.074d,1.070d)
        Supply=@(1.002d,1.008d,1.018d,1.028d,1.033d,1.045d,1.060d,1.050d,1.035d,1.032d)
        PriceConcession=@(0d,0.002d,0.005d,0.008d,0.009d,0.011d,0.013d,0.014d,0.014d,0.014d)
        Capex=@(0.075d,0.069d,0.061d,0.059d,0.055d,0.053d,0.047d,0.052d,0.053d,0.053d)
        ContractAssets=@(0.278d,0.278d,0.279d,0.276d,0.274d,0.282d,0.287d,0.275d,0.255d,0.251d)
        ContractLiabilities=0.066d; Receivables=0.163d; Inventory=0.057d; EndCoupon=0.075d
    }
    E = @{
        Name='Procurement Reset'; P=0.15d; Fy27=@(235d,318d,181d,172d)
        Strategic=@(1d,1.09d,1.10d,1.12d,1.15d,1.18d,1.21d,1.27d,1.39d,1.42d)
        Tactical=@(1d,1.11d,1.12d,1.10d,1.12d,1.16d,1.18d,1.23d,1.33d,1.36d)
        Space=@(1d,1.07d,1.10d,1.14d,1.18d,1.24d,1.29d,1.34d,1.43d,1.46d)
        Maritime=@(1d,1.05d,1.09d,1.13d,1.17d,1.21d,1.24d,1.28d,1.35d,1.38d)
        Development=@(1d,1.04d,1.05d,1.02d,1d,0.99d,0.99d,1.01d,1.06d,1.10d)
        Exposure=@(0.55d,0.75d,0.80d,0d); Price=0.018d; GnaVariable=0.066d; GnaFixed=75d; GnaCapacity=0.048d
        Labor=@(1d,1.006d,1.020d,1.036d,1.044d,1.058d,1.079d,1.064d,1.047d,1.043d)
        Supply=@(1d,1.003d,1.008d,1.013d,1.019d,1.028d,1.044d,1.035d,1.021d,1.019d)
        PriceConcession=@(0d,0.001d,0.003d,0.005d,0.007d,0.009d,0.011d,0.011d,0.012d,0.012d)
        Capex=@(0.073d,0.068d,0.063d,0.058d,0.055d,0.052d,0.047d,0.053d,0.054d,0.054d)
        ContractAssets=@(0.272d,0.267d,0.261d,0.256d,0.251d,0.255d,0.260d,0.249d,0.235d,0.232d)
        ContractLiabilities=0.071d; Receivables=0.158d; Inventory=0.053d; EndCoupon=0.070d
    }
}
