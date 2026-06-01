<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><title>Pacientes - Centro de Salud</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;color:#2c3e50}
.header{background:#27ae60;color:white;padding:16px 24px;display:flex;justify-content:space-between;align-items:center}
.header h1{font-size:20px}
.header a{color:white;text-decoration:none;background:rgba(255,255,255,.2);padding:7px 14px;border-radius:6px;font-size:14px}
.content{max-width:1200px;margin:24px auto;padding:0 16px}
.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:8px;padding:12px 16px;margin-bottom:20px;font-size:14px}
table{width:100%;border-collapse:collapse;background:white;border-radius:10px;overflow:hidden;box-shadow:0 2px 10px rgba(0,0,0,.08)}
th{background:#27ae60;color:white;padding:13px 14px;text-align:left;font-size:14px}
td{padding:11px 14px;border-bottom:1px solid #eef2f5;font-size:14px}
tr:last-child td{border-bottom:none}
tr:hover td{background:#f7fafc}
.btn{display:inline-block;padding:6px 13px;color:white;text-decoration:none;border-radius:5px;font-size:13px;margin-right:4px}
.btn-edit{background:#f39c12}.btn-edit:hover{background:#d68910}
.btn-del{background:#e74c3c}.btn-del:hover{background:#c0392b}
.top-bar{display:flex;justify-content:space-between;align-items:center;margin-bottom:18px}
.btn-new{background:#1a6fa0;color:white;text-decoration:none;padding:9px 18px;border-radius:7px;font-size:14px;font-weight:600}
.btn-new:hover{background:#155d8a}
.medico-chip{display:inline-block;background:#d5f5e3;color:#1e8449;padding:3px 8px;border-radius:12px;font-size:12px;font-weight:600}
</style>
</head>
<body>
<div class="header">
    <h1>🧑 Gestión de Pacientes</h1>
    <a href="${pageContext.request.contextPath}/">← Inicio</a>
</div>
<div class="content">
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <div class="top-bar">
        <h2 style="font-size:18px">Lista de Pacientes (${pacientes.size()} registros)</h2>
        <a href="${pageContext.request.contextPath}/nuevoPaciente" class="btn-new">+ Nuevo Paciente</a>
    </div>
    <table>
        <tr><th>Cédula</th><th>Nombre</th><th>Municipio</th><th>F. Nacimiento</th><th>Médico Asignado</th><th>Acciones</th></tr>
        <c:forEach var="p" items="${pacientes}">
        <tr>
            <td><strong>${p.cc}</strong></td>
            <td>${p.nombre}</td>
            <td>${p.municipioResidencia}</td>
            <td>${p.fechaNacimiento}</td>
            <td><span class="medico-chip">👨‍⚕️ ${p.nombreMedico}</span></td>
            <td>
                <a href="${pageContext.request.contextPath}/editarPaciente?cc=${p.cc}" class="btn btn-edit">✏️ Editar</a>
                <a href="${pageContext.request.contextPath}/eliminarPaciente?cc=${p.cc}" class="btn btn-del"
                   onclick="return confirm('¿Eliminar al paciente ${p.nombre}?')">🗑️ Eliminar</a>
            </td>
        </tr>
        </c:forEach>
        <c:if test="${empty pacientes}">
        <tr><td colspan="6" style="text-align:center;padding:30px;color:#7f8c8d">No hay pacientes registrados.</td></tr>
        </c:if>
    </table>
</div>
</body>
</html>
