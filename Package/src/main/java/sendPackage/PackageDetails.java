package sendPackage;
/*MODELE*/
public class PackageDetails {
	private int id;
	private String pickupAddress;
	private String pickupCity;
	private String toName;
	private String toMobile;
	private String destinationAddress;
	private String mass;
	
	public PackageDetails(int id, String pickupAddress, String pickupCity, String toName, String toMobile,
			String destinationAddress, String mass) {
		super();
		this.id = id;
		this.pickupAddress = pickupAddress;
		this.pickupCity = pickupCity;
		this.toName = toName;
		this.toMobile = toMobile;
		this.destinationAddress = destinationAddress;
		this.mass = mass;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getPickupAddress() {
		return pickupAddress;
	}

	public void setPickupAddress(String pickupAddress) {
		this.pickupAddress = pickupAddress;
	}

	public String getPickupCity() {
		return pickupCity;
	}

	public void setPickupCity(String pickupCity) {
		this.pickupCity = pickupCity;
	}

	public String getToName() {
		return toName;
	}

	public void setToName(String toName) {
		this.toName = toName;
	}

	public String getToMobile() {
		return toMobile;
	}

	public void setToMobile(String toMobile) {
		this.toMobile = toMobile;
	}

	public String getDestinationAddress() {
		return destinationAddress;
	}

	public void setDestinationAddress(String destinationAddress) {
		this.destinationAddress = destinationAddress;
	}

	public String getmass() {
		return mass;
	}

	public void setmass(String mass) {
		this.mass = mass;
	}

	
}
