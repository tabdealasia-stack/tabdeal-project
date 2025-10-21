@RestController
@RequestMapping("/api/admin")
public class AdminController {
  @PostMapping("/assign")
  public ResponseEntity<?> assignDelivery(@RequestBody AssignReq req) {
    // Admin assigns delivery person
    return ResponseEntity.ok().build();
  }
}
