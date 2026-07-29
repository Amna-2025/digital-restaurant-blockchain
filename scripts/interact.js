const hre = require("hardhat");

async function main() {
  const contractAddress = "YAHAN_APNA_CONTRACT_ADDRESS_DAALO";
  const Restaurant = await hre.ethers.getContractAt("DigitalRestaurant", contractAddress);

  // Order place karo (price in wei -- 0.001 ETH = 1000000000000000 wei)
  const tx = await Restaurant.placeOrder("Ali Raza", "Chicken Biryani", "5000000000000000");
  const receipt = await tx.wait();
  console.log("Order placed! Transaction:", receipt.hash);

  // Event se orderId nikalo
  const event = receipt.logs[0];
  const orderId = event.topics[1];
  console.log("Order ID:", orderId);

  // Order verify karo
  const result = await Restaurant.viewOrder(orderId);
  console.log("Customer:", result[0]);
  console.log("Item:", result[1]);
  console.log("Price (wei):", result[2].toString());
  console.log("Status:", result[4]); // 0 = Placed, 1 = Completed, 2 = Cancelled

  // Order complete karo
  const completeTx = await Restaurant.completeOrder(orderId);
  await completeTx.wait();
  console.log("Order marked as completed!");

  const afterComplete = await Restaurant.viewOrder(orderId);
  console.log("Status after completion:", afterComplete[4]);

  // Loyalty points check karo
  const [signer] = await hre.ethers.getSigners();
  const points = await Restaurant.loyaltyPoints(signer.address);
  console.log("Loyalty points earned:", points.toString());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
