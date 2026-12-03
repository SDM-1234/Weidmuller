namespace WM.WeidmullerDEV;

using Microsoft.Foundation.Attachment;
using Microsoft.Warehouse.History;

pageextension 50175 PostedWhseReceiptList extends "Posted Whse. Receipt List"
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

    actions
    {
        addlast(Processing)
        {
            fileuploadaction(AddAttachmentToSelectedReceipts)
            {
                ApplicationArea = All;
                Caption = 'Add Attachment to Selected Receipts';
                ToolTip = 'Adds the selected file as an attachment to each selected posted warehouse receipt.';
                AllowMultipleFiles = false;
                Image = Attach;

                trigger OnAction(Files: List of [FileUpload])
                var
                    SelectedReceipt: Record "Posted Whse. Receipt Header";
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
        NoReceiptsSelectedErr: Label 'Select at least one posted warehouse receipt.';
        AttachmentsAddedMsg: Label 'The attachment was added to %1 posted warehouse receipt(s).', Comment = '%1 = number of selected posted warehouse receipts.';
}
