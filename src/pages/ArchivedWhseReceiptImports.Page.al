namespace WM.WeidmullerDEV;

page 50171 "Archived Whse. Receipt Imports"
{
    ApplicationArea = All;
    Caption = 'Archived Warehouse Receipt Imports';
    PageType = List;
    SourceTable = "Whse. Receipt Excel Import";
    SourceTableView = where(Processed = const(true));
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number of the imported line.';
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the purchase order for the receipt line.';
                }
                field("Vendor Invoice No."; Rec."Vendor Invoice No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the vendor invoice number stored as the vendor shipment number.';
                }
                field("BOE No."; Rec."BOE No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Bill of Entry number for the receipt.';
                }
                field("BOE Date"; Rec."BOE Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Bill of Entry date for the receipt.';
                }
                field("Packing List No."; Rec."Packing List No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the packing list number for the receipt.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item received.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the purchase order item description.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit of measure for the receipt quantity.';
                }
                field("Qty. to Receive"; Rec."Qty. to Receive")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity received for the item.';
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bin used for the warehouse receipt.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the outstanding quantity on the purchase order line.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the imported line passed validation.';
                }
                field(Reason; Rec.Reason)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies why the imported line did not pass validation.';
                }
                field("Warehouse Receipt No."; Rec."Warehouse Receipt No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the warehouse receipt created for the imported line.';
                }
                field(Processed; Rec.Processed)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the imported line has been processed.';
                }
            }
        }
    }
}
