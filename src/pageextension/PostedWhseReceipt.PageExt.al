namespace WM.WeidmullerDEV;

using Microsoft.Foundation.Attachment;
using Microsoft.Warehouse.History;

pageextension 50176 PostedWhseReceipt extends "Posted Whse. Receipt"
{
    layout
    {
        addlast(FactBoxes)
        {
            part("Attached Documents List"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Documents';
                UpdatePropagation = Both;
                SubPageLink = "Table ID" = const(Database::"Posted Whse. Receipt Header"),
                              "No." = field("No.");
            }
        }
    }
}
