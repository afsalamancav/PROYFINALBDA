<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><title>Editar Vacación</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;display:flex;justify-content:center;padding:40px 16px}
.card{background:white;padding:36px;border-radius:12px;box-shadow:0 4px 20px rgba(0,0,0,.1);width:100%;max-width:500px}
h2{color:#f39c12;margin-bottom:24px;font-size:20px;border-bottom:2px solid #eef2f5;padding-bottom:12px}
label{display:block;margin-bottom:5px;font-weight:600;color:#555;font-size:13px}
input,select{width:100%;padding:10px 12px;margin-bottom:16px;border:1px solid #d1d5db;border-radius:7px;font-size:14px}
input:focus,select:focus{outline:none;border-color:#f39c12;box-shadow:0 0 0 3px rgba(243,156,18,.1)}
.btn-submit{width:100%;padding:12px;background:#27ae60;color:white;border:none;border-radius:7px;font-size:15px;font-weight:600;cursor:pointer}
.btn-submit:hover{background:#1e8449}
.back{display:block;text-align:center;margin-top:14px;color:#e67e22;text-decoration:none;font-size:14px}
.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:7px;padding:11px;margin-bottom:18px;font-size:14px}
</style>
</head>
<body>
<div class="card">
    <h2>✏️ Editar Vacaciones</h2>
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <form action="${pageContext.request.contextPath}/actualizarVacacion" method="post">
        <input type="hidden" name="idVacaciones" value="${vacacion.idVacaciones}">
        <label>Empleado *</label>
        <select name="ccEmpleado" required>
            <c:forEach var="e" items="${empleados}">
                <option value="${e.cc}" ${vacacion.ccEmpleado == e.cc ? 'selected' : ''}>${e.nombre} (${e.tipo})</option>
            </c:forEach>
        </select>
        <label>Fecha de Inicio *</label>
        <input type="date" name="fechaInicio" value="${vacacion.fechaInicio}" required>
        <label>Fecha de Fin *</label>
        <input type="date" name="fechaFin" value="${vacacion.fechaFin}" required>
        <label>Tipo *</label>
        <select name="tipo">
            <option value="PLANIFICADA" ${vacacion.tipo == 'PLANIFICADA' ? 'selected' : ''}>PLANIFICADA</option>
            <option value="DISFRUTADA" ${vacacion.tipo == 'DISFRUTADA' ? 'selected' : ''}>DISFRUTADA</option>
        </select>
        <button type="submit" class="btn-submit">✅ Actualizar Vacaciones</button>
    </form>
    <a href="${pageContext.request.contextPath}/vacaciones" class="back">← Volver a la lista</a>
</div>
</body>
</html>
