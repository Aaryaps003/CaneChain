<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
		<% if (session.getAttribute("activeUser")==null) { response.sendRedirect("login.jsp"); return; } %>
			<!DOCTYPE html>
			<html lang="mr" id="htmlTag">

			<head>
				<meta charset="UTF-8">
				<title id="pageTitle">मॅनेजमेंट डॅशबोर्ड | केनचेन (CaneChain)</title>
				<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
				<style>
					.navbar-custom {
						background-color: #1b381b;
					}

					.table-custom thead {
						background-color: #198754;
						color: white;
					}

					.lang-toggle-container {
						background: rgba(255, 255, 255, 0.1);
						padding: 5px 15px;
						border-radius: 20px;
					}

					.module-card {
						transition: transform 0.2s;
						cursor: pointer;
					}

					.module-card:hover {
						transform: translateY(-5px);
						box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
					}
				</style>
			</head>

			<body class="bg-light">

				<nav class="navbar navbar-expand-lg navbar-dark navbar-custom shadow-sm mb-4">
					<div class="container-fluid">
						<a class="navbar-brand fw-bold" href="#">केनचेन (CaneChain) Management</a>
						<div class="d-flex align-items-center">
							<span class="text-white me-4">
								<span data-i18n="navWelcome">Welcome,</span> <strong>${sessionScope.activeUser}</strong>
								<span class="badge bg-warning text-dark ms-2">${sessionScope.userRole}</span>
							</span>
							<div class="lang-toggle-container form-check form-switch text-white me-3 mb-0">
								<input class="form-check-input" type="checkbox" id="languageToggle"
									onchange="toggleLanguage()">
								<label class="form-check-label fw-bold" id="langLabel" for="languageToggle"
									style="cursor: pointer;">Switch to English</label>
							</div>
							<a href="LogoutServlet" class="btn btn-outline-light btn-sm fw-bold"
								data-i18n="btnLogout">Logout</a>
						</div>
					</div>
				</nav>

				<div class="container-fluid px-4 mb-5">

					<div class="row mb-4">

						<div class="col-md-3 mb-3">
							<a href="registerFarmer.jsp" class="text-decoration-none">
								<div class="card module-card border-success text-center py-3 h-100">
									<h5 class="text-success fw-bold" data-i18n="modFarmers">शेतकरी व्यवस्थापन</h5>
									<p class="text-muted small mb-0" data-i18n="modFarmersDesc">नवीन नोंदणी</p>
								</div>
							</a>
						</div>

						<div class="col-md-3 mb-3">
							<a href="weighbridgeForm.jsp" class="text-decoration-none">
								<div
									class="card module-card border-primary text-center py-3 h-100 bg-primary bg-opacity-10">
									<h5 class="text-primary fw-bold" data-i18n="modWeighbridge">वजनकाटा ऑपरेशन्स</h5>
									<p class="text-muted small mb-0" data-i18n="modWeighbridgeDesc">वजन आणि पावती</p>
								</div>
							</a>
						</div>

						<c:if test="${sessionScope.userRole == 'SUPER_ADMIN'}">
							<div class="col-md-3 mb-3">
								<div class="card module-card border-danger text-center py-3 h-100">
									<h5 class="text-danger fw-bold" data-i18n="modWorkers">कारखाना कामगार</h5>
									<p class="text-muted small mb-0" data-i18n="modWorkersDesc">पगार आणि उपस्थिती</p>
								</div>
							</div>
							<div class="col-md-3 mb-3">
								<div class="card module-card border-secondary text-center py-3 h-100">
									<h5 class="text-secondary fw-bold" data-i18n="modSettings">सिस्टम सेटिंग्ज</h5>
									<p class="text-muted small mb-0" data-i18n="modSettingsDesc">दर आणि कॉन्फिगरेशन</p>
								</div>
							</div>
						</c:if>
					</div>

					<div class="d-flex justify-content-between align-items-center mb-3 mt-5">
						<h3 class="text-success fw-bold" data-i18n="dashTitle">नोंदणीकृत शेतकरी यादी</h3>
						<a href="registerFarmer.jsp" class="btn btn-success fw-bold shadow-sm" data-i18n="btnAddNew">+
							नवीन शेतकरी नोंदवा</a>
					</div>

					<div class="card shadow">
						<div class="card-body p-0 table-responsive">
							<table class="table table-hover table-striped table-custom mb-0">
								<thead>
									<tr>
										<th data-i18n="colId">क्र.</th>
										<th data-i18n="colName">शेतकऱ्याचे नाव</th>
										<th data-i18n="colAadhaar">आधार क्रमांक</th>
										<th data-i18n="colPhone">मोबाईल</th>
										<th data-i18n="colVillage">गाव</th>
										<th data-i18n="colLand">क्षेत्र (एकर)</th>
										<th data-i18n="colVariety">उसाची जात</th>
										<th data-i18n="colAction">कृती</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="farmer" items="${listFarmer}">
										<tr>
											<td class="fw-bold">
												<c:out value="${farmer.farmerId}" />
											</td>
											<td>
												<c:out value="${farmer.name}" />
											</td>
											<td>
												<c:out value="${farmer.aadhaarNo}" />
											</td>
											<td>
												<c:out value="${farmer.phone}" />
											</td>
											<td>
												<c:out value="${farmer.village}" />,
												<c:out value="${farmer.taluka}" />
											</td>
											<td class="fw-bold text-success">
												<c:out value="${farmer.landArea}" />
											</td>
											<td>
												<c:out value="${farmer.sugarcaneVariety}" />
											</td>
											<td>
												<button class="btn btn-sm btn-primary" data-i18n="btnView">पहा</button>
												<c:if test="${sessionScope.userRole == 'SUPER_ADMIN'}">
													<button class="btn btn-sm btn-warning" data-i18n="btnEdit">संपादित
														करा</button>
												</c:if>
											</td>
										</tr>
									</c:forEach>
									<c:if test="${empty listFarmer}">
										<tr>
											<td colspan="8" class="text-center py-4 fw-bold text-muted"
												data-i18n="noData">कोणताही शेतकरी आढळला नाही.</td>
										</tr>
									</c:if>
								</tbody>
							</table>
						</div>
					</div>
				</div>

				<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
				<script>
					const translations = {
						"en": {
							"navWelcome": "Welcome,",
							"btnLogout": "Logout",
							"modFarmers": "Farmer Management",
							"modFarmersDesc": "New Registration",
							"modWeighbridge": "Weighbridge Ops",
							"modWeighbridgeDesc": "Weight & Receipts",
							"modWorkers": "Factory Workers",
							"modWorkersDesc": "Salary & Attendance",
							"modSettings": "System Settings",
							"modSettingsDesc": "Rates & Config",
							"dashTitle": "Registered Farmers List",
							"btnAddNew": "+ Register New Farmer",
							"colId": "ID",
							"colName": "Farmer Name",
							"colAadhaar": "Aadhaar No.",
							"colPhone": "Mobile",
							"colVillage": "Village/Taluka",
							"colLand": "Area (Acres)",
							"colVariety": "Cane Variety",
							"colAction": "Actions",
							"btnView": "View",
							"btnEdit": "Edit",
							"noData": "No registered farmers found."
						},
						"mr": {
							"navWelcome": "स्वागत आहे,",
							"btnLogout": "लॉगआउट (Logout)",
							"modFarmers": "शेतकरी व्यवस्थापन",
							"modFarmersDesc": "नवीन नोंदणी",
							"modWeighbridge": "वजनकाटा ऑपरेशन्स",
							"modWeighbridgeDesc": "वजन आणि पावती",
							"modWorkers": "कारखाना कामगार",
							"modWorkersDesc": "पगार आणि उपस्थिती",
							"modSettings": "सिस्टम सेटिंग्ज",
							"modSettingsDesc": "दर आणि कॉन्फिगरेशन",
							"dashTitle": "नोंदणीकृत शेतकरी यादी",
							"btnAddNew": "+ नवीन शेतकरी नोंदवा",
							"colId": "क्र.",
							"colName": "शेतकऱ्याचे नाव",
							"colAadhaar": "आधार क्रमांक",
							"colPhone": "मोबाईल",
							"colVillage": "गाव/तालुका",
							"colLand": "क्षेत्र (एकर)",
							"colVariety": "उसाची जात",
							"colAction": "कृती",
							"btnView": "पहा",
							"btnEdit": "संपादित करा",
							"noData": "कोणताही शेतकरी आढळला नाही."
						}
					};

					function toggleLanguage() {
						const isEnglish = document.getElementById('languageToggle').checked;
						const lang = isEnglish ? 'en' : 'mr';
						document.getElementById('langLabel').innerText = isEnglish ? 'मराठीत पहा' : 'Switch to English';
						document.getElementById('htmlTag').setAttribute('lang', lang);
						document.querySelectorAll('[data-i18n]').forEach(el => {
							if (translations[lang][el.getAttribute('data-i18n')]) el.innerText = translations[lang][el.getAttribute('data-i18n')];
						});
					}
				</script>
			</body>

			</html>