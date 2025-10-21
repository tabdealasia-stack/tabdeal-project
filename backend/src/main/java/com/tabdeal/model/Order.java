@Entity
public class User {
  @Id @GeneratedValue private Long id;
  private String name, email, passwordHash, phone, googleId;
  @Enumerated(EnumType.STRING)
  private Role role;
  //Getters, setters...
}
