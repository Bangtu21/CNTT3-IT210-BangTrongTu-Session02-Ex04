<%--
  Created by IntelliJ IDEA.
  User: bangt
  Date: 4/7/2026
  Time: 7:59 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<h2>
    Kết quả tìm kiếm cho:
    <c:out value="${keyword}" />
</h2>

<p>Tìm thấy ${totalFound} sự kiện</p>

<!-- Không có kết quả -->
<c:if test="${empty events}">
    <p>Không tìm thấy sự kiện nào phù hợp.</p>
</c:if>

<!-- Có kết quả -->
<c:if test="${not empty events}">
    <table border="1" cellpadding="8">
        <tr>
            <th>STT</th>
            <th>Tên sự kiện</th>
            <th>Ngày</th>
            <th>Giá</th>
            <th>Vé còn lại</th>
            <th>Thao tác</th>
        </tr>

        <c:forEach var="e" items="${events}" varStatus="st">
            <tr>
                <!-- STT -->
                <td>${st.count}</td>

                <!-- Tên (chống XSS) -->
                <td>
                    <c:out value="${e.name}" />
                </td>

                <!-- Ngày -->
                <td>${e.eventDate}</td>

                <!-- Giá -->
                <td>
                    <c:choose>
                        <c:when test="${e.price == 0}">
                            <span style="color:green">MIỄN PHÍ</span>
                        </c:when>
                        <c:otherwise>
                            <fmt:formatNumber value="${e.price}" type="number"/>
                        </c:otherwise>
                    </c:choose>
                </td>

                <!-- Vé -->
                <td>
                    <c:choose>
                        <c:when test="${e.remainingTickets == 0}">
                            <span style="color:red">HẾT VÉ</span>
                        </c:when>
                        <c:when test="${e.remainingTickets < 10}">
                            <span style="color:orange">
                                Sắp hết (${e.remainingTickets})
                            </span>
                        </c:when>
                        <c:otherwise>
                            <span style="color:green">
                                    ${e.remainingTickets}
                            </span>
                        </c:otherwise>
                    </c:choose>
                </td>

                <td>
                    <c:url var="url" value="/events/${e.id}/book"/>

                    <c:choose>
                        <c:when test="${e.remainingTickets == 0}">
                            <span style="color:gray">Đặt vé</span>
                        </c:when>
                        <c:otherwise>
                            <a href="${url}">Đặt vé</a>
                        </c:otherwise>
                    </c:choose>
                </td>

            </tr>
        </c:forEach>
    </table>
</c:if>

<hr/>

<!-- Footer -->
<c:if test="${not empty events}">
    <p>
        Sự kiện đầu tiên:
            ${fn:toUpperCase(events[0].name)}
    </p>
</c:if>

<p>
    Độ dài từ khóa: ${fn:length(keyword)}
</p>
