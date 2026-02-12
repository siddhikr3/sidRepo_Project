public class Office {
// Properties of the Office class
    public String name;
    public Integer floors;
    public String location;

    // Constructor to initialize Office properties
    public Office(String name, Integer floors, String location) {
        this.name = name;
        this.floors = floors;
        this.location = location;
        system.debug(name+floors+location);
    }

    // Method to display office details
    public void displayInfo() {
        System.debug('Office Name: ' + name);
        System.debug('Number of Floors: ' + floors);
        System.debug('Location: ' + location);
    }
}