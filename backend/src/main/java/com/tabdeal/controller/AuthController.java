@RestController
@RequestMapping("/api/auth")
public class AuthController {
  @PostMapping("/signup")
  public ResponseEntity<?> signup(@RequestBody SignupReq req) {
    // Save user with hashed password, return JWT
    return ResponseEntity.ok().build();
  }
  @PostMapping("/login")
  public ResponseEntity<?> login(@RequestBody LoginReq req) {
    // Authenticate, return JWT
    return ResponseEntity.ok().build();
  }
  @PostMapping("/google")
  public ResponseEntity<?> google(@RequestBody GoogleTokenReq req) {
    // Verify token
    return ResponseEntity.ok().build();
  }
}
