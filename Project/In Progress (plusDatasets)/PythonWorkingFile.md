```python
import csv
#import the module that reads csv modules
```


```python
disease_files = [
    "L48_All_pests_or_diseases_2020.csv",
    "L48_All_pests_or_diseases_2021.csv",
    "L48_All_pests_or_diseases_2022.csv"]
#This saves all the disease datasets under disease_files 
#allowing for them to be looped through easily
```


```python
disease_files
#checking to see if it actually recorded them 
```




    ['L48_All_pests_or_diseases_2020.csv',
     'L48_All_pests_or_diseases_2021.csv',
     'L48_All_pests_or_diseases_2022.csv']




```python
states = {"AL":"Alabama","AK":"Alaska","AZ":"Arizona","AR":"Arkansas",
    "CA":"California","CO":"Colorado","CT":"Connecticut","DE":"Delaware",
    "FL":"Florida","GA":"Georgia","HI":"Hawaii","ID":"Idaho",
    "IL":"Illinois","IN":"Indiana","IA":"Iowa","KS":"Kansas",
    "KY":"Kentucky","LA":"Louisiana","ME":"Maine","MD":"Maryland",
    "MA":"Massachusetts","MI":"Michigan","MN":"Minnesota",
    "MS":"Mississippi","MO":"Missouri","MT":"Montana","NE":"Nebraska",
    "NV":"Nevada","NH":"New Hampshire","NJ":"New Jersey",
    "NM":"New Mexico","NY":"New York","NC":"North Carolina",
    "ND":"North Dakota","OH":"Ohio","OK":"Oklahoma","OR":"Oregon",
    "PA":"Pennsylvania","RI":"Rhode Island","SC":"South Carolina",
    "SD":"South Dakota","TN":"Tennessee","TX":"Texas","UT":"Utah",
    "VT":"Vermont","VA":"Virginia","WA":"Washington",
    "WV":"West Virginia","WI":"Wisconsin","WY":"Wyoming"}
#created a dictionary with all the states and their abbreviations to allow 
#for changing from one to the other in the code
```


```python
disease_data = []
#make an empty list to keep the disease data remembered after the files are read
```


```python
for filename in disease_files:
#for the files listed in disease_files loop through each one, one at a time
    with open(filename, "r") as file: 
    #open the csv file and read it, it will automatically close when done reading
        reader = csv.DictReader(file)
        #makes each row of the csv file a dictionary, 
        #with the headers being the keys to the dictionary, and records in under reader
        print(reader.fieldnames)
        #wanted to make sure I knew what the exact column names 
        #were in order to edit their names correctly
        for row in reader:
        #for each row in the dictionary created
            if row["STATES"] in states:
            #if the abbreviation of the state exists in your 
            #states dictionary that was created
                row["STATES"] = states[row["STATES"]]
                #if true and the state exists then it 
                #replaces the abbreviation with the full name
            disease_data.append({
                "State": row["STATES"],
                "Disease Name": row["Name_1"],
                "Damaged Acres": row["DmgAcres_1"],
                "Year (November)": row["IDS_Year"],
                "Location": row["HU_12_NAME"]})
            #Appends the disease_data list to make new dictionary inclusions that have 
            #the header listed (state, disease name, etc.) and then stores the data
            #from the different catergories in the dictionary so that for that row the 
            #data under IDS_Year show up in the Year(November) column
```

    ['ï»¿OBJECTID', 'IDSValue', 'STATES', 'HU_12_NAME', 'TopPestCount', 'DCA_1', 'Name_1', 'DmgAcres_1', 'DCA_2', 'Name_2', 'DmgAcres_2', 'DCA_3', 'Name_3', 'DmgAcres_3', 'DCA_Other', 'Name_Other', 'DmgAcres_Other', 'DCA_All', 'Name_All', 'DmgAcres_All', 'IDS_Year', 'Year', 'Shape__Area', 'Shape__Length']
    ['ï»¿OBJECTID', 'IDSValue', 'STATES', 'HU_12_NAME', 'TopPestCount', 'DCA_1', 'Name_1', 'DmgAcres_1', 'DCA_2', 'Name_2', 'DmgAcres_2', 'DCA_3', 'Name_3', 'DmgAcres_3', 'DCA_Other', 'Name_Other', 'DmgAcres_Other', 'DCA_All', 'Name_All', 'DmgAcres_All', 'IDS_Year', 'Year', 'Shape__Area', 'Shape__Length']
    ['ï»¿OBJECTID', 'IDSValue', 'STATES', 'HU_12_NAME', 'TopPestCount', 'DCA_1', 'Name_1', 'DmgAcres_1', 'DCA_2', 'Name_2', 'DmgAcres_2', 'DCA_3', 'Name_3', 'DmgAcres_3', 'DCA_Other', 'Name_Other', 'DmgAcres_Other', 'DCA_All', 'Name_All', 'DmgAcres_All', 'IDS_Year', 'Year', 'Shape__Area', 'Shape__Length']
    


```python
climate_data = []
#create an empty list to remember the climate files
```


```python
with open("Climate.csv", "r") as file:
#open the Climate.csv file and read it and use it under the name file
    reader = csv.DictReader(file)
    print(reader.fieldnames)
    for row in reader:
        climate_data.append(row)
        #Add each of the rows gone through into the dictionary 
        #and into the climate_data list
```

    ['State', 'Year (November)', 'Average Temperature (F)', 'Precipitation (in)']
    


```python
merged_data = []
#create an empty list to remember the merged files
```


```python
for disease_row in disease_data:
#for every row in the disease_data recorded before
    for climate_row in climate_data:
    #and for every row in the climate_data recorded before
        if (disease_row["State"] == climate_row["State"] 
            and disease_row["Year (November)"] == climate_row["Year (November)"]):
        #if the disease_row and climate_row both have State 
        #and the Year (November) combine then together
            merged_row = disease_row.copy()
            #make each row a copy in order to not affect the original data
            merged_data.append(merged_row)
            #save the merged information into the final dataset recorded under merged_data
```


```python
with open("Climate_Disease.csv", "w", newline="") as outfile:
#create a new file and write in it and produce it as an outfile, 
#newline makes it so there is no extra line after each input
    writer = csv.DictWriter(
        outfile,
        fieldnames=[
        "State",
        "Disease Name",
        "Damaged Acres",
        "Year (November)",
        "Location",
        "Average Temperature (F)",
        "Precipitation (in)"])
    #makes the tool to write the data into the csv saying to use the outfile 
    #and then what the fieldnames are
    writer.writeheader()
    #writes the column names into the first row of the csv
    writer.writerows(merged_data)
    #write each of the rows from the merged_data

#having the issue of it print every data point 4 times
#indentation was wrong needed to be outside the for instead of under 
#because it needed to be run after the first part was run
```


```python

```
