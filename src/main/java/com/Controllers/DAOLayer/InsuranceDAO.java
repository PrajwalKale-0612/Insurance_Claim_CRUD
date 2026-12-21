package com.Controllers.DAOLayer;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.Controllers.FetchData.FetchDataIns;
import com.Controllers.Model.InsuranceStore;
import com.Controllers.ServiceLayer.InsuranceService;

public class InsuranceDAO implements InsuranceService 
{

	@Autowired
	JdbcTemplate t1;
	
	
	

	public void setT1(JdbcTemplate t1) 
	{
		this.t1 = t1;
	}




	@Override
	public void addDataInsurance(InsuranceStore ins) 
	{
		t1.update("INSERT INTO insurance_claim(policy_number,customer_name,claim_type,claim_amount,incident_date,description,claim_status)VALUES('"+ins.getPolicy_number()+"','"+ins.getCustomer_name()+"','"+ins.getClaim_type()+"','"+ins.getClaim_amount()+"','"+ins.getIncident_date()+"','"+ins.getDescription()+"','"+ins.getClaim_status()+"');");
	}




	@Override
	public List<InsuranceStore> viewInsurance() 
	{
		List<InsuranceStore>l1=t1.query("SELECT * FROM insurance_claim",new FetchDataIns());
		return l1;
	}	




	@Override
	public void deleteDataWithId(int x) 
	{
		t1.update("DELETE FROM insurance_claim WHERE claim_id='"+x+"';");
	}




	@Override
	public InsuranceStore updateDataWithId(int x) 
	{
		InsuranceStore insData=t1.queryForObject("SELECT * FROM insurance_claim WHERE claim_id='"+x+"'", new FetchDataIns());
		
		return insData;
	}




	@Override
	public void updateData(InsuranceStore ins) 
	{
		t1.update("UPDATE insurance_claim SET policy_number='"+ins.getPolicy_number()+"',customer_name='"+ins.getCustomer_name()+"',claim_type='"+ins.getClaim_type()+"',claim_amount='"+ins.getClaim_amount()+"',incident_date='"+ins.getIncident_date()+"',description='"+ins.getDescription()+"',claim_status='"+ins.getClaim_status()+"' WHERE claim_id='"+ins.getClaim_id()+"';");
	}




	@Override
	public int totalClaims() 
	{
		return t1.queryForObject("SELECT COUNT(*) FROM insurance_claim", Integer.class);
	}
	
	@Override
	public int totalPendingClaims() 
	{
		return t1.queryForObject("SELECT COUNT(*) FROM insurance_claim WHERE claim_status='Pending'", Integer.class);
	}
	
	@Override
	public int totalApprovedClaims() 
	{
		return t1.queryForObject("SELECT COUNT(*) FROM insurance_claim WHERE claim_status='Approved'", Integer.class);
	}
	
	@Override
	public int totalRejectedClaims() 
	{
		return t1.queryForObject("SELECT COUNT(*) FROM insurance_claim WHERE claim_status='Rejected'", Integer.class);
	}
	
	
	@Override
	public List<InsuranceStore> searchClaims(String sBy, String sVal) 
	{

	    String sql = "";

	    if (sBy.equals("claim_id")) 
	    {
	        sql = "SELECT * FROM insurance_claim WHERE claim_id = '"+sVal+"';";
	    }
	    else if (sBy.equals("policy_number")) 
	    {
	        sql = "SELECT * FROM insurance_claim WHERE policy_number LIKE '"+sVal+"';";
	    }
	    else if (sBy.equals("customer_name")) 
	    {
	        sql = "SELECT * FROM insurance_claim WHERE customer_name LIKE '"+sVal+"';";
	    }
	    else if (sBy.equals("claim_status")) 
	    {
	        sql = "SELECT * FROM insurance_claim WHERE claim_status = '"+sVal+"';";
	    }
	    else 
	    {
	        throw new IllegalArgumentException("Invalid Search Type");
	    }

	    if(sql.equals(""))
	    {
	    	return null;
	    }
	    List<InsuranceStore> l1=t1.query(sql, new FetchDataIns());
	    return l1;	
	    
	}

}
