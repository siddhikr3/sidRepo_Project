public virtual class Bike {
    // Properties of the Bike class
    public String brand;
    public String model;
    public Integer year;

    // Constructor to initialize Bike properties
    public Bike(String brand, String model, Integer year) {
        this.brand = brand;
        this.model = model;
        this.year = year;
    }

    // Method to display bike information
    public virtual void displayInfo() {
        System.debug('Brand: ' + brand);
        System.debug('Model: ' + model);
        System.debug('Year: ' + year);
    }
}