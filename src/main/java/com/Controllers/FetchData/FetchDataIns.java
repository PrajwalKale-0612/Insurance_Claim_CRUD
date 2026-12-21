package com.Controllers.FetchData;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.Controllers.Model.InsuranceStore;

public class FetchDataIns implements RowMapper<InsuranceStore>
{

	@Override
	public InsuranceStore mapRow(ResultSet rs, int rowNum) throws SQLException 
	{
		InsuranceStore ins=new InsuranceStore();
		ins.setClaim_id(rs.getInt("claim_id"));
		ins.setPolicy_number(rs.getString("policy_number"));
		ins.setCustomer_name(rs.getString("customer_name"));
		ins.setClaim_type(rs.getString("claim_type"));
		ins.setClaim_amount(rs.getDouble("claim_amount"));
		ins.setIncident_date(rs.getString("incident_date"));
		ins.setDescription(rs.getString("description"));
		ins.setClaim_status(rs.getString("claim_status"));
		return ins;
	}

}

