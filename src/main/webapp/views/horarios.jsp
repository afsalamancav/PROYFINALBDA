<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Horarios - Centro de Salud</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;color:#2c3e50}.header{background:#16a085;color:white;padding:16px 24px;display:flex;justify-content:space-between;align-items:center}.header h1{font-size:20px}.header a{color:white;text-decoration:none;background:rgba(255,255,255,.2);padding:7px 14px;border-radius:6px;font-size:14px}.content{max-width:1100px;margin:24px auto;padding:0 16px}.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:8px;padding:12px 16px;margin-bottom:20px;font-size:14px}table{width:100%;border-collapse:collapse;background:white;border-radius:10px;overflow:hidden;box-shadow:0 2px 10px rgba(0,0,0,.08)}th{background:#16a085;color:white;padding:13px 14px;text-align:left;font-size:14px}td{padding:11px 14px;border-bottom:1px solid #eef2f5;font-size:14px}tr:last-child td{border-bottom:none}tr:hover td{background:#f7fafc}.btn{display:inline-block;padding:6px 11px;color:white;text-decoration:none;border-radius:5px;font-size:13px;margin-right:3px}.btn-edit{background:#f39c12}.btn-edit:hover{background:#d68910}.btn-del{background:#e74c3c}.btn-del:hover{background:#c0392b}.top-bar{display:flex;justify-content:space-between;align-items:center;margin-bottom:18px;gap:12px;flex-wrap:wrap}.top-bar h2{font-size:18px}.btn-new{background:#16a085;color:white;text-decoration:none;padding:9px 18px;border-radius:7px;font-size:14px;font-weight:600}.btn-new:hover{background:#117a65}.med-chip{display:inline-block;background:#d1f2eb;color:#0e6655;padding:3px 8px;border-radius:12px;font-size:12px;font-weight:600}.dia{display:inline-block;background:#16a085;color:white;padding:3px 10px;border-radius:5px;font-size:12px;font-weight:600}.hora{font-family:'Courier New',monospace;font-weight:600;color:#117a65}.filtro-medico{display:flex;align-items:center;gap:8px}.filtro-medico select{padding:8px 10px;border:1px solid #d1d5db;border-radius:7px;font-size:13px}
</style>
</head>
<body>
<div class="header">
    <h1>🕒 Gestión de Horarios</h1>
    <a href="${pageContext.request.contextPath}/">← Inicio</a>
</div>
<div class="content">
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <div class="top-bar">
        <h2>Agenda de Horarios (${horarios.size()} registros)</h2>
        <div class="filtro-medico">
            <form action="horarios" method="get">
                <select name="medico" onchange="this.form.submit()">
                    <option value="">— Todos los médicos —</option>
                    <c:forEach var="m" items="${medicos}">
                        <option value="${m.cc}" ${filtroMedico == m.cc ? 'selected' : ''}>${m.nombre}</option>
                    </c:forEach>
                </select>
            </form>
            <a href="${pageContext.request.contextPath}/nuevoHorario" class="btn-new">+ Nuevo Horario</a>
        </div>
    </div>
    <table>
        <tr><th>#</th><th>Médico</th><th>Día</th><th>Hora Inicio</th><th>Hora Fin</th><th>Acciones</th></tr>
        <c:forEach var="h" items="${horarios}">
        <tr>
            <td><strong>${h.idHorario}</strong></td>
            <td><span class="med-chip">👨‍⚕️ ${h.nombreMedico}</span></td>
            <td><span class="dia">${h.diaSemana}</span></td>
            <td><span class="hora">${h.horaInicio}</span></td>
            <td><span class="hora">${h.horaFin}</span></td>
            <td>
                <a href="${pageContext.request.contextPath}/editarHorario?id=${h.idHorario}" class="btn btn-edit">✏️ Editar</a>
                <a href="${pageContext.request.contextPath}/eliminarHorario?id=${h.idHorario}" class="btn btn-del"
                   onclick="return confirm('¿Eliminar este horario?')">🗑️ Eliminar</a>
            </td>
        </tr>
        </c:forEach>
        <c:if test="${empty horarios}">
        <tr><td colspan="6" style="text-align:center;padding:30px;color:#7f8c8d">No hay horarios registrados.</td></tr>
        </c:if>
    </table>
</div>
</body>
</html>
