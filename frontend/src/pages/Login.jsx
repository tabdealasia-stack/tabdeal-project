export default function Login() {
  return (
    <div className="p-4">
      <h2 className="mb-4 text-xl">Login</h2>
      <form>
        <input className="input" placeholder="Email" type="email" required />
        <input className="input" placeholder="Password" type="password" required />
        <button className="btn bg-blue-600 text-white mt-3">Login</button>
      </form>
    </div>
  );
}
