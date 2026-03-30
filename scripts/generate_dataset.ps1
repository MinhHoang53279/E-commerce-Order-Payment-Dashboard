param(
    [int]$OrderCount = 3200,
    [string]$OutputPath = ""
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($OutputPath)) {
    $OutputPath = Join-Path $PSScriptRoot "..\data\ecommerce_orders.csv"
}

$outputDirectory = Split-Path -Parent $OutputPath
if (-not (Test-Path $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
}

$script:rand = [System.Random]::new(42)
$script:customerPool = New-Object System.Collections.Generic.List[string]
$script:customerCounter = 1

function Get-WeightedChoice {
    param([array]$Items)

    $totalWeight = 0.0
    foreach ($item in $Items) {
        $totalWeight += [double]$item.Weight
    }

    $roll = $script:rand.NextDouble() * $totalWeight
    $running = 0.0
    foreach ($item in $Items) {
        $running += [double]$item.Weight
        if ($roll -le $running) {
            return $item
        }
    }

    return $Items[-1]
}

function Clamp {
    param(
        [double]$Value,
        [double]$Min,
        [double]$Max
    )

    return [Math]::Min($Max, [Math]::Max($Min, $Value))
}

function Get-CustomerId {
    if ($script:customerPool.Count -eq 0 -or ($script:customerPool.Count -lt 1750 -and $script:rand.NextDouble() -lt 0.57)) {
        $customerId = "CUS{0:d4}" -f $script:customerCounter
        $script:customerCounter += 1
        $script:customerPool.Add($customerId)
        return $customerId
    }

    return $script:customerPool[$script:rand.Next(0, $script:customerPool.Count)]
}

$products = @(
    [pscustomobject]@{ ProductName = "Wireless Earbuds"; Category = "Electronics"; UnitPrice = 690000; Weight = 10 },
    [pscustomobject]@{ ProductName = "Power Bank 10000mAh"; Category = "Electronics"; UnitPrice = 490000; Weight = 8 },
    [pscustomobject]@{ ProductName = "Bluetooth Speaker"; Category = "Electronics"; UnitPrice = 850000; Weight = 6 },
    [pscustomobject]@{ ProductName = "Phone Stand"; Category = "Electronics"; UnitPrice = 120000; Weight = 5 },
    [pscustomobject]@{ ProductName = "Oversized T-Shirt"; Category = "Fashion"; UnitPrice = 220000; Weight = 9 },
    [pscustomobject]@{ ProductName = "Slim Jeans"; Category = "Fashion"; UnitPrice = 420000; Weight = 7 },
    [pscustomobject]@{ ProductName = "Running Shoes"; Category = "Fashion"; UnitPrice = 980000; Weight = 8 },
    [pscustomobject]@{ ProductName = "Midi Dress"; Category = "Fashion"; UnitPrice = 560000; Weight = 6 },
    [pscustomobject]@{ ProductName = "Vitamin C Serum"; Category = "Beauty"; UnitPrice = 340000; Weight = 8 },
    [pscustomobject]@{ ProductName = "Daily Sunscreen"; Category = "Beauty"; UnitPrice = 280000; Weight = 8 },
    [pscustomobject]@{ ProductName = "Matte Lipstick"; Category = "Beauty"; UnitPrice = 190000; Weight = 7 },
    [pscustomobject]@{ ProductName = "Repair Shampoo"; Category = "Beauty"; UnitPrice = 260000; Weight = 6 },
    [pscustomobject]@{ ProductName = "Canvas Tote Bag"; Category = "Accessories"; UnitPrice = 180000; Weight = 7 },
    [pscustomobject]@{ ProductName = "Classic Sunglasses"; Category = "Accessories"; UnitPrice = 320000; Weight = 5 },
    [pscustomobject]@{ ProductName = "Mini Wallet"; Category = "Accessories"; UnitPrice = 250000; Weight = 5 },
    [pscustomobject]@{ ProductName = "Watch Strap"; Category = "Accessories"; UnitPrice = 150000; Weight = 4 },
    [pscustomobject]@{ ProductName = "Aroma Diffuser"; Category = "Home Living"; UnitPrice = 410000; Weight = 5 },
    [pscustomobject]@{ ProductName = "Bedsheet Set"; Category = "Home Living"; UnitPrice = 650000; Weight = 5 },
    [pscustomobject]@{ ProductName = "Storage Box"; Category = "Home Living"; UnitPrice = 140000; Weight = 4 },
    [pscustomobject]@{ ProductName = "Table Lamp"; Category = "Home Living"; UnitPrice = 360000; Weight = 4 }
)

$regions = @(
    [pscustomobject]@{ Name = "Ho Chi Minh City"; Weight = 32; RiskModifier = 0.02; PendingBonus = 0.02; CancelBonus = 0.05; ReturnBonus = 0.02 },
    [pscustomobject]@{ Name = "Ha Noi"; Weight = 25; RiskModifier = 0.01; PendingBonus = 0.01; CancelBonus = 0.02; ReturnBonus = 0.01 },
    [pscustomobject]@{ Name = "Da Nang"; Weight = 12; RiskModifier = 0.00; PendingBonus = 0.00; CancelBonus = 0.01; ReturnBonus = 0.01 },
    [pscustomobject]@{ Name = "Can Tho"; Weight = 10; RiskModifier = 0.015; PendingBonus = 0.02; CancelBonus = 0.03; ReturnBonus = 0.01 },
    [pscustomobject]@{ Name = "Hai Phong"; Weight = 11; RiskModifier = 0.01; PendingBonus = 0.01; CancelBonus = 0.015; ReturnBonus = 0.01 },
    [pscustomobject]@{ Name = "Binh Duong"; Weight = 10; RiskModifier = 0.005; PendingBonus = 0.01; CancelBonus = 0.01; ReturnBonus = 0.005 }
)

$affiliateSources = @(
    [pscustomobject]@{ Name = "Facebook Ads"; Weight = 24; SuccessModifier = -0.03; CancelBonus = 0.03 },
    [pscustomobject]@{ Name = "TikTok Affiliate"; Weight = 22; SuccessModifier = -0.08; CancelBonus = 0.05 },
    [pscustomobject]@{ Name = "KOL/KOC"; Weight = 12; SuccessModifier = -0.05; CancelBonus = 0.04 },
    [pscustomobject]@{ Name = "Google Organic"; Weight = 18; SuccessModifier = 0.04; CancelBonus = -0.01 },
    [pscustomobject]@{ Name = "Email"; Weight = 8; SuccessModifier = 0.06; CancelBonus = -0.02 },
    [pscustomobject]@{ Name = "Direct"; Weight = 16; SuccessModifier = 0.05; CancelBonus = -0.01 }
)

$monthWeights = @(
    [pscustomobject]@{ Month = 1; Weight = 0.85 },
    [pscustomobject]@{ Month = 2; Weight = 0.78 },
    [pscustomobject]@{ Month = 3; Weight = 0.90 },
    [pscustomobject]@{ Month = 4; Weight = 0.95 },
    [pscustomobject]@{ Month = 5; Weight = 1.00 },
    [pscustomobject]@{ Month = 6; Weight = 1.02 },
    [pscustomobject]@{ Month = 7; Weight = 1.05 },
    [pscustomobject]@{ Month = 8; Weight = 1.00 },
    [pscustomobject]@{ Month = 9; Weight = 1.08 },
    [pscustomobject]@{ Month = 10; Weight = 1.15 },
    [pscustomobject]@{ Month = 11; Weight = 1.25 },
    [pscustomobject]@{ Month = 12; Weight = 1.35 }
)

function Get-PaymentMethodOptions {
    param([string]$AffiliateSource)

    switch ($AffiliateSource) {
        "TikTok Affiliate" {
            return @(
                [pscustomobject]@{ Name = "COD"; Weight = 42 },
                [pscustomobject]@{ Name = "MoMo"; Weight = 26 },
                [pscustomobject]@{ Name = "SePay Bank Transfer"; Weight = 20 },
                [pscustomobject]@{ Name = "Card"; Weight = 12 }
            )
        }
        "Facebook Ads" {
            return @(
                [pscustomobject]@{ Name = "COD"; Weight = 35 },
                [pscustomobject]@{ Name = "MoMo"; Weight = 28 },
                [pscustomobject]@{ Name = "SePay Bank Transfer"; Weight = 25 },
                [pscustomobject]@{ Name = "Card"; Weight = 12 }
            )
        }
        "KOL/KOC" {
            return @(
                [pscustomobject]@{ Name = "COD"; Weight = 30 },
                [pscustomobject]@{ Name = "MoMo"; Weight = 30 },
                [pscustomobject]@{ Name = "SePay Bank Transfer"; Weight = 24 },
                [pscustomobject]@{ Name = "Card"; Weight = 16 }
            )
        }
        "Google Organic" {
            return @(
                [pscustomobject]@{ Name = "COD"; Weight = 20 },
                [pscustomobject]@{ Name = "MoMo"; Weight = 32 },
                [pscustomobject]@{ Name = "SePay Bank Transfer"; Weight = 28 },
                [pscustomobject]@{ Name = "Card"; Weight = 20 }
            )
        }
        "Email" {
            return @(
                [pscustomobject]@{ Name = "COD"; Weight = 15 },
                [pscustomobject]@{ Name = "MoMo"; Weight = 30 },
                [pscustomobject]@{ Name = "SePay Bank Transfer"; Weight = 30 },
                [pscustomobject]@{ Name = "Card"; Weight = 25 }
            )
        }
        Default {
            return @(
                [pscustomobject]@{ Name = "COD"; Weight = 18 },
                [pscustomobject]@{ Name = "MoMo"; Weight = 34 },
                [pscustomobject]@{ Name = "SePay Bank Transfer"; Weight = 28 },
                [pscustomobject]@{ Name = "Card"; Weight = 20 }
            )
        }
    }
}

function Get-PaymentStatus {
    param(
        [string]$PaymentMethod,
        [pscustomobject]$Affiliate,
        [pscustomobject]$Region
    )

    switch ($PaymentMethod) {
        "MoMo" {
            $success = 0.93
            $pending = 0.05
        }
        "SePay Bank Transfer" {
            $success = 0.90
            $pending = 0.07
        }
        "Card" {
            $success = 0.88
            $pending = 0.07
        }
        Default {
            $success = 0.70
            $pending = 0.18
        }
    }

    $success += $Affiliate.SuccessModifier - $Region.RiskModifier
    $pending += $Region.PendingBonus
    if ($PaymentMethod -eq "COD") {
        $pending += 0.02
    }

    $success = Clamp -Value $success -Min 0.56 -Max 0.96
    $pending = Clamp -Value $pending -Min 0.03 -Max 0.28
    $failed = [Math]::Round(1 - $success - $pending, 4)

    if ($failed -lt 0.02) {
        $success -= (0.02 - $failed)
        $failed = 0.02
    }

    $roll = $script:rand.NextDouble()
    if ($roll -lt $success) {
        return "Success"
    }

    if ($roll -lt ($success + $pending)) {
        return "Pending"
    }

    return "Failed"
}

function Get-OrderStatus {
    param(
        [string]$PaymentMethod,
        [string]$PaymentStatus,
        [pscustomobject]$Affiliate,
        [pscustomobject]$Region
    )

    if ($PaymentStatus -eq "Failed") {
        return "Cancelled"
    }

    if ($PaymentStatus -eq "Pending") {
        if ($PaymentMethod -eq "COD") {
            $cancelChance = Clamp -Value (0.22 + $Affiliate.CancelBonus + $Region.CancelBonus) -Min 0.18 -Max 0.40
            $shippedChance = 0.30
        }
        else {
            $cancelChance = Clamp -Value (0.15 + $Affiliate.CancelBonus + $Region.CancelBonus) -Min 0.10 -Max 0.32
            $shippedChance = 0.20
        }

        $processingChance = 1 - $cancelChance - $shippedChance
        $roll = $script:rand.NextDouble()
        if ($roll -lt $cancelChance) {
            return "Cancelled"
        }
        if ($roll -lt ($cancelChance + $shippedChance)) {
            return "Shipped"
        }
        return "Processing"
    }

    if ($PaymentMethod -eq "COD") {
        $returnChance = Clamp -Value (0.08 + $Region.ReturnBonus) -Min 0.05 -Max 0.14
        if ($script:rand.NextDouble() -lt $returnChance) {
            return "Returned"
        }
        return "Completed"
    }

    $returnChance = Clamp -Value (0.04 + $Region.ReturnBonus) -Min 0.03 -Max 0.08
    $roll = $script:rand.NextDouble()
    if ($roll -lt $returnChance) {
        return "Returned"
    }
    if ($roll -lt ($returnChance + 0.22)) {
        return "Shipped"
    }
    if ($roll -lt ($returnChance + 0.22 + 0.14)) {
        return "Processing"
    }
    return "Completed"
}

$rows = New-Object System.Collections.Generic.List[object]

for ($i = 0; $i -lt $OrderCount; $i++) {
    $monthChoice = Get-WeightedChoice -Items $monthWeights
    $month = [int]$monthChoice.Month
    $daysInMonth = [DateTime]::DaysInMonth(2025, $month)
    $day = $script:rand.Next(1, $daysInMonth + 1)
    $hour = $script:rand.Next(8, 23)
    $minute = $script:rand.Next(0, 60)
    $second = $script:rand.Next(0, 60)
    $orderDate = Get-Date -Year 2025 -Month $month -Day $day -Hour $hour -Minute $minute -Second $second

    $customerId = Get-CustomerId
    $region = Get-WeightedChoice -Items $regions
    $product = Get-WeightedChoice -Items $products
    $affiliate = Get-WeightedChoice -Items $affiliateSources
    $paymentMethod = (Get-WeightedChoice -Items (Get-PaymentMethodOptions -AffiliateSource $affiliate.Name)).Name

    $quantity = switch ($script:rand.NextDouble()) {
        { $_ -lt 0.62 } { 1; break }
        { $_ -lt 0.86 } { 2; break }
        { $_ -lt 0.96 } { 3; break }
        Default { 4 }
    }

    $paymentStatus = Get-PaymentStatus -PaymentMethod $paymentMethod -Affiliate $affiliate -Region $region
    $orderStatus = Get-OrderStatus -PaymentMethod $paymentMethod -PaymentStatus $paymentStatus -Affiliate $affiliate -Region $region
    $revenue = [int]($quantity * [int]$product.UnitPrice)

    $rows.Add([pscustomobject]@{
        order_date = $orderDate
        customer_id = $customerId
        region = $region.Name
        product_name = $product.ProductName
        category = $product.Category
        quantity = $quantity
        unit_price = [int]$product.UnitPrice
        revenue = $revenue
        payment_method = $paymentMethod
        payment_status = $paymentStatus
        order_status = $orderStatus
        affiliate_source = $affiliate.Name
    })
}

$sortedRows = $rows | Sort-Object order_date
$exportRows = for ($index = 0; $index -lt $sortedRows.Count; $index++) {
    $row = $sortedRows[$index]
    [pscustomobject]@{
        order_id = "ORD{0:d5}" -f ($index + 1)
        order_date = $row.order_date.ToString("yyyy-MM-dd HH:mm:ss")
        customer_id = $row.customer_id
        region = $row.region
        product_name = $row.product_name
        category = $row.category
        quantity = $row.quantity
        unit_price = $row.unit_price
        revenue = $row.revenue
        payment_method = $row.payment_method
        payment_status = $row.payment_status
        order_status = $row.order_status
        affiliate_source = $row.affiliate_source
    }
}

$exportRows | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8
Write-Output "Generated $($exportRows.Count) orders at $OutputPath"
