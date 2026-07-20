// Lab 5 — Processing-only report with a request page.
// Loops through courses (respecting filters), optionally shows details
// per course, and finishes with a summary message (OnPostReport).
report 50140 "Course Summary"
{
    Caption = 'Course Summary';
    ProcessingOnly = true;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(Course; Course)
        {
            RequestFilterFields = "Code", "Level";

            trigger OnAfterGetRecord()
            begin
                TotalCourses += 1;
                TotalDuration += Course."Duration (Hours)";

                if Course.Level = Course.Level::Beginner then
                    BeginnerCourses += 1;

                if ShowDetails then
                    Message('%1 (%2) - %3 hours - Level: %4', Course.Name, Course."Code", Course."Duration (Hours)", Course.Level);
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(ShowDetails; ShowDetails)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Course Details';
                        ToolTip = 'Shows a message for every course included in the report.';
                    }
                }
            }
        }
    }

    trigger OnInitReport()
    begin
        ShowDetails := false;
    end;

    trigger OnPostReport()
    begin
        Message('Course Summary\--------------------\Courses found: %1\Beginner courses: %2\Total duration: %3 hours', TotalCourses, BeginnerCourses, TotalDuration);
    end;

    var
        ShowDetails: Boolean;
        TotalCourses: Integer;
        BeginnerCourses: Integer;
        TotalDuration: Decimal;
}
