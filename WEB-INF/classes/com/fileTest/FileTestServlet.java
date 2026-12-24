package com.fileTest;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.oreilly.servlet.MultipartRequest;
import com.oreilly.servlet.multipart.DefaultFileRenamePolicy;
import com.util.DBConn;
import com.util.FileManager;

public class FileTestServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}
	
	protected void forward(HttpServletRequest req, HttpServletResponse resp, String url) throws ServletException, IOException {
		RequestDispatcher rd=req.getRequestDispatcher(url);
		rd.forward(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		req.setCharacterEncoding("UTF-8");
		String cp = req.getContextPath();
		String uri = req.getRequestURI();
		
		Connection conn = DBConn.getConnection();
		FileTestDAO dao = new FileTestDAO(conn);
		
		String url; //포워딩 시키는 주소 
		
		//파일 저장 경로
		String root = getServletContext().getRealPath("/");
		String path = root + "pds" + File.separator + "saveFile";
		
		File f = new File(path);
		
		if(!f.exists()) {
			f.mkdirs();
		}
		
	   if(uri.indexOf("write.do")!=-1) {
		   
		   url = "/fileTest/write.jsp";
		   forward(req, resp, url);
		   
	   }else if(uri.indexOf("write_ok.do")!=-1) {
		   String encType = "utf-8";
		   int maxSize = 10*1024*1024;
		   
		   MultipartRequest mr = 
				   new MultipartRequest(req, path, maxSize, encType,
						   new DefaultFileRenamePolicy());
		   
		   if(mr.getFile("upload")!=null) {
			   
			   FileTestDTO dto = new FileTestDTO();
			   
			   int maxNum = dao.getMaxNum();
			   dto.setNum(maxNum + 1);
			   dto.setSubject(mr.getParameter("subject"));
			   dto.setSaveFileName(mr.getFilesystemName("upload"));
			   dto.setOriginalFileName(mr.getOriginalFileName("upload"));
			   
			   dao.insertData(dto);
			   
		   }
		   
		   url = cp + "/file/list.do";
		   resp.sendRedirect(url);

		   
	   }else if(uri.indexOf("list.do")!=-1) {
		   
		   List<FileTestDTO> lists = dao.getList();
		   String downloadPath = cp + "/file/download.do";
		   String deletePath = cp + "/file/delete.do";
		   
		   req.setAttribute("downloadPath", downloadPath);
		   req.setAttribute("deletePath", deletePath);
		   req.setAttribute("lists", lists);
		   
		   url = "/fileTest/list.jsp";
			forward(req, resp, url);
			
	   }else if(uri.indexOf("delete.do")!=-1) {
		   
		   int num = Integer.parseInt(req.getParameter("num"));
		   
		   FileTestDTO dto = dao.getReadData(num);
		   
		   //물리적 파일 삭제
		   FileManager.doFileDelete(dto.getSaveFileName(), path);
		   
		   //테이블정보 삭제
		   dao.deleteData(num);
		   
		   url = cp + "/file/list.do"; 
		   resp.sendRedirect(url);
		   
		   
		   
	   }else if(uri.indexOf("download.do")!=-1) {
		   
		   int num = Integer.parseInt(req.getParameter("num"));
		   
		   FileTestDTO dto = dao.getReadData(num);
		   
		   if(dto==null) {
			   return;
		   }
		   
		   //다운로드에 문제가 생겼을때 
		   boolean flag = FileManager.doFileDownload(resp, 
				   dto.getSaveFileName(),dto.getOriginalFileName(), path);
		   
		   if(flag==false) {
			   
			   resp.setContentType("text/html;charset=utf-8");
			   
			   PrintWriter out = resp.getWriter();
			   out.print("<script type='text/javascript'>");
			   out.print("alert('Download Error!');");
			   out.print("history.back();");
			   out.print("</script>");
		   }
		   
	   }
		
		
	}
	
	

}
