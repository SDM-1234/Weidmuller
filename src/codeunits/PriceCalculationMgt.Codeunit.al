namespace WM.WeidmullerDEV.SalesPricing;
using Microsoft.Pricing.PriceList;
codeunit 50026 "Price Calculation Mgt"
{
    trigger OnRun()
    begin
        // This codeunit is used as an extension point
    end;

    // This procedure returns the specificity level of a price source
    // Higher number = more specific source
    // We use this to prioritize Customer Price Group over All Customers
    procedure GetPriceSourceSpecificity(PriceListLine: Record "Price List Line"): Integer
    var
        SourceSpecificity: Integer;
    begin
        // Priority levels:
        // 100 = Customer Price Group (most specific, preferred)
        // 90  = Customer (specific)
        // 50  = All Customers (least specific, fallback)

        SourceSpecificity := 50; // Default to "All Customers" (least specific)

        // Check the Source Type field in Price List Line to determine specificity
        case PriceListLine."Source Type" of
            PriceListLine."Source Type"::"Customer Price Group":
                SourceSpecificity := 100; // Most specific - prioritize this
            PriceListLine."Source Type"::Customer:
                SourceSpecificity := 90;  // Specific to customer
            PriceListLine."Source Type"::"All Customers":
                SourceSpecificity := 50;  // Least specific - only use as fallback
        end;

        exit(SourceSpecificity);
    end;

    // This procedure compares two prices considering:
    // 1. Source priority (Customer Price Group > All Customers)
    // 2. Price amount (lower is better when sources are equivalent)
    // 3. Acceptable price range (50% difference tolerance)
    procedure IsBetterPriceWithSourcePriority(
        var CurrentPriceListLine: Record "Price List Line";
        CurrentPrice: Decimal;
        BestPriceListLine: Record "Price List Line"): Boolean
    var
        CurrentSourceSpecificity: Integer;
        BestSourceSpecificity: Integer;
        PriceRatioDifference: Decimal;
        MaxAcceptableDifference: Decimal;
    begin
        // Calculate the line amount (unit price * (1 - discount %))
        CurrentPriceListLine."Line Amount" := CurrentPrice * (1 - CurrentPriceListLine."Line Discount %" / 100);

        // If no best price exists yet, current price becomes the best
        if not BestPriceListLine.IsRealLine() then
            exit(true);

        // Get source specificity for both prices
        CurrentSourceSpecificity := GetPriceSourceSpecificity(CurrentPriceListLine);
        BestSourceSpecificity := GetPriceSourceSpecificity(BestPriceListLine);

        // Max acceptable difference is 50% (configurable)
        MaxAcceptableDifference := 0.50;

        // ===== PRIORITY RULE 1: Prefer more specific sources =====
        if CurrentSourceSpecificity > BestSourceSpecificity then begin
            // Current price is from a more specific source (e.g., Customer Price Group vs All Customers)

            // Check if price difference is within acceptable range
            if BestPriceListLine."Line Amount" > 0 then begin
                // Calculate how much more expensive current price is vs best price
                PriceRatioDifference := (CurrentPriceListLine."Line Amount" / BestPriceListLine."Line Amount") - 1;

                // If price difference is within acceptable range, use the more specific source
                if PriceRatioDifference <= MaxAcceptableDifference then
                    exit(true);  // Use this more specific source
                // else: Price difference too high, ignore source priority and compare amounts
            end;

            // If we get here, the more specific source is too expensive, so don't use it
            exit(false);
        end;

        // ===== PRIORITY RULE 2: Same source, pick lower price =====
        if CurrentSourceSpecificity = BestSourceSpecificity then
            exit(CurrentPriceListLine."Line Amount" < BestPriceListLine."Line Amount");

        // ===== PRIORITY RULE 3: Less specific source, don't use it =====
        // If current source is less specific than best source, don't switch
        exit(false);
    end;
}