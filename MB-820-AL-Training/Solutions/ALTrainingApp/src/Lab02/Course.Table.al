// Lab 2 — Tables and Pages
// The Course table stores the training course catalog.
// (Field 10 "Level" is added in Lab 5 together with the Course Level enum.)
table 50101 Course
{
    Caption = 'Course';
    DataClassification = CustomerContent;
    LookupPageId = "Course List";
    DrillDownPageId = "Course List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';

            trigger OnValidate()
            begin
                if Name = '' then
                    Error('Course name must have a value.');
            end;
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(4; "Duration (Hours)"; Decimal)
        {
            Caption = 'Duration (Hours)';
            MinValue = 0;
        }
        field(5; Price; Decimal)
        {
            Caption = 'Price';
            MinValue = 0;
        }
        field(6; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
        }
        field(7; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
        }
        // Added in Lab 5 (Enums):
        field(10; Level; Enum "Course Level")
        {
            Caption = 'Level';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(NameKey; Name)
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
    end;
}
