@RestController
@RequestMapping("/api/orders")
public class OrderController {
  @PostMapping("")
  public ResponseEntity<?> createOrder(@RequestBody OrderRequest req) {
    // Validate, price, save order, respond
    return ResponseEntity.ok().build();
  }
  @GetMapping("/{id}")
  public ResponseEntity<?> getOrder(@PathVariable Long id) {
    // Fetch by id
    return ResponseEntity.ok().build();
  }
}
