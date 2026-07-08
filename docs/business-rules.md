# Business Rules

## Customers

- One customer can own multiple vehicles.

## Vehicles

- A vehicle belongs to one customer.
- CurrentMileage always stores the latest known mileage.
- Every Repair Order stores the mileage at the time of arrival.

## Appointments

- One appointment can contain multiple predefined services.
- The assigned mechanic can be changed after the appointment is created.

## Repair Orders

- Customer complaint is copied from the appointment title.
- Labor items are displayed before parts.
- MileageAtVisit is stored permanently and never updated.
