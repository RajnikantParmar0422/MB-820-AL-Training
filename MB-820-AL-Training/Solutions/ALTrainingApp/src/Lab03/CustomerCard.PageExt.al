// Lab 3 — Page extension on the standard Customer Card.
// Adds a "Training" group at the end of the General FastTab (anchor: General).
pageextension 50111 "Customer Card Training Ext" extends "Customer Card"
{
    layout
    {
        addlast(General)
        {
            group(Training)
            {
                Caption = 'Training';

                field("Favourite Course Code"; Rec."Favourite Course Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'The course this customer is most interested in.';
                }
                field("Training Budget"; Rec."Training Budget")
                {
                    ApplicationArea = All;
                    ToolTip = 'The approved annual training budget for this customer.';
                }
            }
        }
    }
}
