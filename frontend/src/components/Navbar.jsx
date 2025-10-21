import { Link } from 'react-router-dom';

export default function Navbar() {
  return (
    <nav className="sticky top-0 backdrop-blur p-4 flex justify-between items-center shadow">
      <div className="font-bold text-xl text-blue-900">TABDEAL Delivery</div>
      <ul className="flex gap-4">
        <li><Link to="/">Home</Link></li>
        <li><Link to="/login">Login</Link></li>
        <li><Link to="/signup">Signup</Link></li>
        <li><Link to="/my-orders">My Order</Link></li>
      </ul>
    </nav>
  );
}
