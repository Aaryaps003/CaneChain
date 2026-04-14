<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<!DOCTYPE html>
	<html lang="en">

	<head>
		<meta charset="UTF-8">
		<title>Portal Login | CaneChain</title>
		<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
		<style>
			body {
				background-color: #f4f7f6;
				height: 100vh;
				display: flex;
				align-items: center;
				justify-content: center;
			}

			.login-card {
				border: none;
				border-radius: 15px;
				box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
				overflow: hidden;
				width: 100%;
				max-width: 900px;
			}

			.login-sidebar {
				background: linear-gradient(135deg, #198754 0%, #105c38 100%);
				color: white;
				padding: 40px;
				display: flex;
				flex-direction: column;
				justify-content: center;
			}

			.login-form-area {
				padding: 50px;
				background: white;
			}
		</style>
	</head>

	<body>

		<div class="container">
			<div class="row login-card mx-auto">

				<div class="col-md-5 login-sidebar text-center d-none d-md-flex">
					<h2 class="fw-bold mb-3">CaneChain</h2>
					<p>Smart Sugar Factory Management System</p>
					<hr class="border-light opacity-50 w-75 mx-auto">
					<p class="small mt-3">Authorized access only for Management and Registered Farmers.</p>
				</div>

				<div class="col-md-7 login-form-area">
					<h3 class="fw-bold text-success mb-4">Account Login</h3>

					<% String error=request.getParameter("error"); if ("true".equals(error)) { %>
						<div class="alert alert-danger py-2">Invalid Username or Password.</div>
						<% } else if ("db".equals(error)) { %>
							<div class="alert alert-danger py-2">Database connection error.</div>
							<% } %>

								<form action="LoginServlet" method="post">
									<div class="mb-4">
										<label class="form-label text-muted fw-bold">Username / Farmer ID</label>
										<input type="text" class="form-control form-control-lg" name="username" required
											autofocus>
									</div>

									<div class="mb-4">
										<label class="form-label text-muted fw-bold">Password</label>
										<input type="password" class="form-control form-control-lg" name="password"
											required>
									</div>

									<div class="d-grid mt-5">
										<button type="submit" class="btn btn-success btn-lg fw-bold">Secure
											Login</button>
									</div>
								</form>
				</div>

			</div>
		</div>

		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	</body>

	</html>