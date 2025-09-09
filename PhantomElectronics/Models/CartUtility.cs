// Developer Credits:
// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106 

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using PhantomElectronics.Models;

namespace PhantomElectronics.Models
{
    /// <summary>
    /// Provides utility methods to manage the shopping cart functionality using session state.
    /// </summary>
    public static class CartUtility
    {
        private const string CartSessionKey = "ShoppingCart";

        /// <summary>
        /// Retrieves the current shopping cart from session. If it doesn't exist, a new cart is created.
        /// </summary>
        /// <returns>A list of <see cref="CartItem"/> representing the current cart.</returns>
        public static List<CartItem> GetCart()
        {
            // Attempt to retrieve the cart from the session
            List<CartItem> cart = HttpContext.Current.Session[CartSessionKey] as List<CartItem>;
            if (cart == null)
            {
                // Create a new cart if not found
                cart = new List<CartItem>();
                HttpContext.Current.Session[CartSessionKey] = cart;
            }
            return cart;
        }

        /// <summary>
        /// Adds a product to the cart or updates its quantity if it already exists.
        /// </summary>
        /// <param name="productID">The ID of the product.</param>
        /// <param name="name">The name of the product.</param>
        /// <param name="price">The price of the product.</param>
        /// <param name="imageURL">The relative image URL of the product.</param>
        /// <param name="quantity">The quantity to add (default is 1).</param>
        public static void AddToCart(int productID, string name, decimal price, string imageURL, int quantity = 1)
        {
            // Resolve the relative path to an absolute virtual path
            string resolvedImageUrl = VirtualPathUtility.ToAbsolute(imageURL);

            List<CartItem> cart = GetCart();
            CartItem existingItem = cart.FirstOrDefault(p => p.ProductID == productID);

            if (existingItem != null)
            {
                // Update quantity if product already exists in cart
                existingItem.Quantity += quantity;
            }
            else
            {
                // Add new item if not found
                cart.Add(new CartItem
                {
                    ProductID = productID,
                    Name = name,
                    Price = price,
                    Quantity = quantity,
                    ImageURL = resolvedImageUrl
                });
            }

            // Save updated cart to session
            HttpContext.Current.Session[CartSessionKey] = cart;
        }

        /// <summary>
        /// Removes a product from the cart based on its product ID.
        /// </summary>
        /// <param name="productID">The ID of the product to remove.</param>
        public static void RemoveFromCart(int productID)
        {
            List<CartItem> cart = GetCart();
            cart.RemoveAll(p => p.ProductID == productID); // Remove all items with the specified ID
            HttpContext.Current.Session[CartSessionKey] = cart; // Save updated cart to session
        }

        /// <summary>
        /// Updates the quantity of a specific product in the cart.
        /// If the quantity is less than or equal to zero, the item is removed.
        /// </summary>
        /// <param name="productID">The ID of the product to update.</param>
        /// <param name="quantity">The new quantity value.</param>
        public static void UpdateQuantity(int productID, int quantity)
        {
            List<CartItem> cart = GetCart();
            CartItem item = cart.FirstOrDefault(p => p.ProductID == productID);

            if (item != null)
            {
                if (quantity > 0)
                {
                    item.Quantity = quantity;
                }
                else
                {
                    // Remove item if quantity is zero or less
                    cart.Remove(item);
                }

                HttpContext.Current.Session[CartSessionKey] = cart;
            }
        }

        /// <summary>
        /// Calculates and returns the total quantity of items in the cart.
        /// </summary>
        /// <returns>Total number of items.</returns>
        public static int GetTotalQuantity()
        {
            return GetCart().Sum(item => item.Quantity);
        }

        /// <summary>
        /// Calculates and returns the total price of all items in the cart.
        /// </summary>
        /// <returns>Total cart value as a decimal.</returns>
        public static decimal GetCartTotal()
        {
            return GetCart().Sum(item => item.TotalPrice);
        }

        /// <summary>
        /// Clears all items from the cart.
        /// </summary>
        public static void ClearCart()
        {
            List<CartItem> cart = GetCart();
            cart.Clear();
            HttpContext.Current.Session[CartSessionKey] = cart;
        }

        /// <summary>
        /// Gets the count of distinct items (products) in the cart.
        /// </summary>
        /// <returns>Count of products in the cart.</returns>
        public static int GetCartItemCount()
        {
            return GetCart().Count;
        }
    }
}
