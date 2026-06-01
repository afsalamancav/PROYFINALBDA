<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><title>Nuevo Paciente</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;display:flex;justify-content:center;padding:40px 16px}
.card{background:white;padding:36px;border-radius:12px;box-shadow:0 4px 20px rgba(0,0,0,.1);width:100%;max-width:500px}
h2{color:#27ae60;margin-bottom:24px;font-size:20px;border-bottom:2px solid #eef2f5;padding-bottom:12px}
label{display:block;margin-bottom:5px;font-weight:600;color:#555;font-size:13px}
input,select{width:100%;padding:10px 12px;margin-bottom:16px;border:1px solid #d1d5db;border-radius:7px;font-size:14px;transition:border-color .2s}
input:focus,select:focus{outline:none;border-color:#27ae60;box-shadow:0 0 0 3px rgba(39,174,96,.1)}
.btn-submit{width:100%;padding:12px;background:#27ae60;color:white;border:none;border-radius:7px;font-size:15px;font-weight:600;cursor:pointer}
.btn-submit:hover{background:#1e8449}
.back{display:block;text-align:center;margin-top:14px;color:#1a6fa0;text-decoration:none;font-size:14px}
.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:7px;padding:11px;margin-bottom:18px;font-size:14px}
</style>
</head>
<body>
<div class="card">
    <h2>🧑 Registrar Nuevo Paciente</h2>
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <form action="${pageContext.request.contextPath}/guardarPaciente" method="post">
        <label>Cédula *</label>
        <input type="number" name="cc" required min="1" placeholder="Ej: 30011234">
        <label>Nombre Completo *</label>
        <input type="text" name="nombre" required placeholder="Ej: Juan Pérez">
        <label>Dirección *</label>
        <input type="text" name="direccion" required placeholder="Ej: Cra 15 #22-10">
        <label>Municipio de Residencia *</label>
        <input type="text" name="municipio" required placeholder="Ej: Bogotá">
        <label>Fecha de Nacimiento *</label>
        <input type="date" name="fechaNacimiento" required>
        <label>Médico Asignado *</label>
        <select name="ccMedico" required>
            <option value="">-- Seleccione un médico --</option>
            <c:forEach var="m" items="${medicos}">
                <option value="${m.cc}">${m.nombre} (CC: ${m.cc})</option>
            </c:forEach>
        </select>
        <button type="submit" class="btn-submit">💾 Guardar Paciente</button>
    </form>
    <a href="${pageContext.request.contextPath}/pacientes" class="back">← Volver a la lista</a>
</div>
</body>
</html>
