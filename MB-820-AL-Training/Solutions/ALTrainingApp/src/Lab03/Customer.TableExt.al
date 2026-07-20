// Lab 3 — Table extension on the standard Customer table.
// Adds two training-related fields. Extension field numbers must be
// inside the app idRange (50100-50149).
tableextension 50110 "Customer Training Ext" extends Customer
{
    fields
    {
        field(50100; "Favourite Course Code"; Code[20])
        {
            Caption = 'Favourite Course';
            DataClassification = CustomerContent;
            TableRelation = Course.Code;
            ValidateTableRelation = true;
        }
        field(50101; "Training Budget"; Decimal)
        {
            Caption = 'Training Budget';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            begin
                if "Training Budget" > 10000 then
                    Message('Note: a training budget above 10,000 requires management approval.');
            end;
        }
    }
}
