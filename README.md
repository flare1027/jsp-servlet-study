# JSP · Servlet Study

국비지원 **디지털 SW융합 자바 풀스택 개발자 양성 과정**(아이티윌, 2021.07 ~ 2021.12)에서 실습한 JSP·Servlet 웹 프로젝트입니다.

## 기술

- Java, JSP, Servlet (MVC 패턴), JSTL
- Oracle DB (JDBC), 파일 업로드(cos)
- HTML, CSS, JavaScript

## 구성

| 구분 | 경로 | 내용 |
|---|---|---|
| 기초 | `html1/`, `jsp1/`, `jsp2/`, `jsp3/`, `servlet/` | HTML, 구구단, 달력, 계산기, 서블릿 기초 |
| 게시판 | `board/` | JSP 게시판 |
| 게시판 (MVC) | `bbs/`, `com.board` (`/sbbs/*`) | 서블릿 컨트롤러 + DAO/DTO 게시판: 글쓰기, 목록(검색·페이징), 조회수, 수정, 삭제 |
| 회원 | `member/`, `login/`, `com.join` (`/join/*`) | 회원가입, 로그인/로그아웃, 비밀번호 찾기, 회원정보 수정 |
| 성적 관리 | `score/`, `sung/`, `hw/`, `com.score` (`/jumsu/*`) | 성적 등록·목록·수정·삭제 |
| 파일 업로드 | `fileTest/`, `file/`, `com.fileTest` (`/file/*`) | 파일 업로드와 목록 |
| 기타 | `guest/`, `cookie/`, `layout/` | 방명록, 쿠키, 공통 레이아웃 |

서블릿 매핑은 `WEB-INF/web.xml`, Java 소스는 `WEB-INF/classes/com/`에 있습니다.

## 실행

1. Tomcat 9 이하(javax.servlet)에 이 폴더를 웹 애플리케이션(`/study`)으로 배포합니다.
2. `WEB-INF/lib/`에 아래 라이브러리를 넣습니다. 라이선스 때문에 저장소에는 포함하지 않았습니다.
   - `ojdbc6.jar` (Oracle JDBC)
   - `cos.jar` (파일 업로드)
   - `jstl.jar`, `standard.jar` (JSTL 1.1)
3. `WEB-INF/classes/com/util/DBConn.java`의 `CHANGE_ME`를 본인 Oracle 계정으로 바꾸고 컴파일합니다.
