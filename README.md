# Foodiez – Food Ordering Application

Foodiez is a Flutter-based food ordering application that provides a complete ordering experience for customers and an administrative interface for managing food items, orders, and users. The application allows customers to browse food, place orders, choose payment methods, and track order status, while administrators can manage the menu and process incoming orders.

## Features

### 👤 User Panel

- **User Authentication:** Create an account, log in, and securely access the application.
- **Forgot Password:** Reset account passwords through the password recovery feature.
- **Food Selection:** Browse available food items and select meals to place orders.
- **Order Placement:** Submit food orders with the required order details.
- **Payment Methods:** Choose between Cash and Visa Card payment options.
- **Location Selection:** Select a delivery location when placing an order.
- **Order Comments:** Add additional comments or special instructions to orders.
- **Order Confirmation Notifications:** Receive notifications when an order is confirmed.
- **Previous Orders:** View previously placed orders.
- **Settings:** Manage application settings and sign out of the account.

### 🛠️ Admin Panel

- **Food Management:** Add new food categories and manage existing food entries.
- **Item Management:** Add, edit, and manage individual food items.
- **Food Editing:** Update food information and maintain the available menu.
- **Order Management:** View incoming customer orders through a dedicated order management screen.
- **Order Status Updates:** Change order statuses from Pending to Ready.
- **Order Notifications:** Automatically notify customers when their orders are marked as ready.
- **User Notifications:** Send notifications to users directly from the admin panel.

### 🔔 Notification System

- Receive notifications when orders are confirmed.
- Notify customers when their orders are ready.
- Allow administrators to send notifications to users.
- Keep customers informed about important order updates.

## Technologies Used

- **Flutter:** Cross-platform mobile application development.
- **Dart:** Application programming language.
- **Provider:** State management.
- **Firebase Authentication:** User registration and login.
- **Cloud Firestore:** Database management and application data.
- **Firebase Cloud Messaging (FCM):** Push notifications and order updates.

## Project Highlights

- Developed separate user and admin interfaces with different functionalities.
- Implemented a complete food ordering workflow, from food selection to order status management.
- Integrated multiple payment options, including Cash and Visa Card.
- Implemented order management with Pending and Ready status updates.
- Integrated Firebase notifications to keep users informed about order progress.
- Developed food and item management functionality for administrators.
- Implemented authentication and password recovery features.

## Application Structure

The application consists of two main sections:

| User Panel | Admin Panel |
|---|---|
| Authentication | Food Management |
| Food Selection | Item Management |
| Order Placement | Order Management |
| Payment Selection | Order Status Updates |
| Location Selection | User Notifications |
| Previous Orders | Admin Controls |
| Settings | |

## Screenshots

<img width="1344" height="2992" alt="Screenshot_20261209_173515" src="https://github.com/user-attachments/assets/9a3957d3-7461-43c8-9ec2-99d20874d1f2" />
<img width="1344" height="2992" alt="Screenshot_20261209_173505" src="https://github.com/user-attachments/assets/da3ebe8f-2a33-478b-9dcb-facd03cb0f55" />
<img width="1344" height="2992" alt="Screenshot_20261209_172103" src="https://github.com/user-attachments/assets/37ffc1c4-8d04-49b5-901e-ea0915338f53" />
<img width="1344" height="2992" alt="Screenshot_20261209_172052" src="https://github.com/user-attachments/assets/23845e9d-b6bf-445b-8011-d8d1f8f97cdd" />
<img width="1344" height="2992" alt="Screenshot_20261209_171411" src="https://github.com/user-attachments/assets/56a9c6fe-8858-482f-b1ec-38cb4bca8fe3" />
<img width="1344" height="2992" alt="Screenshot_20261209_171345" src="https://github.com/user-attachments/assets/b7005c81-84eb-4220-9a04-f1cdb581edcb" />
<img width="1344" height="2992" alt="Screenshot_20261209_171327" src="https://github.com/user-attachments/assets/4d16278a-9091-487f-aa52-56a178c8cb20" />
<img width="1344" height="2992" alt="Screenshot_20261209_171222" src="https://github.com/user-attachments/assets/53c06917-d2f8-4684-97fb-fc7e37292057" />
<img width="1344" height="2992" alt="Screenshot_20261209_171212" src="https://github.com/user-attachments/assets/62d5d7e7-1646-41b6-bb16-18274a71a8c6" />
<img width="1344" height="2992" alt="Screenshot_20261209_171204" src="https://github.com/user-attachments/assets/a758a90a-2bb9-4947-ab9c-5c243eee864d" />
<img width="1344" height="2992" alt="Screenshot_20261209_171034" src="https://github.com/user-attachments/assets/e558ab72-55aa-4218-bdc9-caeaae84d271" />
<img width="1344" height="2992" alt="Screenshot_20261209_171021" src="https://github.com/user-attachments/assets/521bf228-3d11-4713-a678-08815b37f5ec" />
<img width="1344" height="2992" alt="Screenshot_20261209_171013" src="https://github.com/user-attachments/assets/1a4a0d6b-8ad3-43ff-9ff6-e8f1643d5903" />
<img width="1344" height="2992" alt="Screenshot_20261209_170713" src="https://github.com/user-attachments/assets/1557c4ec-7f93-4bd8-81c2-9c092b215cd1" />
<img width="1344" height="2992" alt="Screenshot_20261209_170659" src="https://github.com/user-attachments/assets/5a375369-0540-4b79-b5fe-4d9032b978dc" />
<img width="1344" height="2992" alt="Screenshot_20261209_170631" src="https://github.com/user-attachments/assets/630d5f71-0fef-4862-9a1f-0f7451c2a923" />
<img width="1344" height="2992" alt="Screenshot_20261209_165245" src="https://github.com/user-attachments/assets/e7356d50-0c1d-443e-9cf7-eca98e77e33b" />
<img width="1344" height="2992" alt="Screenshot_20261209_165232" src="https://github.com/user-attachments/assets/8ef0d51b-5371-45b6-9229-74cb5deefddc" />
<img width="1344" height="2992" alt="Screenshot_20261209_165216" src="https://github.com/user-attachments/assets/8cda50c6-f301-4a34-ae0e-a024c2b45889" />
<img width="1344" height="2992" alt="Screenshot_20261209_165150" src="https://github.com/user-attachments/assets/7a85e686-0e0c-4a75-9a8b-d8046580b741" />
<img width="1344" height="2992" alt="Screenshot_20261209_165008" src="https://github.com/user-attachments/assets/6b7ae102-8bf8-4a88-9795-370bc5f97724" />
<img width="1344" height="2992" alt="Screenshot_20261209_164706" src="https://github.com/user-attachments/assets/5f6f1dd2-9cec-4479-992a-cc27a647c0e1" />
<img width="1344" height="2992" alt="Screenshot_20261209_162750" src="https://github.com/user-attachments/assets/de262be3-c8b0-4303-8699-da96eb6512e4" />


---

**Foodiez – A complete food ordering and management solution built with Flutter.**
