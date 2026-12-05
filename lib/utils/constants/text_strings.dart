/// Centralized user-facing text grouped by feature.
class AppTexts {
  AppTexts._();

  // -- Global
  static const String ok = "OK";
  static const String cancel = "Cancel";
  static const String notification = "Notification";
  static const String termsAndConditions = "Terms and Conditions";
  static const String privacyPolicy = "Privacy Policy";
  static const String requiredField = "This field is required";

  // -- Onboarding
  static const String onBoardingTitle1 = "Choose your product";
  static const String onBoardingTitle2 = "Select Payment Method";
  static const String onBoardingTitle3 = "Deliver at your door step";
  static const String onBoardingSubTitle1 =
      "Welcome to a World of Limitless Choices - Your Perfect Product Awaits!";
  static const String onBoardingSubTitle2 =
      "For Seamless Transactions, Choose Your Payment Path - Your Convenience, Our Priority!";
  static const String onBoardingSubTitle3 =
      "From Our Doorstep to Yours - Swift, Secure, and Contactless Delivery!";
  static const String skip = "Skip";

  // -- Home
  static const String homeAppBarTitle = "E-Commerce App";
  static const String homeAppBarSubTitle =
      "Your one-stop shop for all your needs!";
  static const String homeSearchHint = "Search for products...";

  // -- Authentication: Login
  static const String loginTitle = "Welcome Back!";
  static const String loginSubtitle = "Please enter your details to continue.";
  static const String loginEmailLabel = "Email";
  static const String loginEmailHint = "Enter your email";
  static const String loginPasswordLabel = "Password";
  static const String loginPasswordHint = "Enter your password";
  static const String loginRememberMe = "Remember Me";
  static const String loginForgotPassword = "Forgot Password?";
  static const String loginButton = "Login";
  static const String loginCreateAccountPrompt = "Don't have an account?";
  static const String loginCreateAccountAction = "Sign Up";
  static const String loginDivider = "OR Signin with";

  // -- Authentication: Sign up
  static const String signUpTitle = "Create Account";
  static const String signUpSubtitle = "Please fill the details to continue.";
  static const String firstNameLabel = "First Name";
  static const String lastNameLabel = "Last Name";
  static const String usernameLabel = "Username";
  static const String signUpEmailLabel = loginEmailLabel;
  static const String signUpEmailHint = loginEmailHint;
  static const String signUpPasswordLabel = loginPasswordLabel;
  static const String signUpPasswordHint = loginPasswordHint;
  static const String phoneNumberLabel = "Phone Number";
  static const String transactionLabel = "I agree to the terms and conditions";
  static const String signUpButton = "Sign Up";
  static const String signUpTermsPrefix = "I agree to the ";
  static const String signUpTermsConnector = " and ";
  static const String signUpRequiredMessage =
      "Complete the highlighted fields to continue.";
  static const String signUpTermsRequiredMessage =
      "Complete the form and accept the terms to continue.";
  static const String signUpAcceptTermsError =
      "You must accept the terms to continue";
  static const String emailRequiredError = "Enter your email";
  static const String emailInvalidError = "Enter a valid email";
  static const String passwordRequiredError = "Enter a password";
  static const String passwordLengthError = "Use at least 6 characters";

  // -- Validation
  static const String emailIsRequiredError = "Email is required";
  static const String passwordIsRequiredError = "Password is required";
  static const String passwordMinimumLengthError =
      "Password must be at least 6 characters long";
  static const String confirmPasswordIsRequiredError =
      "Confirm Password is required";
  static const String passwordsDoNotMatchError = "Passwords do not match";
  static const String nameIsRequiredError = "Name is required";
  static const String phoneNumberIsRequiredError = "Phone number is required";
  static const String phoneNumberInvalidError = "Enter a valid phone number";

  // -- Authentication: Email verification
  static const String verifyEmailTitle = "Verify Your Email";
  static const String verifyEmailSubtitle =
      "A verification link has been sent to your email. Please check your inbox and click the link to verify your account.";
  static const String verifyEmailButton = "Verify Email";
  static const String verifyEmailResendTitle = "Didn't receive the email?";
  static const String verifyEmailResendSubtitle =
      "Click the button below to resend the verification email.";
  static const String resendEmail = "Resend Email";
  static const String verificationEmailResent = "Verification email resent.";
  static const String backToLogin = "Back to Login";

  // -- Authentication: Success and password recovery
  static const String successTitle = "Your account is ready!";
  static const String successSubtitle =
      "Your account has been created successfully. Start exploring and find something you love.";
  static const String successButton = "Continue to Login";
  static const String forgotPasswordTitle = "Forgot Password";
  static const String forgotPasswordDescription =
      "Enter your email address below and we'll send you a link to reset your password.";
  static const String forgotPasswordSubmit = "Send Reset Link";
  static const String resetPasswordTitle = "Reset Password";
  static const String resetPasswordDescription =
      "Create a new password for your account.";
  static const String confirmPasswordLabel = "Confirm Password";
  static const String confirmPasswordHint = "Re-enter your password";
  static const String resetPasswordSubmit = "Update Password";
  static const String passwordResetSuccess = "Your password has been updated.";
}
