<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><title>Nuevo Diagnóstico</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Segoe UI',Arial,sans-serif;background:#f0f4f8;display:flex;justify-content:center;padding:40px 16px}
.card{background:white;padding:36px;border-radius:12px;box-shadow:0 4px 20px rgba(0,0,0,.1);width:100%;max-width:500px}
h2{color:#c0392b;margin-bottom:24px;font-size:20px;border-bottom:2px solid #eef2f5;padding-bottom:12px}
label{display:block;margin-bottom:5px;font-weight:600;color:#555;font-size:13px}
input,select{width:100%;padding:10px 12px;margin-bottom:16px;border:1px solid #d1d5db;border-radius:7px;font-size:14px;transition:border-color .2s}
input:focus,select:focus{outline:none;border-color:#c0392b;box-shadow:0 0 0 3px rgba(192,57,43,.1)}
.btn-submit{width:100%;padding:12px;background:#c0392b;color:white;border:none;border-radius:7px;font-size:15px;font-weight:600;cursor:pointer}
.btn-submit:hover{background:#a93226}
.back{display:block;text-align:center;margin-top:14px;color:#c0392b;text-decoration:none;font-size:14px}
.error-box{background:#fdecea;color:#c0392b;border:1px solid #e74c3c;border-radius:7px;padding:11px;margin-bottom:18px;font-size:14px}
.nota{font-size:12px;color:#7f8c8d;margin-top:-12px;margin-bottom:16px}
</style>
</head>
<body>
<div class="card">
    <h2>🩺 Registrar Nuevo Diagnóstico</h2>
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>
    <form action="${pageContext.request.contextPath}/guardarDiagnostico" method="post">
        <label>Paciente *</label>
        <select name="ccPaciente" required>
            <option value="">-- Seleccione un paciente --</option>
            <c:forEach var="p" items="${pacientes}">
                <option value="${p.cc}" ${diagnostico.ccPaciente == p.cc ? 'selected' : ''}>${p.nombre} (CC: ${p.cc})</option>
            </c:forEach>
        </select>
        <label>Médico *</label>
        <select name="ccMedico" required>
            <option value="">-- Seleccione un médico --</option>
            <c:forEach var="m" items="${medicos}">
                <option value="${m.cc}" ${diagnostico.ccMedico == m.cc ? 'selected' : ''}>${m.nombre} - ${m.especialidad}</option>
            </c:forEach>
        </select>
        <label>Enfermedad *</label>
        <input type="text" name="enfermedad" value="${diagnostico.enfermedad}" required placeholder="Ej: Hipertensión">
        <label>Fecha *</label>
        <input type="date" name="fecha" value="${diagnostico.fecha}" required>
        <p class="nota">ℹ️ No se permiten diagnósticos con fecha futura.</p>
        <button type="submit" class="btn-submit">💾 Guardar Diagnóstico</button>
    </form>
    <a href="${pageContext.request.contextPath}/diagnosticos" class="back">← Volver a la lista</a>
</div>
</body>
</html>
