public class ElectricBikee extends Bike {
    public Integer batteryCapacity;

    public ElectricBikee(String brand, String model, Integer year, Integer batteryCapacity) {
        super(brand, model, year);
        this.batteryCapacity = batteryCapacity;
    }

    public override void displayInfo() {
        super.displayInfo();
        System.debug('Battery Capacity: ' + batteryCapacity + ' kWh');
    }
}