<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<!DOCTYPE html>
	<html lang="mr" id="htmlTag">

	<head>
		<meta charset="UTF-8">
		<title id="pageTitle">शेतकरी नोंदणी | केनचेन (CaneChain)</title>
		<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

		<style>
			.fading-banner {
				position: relative;
				width: 100%;
				height: 280px;
				background-color: #1b381b;
				overflow: hidden;
				margin-bottom: 30px;
			}

			.fading-banner img {
				position: absolute;
				width: 100%;
				height: 100%;
				object-fit: cover;
				opacity: 0;
				animation: fadeEffect 18s infinite;
			}

			.fading-banner img:nth-child(1) {
				animation-delay: 0s;
			}

			.fading-banner img:nth-child(2) {
				animation-delay: 6s;
			}

			.fading-banner img:nth-child(3) {
				animation-delay: 12s;
			}

			@keyframes fadeEffect {
				0% {
					opacity: 0;
				}

				15% {
					opacity: 0.5;
				}

				33% {
					opacity: 0.5;
				}

				48% {
					opacity: 0;
				}

				100% {
					opacity: 0;
				}
			}

			.banner-content {
				position: absolute;
				top: 50%;
				left: 50%;
				transform: translate(-50%, -50%);
				z-index: 10;
				color: #ffffff;
				text-align: center;
				width: 100%;
				text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.9);
			}

			.banner-heading {
				font-size: 3.5rem;
				font-weight: bold;
				margin-bottom: 5px;
				letter-spacing: 1px;
			}

			.banner-address {
				font-size: 1.2rem;
				font-weight: 500;
				color: #e0f2e0;
			}

			.card-header-custom {
				background-color: #198754;
				color: white;
				font-weight: bold;
			}

			.lang-toggle-container {
				position: absolute;
				top: 15px;
				right: 20px;
				z-index: 20;
				background: rgba(255, 255, 255, 0.95);
				padding: 8px 15px;
				border-radius: 25px;
				box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.3);
			}
		</style>
	</head>

	<body class="bg-light">

		<div class="fading-banner shadow">
			<div class="lang-toggle-container form-check form-switch">
				<input class="form-check-input" type="checkbox" id="languageToggle" onchange="toggleLanguage()">
				<label class="form-check-label fw-bold text-success" id="langLabel" for="languageToggle"
					style="cursor: pointer;">Switch to English</label>
			</div>

			<img src="https://images.unsplash.com/photo-1596489379051-518cb0e25134?ixlib=rb-4.0.3&auto=format&fit=crop&w=1200&q=80"
				alt="Sugarcane Harvest">
			<img src="https://images.unsplash.com/photo-1625244724120-1fd1d34d00f6?ixlib=rb-4.0.3&auto=format&fit=crop&w=1200&q=80"
				alt="Agriculture">
			<img src="https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?ixlib=rb-4.0.3&auto=format&fit=crop&w=1200&q=80"
				alt="Sugarcane Field">

			<div class="banner-content">
				<h1 class="banner-heading" data-i18n="factoryHeading">केनचेन साखर कारखाना</h1>
				<p class="banner-address" data-i18n="factoryAddress">मु. पो. लोणी, प्रवरानगर, ता. व जि. अहमदनगर</p>
			</div>
		</div>

		<div class="container mb-5">
			<div class="mb-3">
				<a href="Dashboard" class="btn btn-outline-secondary" data-i18n="btnBack">&larr; डॅशबोर्डवर परत जा</a>
			</div>

			<div class="card shadow">
				<div class="card-header card-header-custom">
					<h4 class="mb-0" data-i18n="formTitle">शेतकरी नोंदणी फॉर्म (Farmer Registration)</h4>
				</div>
				<div class="card-body p-4">

					<% String status=request.getParameter("status"); if ("success".equals(status)) { %>
						<div class="alert alert-success alert-dismissible fade show" role="alert">
							<strong data-i18n="alertSuccessTitle">यशस्वी!</strong> <span
								data-i18n="alertSuccessMsg">शेतकऱ्याची नोंदणी यशस्वीरित्या झाली आहे.</span>
							<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
						</div>
						<% } else if ("duplicate_aadhaar".equals(status)) { %>
							<div class="alert alert-danger alert-dismissible fade show" role="alert">
								<strong data-i18n="alertErrorTitle">त्रुटी!</strong> <span
									data-i18n="alertDupAadhaar">या आधार क्रमांकाची आधीच नोंदणी झालेली आहे.</span>
								<button type="button" class="btn-close" data-bs-dismiss="alert"
									aria-label="Close"></button>
							</div>
							<% } else if ("error".equals(status) || "db_error" .equals(status) || "invalid_data"
								.equals(status)) { %>
								<div class="alert alert-danger alert-dismissible fade show" role="alert">
									<strong data-i18n="alertErrorTitle">त्रुटी!</strong> <span
										data-i18n="alertGenError">नोंदणी करताना काहीतरी चूक झाली. कृपया आपली माहिती
										तपासा आणि पुन्हा प्रयत्न करा.</span>
									<button type="button" class="btn-close" data-bs-dismiss="alert"
										aria-label="Close"></button>
								</div>
								<% } %>

									<form action="RegisterFarmerServlet" method="post">
										<h5 class="text-success border-bottom pb-2 mt-3" data-i18n="sec1">वैयक्तिक आणि
											पत्त्याची माहिती</h5>
										<div class="row mb-3 mt-3">
											<div class="col-md-4">
												<label class="form-label fw-bold" data-i18n="lblName">शेतकऱ्याचे संपूर्ण
													नाव</label>
												<input type="text" class="form-control" name="name"
													data-i18n-ph="phName" placeholder="उदा. रामदास पाटील" required>
											</div>
											<div class="col-md-4">
												<label class="form-label fw-bold" data-i18n="lblAadhaar">आधार
													क्रमांक</label>
												<input type="text" class="form-control" name="aadhaarNo"
													pattern="[0-9]{12}" required>
											</div>
											<div class="col-md-4">
												<label class="form-label fw-bold" data-i18n="lblPhone">मोबाईल
													क्रमांक</label>
												<input type="tel" class="form-control" name="phone" pattern="[0-9]{10}"
													required>
											</div>
										</div>
										<div class="row mb-4">
											<div class="col-md-4">
												<label class="form-label fw-bold" data-i18n="lblDistrict">जिल्हा</label>
												<select class="form-select" name="district" required>
													<option value="" data-i18n="optDistSelect">जिल्हा निवडा</option>
													<option value="Ahmednagar" data-i18n="optNagar" selected>अहमदनगर
													</option>
													<option value="Pune" data-i18n="optPune">पुणे</option>
													<option value="Solapur" data-i18n="optSolapur">सोलापूर</option>
													<option value="Satara" data-i18n="optSatara">सातारा</option>
													<option value="Kolhapur" data-i18n="optKolhapur">कोल्हापूर</option>
												</select>
											</div>
											<div class="col-md-4">
												<label class="form-label fw-bold" data-i18n="lblTaluka">तालुका</label>
												<input type="text" class="form-control" name="taluka" value="Rahata"
													required>
											</div>
											<div class="col-md-4">
												<label class="form-label fw-bold" data-i18n="lblVillage">गाव</label>
												<input type="text" class="form-control" name="village" required>
											</div>
										</div>

										<h5 class="text-success border-bottom pb-2 mt-4" data-i18n="sec2">बँक तपशील</h5>
										<div class="row mb-4 mt-3">
											<div class="col-md-4">
												<label class="form-label fw-bold" data-i18n="lblBank">बँक खाते
													क्रमांक</label>
												<input type="text" class="form-control" name="bankAccount" required>
											</div>
											<div class="col-md-4">
												<label class="form-label fw-bold" data-i18n="lblIfsc">आयएफएससी (IFSC)
													कोड</label>
												<input type="text" class="form-control" name="ifscCode" required>
											</div>
											<div class="col-md-4 d-flex align-items-center mt-4">
												<div class="form-check">
													<input class="form-check-input border-success" type="checkbox"
														name="kisanYojana" value="true" id="yojanaCheck">
													<label class="form-check-label fw-bold text-success"
														for="yojanaCheck" data-i18n="lblKisan">
														पीएम किसान योजनेसाठी पात्र आहात का?
													</label>
												</div>
											</div>
										</div>

										<h5 class="text-success border-bottom pb-2 mt-4" data-i18n="sec3">शेतीचा तपशील
										</h5>
										<div class="row mb-4 mt-3">
											<div class="col-md-3">
												<label class="form-label fw-bold" data-i18n="lblLand">जमिनीचे क्षेत्र
													(एकर)</label>
												<input type="number" step="0.01" class="form-control" name="landArea"
													required>
											</div>
											<div class="col-md-3">
												<label class="form-label fw-bold" data-i18n="lblVariety">उसाची
													जात</label>
												<select class="form-select" name="caneVariety" required>
													<option value="" data-i18n="optVarSelect">जात निवडा</option>
													<option value="Co 86032 (Nira)" data-i18n="optNira">को ८६०३२ (नीरा)
													</option>
													<option value="CoM 0265 (Phule Macad)" data-i18n="optMacad">कोएम
														०२६५ (फुले मॅकड)</option>
													<option value="Co 92005" data-i18n="optEarly">को ९२००५ (लवकर पक्व)
													</option>
													<option value="Other" data-i18n="optOther">इतर</option>
												</select>
											</div>
											<div class="col-md-3">
												<label class="form-label fw-bold" data-i18n="lblWater">पाण्याचा
													स्रोत</label>
												<select class="form-select" name="waterSource" required>
													<option value="Canal" data-i18n="optCanal">कालवा</option>
													<option value="Borewell" data-i18n="optBorewell">बोअरवेल / विहीर
													</option>
													<option value="River/Lift" data-i18n="optRiver">नदी / उपसा सिंचन
													</option>
													<option value="Rainfed" data-i18n="optRain">जिरायती (पावसावर
														अवलंबून)</option>
												</select>
											</div>
											<div class="col-md-3">
												<label class="form-label fw-bold" data-i18n="lblElec">वीज पुरवठा</label>
												<select class="form-select" name="electricity" required>
													<option value="3-Phase" data-i18n="opt3ph">३-फेज</option>
													<option value="1-Phase" data-i18n="opt1ph">१-फेज</option>
													<option value="Solar" data-i18n="optSolar">सौर पंप</option>
													<option value="None" data-i18n="optNone">नाही</option>
												</select>
											</div>
										</div>

										<h5 class="text-success border-bottom pb-2 mt-4" data-i18n="sec4">लॉजिस्टिक आणि
											कामगार</h5>
										<div class="row mb-4 mt-3">
											<div class="col-md-4">
												<label class="form-label fw-bold" data-i18n="lblWorkers">शेतातील उपलब्ध
													कामगारांची संख्या</label>
												<input type="number" class="form-control" name="workers" min="0"
													value="0">
											</div>
											<div class="col-md-6 mt-4">
												<div class="form-check form-check-inline">
													<input class="form-check-input border-success" type="checkbox"
														name="hasTractor" value="true" id="tractorCheck">
													<label class="form-check-label fw-bold" for="tractorCheck"
														data-i18n="lblTractor">स्वतःचा ट्रॅक्टर आहे</label>
												</div>
												<div class="form-check form-check-inline">
													<input class="form-check-input border-success" type="checkbox"
														name="hasLorry" value="true" id="lorryCheck">
													<label class="form-check-label fw-bold" for="lorryCheck"
														data-i18n="lblLorry">स्वतःचा ट्रक/लॉरी आहे</label>
												</div>
											</div>
										</div>

										<div class="text-end mt-5">
											<button type="reset" class="btn btn-outline-secondary me-3 px-4"
												data-i18n="btnReset">माहिती पुसून टाका</button>
											<button type="submit" class="btn btn-success btn-lg px-5 shadow-sm"
												data-i18n="btnSubmit">नोंदणी पूर्ण करा</button>
										</div>
									</form>
				</div>
			</div>
		</div>

		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

		<script>
			const translations = {
				"en": {
					"factoryHeading": "CaneChain Sugar Factory",
					"factoryAddress": "At Post Loni, Pravaranagar, Tal/Dist: Ahmednagar",
					"btnBack": "\u2190 Back to Dashboard",
					"formTitle": "Farmer Registration Form",
					"alertSuccessTitle": "Success!",
					"alertSuccessMsg": "Farmer registered successfully.",
					"alertErrorTitle": "Error!",
					"alertDupAadhaar": "A farmer with this Aadhaar Number is already registered.",
					"alertGenError": "Something went wrong. Please check your inputs and try again.",
					"sec1": "Personal & Location Details",
					"lblName": "Full Name",
					"phName": "e.g. Ramdas Patil",
					"lblAadhaar": "Aadhaar Number",
					"lblPhone": "Phone Number",
					"lblDistrict": "District",
					"optDistSelect": "Select District",
					"optNagar": "Ahmednagar",
					"optPune": "Pune",
					"optSolapur": "Solapur",
					"optSatara": "Satara",
					"optKolhapur": "Kolhapur",
					"lblTaluka": "Taluka",
					"lblVillage": "Village",
					"sec2": "Financial Details",
					"lblBank": "Bank Account Number",
					"lblIfsc": "IFSC Code",
					"lblKisan": "Eligible for PM Kisan Yojana?",
					"sec3": "Agricultural Details",
					"lblLand": "Land Area (Acres)",
					"lblVariety": "Sugarcane Variety",
					"optVarSelect": "Select Variety",
					"optNira": "Co 86032 (Nira)",
					"optMacad": "CoM 0265 (Phule Macad)",
					"optEarly": "Co 92005 (Early)",
					"optOther": "Other",
					"lblWater": "Water Source",
					"optCanal": "Canal",
					"optBorewell": "Borewell",
					"optRiver": "River/Lift Irrigation",
					"optRain": "Rainfed",
					"lblElec": "Electricity",
					"opt3ph": "3-Phase",
					"opt1ph": "1-Phase",
					"optSolar": "Solar Pump",
					"optNone": "None",
					"sec4": "Logistics & Labor",
					"lblWorkers": "Available Workers on Field",
					"lblTractor": "Owns Tractor",
					"lblLorry": "Owns Lorry (Truck)",
					"btnReset": "Clear Form",
					"btnSubmit": "Complete Registration"
				},
				"mr": {
					"factoryHeading": "केनचेन साखर कारखाना",
					"factoryAddress": "मु. पो. लोणी, प्रवरानगर, ता. व जि. अहमदनगर",
					"btnBack": "\u2190 डॅशबोर्डवर परत जा",
					"formTitle": "शेतकरी नोंदणी फॉर्म (Farmer Registration)",
					"alertSuccessTitle": "यशस्वी!",
					"alertSuccessMsg": "शेतकऱ्याची नोंदणी यशस्वीरित्या झाली आहे.",
					"alertErrorTitle": "त्रुटी!",
					"alertDupAadhaar": "या आधार क्रमांकाची आधीच नोंदणी झालेली आहे.",
					"alertGenError": "नोंदणी करताना काहीतरी चूक झाली. कृपया आपली माहिती तपासा आणि पुन्हा प्रयत्न करा.",
					"sec1": "वैयक्तिक आणि पत्त्याची माहिती",
					"lblName": "शेतकऱ्याचे संपूर्ण नाव",
					"phName": "उदा. रामदास पाटील",
					"lblAadhaar": "आधार क्रमांक",
					"lblPhone": "मोबाईल क्रमांक",
					"lblDistrict": "जिल्हा",
					"optDistSelect": "जिल्हा निवडा",
					"optNagar": "अहमदनगर",
					"optPune": "पुणे",
					"optSolapur": "सोलापूर",
					"optSatara": "सातारा",
					"optKolhapur": "कोल्हापूर",
					"lblTaluka": "तालुका",
					"lblVillage": "गाव",
					"sec2": "बँक तपशील",
					"lblBank": "बँक खाते क्रमांक",
					"lblIfsc": "आयएफएससी (IFSC) कोड",
					"lblKisan": "पीएम किसान योजनेसाठी पात्र आहात का?",
					"sec3": "शेतीचा तपशील",
					"lblLand": "जमिनीचे क्षेत्र (एकर)",
					"lblVariety": "उसाची जात",
					"optVarSelect": "जात निवडा",
					"optNira": "को ८६०३२ (नीरा)",
					"optMacad": "कोएम ०२६५ (फुले मॅकड)",
					"optEarly": "को ९२००५ (लवकर पक्व)",
					"optOther": "इतर",
					"lblWater": "पाण्याचा स्रोत",
					"optCanal": "कालवा",
					"optBorewell": "बोअरवेल / विहीर",
					"optRiver": "नदी / उपसा सिंचन",
					"optRain": "जिरायती (पावसावर अवलंबून)",
					"lblElec": "वीज पुरवठा",
					"opt3ph": "३-फेज",
					"opt1ph": "१-फेज",
					"optSolar": "सौर पंप",
					"optNone": "नाही",
					"sec4": "लॉजिस्टिक आणि कामगार",
					"lblWorkers": "शेतातील उपलब्ध कामगारांची संख्या",
					"lblTractor": "स्वतःचा ट्रॅक्टर आहे",
					"lblLorry": "स्वतःचा ट्रक/लॉरी आहे",
					"btnReset": "माहिती पुसून टाका",
					"btnSubmit": "नोंदणी पूर्ण करा"
				}
			};

			function toggleLanguage() {
				const isEnglish = document.getElementById('languageToggle').checked;
				const lang = isEnglish ? 'en' : 'mr';

				document.getElementById('langLabel').innerText = isEnglish ? 'मराठीत पहा' : 'Switch to English';
				document.getElementById('htmlTag').setAttribute('lang', lang);

				const elementsToTranslate = document.querySelectorAll('[data-i18n]');
				elementsToTranslate.forEach(el => {
					const key = el.getAttribute('data-i18n');
					if (translations[lang][key]) {
						el.innerText = translations[lang][key];
					}
				});

				const placeholdersToTranslate = document.querySelectorAll('[data-i18n-ph]');
				placeholdersToTranslate.forEach(el => {
					const key = el.getAttribute('data-i18n-ph');
					if (translations[lang][key]) {
						el.placeholder = translations[lang][key];
					}
				});
			}
		</script>

	</body>

	</html>