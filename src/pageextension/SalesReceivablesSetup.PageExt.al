namespace WM.WeidmullerDEV;

using Microsoft.Sales.Setup;

pageextension 50050 SalesReceivablesSetup extends "Sales & Receivables Setup"
{
    layout
    {
        // Add changes to page layout here
        addlast(content)
        {
            group(Weidmuller)
            {
                field("Sales Quote Expiring - Emails"; Rec."Sales Quote Expiring - Emails")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Quote Expiring - Emails field.';
                }
                field("Starting Line No."; Rec."Starting Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Starting Line No. field.', Comment = '%';
                }
                field("Ending Line No."; Rec."Ending Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ending Line No. field.', Comment = '%';
                }
                field("Request Delivery Date Formula"; Rec."Request Delivery Date Formula")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Request Delivery Date Formula field.';

                }
                field("Override Std. Sale Price Calculation"; Rec."Override Std. Sale Price Calculation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether Customer Price Group sales prices take precedence over All Customers sales prices.';
                }
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}