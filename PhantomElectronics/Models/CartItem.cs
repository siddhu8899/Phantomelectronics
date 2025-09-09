// Developer Credits:
// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106

namespace PhantomElectronics.Models
{
    /// <summary>
    /// CartItem class representing an item in the shopping cart
    /// </summary>
    public class CartItem
    {
        public int ProductID { get; set; }
        public string Name { get; set; }
        public decimal Price { get; set; }
        public int Quantity { get; set; }
        public string ImageURL { get; set; }

        /// <summary>
        /// Calculates the total price for this cart item
        /// </summary>
        /// <returns>Total price (price * quantity)</returns>
        public decimal TotalPrice
        {
            get { return Price * Quantity; }
        }
    }
}