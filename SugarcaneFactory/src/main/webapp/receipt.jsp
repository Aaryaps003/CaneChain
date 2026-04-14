<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<% if (request.getAttribute("receiptData")==null) { response.sendRedirect("Dashboard"); return; } %>
		<!DOCTYPE html>
		<html lang="en">

		<head>
			<meta charset="UTF-8">
			<title>Weighbridge Receipt | CaneChain</title>
			<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
			<style>
				body {
					background-color: #f8f9fa;
				}

				.receipt-container {
					max-width: 400px;
					margin: 40px auto;
					background: #fff;
					padding: 30px;
					border: 2px dashed #333;
					box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
					font-family: 'Courier New', Courier, monospace;
					color: #000;
				}

				.receipt-header {
					text-align: center;
					border-bottom: 2px dashed #333;
					padding-bottom: 15px;
					margin-bottom: 20px;
				}

				.receipt-row {
					display: flex;
					justify-content: space-between;
					margin-bottom: 10px;
					font-size: 1.1rem;
				}

				.receipt-row.total {
					font-size: 1.3rem;
					font-weight: bold;
					border-top: 2px dashed #333;
					padding-top: 15px;
					margin-top: 10px;
				}

				@media print {
					body {
						background-color: #fff;
					}

					.no-print {
						display: none !important;
					}

					.receipt-container {
						box-shadow: none;
						margin: 0;
						border: none;
					}
				}
			</style>
		</head>

		<body>

			<div class="container">
				<div class="receipt-container">
					<div class="receipt-header">
						<h3 class="fw-bold mb-1">CaneChain Factory</h3>
						<p class="mb-0 small">At Post Loni, Pravaranagar</p>
						<p class="mb-0 fw-bold">SUGARCANE DELIVERY RECEIPT</p>
					</div>

					<div class="receipt-row">
						<span>Receipt No:</span>
						<strong>${receiptData.receiptNo}</strong>
					</div>
					<div class="receipt-row">
						<span>Date & Time:</span>
						<span style="font-size: 0.9rem;">${receiptData.weightDate}</span>
					</div>
					<div class="receipt-row">
						<span>Farmer ID:</span>
						<strong>${receiptData.farmerId}</strong>
					</div>
					<div class="receipt-row">
						<span>Vehicle No:</span>
						<span>${receiptData.vehicleNo}</span>
					</div>

					<div class="mt-4 mb-4">
						<div class="receipt-row">
							<span>Gross Weight:</span>
							<span>${receiptData.grossWeight} T</span>
						</div>
						<div class="receipt-row">
							<span>Tare Weight:</span>
							<span>- ${receiptData.vehicleWeight} T</span>
						</div>
					</div>

					<div class="receipt-row total">
						<span>NET WEIGHT:</span>
						<span>${receiptData.netWeight} T</span>
					</div>

					<div class="text-center mt-5 small">
						<p>Signature / Thumb Impression</p>
						<p>_______________________</p>
					</div>
				</div>

				<div class="text-center no-print mt-4 mb-5">
					<button onclick="window.print()" class="btn btn-primary btn-lg fw-bold me-3">
						🖨️ Print Receipt
					</button>
					<a href="Dashboard" class="btn btn-outline-secondary btn-lg">Back to Dashboard</a>
				</div>
			</div>
		</body>

		</html>