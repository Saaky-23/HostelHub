package com.hostelhub.filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        String path = request.getRequestURI();

        // ✅ allow public pages
        if (path.contains("login.jsp") ||
            path.contains("/login") ||
            path.contains("css") ||
            path.contains("js") ||
            path.contains("images")) {

            chain.doFilter(req, res);
            return;
        }

        HttpSession session = request.getSession(false);

        // ✅ allow only logged users
        if (session != null && session.getAttribute("email") != null) {
            chain.doFilter(req, res);
        } else {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        }
    }
}
