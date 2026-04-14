<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<% if (session.getAttribute("activeUser")==null) { response.sendRedirect("login.jsp"); return; } %>
		<!DOCTYPE html>
		<html lang="mr" id="htmlTag">

		<head>
			<meta charset="UTF-8">
			<title>वजनकाटा नोंदणी | CaneChain</title>
			<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
			<style>
				.card-header-custom {
					background-color: #0d6efd;
					color: white;
					font-weight: bold;
				}

				.lang-toggle-container {
					position: absolute;
					top: 15px;
					right: 20px;
					z-index: 20;
					background: rgba(255, 255, 255, 0.9);
					padding: 5px 15px;
					border-radius: 20px;
					box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
				}
			</style>
		</head>

		<body class="bg-light">

			<div class="lang-toggle-container form-check form-switch">
				<input class="form-check-input" type="checkbox" id="languageToggle" onchange="toggleLanguage()">
				<label class="form-check-label fw-bold text-primary" id="langLabel" for="languageToggle"
					style="cursor: pointer;">Switch to English</label>
			</div>

			<div class="container mt-5 mb-5">
				<div class="mb-3">
					<a href="Dashboard" class="btn btn-outline-secondary" data-i18n="btnBack">&larr; डॅशबोर्डवर परत
						जा</a>
				</div>

				<div class="row justify-content-center">
					<div class="col-md-8">
						<div class="card shadow">
							<div class="card-header card-header-custom py-3">
								<h4 class="mb-0 text-center" data-i18n="formTitle">वजनकाटा नोंदणी (Weighbridge Entry)
								</h4>
							</div>
							<div class="card-body p-4">

								<% String error=request.getParameter("error"); if ("invalid_weight".equals(error)) { %>
									<div class="alert alert-danger" data-i18n="errWeight">त्रुटी! एकूण वजन हे रिकाम्या
										वाहनाच्या वजनापेक्षा जास्त असणे आवश्यक आहे.</div>
									<% } else if ("missing_fields".equals(error)) { %>
										<div class="alert alert-danger" data-i18n="errFields">त्रुटी! कृपया सर्व माहिती
											योग्य भरा.</div>
										<% } else if ("db_error".equals(error)) { %>
											<div class="alert alert-danger" data-i18n="errDb">त्रुटी! डेटाबेसमध्ये अडचण
												आली आहे. शेतकरी ID बरोबर आहे का तपासा.</div>
											<% } %>

												<form action="WeighbridgeServlet" method="post">
													<div class="row mb-4">
														<div class="col-md-6">
															<label class="form-label fw-bold"
																data-i18n="lblFarmerId">शेतकरी ID (Farmer ID)</label>
															<input type="number"
																class="form-control form-control-lg border-primary"
																name="farmerId" required autofocus>
														</div>
														<div class="col-md-6">
															<label class="form-label fw-bold"
																data-i18n="lblVehicle">वाहन क्रमांक (Vehicle
																No.)</label>
															<input type="text"
																class="form-control form-control-lg border-primary"
																name="vehicleNo" data-i18n-ph="phVehicle"
																placeholder="उदा. MH-12-AB-1234" required>
														</div>
													</div>

													<div class="row mb-4">
														<div class="col-md-6">
															<label class="form-label fw-bold"
																data-i18n="lblGross">वाहनाचे एकूण वजन (टन)</label>
															<input type="number" step="0.01"
																class="form-control form-control-lg bg-light"
																name="grossWeight" required>
															<div class="form-text" data-i18n="hlpGross">ऊस + वाहनाचे वजन
															</div>
														</div>
														<div class="col-md-6">
															<label class="form-label fw-bold"
																data-i18n="lblTare">रिकाम्या वाहनाचे वजन (टन)</label>
															<input type="number" step="0.01"
																class="form-control form-control-lg bg-light"
																name="vehicleWeight" required>
															<div class="form-text" data-i18n="hlpTare">फक्त वाहनाचे वजन
															</div>
														</div>
													</div>

													<div class="d-grid mt-5">
														<button type="submit"
															class="btn btn-primary btn-lg fw-bold shadow-sm"
															data-i18n="btnSubmit">वजन नोंदवा आणि पावती काढा</button>
													</div>
												</form>
							</div>
						</div>
					</div>
				</div>
			</div>

			<script>
				const translations = {
					"en": {
						"btnBack": "\u2190 Back to Dashboard",
						"formTitle": "Weighbridge Entry Form",
						"errWeight": "Error! Gross Weight must be greater than Tare (Empty) Weight.",
						"errFields": "Error! Please fill out all fields correctly.",
						"errDb": "Database Error! Please ensure the Farmer ID exists.",
						"lblFarmerId": "Farmer ID",
						"lblVehicle": "Vehicle Number",
						"phVehicle": "e.g. MH-12-AB-1234",
						"lblGross": "Gross Weight (Tons)",
						"hlpGross": "Weight of Sugarcane + Vehicle",
						"lblTare": "Vehicle Tare Weight (Tons)",
						"hlpTare": "Weight of Empty Vehicle",
						"btnSubmit": "Record Weight & Generate Receipt"
					},
					"mr": {
						"btnBack": "\u2190 डॅशबोर्डवर परत जा",
						"formTitle": "वजनकाटा नोंदणी (Weighbridge Entry)",
						"errWeight": "त्रुटी! एकूण वजन हे रिकाम्या वाहनाच्या वजनापेक्षा जास्त असणे आवश्यक आहे.",
						"errFields": "त्रुटी! कृपया सर्व माहिती योग्य भरा.",
						"errDb": "त्रुटी! डेटाबेसमध्ये अडचण आली आहे. शेतकरी ID बरोबर आहे का तपासा.",
						"lblFarmerId": "शेतकरी ID",
						"lblVehicle": "वाहन क्रमांक",
						"phVehicle": "उदा. MH-12-AB-1234",
						"lblGross": "वाहनाचे एकूण वजन (टन)",
						"hlpGross": "ऊस + वाहनाचे वजन",
						"lblTare": "रिकाम्या वाहनाचे वजन (टन)",
						"hlpTare": "फक्त वाहनाचे वजन",
						"btnSubmit": "वजन नोंदवा आणि पावती काढा"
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
					document.querySelectorAll('[data-i18n-ph]').forEach(el => {
						if (translations[lang][el.getAttribute('data-i18n-ph')]) el.placeholder = translations[lang][el.getAttribute('data-i18n-ph')];
					});
				}
			</script>
		</body>

		</html>