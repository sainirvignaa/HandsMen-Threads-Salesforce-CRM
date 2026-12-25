# HandsMen Threads: Salesforce CRM, Inventory & Order Automation

A Salesforce CRM that manages customers, products, orders, inventory and marketing campaigns for HandsMen Threads.

## Features
- Five custom objects in a custom Lightning app
- Validation rules for order amount, stock quantity and email
- Apex trigger that checks order quantity by status
- Batch Apex job that restocks products daily
- Order confirmation and low stock email flows
- Daily loyalty tier update (Bronze, Silver, Gold)
- Custom profile, role hierarchy and permission set

## Repository structure
| Path | Contents |
|---|---|
| `classes/` | Apex classes and test classes |
| `triggers/` | `OrderTrigger` |
| `HandsMen_Threads_CRM_Final.pdf` | Project documentation |

## Testing
| Code | Coverage |
|---|---|
| `OrderTriggerHandler` | 100% |
| `OrderTrigger` | 100% |
| `InventoryBatchJob` | 94% |

Project coverage is 97%. Org-wide coverage is 27% because the org also contains classes outside this project.

## Known limitations
- The order confirmation email shows raw HTML tags and no customer name.
- The restock job updates product stock, while the alert watches inventory stock.
- Reports, dashboards and Lightning Web Components are not built.

## Demo video
[Watch the demo](https://drive.google.com/file/d/19tM7al3ZoPeI415GAjcy5Cy5wZC7yYjX/view?usp=sharing)

## Author
Paladi Sai Nirvignaa
