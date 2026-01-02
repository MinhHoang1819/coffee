<section class="vh-100">
    <div class="container-fluid h-custom">
        <div class="row d-flex justify-content-center align-items-center h-100">
            <div class="col-md-9 col-lg-6 col-xl-5">
                <img src="./assets/images/coffee-hero-section.png"
                     class="img-fluid" alt="Sample image">
            </div>

            <div class="col-md-8 col-lg-6 col-xl-4 offset-xl-1">
                <form action="login" method="post">
                    <h1 style="padding: 30px 0; color: white">Information Login</h1>

                    <div class="link-danger">${error_login}</div>

                    <!-- Email / Phone -->
                    <div class="form-outline mb-4">
                        <input type="text" name="emailphone"
                               class="form-control form-control-lg"
                               placeholder="Enter email or phone" required />
                    </div>

                    <!-- Password -->
                    <div class="form-outline mb-3">
                        <input type="password" name="password"
                               class="form-control form-control-lg"
                               placeholder="Enter password" required />
                    </div>

                    <div class="d-flex justify-content-between align-items-center">
                        <div class="form-check mb-0">
                            <input class="form-check-input me-2"
                                   type="checkbox" name="remember" />
                            <label class="form-check-label" style="color: white">
                                Remember me
                            </label>
                        </div>

                        <!-- Forgot password -->
                        <a href="forgetpass.jsp" class="text-body">
                            Forgot password?
                        </a>
                    </div>

                    <div class="text-center text-lg-start mt-4 pt-2">
                        <button type="submit"
                                class="btn btn-primary btn-lg"
                                style="padding-left: 2.5rem; padding-right: 2.5rem;">
                            Login
                        </button>

                        <p class="small fw-bold mt-2 pt-1 mb-0" style="color: white">
                            Don't have an account?
                            <a href="register" class="link-danger">Register</a>
                        </p>
                    </div>
                </form>
            </div>
        </div>
    </div>
</section>

<style>
    .text-body {
        color: white;
    }
    .link-danger {
        color: #f3961c;
    }
</style>