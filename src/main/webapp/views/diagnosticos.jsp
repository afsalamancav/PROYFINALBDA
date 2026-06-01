<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Diagnósticos - Centro de Salud</title>
<style>
/* ── RESET & BASE ─────────────────────────────────────────── */
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f0f4f8;
    color: #2c3e50;
}

/* ── HEADER ───────────────────────────────────────────────── */
.header {
    background: #c0392b;
    color: white;
    padding: 16px 24px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}
.header h1 { font-size: 20px; }
.header a {
    color: white;
    text-decoration: none;
    background: rgba(255,255,255,.2);
    padding: 7px 14px;
    border-radius: 6px;
    font-size: 14px;
    transition: background .2s;
}
.header a:hover { background: rgba(255,255,255,.35); }

/* ── CONTENIDO ────────────────────────────────────────────── */
.content {
    max-width: 1200px;
    margin: 24px auto;
    padding: 0 16px;
}

/* ── ERROR ────────────────────────────────────────────────── */
.error-box {
    background: #fdecea;
    color: #c0392b;
    border: 1px solid #e74c3c;
    border-radius: 8px;
    padding: 12px 16px;
    margin-bottom: 20px;
    font-size: 14px;
}

/* ── PANEL DE TARJETAS ────────────────────────────────────── */
.stats {
    background: white;
    border-radius: 10px;
    padding: 18px 20px;
    margin-bottom: 20px;
    box-shadow: 0 2px 10px rgba(0,0,0,.08);
}
.stats h3 {
    font-size: 15px;
    color: #c0392b;
    margin-bottom: 14px;
}
.stats-grid {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

/* Tarjeta base */
.stat-item {
    background: #fdf2f0;
    border: 2px solid #f5b7b1;
    border-radius: 10px;
    padding: 10px 16px;
    font-size: 13px;
    cursor: pointer;
    transition: transform .15s, box-shadow .15s;
    min-width: 90px;
    text-align: center;
    user-select: none;
}
.stat-item:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 16px rgba(192,57,43,.2);
}
.stat-item b {
    display: block;
    font-size: 22px;
    color: #c0392b;
    line-height: 1.2;
    margin-bottom: 2px;
}

/* Tarjeta activa (enfermedad seleccionada) */
.stat-activo {
    background: #c0392b !important;
    border-color: #a93226 !important;
    color: white !important;
}
.stat-activo b { color: white !important; }

/* Tarjeta "Todos" — estilo azul para diferenciar */
.stat-todos {
    background: #eaf0fb;
    border-color: #aec6ef;
}
.stat-todos b { color: #2471a3; }
.stat-todos-activo {
    background: #2471a3 !important;
    border-color: #1a5276 !important;
    color: white !important;
}
.stat-todos-activo b { color: white !important; }

/* ── BARRA SUPERIOR ───────────────────────────────────────── */
.top-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 14px;
}
.top-bar h2 { font-size: 17px; }
.btn-new {
    background: #c0392b;
    color: white;
    text-decoration: none;
    padding: 9px 18px;
    border-radius: 7px;
    font-size: 14px;
    font-weight: 600;
    transition: background .2s;
}
.btn-new:hover { background: #a93226; }

/* Badge que indica el filtro activo */
.filtro-aviso {
    display: inline-block;
    background: #fdebd0;
    color: #a04000;
    border: 1px solid #f0a500;
    border-radius: 6px;
    padding: 3px 10px;
    font-size: 13px;
    margin-left: 10px;
    vertical-align: middle;
}
.filtro-aviso a {
    color: #c0392b;
    text-decoration: none;
    font-weight: bold;
    margin-left: 6px;
}

/* ── TABLA ────────────────────────────────────────────────── */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 2px 10px rgba(0,0,0,.08);
}
th {
    background: #c0392b;
    color: white;
    padding: 13px 14px;
    text-align: left;
    font-size: 14px;
}
td {
    padding: 11px 14px;
    border-bottom: 1px solid #eef2f5;
    font-size: 14px;
}
tr:last-child td { border-bottom: none; }
tr:hover td { background: #fdf6f5; }

/* ── CHIPS ────────────────────────────────────────────────── */
.med-chip {
    display: inline-block;
    background: #fadbd8;
    color: #943126;
    padding: 3px 8px;
    border-radius: 12px;
    font-size: 12px;
    font-weight: 600;
}
.enf-tag {
    display: inline-block;
    background: #fdebd0;
    color: #a04000;
    padding: 3px 9px;
    border-radius: 5px;
    font-size: 13px;
    font-weight: 600;
}

/* ── BOTONES ACCIÓN ───────────────────────────────────────── */
.btn {
    display: inline-block;
    padding: 6px 11px;
    color: white;
    text-decoration: none;
    border-radius: 5px;
    font-size: 13px;
    margin-right: 3px;
    transition: opacity .2s;
}
.btn:hover { opacity: .85; }
.btn-edit { background: #f39c12; }
.btn-del  { background: #e74c3c; }
</style>
</head>
<body>

<%-- ── HEADER ─────────────────────────────────────────────────── --%>
<div class="header">
    <h1>🩺 Gestión de Diagnósticos</h1>
    <a href="${pageContext.request.contextPath}/">← Inicio</a>
</div>

<div class="content">

    <%-- Error si viene de otro servlet --%>
    <c:if test="${not empty error}">
        <div class="error-box">⚠️ ${error}</div>
    </c:if>

    <%-- ── TARJETAS CLICKEABLES POR ENFERMEDAD ──────────────────── --%>
    <div class="stats">
        <h3>📊 Filtrar por enfermedad — haz clic en una tarjeta</h3>
        <div class="stats-grid">

            <%-- Tarjeta TODOS --%>
            <a href="${pageContext.request.contextPath}/diagnosticos?filtro=TODOS"
               style="text-decoration:none">
                <div class="stat-item stat-todos ${filtroActual == 'TODOS' ? 'stat-todos-activo' : ''}">
                    <b>${diagnosticos.size()}</b>
                    Todos
                </div>
            </a>

            <%-- Una tarjeta por cada enfermedad distinta --%>
            <c:forEach var="e" items="${estadisticas}">
                <a href="${pageContext.request.contextPath}/diagnosticos?filtro=${e.key}"
                   style="text-decoration:none">
                    <div class="stat-item ${filtroActual == e.key ? 'stat-activo' : ''}">
                        <b>${e.value}</b>
                        ${e.key}
                    </div>
                </a>
            </c:forEach>

        </div>
    </div>

    <%-- ── BARRA SUPERIOR ─────────────────────────────────────────── --%>
    <div class="top-bar">
        <h2>
            Lista de Diagnósticos (${diagnosticos.size()} registros)
            <c:if test="${filtroActual != 'TODOS'}">
                <span class="filtro-aviso">
                    Filtro: <strong>${filtroActual}</strong>
                    <a href="${pageContext.request.contextPath}/diagnosticos">✖ limpiar</a>
                </span>
            </c:if>
        </h2>
        <a href="${pageContext.request.contextPath}/nuevoDiagnostico" class="btn-new">
            + Nuevo Diagnóstico
        </a>
    </div>

    <%-- ── TABLA ──────────────────────────────────────────────────── --%>
    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Fecha</th>
                <th>Enfermedad</th>
                <th>Paciente</th>
                <th>Médico</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>

            <c:forEach var="d" items="${diagnosticos}">
            <tr>
                <td><strong>${d.idDiag}</strong></td>
                <td>${d.fecha}</td>
                <td><span class="enf-tag">${d.enfermedad}</span></td>
                <td>${d.nombrePaciente}</td>
                <td><span class="med-chip">👨‍⚕️ ${d.nombreMedico}</span></td>
                <td>
                    <a href="${pageContext.request.contextPath}/editarDiagnostico?id=${d.idDiag}"
                       class="btn btn-edit">✏️ Editar</a>
                    <a href="${pageContext.request.contextPath}/eliminarDiagnostico?id=${d.idDiag}"
                       class="btn btn-del"
                       onclick="return confirm('¿Eliminar este diagnóstico?')">🗑️ Eliminar</a>
                </td>
            </tr>
            </c:forEach>

            <c:if test="${empty diagnosticos}">
            <tr>
                <td colspan="6" style="text-align:center;padding:30px;color:#7f8c8d">
                    <c:choose>
                        <c:when test="${filtroActual != 'TODOS'}">
                            No hay diagnósticos para <strong>${filtroActual}</strong>.
                            <a href="${pageContext.request.contextPath}/diagnosticos"
                               style="color:#c0392b">Ver todos</a>
                        </c:when>
                        <c:otherwise>No hay diagnósticos registrados.</c:otherwise>
                    </c:choose>
                </td>
            </tr>
            </c:if>

        </tbody>
    </table>

</div>
</body>
</html>
