# Create a user
user = User.create!(
  email: 'admin@example.com',
  password: 'password123',
  password_confirmation: 'password123',
  admin: true
)

# Create the Bahmni template
bahmni_template = Template.create!(
  name: 'Bahmni',
  description: 'Template for Bahmni EMR'
)

# Create domains for the Bahmni template
bahmni_domains = [ "localhost", "demo.mybahmni.org" ]

bahmni_domains.each do |fqdn|
  Domain.create!(
    template: bahmni_template,
    fqdn: fqdn,
    archived: false
  )
end

# Create Registration Form page for the Bahmni template
registration_form = Page.create!(
  template: bahmni_template,
  name: 'Registration Form'
)

# Create Vitals page for the Bahmni template
vitals_form = Page.create!(
  template: bahmni_template,
  name: 'Vitals Form'
)

# Create Medications page for the Bahmni template
medications_form = Page.create!(
  template: bahmni_template,
  name: 'Medications Form'
)

# Create form fields for the Registration Form page (Bahmni template)
registration_form_fields = [
  {
    title: "givenName",
    friendly_name: "First Name",
    description: "This field captures the first name of the person. It represents the primary identifier used in most Western name formats. Example: 'John'.",
    field_type: "string"
  },
  {
    title: "middleName",
    friendly_name: "Middle Name",
    description: "This field records the person’s middle name or initial, which is optional in many cultures. Example: 'Paul'.",
    field_type: "string"
  },
  {
    title: "familyName",
    friendly_name: "Last Name",
    description: "This field stores the person’s last name or surname, which is commonly used for family identification. Example: 'Smith'.",
    field_type: "string"
  },
  {
    title: "gender",
    friendly_name: "Gender",
    description: "This field specifies the person’s gender, typically represented by values such as 'Male', 'Female', or 'Other'.",
    field_type: "single_select",
    enum_options: ["Male", "Female", "Other"],
    metadata: { "routine": "dropdown" }
  },
  {
    title: "ageYears",
    friendly_name: "Age In Years",
    description: "This field captures the number of complete years the person has lived. It is typically used for adults or older children. Example: '28'.",
    field_type: "number"
  },
  {
    title: "ageMonths",
    friendly_name: "Age In Months",
    description: "This field is used for the age in months, specifically for infants or younger children who haven’t reached one year. Example: '6' (for a 6-month-old).",
    field_type: "number"
  },
  {
    title: "ageDays",
    friendly_name: "Age In Days",
    description: "This field records the person’s age in days, useful for newborns or tracking precise age in medical settings. Example: '10' (for a 10-day-old).",
    field_type: "number"
  },
  {
    title: "birthdate",
    friendly_name: "Date of Birth",
    description: "This field captures the full date of birth in a standardized format, such as 'YYYY-MM-DD'. Example: '1996-05-23'.",
    field_type: "string"
  },
  {
    title: "address1",
    friendly_name: "House number/Flat number",
    description: "This field records the first line of the street address, typically including the house number and street name. Example: '123 Main St'.",
    field_type: "string"
  },
  {
    title: "address2",
    friendly_name: "Locality/Sector",
    description: "This field stores the second line of the street address, which may include apartment numbers, suite numbers, or additional address details. Example: 'Apt 4B'.",
    field_type: "string"
  },
  {
    title: "cityVillage",
    friendly_name: "City/Village",
    description: "This field captures the city or village in which the person resides. Example: 'New York'.",
    field_type: "string"
  },

  {
    title: "postalCode",
    friendly_name: "Pin Code",
    description: "This field records the postal or zip code used for mail delivery purposes. Example: '123456'.",
    field_type: "number"
  },
  {
    title: "countyDistrict",
    friendly_name: "District",
    description: "This field specifies the county, district, or local administrative area where the person lives. Example: 'Manhattan County'.",
    field_type: "string"
  },
  {
    title: "stateProvince",
    friendly_name: "State",
    description: "This field captures the state or province in which the person resides. Example: 'New York'.",
    field_type: "string"
  },

  {
    title: "phoneNumber",
    friendly_name: "Phone Number",
    description: "This field stores the primary phone number used to contact the person. It can include country and area codes. Example: '+1 555-123-4567'.",
    field_type: "string"
  },
  {
    title: "alternatePhoneNumber",
    friendly_name: "Alternate Phone Number",
    description: "This field captures an additional phone number that can be used to contact the person, often as a backup. Example: '+1 555-987-6543'.",
    field_type: "string"
  },
  {
    title: "email",
    friendly_name: "Email Address",
    description: "This field captures an the email address of the person that can be used to contact the person. Example: 'john.doe@example.com'.",
    field_type: "string"
  }
]

# Create form fields for the Vitals page (Bahmni template)
vitals_fields = [
  {
    title: "5087AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
    friendly_name: "Pulse (beats/min)",
    description: "This field captures the patient’s heart rate in beats per minute, reflecting the number of heartbeats over 60 seconds. The typical healthy range is between 60 and 100 beats per minute. Example: '72'.",
    field_type: "number"
  },
  {
    title: "5092AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
    friendly_name: "Arterial blood oxygen saturation (pulse oximeter) (%)",
    description: "This field records the percentage of oxygen saturation in the blood, as measured by a pulse oximeter. It indicates the oxygen level in arterial blood, with a healthy value generally being above 95%. Example: '98' (for 98%).",
    field_type: "number"
  },
  {
    title: "5242AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
    friendly_name: "Respiratory rate",
    description: "This field documents the number of breaths taken per minute. Normal values for adults are typically between 12 and 18 breaths per minute. Example: '16' (for 16 breaths per minute).",
    field_type: "number"
  },
  {
    title: "9bb0795c-4ff0-0305-1990-000000000020",
    friendly_name: "Temperature (°F)",
    description: "This field measures the patient’s body temperature in degrees Fahrenheit, with the standard healthy range generally falling between 95°F and 99.86°F. Example: 98.6 (for 98.6 degrees Fahrenheit).",
    field_type: "number"
  },
  {
    title: "5085AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
    friendly_name: "Systolic blood pressure (mmHg)",
    description: "This field records the upper number of the blood pressure measurement, indicating the pressure in the arteries when the heart beats. A healthy systolic blood pressure is usually between 100 and 140 mmHg. Example: '120' (for 120 mmHg).",
    field_type: "number"
  },
  {
    title: "5086AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
    friendly_name: "Diastolic blood pressure (mmHg)",
    description: "This field captures the lower number of the blood pressure reading, representing the arterial pressure between heartbeats. A typical healthy range for diastolic pressure is between 60 and 90 mmHg. Example: 80 (for 80 mmHg).",
    field_type: "number"
  },
  {
    title: "159633AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
    friendly_name: "Body position",
    description: "This field identifies the patient’s body posture during the measurement of vital signs. Options include sitting, recumbent (lying down), unknown, other, standing, or Fowler's position (semi-upright sitting). Example: 'sitting'.",
    field_type: "single_select",
    enum_options: ["sitting", "recumbent", "unknown", "other", "standing", "Fowler's position"],
    metadata: { "routine": "button" }
  },
]

# Create form fields for the Medications page (Bahmni template)
medications_fields = [
  {
    title: "drug-name",
    friendly_name: "Drug Name",
    description: "This field records the name of the prescribed medication, either its generic or brand name. Example: 'Amoxicillin'.",
    field_type: "string"
  },
  {
    title: "uniform-dose",
    friendly_name: "Drug Dose",
    description: "This field specifies the exact amount of the drug to be administered per dose. Example: '500'.",
    field_type: "number"
  },
    {
    title: "uniform-dose-unit",
    friendly_name: "Drug Units",
    description: "This field indicates the unit of measurement associated with the dose, such as milligrams (mg), milliliters (mL), or grams (g). Example: 'mg'.",
    field_type: "single_select",
    enum_options: ["Tablet", "Capsule", "ml", "mg", "IU", "Drop", "Tablespoon", "Teaspoon", "Unit", "Puff"],
    metadata: { "routine": "dropdown" }
  },
  {
    title: "frequency",
    friendly_name: "Frequency",
    description: "This field defines how often the medication should be taken within a specified period, typically described in terms such as 'Immediately', 'Once a day', 'Twice a day', 'Thrice a day', 'Four times a day', 'Every Hour', 'Every 2 hours', 'Every 3 hours', 'Every 4 hours', 'Every 6 hours', 'Every 8 hours', 'Every 12 hours', 'On alternate days', 'Once a week', 'Twice a week', 'Thrice a week', 'Every 2 weeks', 'Every 3 weeks', 'Once a month', 'Five times a day', 'Four days a week', 'Five days a week', 'Six days a week'.",
    field_type: "single_select",
    enum_options: ["Immediately", "Once a day", "Twice a day", "Thrice a day", "Four times a day", "Every Hour", "Every 2 hours", "Every 3 hours", "Every 4 hours", "Every 6 hours", "Every 8 hours", "Every 12 hours", "On alternate days", "Once a week", "Twice a week", "Thrice a week", "Every 2 weeks", "Every 3 weeks", "Once a month", "Five times a day", "Four days a week", "Five days a week", "Six days a week"],
    metadata: { "routine": "dropdown" }
  },
    {
    title: "route",
    friendly_name: "Route",
    description: "This field records the name of the prescribed medication, either its generic or brand name. Example: 'Amoxicillin'.",
    field_type: "single_select",
    enum_options: ["Intramuscular", "Intravenous", "Twice a day", "Thrice a day", "Four times a day", "Every Hour", "Every 2 hours", "Every 3 hours", "Every 4 hours", "Every 6 hours", "Every 8 hours", "Every 12 hours", "On alternate days", "Once a week", "Twice a week", "Thrice a week", "Every 2 weeks", "Every 3 weeks", "Once a month", "Five times a day", "Four days a week", "Five days a week", "Six days a week"],
    metadata: { "routine": "dropdown" }
  },
  {
    title: "uniform-dose",
    friendly_name: "Drug Dose",
    description: "This field specifies the exact amount of the drug to be administered per dose. Example: '500'.",
    field_type: "number"
  },
]

# Update the creation loops to include all attributes
[
  [ registration_form, registration_form_fields ],
  [ vitals_form, vitals_fields ],
  [ medications_form, medications_fields ]
].each do |page, fields|
  fields.each do |field_data|
    FormField.create!(
      page: page,
      title: field_data[:title],
      friendly_name: field_data[:friendly_name],
      description: field_data[:description],
      field_type: field_data[:field_type],
      minimum: field_data[:minimum],
      maximum: field_data[:maximum],
      enum_options: field_data[:enum_options]
    )
  end
end

puts "Seeds created successfully!"
puts "User email: #{user.email}"
puts "Bahmni Template: #{bahmni_template.name}"
puts "Total Domains created: #{Domain.count}"
puts "Total Pages created: #{Page.count}"
puts "Form fields created for Registration Form: #{registration_form.form_fields.count}"
puts "Form fields created for Vitals Form: #{vitals_form.form_fields.count}"
puts "Form fields created for Medications Form: #{medications_form.form_fields.count}"