report 50017 "GOT Add Resource Capacity"
{
    // 1150-51 180518 SHTOMA New Object

    Caption = 'Add Resource Capacity';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Resource; Resource)
        {
            column(ReportForNavId_1100560000; 1100560000)
            {
            }

            trigger OnAfterGetRecord()
            begin
                AddCapacity();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(StartDate; StartDate)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Starting Date';
                }
                field(EndDate; EndDate)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Ending Date';

                    trigger OnValidate()
                    begin
                        if StartDate > EndDate then
                            Error(Text000);
                    end;
                }
                field(WorkTemplateCode; WorkTemplateCode)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Work-Hour Template';
                    LookupPageId = "Work-Hour Templates";
                    TableRelation = "Work-Hour Template";

                    trigger OnValidate()
                    begin
                        WorkTemplateCodeOnAfterValidat();
                    end;
                }
                field(Monday; WorkTemplateRec.Monday)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Monday';
                    MaxValue = 24;
                    MinValue = 0;

                    trigger OnValidate()
                    begin
                        WorkTemplateRecMondayOnAfterVa();
                    end;
                }
                field(Tuesday; WorkTemplateRec.Tuesday)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Tuesday';
                    MaxValue = 24;
                    MinValue = 0;

                    trigger OnValidate()
                    begin
                        WorkTemplateRecTuesdayOnAfterV();
                    end;
                }
                field(Wednesday; WorkTemplateRec.Wednesday)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Wednesday';
                    MaxValue = 24;
                    MinValue = 0;

                    trigger OnValidate()
                    begin
                        WorkTemplateRecWednesdayOnAfte();
                    end;
                }
                field(Thursday; WorkTemplateRec.Thursday)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Thursday';
                    MaxValue = 24;
                    MinValue = 0;

                    trigger OnValidate()
                    begin
                        WorkTemplateRecThursdayOnAfter();
                    end;
                }
                field(Friday; WorkTemplateRec.Friday)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Friday';
                    MaxValue = 24;
                    MinValue = 0;

                    trigger OnValidate()
                    begin
                        WorkTemplateRecFridayOnAfterVa();
                    end;
                }
                field(Saturday; WorkTemplateRec.Saturday)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Saturday';
                    MaxValue = 24;
                    MinValue = 0;

                    trigger OnValidate()
                    begin
                        WorkTemplateRecSaturdayOnAfter();
                    end;
                }
                field(Sunday; WorkTemplateRec.Sunday)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sunday';
                    MaxValue = 24;
                    MinValue = 0;

                    trigger OnValidate()
                    begin
                        WorkTemplateRecSundayOnAfterVa();
                    end;
                }
                field(WeekTotal; WeekTotal)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Week Total';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        StartDate := 0D;
        EndDate := 0D;
        WorkTemplateCode := '';
    end;

    trigger OnPostReport()
    begin
        if ChangedDays > 1 then
            Message(Text006, ChangedDays)
        else
            if ChangedDays = 1 then
                Message(Text007, ChangedDays)
            else
                Message(Text008);
    end;

    trigger OnPreReport()
    begin
        if WeekTotal <= 0 then
            Error(Text001);

        if StartDate = 0D then
            Error(Text002);

        if EndDate = 0D then
            Error(Text003);

        if not Confirm(Text004, false) then
            exit;

        if CompanyInformation.Get() then
            if CompanyInformation."Base Calendar Code" <> '' then
                //EVVM<<
                // CalendarCustomized :=
                //   CalendarMgmt.CustomizedChangesExist(CalChange."source type"::Company, '', '', CompanyInformation."Base Calendar Code");
                CalendarCustomized := CalendarMgmt.CustomizedChangesExist(CompanyInformation);
        //EVVM>>
    end;

    var
        CompanyInformation: Record "Company Information";
        CalChange: Record "Customized Calendar Change";
        WorkTemplateRec: Record "Work-Hour Template";
        CalendarMgmt: Codeunit "Calendar Management";
        CalendarCustomized: Boolean;
        WorkTemplateCode: Code[10];
        EndDate: Date;
        StartDate: Date;
        TempDate: Date;
        WeekTotal: Decimal;
        ChangedDays: Integer;
        Text004: Label 'Do you want to change the capacity for resources?', Comment = 'Do you want to change the capacity for NO No.?';
        Text008: Label 'The capacity change was unsuccessful.';
        Text006: Label 'The capacity for %1 days was changed successfully.';
        Text007: Label 'The capacity for %1 day was changed successfully.';
        Text000: Label 'The starting date is later than the ending date.';
        Text003: Label 'You must fill in the Ending Date field.';
        Text002: Label 'You must fill in the Starting Date field.';
        Text001: Label 'You must select a work-hour template.';

    procedure SelectCapacity() Hours: Decimal
    begin
        case Date2dwy(TempDate, 1) of
            1:
                Hours := WorkTemplateRec.Monday;
            2:
                Hours := WorkTemplateRec.Tuesday;
            3:
                Hours := WorkTemplateRec.Wednesday;
            4:
                Hours := WorkTemplateRec.Thursday;
            5:
                Hours := WorkTemplateRec.Friday;
            6:
                Hours := WorkTemplateRec.Saturday;
            7:
                Hours := WorkTemplateRec.Sunday;
        end;
    end;

    procedure SumWeekTotal()
    begin
        WeekTotal := WorkTemplateRec.Monday + WorkTemplateRec.Tuesday + WorkTemplateRec.Wednesday +
          WorkTemplateRec.Thursday + WorkTemplateRec.Friday + WorkTemplateRec.Saturday + WorkTemplateRec.Sunday;
    end;

    local procedure WorkTemplateCodeOnAfterValidat()
    begin
        if WorkTemplateRec.Get(WorkTemplateCode) then;
        SumWeekTotal();
    end;

    local procedure WorkTemplateRecMondayOnAfterVa()
    begin
        SumWeekTotal();
    end;

    local procedure WorkTemplateRecTuesdayOnAfterV()
    begin
        SumWeekTotal();
    end;

    local procedure WorkTemplateRecWednesdayOnAfte()
    begin
        SumWeekTotal();
    end;

    local procedure WorkTemplateRecThursdayOnAfter()
    begin
        SumWeekTotal();
    end;

    local procedure WorkTemplateRecFridayOnAfterVa()
    begin
        SumWeekTotal();
    end;

    local procedure WorkTemplateRecSaturdayOnAfter()
    begin
        SumWeekTotal();
    end;

    local procedure WorkTemplateRecSundayOnAfterVa()
    begin
        SumWeekTotal();
    end;

    local procedure AddCapacity()
    var
        ResCapacityEntry: Record "Res. Capacity Entry";
        ResCapacityEntry2: Record "Res. Capacity Entry";
        Holiday: Boolean;
        LastEntry: Decimal;
        TempCapacity: Decimal;

    begin
        ResCapacityEntry.Reset();
        ResCapacityEntry.SetCurrentkey("Resource No.", Date);
        ResCapacityEntry.SetRange("Resource No.", Resource."No.");
        TempDate := StartDate;
        ChangedDays := 0;
        repeat
            //EVVM<<
            // IF CalendarCustomized THEN
            //     Holiday :=
            //       CalendarMgmt.CheckCustomizedDateStatus(
            //         CalChange."source type"::Company, '', '', CompanyInformation."Base Calendar Code", TempDate, NewDescription)
            // else
            //     Holiday := CalendarMgmt.CheckDateStatus(CompanyInformation."Base Calendar Code", TempDate, NewDescription);
            if CalendarCustomized then
                Holiday := CalendarMgmt.IsNonworkingDay(TempDate, CalChange);
            //EVVM>>                
            ResCapacityEntry.SetRange(Date, TempDate);
            TempCapacity := 0;
            if ResCapacityEntry.Find('-') then
                repeat
                    TempCapacity := TempCapacity + ResCapacityEntry.Capacity;
                until ResCapacityEntry.Next() = 0;

            ResCapacityEntry2.Reset();
            if ResCapacityEntry2.FindLast() then;
            LastEntry := ResCapacityEntry2."Entry No." + 1;
            ResCapacityEntry2.Reset();
            ResCapacityEntry2."Entry No." := LastEntry;
            ResCapacityEntry2.Capacity := -1 * (TempCapacity - SelectCapacityIncHoliday(Holiday));
            ResCapacityEntry2."Resource No." := Resource."No.";
            ResCapacityEntry2."Resource Group No." := Resource."Resource Group No.";
            ResCapacityEntry2.Date := TempDate;
            if ResCapacityEntry2.Insert(true) then;
            ChangedDays := ChangedDays + 1;
            TempDate := TempDate + 1;
        until TempDate > EndDate;
        Commit();
    end;

    procedure SelectCapacityIncHoliday(Holiday: Boolean) Hours: Decimal
    begin
        if Holiday then
            exit(0)
        else
            exit(SelectCapacity());
    end;

    procedure SetTempDate(LeavePlanEntryDate: Date)
    begin
        WorkTemplateRec.FindFirst();
        TempDate := LeavePlanEntryDate;
    end;
}

