namespace WM.WeidmullerDEV;

using Microsoft.Foundation.Attachment;
using Microsoft.Purchases.History;

pageextension 50014 PostedPurchaseReceipts extends "Posted Purchase Receipts"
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
                SubPageLink = "Table ID" = const(Database::"Purch. Rcpt. Header"),
                              "No." = field("No.");
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
        }
        addafter("&Print")
        {
            group(GRN)
            {
                action("Goods Receipt Note")
                {
                    Image = Report;
                    ApplicationArea = All;
                    ToolTip = 'Executes the Goods Receipt Note action.';

                    trigger OnAction()
                    begin
                        CurrPage.SETSELECTIONFILTER(Rec);
                        PurchRcptHdr.RESET();
                        PurchRcptHdr.COPY(Rec);
                        CLEAR(Rec);
                        REPORT.RUN(50006, TRUE, FALSE, PurchRcptHdr);
                    end;
                }
            }
        }
        addlast(Category_Process)
        {
            actionref(GoodsReceiptNote_Promoted; "Goods Receipt Note")
            {
            }
        }
    }

    var
        PurchRcptHdr: Record "Purch. Rcpt. Header";

}
