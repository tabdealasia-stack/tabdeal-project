import HomeHero from '../components/HomeHero.jsx';
import OrderForm from '../components/OrderForm/OrderForm.jsx';

export default function Home() {
  return (
    <>
      <HomeHero />
      <OrderForm />
      <footer className="p-6 text-sm bg-gray-100">
        <div>Contact Us – Coromin Infotech and Network Pvt Ltd</div>
        <div>Mashale nagar, Vijapur Road, Solapur – 413004</div>
        <div>Tabdeal India Sales & Services, Modi Khana, Solapur - 413001</div>
      </footer>
    </>
  );
}
