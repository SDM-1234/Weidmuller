namespace WM.WeidmullerDEV;

using Microsoft.Foundation.Attachment;
using Microsoft.Warehouse.Document;

pageextension 50000 WarehouseReceiptsList extends "Warehouse Receipts"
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
                SubPageLink = "Table ID" = const(Database::"Warehouse Receipt Header"),
                              "No." = field("No.");

            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            fileuploadaction(AddAttachmentToSelectedReceipts)
            {
                ApplicationArea = All;
                Caption = 'Add Attachment to Selected Receipts';
                ToolTip = 'Adds the selected file as an attachment to each selected warehouse receipt.';
                AllowMultipleFiles = false;
                Image = Attach;

                trigger OnAction(Files: List of [FileUpload])
                var
                    SelectedReceipt: Record "Warehouse Receipt Header";
                    DocumentAttachment: Record "Document Attachment";
                    ReceiptRecordRef: RecordRef;
                    AttachedCount: Integer;
                begin
                    CurrPage.SetSelectionFilter(SelectedReceipt);
                    if not SelectedReceipt.FindSet() then
                        Error(NoReceiptsSelectedErr);

                    repeat
                        Clear(ReceiptRecordRef);
                        ReceiptRecordRef.GetTable(SelectedReceipt);
                        DocumentAttachment.SaveAttachment(Files, ReceiptRecordRef);
                        AttachedCount += 1;
                    until SelectedReceipt.Next() = 0;

                    Message(AttachmentsAddedMsg, AttachedCount);
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref(AddAttachmentToSelectedReceipts_Promoted; AddAttachmentToSelectedReceipts)
            {
            }
        }
    }

    var
        NoReceiptsSelectedErr: Label 'Select at least one warehouse receipt.';
        AttachmentsAddedMsg: Label 'The attachment was added to %1 warehouse receipt(s).', Comment = '%1 = number of selected warehouse receipts.';
}
