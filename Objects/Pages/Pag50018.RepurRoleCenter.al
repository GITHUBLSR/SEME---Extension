Page 50018 "GOT Repur Role Center"
{
    // SHTOMA 190325 New Object

    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1100560010)
            {
                ShowCaption = false;
                part(SOProcessorActivities; "SO Processor Activities")
                {
                    ApplicationArea = All;
                    AccessByPermission = TableData "Sales Shipment Header" = R;
                }
                part(PurchaseAgentActivities; "Purchase Agent Activities")
                {
                    ApplicationArea = All;
                }
                part(ProductionPlannerActivities; "Production Planner Activities")
                {
                    ApplicationArea = All;
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(MyVendors; "My Vendors")
                {
                    ApplicationArea = All;
                }
                part(MyCustomers; "My Customers")
                {
                    ApplicationArea = All;
                }
                part(MyItems; "My Items")
                {
                    ApplicationArea = All;
                }
                // part(Page9175; Page9175)
                // {
                //     Visible = false;
                // }
                systempart(MyNotes; MyNotes)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ItemJournal)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Item &Journal';
                Image = Journals;
                // Promoted = true;
                // PromotedCategory = Process;
                // PromotedIsBig = true;
                RunObject = Page "Item Journal";
            }
            action(PhysInventoryJournal)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Phys. Inventory Journal';
                Image = Journal;
                // Promoted = true;
                // PromotedCategory = Process;
                // PromotedIsBig = true;
                RunObject = Page "Phys. Inventory Journal";
            }
            action(RequisitionWorksheets)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Requisition Worksheets';
                Image = Worksheet;
                // Promoted = true;
                // PromotedCategory = Category4;
                // PromotedIsBig = true;
                RunObject = Page "Req. Wksh. Names";
                RunPageMode = View;
                RunPageView = where("Template Type" = const("Req."),
                                    Recurring = const(false));
            }
            action(Navigate)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Navi&gate';
                Image = Navigate;
                RunObject = Page Navigate;
                Visible = false;
            }
        }
        area(embedding)
        {
            action(SalesOrders)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Orders';
                Image = "Order";
                RunObject = Page "Sales Order List";
            }
            action(PurchaseOrders)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Orders';
                RunObject = Page "Purchase Order List";
            }
            action(AssemblyOrders)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Assembly Orders';
                RunObject = Page "Assembly Orders";
            }
            action(SalesInvoices)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Invoices';
                Image = Invoice;
                RunObject = Page "Sales Invoice List";
            }
            action(PurchaseInvoices)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
            }
            action(PostedSalesShipment)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Posted Sales Shipment';
                RunObject = Page "Posted Sales Shipments";
            }
            action(PostedPurchaseReceipts)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Posted Purchase Receipts';
                RunObject = Page "Posted Purchase Receipts";
            }
            action(Items)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Items';
                Image = Item;
                RunObject = Page "Item List";
            }
            action(ReleasedProductionOrders)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Released Production Orders';
                RunObject = Page "Released Production Orders";
            }
            action(FinishedProductionOrders)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Finished Production Orders';
                RunObject = Page "Finished Production Orders";
            }
        }
    }
}

