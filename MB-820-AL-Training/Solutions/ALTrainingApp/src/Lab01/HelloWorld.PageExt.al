// Lab 1 — Your First AL Project
// Page extension on the standard Customer List:
//  - shows a message when the page opens (OnOpenPage trigger)
//  - adds a "Show Today" action to the Processing menu
pageextension 50100 "Customer List HelloWorld" extends "Customer List"
{
    actions
    {
        addlast(Processing)
        {
            action("Show Today")
            {
                ApplicationArea = All;
                Caption = 'Show Today';
                ToolTip = 'Shows today''s date in a message.';
                Image = Calendar;

                trigger OnAction()
                begin
                    Message('Today is %1', Today);
                end;
            }
        }
    }

    trigger OnOpenPage();
    begin
        Message('Hello from my first AL extension!');
    end;
}
