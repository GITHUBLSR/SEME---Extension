permissionset 50006 "SEME EXTENSION"
{
    Access = Internal;
    Assignable = true;
    Caption = 'SEME Extension', Locked = true;

    Permissions =
         codeunit "GOT SEME Subscriber" = X,
         page "GOT Finance Activities" = X,
         page "GOT Job Ledger Entry WS" = X,
         page "GOT Repur Role Center" = X,
         page "GOT SEME Finance Role Center" = X,
         page "GOT Vendor Bank Acc. FactBox" = X,
         page "GOT WF Record Change FactBox" = X,
         query "GOT Comment Line FA IT" = X,
         query "GOT Customer List RD" = X,
         query "GOT Fixed Asset IT" = X,
         query "GOT G/L Entry RD" = X,
         query "GOT Job RD" = X,
         query "GOT Job Transaction RD" = X,
         query "GOT ProjCost RDDep 22noC trans" = X,
         query "GOT Project Cost RD Dep 22" = X,
         query "GOT Total transaction RD" = X,
         query "GOT Vendor WS" = X,
         report "GOT Add Resource Capacity" = X,
         report "GOT Bank Acc-Detail TrialBal.2" = X,
         report "GOT Combined Def. Summary G/L" = X,
         report "GOT Combined Deferral Summary" = X,
         report "GOT Cust. - Bal. to Date LCY" = X,
         report "GOT Detail Trial Balan. w curr" = X,
         report "GOT Detail Trial Balance w Dim" = X,
         report "GOT Document No. Report w Dim" = X,
         report "GOT G/L Budget Analysis" = X,
         report "GOT G/L Register with Ex Do" = X,
         report "GOT Project Cost/Period Dim" = X,
         report "GOT Project Cost/Period Dim RD" = X,
         report "GOT Update Rounding" = X,
         report "GOT UpdateBankGiroType Inrikes" = X,
         report "GOT UpdateBankGiroType Utrikes" = X,
         report "GOT Vendor - Bal. to Date LCY" = X,
         table "GOT Analysis View Bud Buffer" = X,
         table "GOT Job Type" = X,
         tabledata "GOT Analysis View Bud Buffer" = RIMD,
         tabledata "GOT Job Type" = RIMD;
}