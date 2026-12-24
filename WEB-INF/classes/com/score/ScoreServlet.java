package com.score;

import java.io.IOException;
import java.net.URLDecoder;
import java.sql.Connection;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.score.ScoreDAO;
import com.score.ScoreDTO;
import com.util.DBConn;
import com.util.MyUtil;

public class ScoreServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}
	
	
	protected void forward(HttpServletRequest req, 
			HttpServletResponse resp, String url) throws ServletException, IOException {
		
		RequestDispatcher rd = 
				req.getRequestDispatcher(url);
		
		rd.forward(req, resp);
		
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		req.setCharacterEncoding("UTF-8");
		String cp = req.getContextPath();
		
		Connection conn = DBConn.getConnection();
		ScoreDAO dao = new ScoreDAO(conn);
		
		MyUtil myUtil = new MyUtil();
		
		String uri = req.getRequestURI(); //study/sbbs/created.do 이주소를 갖게됨
		
		String url; //forward주소
		
		//created.do가 있으면~
		if(uri.indexOf("list.do")!=-1) { 
		
		  url = "/sung/list.jsp";
		  forward(req, resp, url);
		  
		//포워딩 시키기 (test3에도 있음) 
		  
		}else if(uri.indexOf("created_ok.do")!=-1) {
		
		ScoreDTO dto = new ScoreDTO();
		
		dto.setHak(req.getParameter("hak"));
		dto.setName(req.getParameter("name"));
		dto.setKor(req.getParameter("kor"));
		dto.setEng(req.getParameter("eng"));
		dto.setMat(req.getParameter("mat"));
		dto.setTot(req.getParameter("tot"));
		dto.setAve(req.getParameter("ave"));
		dto.setRank(req.getParameter("rank"));
			
		dao.insertData(dto);
		
		url = cp + "/jumsu/list.do";
		resp.sendRedirect(url);
		
		}else if(uri.indexOf("list.do")!=-1) {
	 		
	 		//넘어온 페이지 번호
	 	   String pageNum = req.getParameter("pageNum");
	 	    
	 	   int currentPage = 1;
	 	   
	 	   if(pageNum!=null) {
	 		  currentPage = Integer.parseInt(pageNum);
	 	   }
	 	   
	 	   //검색------------------------------------
	 	   String searchKey = req.getParameter("searchKey");
	 	   String searchValue = req.getParameter("searchValue");
	 	   
	 	   if(searchValue!= null){
	 		   
	 		   //넘어온 값이 get 방식이라면 반드시 인코딩, 디코딩을 한다.
	 		   if(req.getMethod().equalsIgnoreCase("GET")){
	 			   searchValue = URLDecoder.decode(searchValue, "UTF-8");
	 		   }
	 		   
	 		   
	 	   }else{
	 		   searchKey = "subject";
	 		   searchValue = "";
	 		   
	 	   }
		
	}

}
