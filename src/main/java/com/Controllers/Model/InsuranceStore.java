package com.Controllers.Model;
import java.time.LocalDate;
public class InsuranceStore 
{
	
	
//	import java.sql.Date;
//
//	private Date incident_date;
//
//	public Date getIncident_date() {
//	    return incident_date;
//	}
//
//	public void setIncident_date(Date incident_date) {
//	    this.incident_date = incident_date;
//	}
	
	
	
	private int claim_id;
	private String policy_number;
	private String customer_name;
	private String claim_type;
	private double claim_amount;
	private String incident_date;
	private String description;
	private String claim_status;
	
	  public String validate() 
	  {

	        if (policy_number == null || policy_number.trim().isEmpty()) 
	        {
	            return "Policy Number is required";
	        }

	        if (customer_name == null ||!customer_name.matches("[a-zA-Z ]+")) 
	        {
	            return "Enter valid Customer Name";
	        }
	        

	        if (customer_name == null || customer_name.isEmpty()) 
	        {
	            return "Please select Claim Type";
	        }

	        if (claim_amount<=0) 
	        {
	            return "Claim Amount must be greater than zero";
	        }

	        if (incident_date == null ) 
	        {
	            return "Enter valid Incident Date";
	        }

	        if (description == null || description.trim().isEmpty()) {
	            return "Description is required";
	        }

	        if (claim_status == null ||!claim_status.matches("Pending|Under Review|Approved|Rejected")) 
	        {
	            return "Invalid Claim Status";
	        }

	        return null;
	    }
	public int getClaim_id() 
	{
		return claim_id;
	}
	public void setClaim_id(int claim_id) 
	{
		this.claim_id = claim_id;
	}
	public String getPolicy_number() 
	{
		return policy_number;
	}
	public void setPolicy_number(String policy_number) 
	{
		this.policy_number = policy_number;
	}
	public String getCustomer_name() 
	{
		return customer_name;
	}
	public void setCustomer_name(String customer_name) 
	{
		this.customer_name = customer_name;
	}
	public String getClaim_type() {
		return claim_type;
	}
	public void setClaim_type(String claim_type) {
		this.claim_type = claim_type;
	}
	public double getClaim_amount() {
		return claim_amount;
	}
	public void setClaim_amount(double claim_amount) {
		this.claim_amount = claim_amount;
	}
	public String getIncident_date() {
		return incident_date;
	}
	public void setIncident_date(String incident_date) {
		this.incident_date = incident_date;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getClaim_status() {
		return claim_status;
	}
	public void setClaim_status(String claim_status) {
		this.claim_status = claim_status;
	}
	@Override
	public String toString() 
	{
		return "InsuranceStore [claim_id=" + claim_id + ", policy_number=" + policy_number + ", customer_name="
				+ customer_name + ", claim_type=" + claim_type + ", claim_amount=" + claim_amount + ", incident_date="
				+ incident_date + ", description=" + description + ", claim_status=" + claim_status + "]";
	}
	
	
}
