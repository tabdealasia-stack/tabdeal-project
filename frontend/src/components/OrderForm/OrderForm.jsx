import MapPicker from './MapPicker.jsx';
import CostBreakdown from './CostBreakdown.jsx';

export default function OrderForm() {
  // Add form state handlers here
  return (
    <form className="bg-white p-4 rounded shadow space-y-4">
      <label>Pickup Address</label>
      <input type="text" required className="input" />
      <label>Drop Address</label>
      <input type="text" required className="input" />
      <MapPicker />
      <label>Category</label>
      <select className="input">
        <option>Electronics</option>
        <option>Documents</option>
      </select>
      <label>Weight (kg)</label>
      <input type="number" min="0" max="10" required className="input" />
      <CostBreakdown />
      <button type="submit" className="btn bg-blue-700 text-white">Estimate Cost</button>
    </form>
  );
}
