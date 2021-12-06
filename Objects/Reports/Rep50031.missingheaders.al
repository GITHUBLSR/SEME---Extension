//EVVM Created for Testing 
// Report 50031 "GOT Missing headers"
// {
//     DefaultLayout = RDLC;
//     RDLCLayout = './Layouts/missing headers.rdl';

//     dataset
//     {
//         dataitem("EX Document Line"; "EX Document Line")
//         {
//             column(ReportForNavId_1100560000; 1100560000)
//             {
//             }
//             column(Document_No; "EX Document Line"."Document No.")
//             {
//                 IncludeCaption = true;
//             }
//             column(Document_Type; "EX Document Line"."Document Type")
//             {
//                 IncludeCaption = true;
//             }
//             column(Document_ID; "EX Document Line"."Document ID")
//             {
//                 IncludeCaption = true;
//             }

//             trigger OnAfterGetRecord()
//             begin
//                 EXDocument.SetRange("Document No.", "Document No.");
//                 IF EXDocument.FindFirst() THEN
//                     CurrReport.Skip();
//             end;
//         }
//         dataitem("EX Document Line Dimension"; "Ex Document Reference")
//         {
//             column(ReportForNavId_1100560004; 1100560004)
//             {
//             }
//             column(EX_Document_Line_Dimension_Document_No; "EX Document Line Dimension"."Document No.")
//             {
//                 IncludeCaption = true;
//             }
//             column(EX_Document_Line_Dimension_Document_Type; "EX Document Line Dimension"."Document Type")
//             {
//                 IncludeCaption = true;
//             }
//             column(EX_Document_Line_Dimension_Document_Line_ID; "EX Document Line Dimension"."Document Line ID")
//             {
//                 IncludeCaption = true;
//             }

//             trigger OnAfterGetRecord()
//             begin
//                 EXDocument.SetRange("Document No.", "Document No.");
//                 IF EXDocument.FindFirst() THEN
//                     CurrReport.Skip();
//             end;
//         }
//     }

//     requestpage
//     {

//         layout
//         {
//         }

//         actions
//         {
//         }
//     }

//     labels
//     {
//     }

//     trigger OnPostReport()
//     begin
//         Message('finished');
//     end;

//     var
//         EXDocument: Record "EX Document";
// }

