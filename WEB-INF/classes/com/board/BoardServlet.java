package com.board;

import java.io.IOException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.sql.Connection;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.join.CustomInfo;
import com.util.DBConn;
import com.util.MyUtil;

//컨트롤러 물리적주소 숨기고 가상의 주소로 접근 가능하게함 

public class BoardServlet extends HttpServlet {

	
	private static final long serialVersionUID = 1L;
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}
	
	protected void forward(HttpServletRequest req, 
			HttpServletResponse resp, String url ) throws ServletException, IOException {
		
		RequestDispatcher rd = 
				req.getRequestDispatcher(url);
		
		rd.forward(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		req.setCharacterEncoding("UTF-8");
		String cp = req.getContextPath();
		
		Connection conn = DBConn.getConnection();
		BoardDAO dao = new BoardDAO(conn);
		
		MyUtil myUtil = new MyUtil();
		
		String uri = req.getRequestURI(); //study/sbbs/created.do 이주소를 갖게됨
		
		String url; //forward주소
		
		//created.do가 있으면~
		if(uri.indexOf("created.do")!=-1) { 
			
			HttpSession session = req.getSession();
			
			CustomInfo info = (CustomInfo)session.getAttribute("customInfo");
			
			if(info==null) {
				url ="/member/login.jsp";
				forward(req, resp, url);
				return;
				
			}
		
		  url = "/bbs/created.jsp";
		  forward(req, resp, url);
		  
		//포워딩 시키기 (test3에도 있음) 
		  
		}else if(uri.indexOf("created_ok.do")!=-1) {
		
		BoardDTO dto = new BoardDTO();
		
		int maxNum = dao.getMaxNum();
		
		dto.setNum(maxNum + 1); 
		dto.setSubject(req.getParameter("subject"));
		dto.setName(req.getParameter("name"));
		dto.setEmail(req.getParameter("email"));
		dto.setPwd(req.getParameter("pwd"));
		dto.setContent(req.getParameter("content"));
		dto.setIpAddr(req.getRemoteAddr());
			
		dao.insertData(dto);
		
		url = cp + "/sbbs/list.do";
		resp.sendRedirect(url);
		
			/*RequestDispatcher rd = 
					req.getRequestDispatcher("/bbs/created.jsp");
			
			rd.forward(req, resp);
			*/
			
			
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
		 	   
		 	   
		 	   //검색------------------------------------
		 	    
		 	   //전체 데이터의 갯수
		 	   int dataCount = dao.getDataCount(searchKey, searchValue);
		 	   
		 	   //한페이지에 표시할 데이터 갯수
		 	   int numPerPage = 3;
		 	   
		 	   //전체 페이지의 갯수
		 	   int totalPage = myUtil.getPageCount(numPerPage, dataCount); //totalpage=12
		 	   
		 	   //전체 페이지의 갯수가 삭제로 인해 현재 페이지보다 작아질 경우 
		 	   if(currentPage>totalPage){
		 		   currentPage=totalPage;
		 	   }
		 	   
		 	   //db에서 가져올 데이터의 시작과 끝
		 	   int start = (currentPage-1)*numPerPage+1; //numperpage:3
		 	   int end = currentPage*numPerPage;
		 	   
		 	   
		 	   List<BoardDTO> lists = dao.getLists(start,end,searchKey,searchValue); //start,end안쓰면 에러생김 
		 	   
		 	   //페이징처리
		 	   String param = "";
		 	   if(!searchValue.equals("")){
		 		   
		 		   param = "?searchKey=" + searchKey;
		 		   param+= "&searchValue=" + URLEncoder.encode(searchValue, "UTF-8");
		 		   
		 	   }
		 	    
		 	   String listUrl = cp + "/sbbs/list.do" + param;
		 	   String pageIndexList = 
		 			   myUtil.pageIndexList(currentPage, totalPage, listUrl);
		 	   
		 	   //글보기주소만들기
		 	   
		 	   String articleUrl = cp + "/sbbs/article.do";
		 	   
		 	   if(param.equals("")){
		 		   articleUrl += "?pageNum=" + currentPage;
		 	   }else{
		 		   articleUrl += param + "&pageNum=" + currentPage;
		 	   }
		 	   
		 	    //포워딩 페이지에 넘길 데이터
		 	   req.setAttribute("lists", lists);
		 	   req.setAttribute("pageIndexList", pageIndexList);
		 	   req.setAttribute("dataCount", dataCount);
		 	   req.setAttribute("articleUrl", articleUrl);
		 		
		 		url= "/bbs/list.jsp";
		 		forward(req, resp, url);
		 		
		 	}else if(uri.indexOf("article.do")!=-1) {
		 		
		 		int num = Integer.parseInt(req.getParameter("num"));
		 		String pageNum = req.getParameter("pageNum");
		 		
		 		String searchKey = req.getParameter("searchKey");
		 		String searchValue = req.getParameter("searchValue");
		 		
		 		if(searchValue!=null) {
		 			searchValue = URLDecoder.decode(searchValue, "UTF-8");
		 		}
		 		
		 		//조회수 증가
		 		dao.updateHitCount(num);
		 		
		 		BoardDTO dto = dao.getReadData(num);
		 		
		 		if(dto==null){
		 			url = cp + "/sbbs/list.do";
		 			resp.sendRedirect(url);
		 		}
		 		
		 		//글라인수
		 		int lineSu = dto.getContent().split("\n").length;
		 	    
		 		dto.setContent(dto.getContent().replaceAll("\n","<br/>"));
		 		
		 		String param = "pageNum=" + pageNum;
		 		
		 		if(searchValue!=null){
		 			param+= "&searchKey=" + searchKey;
		 			param+= "&searchValue=" + URLEncoder.encode(searchValue, "UTF-8");
		 		}
		 		
		 		req.setAttribute("dto", dto);
		 		req.setAttribute("params", param);
		 		req.setAttribute("lineSu", lineSu);
		 		req.setAttribute("pageNum", pageNum);
		 		
		 		url = "/bbs/article.jsp";
		 		forward(req, resp, url);
		 		
		 	}else if(uri.indexOf("updated.do")!=-1) {
		 		
		 		int num = Integer.parseInt(req.getParameter("num"));
		 		String pageNum = req.getParameter("pageNum");
		 		
		 		String searchKey = req.getParameter("searchKey");
		 		String searchValue = req.getParameter("searchValue");
		 		
		 		if(searchValue!=null) {
		 			searchValue = URLDecoder.decode(searchValue, "UTF-8");
		 		}
		 		
		 		BoardDTO dto = dao.getReadData(num);
		 		
		 		if(dto==null) {
		 			url = cp + "/sbbs/list.do";
		 			resp.sendRedirect(url);
		 		}
		 		
		 		String param = "pageNum=" + pageNum;
		 		
		 		if(searchValue!=null) {
		 			param += "&searchKey=" + searchKey +
		 					"&searchValue=" + URLEncoder.encode(searchValue, "UTF-8");
		 		}
		 		
		 		req.setAttribute("dto", dto);
		 		req.setAttribute("pageNum", pageNum);
		 		req.setAttribute("params", param);
		 		req.setAttribute("searchKey", searchKey);
		 		req.setAttribute("searchValue", searchValue);
		 		
		 		url = "/bbs/updated.jsp";
		 		forward(req, resp, url);
		 		
		 		
		 	}else if(uri.indexOf("updated_ok.do")!=-1) {
		 		
		 		int num = Integer.parseInt(req.getParameter("num"));
		 		String pageNum = req.getParameter("pageNum");
		 		
		 		String searchKey = req.getParameter("searchKey");
		 		String searchValue = req.getParameter("searchValue");
		 		
		 		BoardDTO dto = new BoardDTO();
		 		
				dto.setNum(Integer.parseInt(req.getParameter("num"))); 
				dto.setSubject(req.getParameter("subject"));
				dto.setName(req.getParameter("name"));
				dto.setEmail(req.getParameter("email"));
				dto.setPwd(req.getParameter("pwd"));
				dto.setContent(req.getParameter("content"));
				
				dao.updateData(dto);
				
                String param = "pageNum=" + pageNum;
		 		
		 		if(!searchValue.equals("")) {
		 			param+= "&searchKey=" + searchKey +
		 			 "&searchValue=" + URLEncoder.encode(searchValue, "UTF-8"); 
				
				
		 	}
		 		url = cp + "/sbbs/list.do?" + param;
		 		resp.sendRedirect(url);
		 		
		 		
		 	}else if(uri.indexOf("deleted_ok.do")!=-1) {
		 		
		 		int num = Integer.parseInt(req.getParameter("num"));
		 		String pageNum = req.getParameter("pageNum");
		 		
		 		String searchKey = req.getParameter("searchKey");
		 		String searchValue = req.getParameter("searchValue");
		 		
		 		dao.deleteData(num);
		 		
		 		  String param = "pageNum=" + pageNum;
			 		
			 		if(!searchValue.equals("")) {
			 			param+= "&searchKey=" + searchKey +
			 			 "&searchValue=" + URLEncoder.encode(searchValue, "UTF-8"); 
					
			 		}
			 		
			 		url = cp + "/sbbs/list.do?" + param;
			 		resp.sendRedirect(url);

}
	
}

}