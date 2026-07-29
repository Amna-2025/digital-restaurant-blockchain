const hre = require("hardhat");

async function main() {
  const Restaurant = await hre.ethers.getContractFactory("DigitalRestaurant");
  const restaurant = await Restaurant.deploy();
  await restaurant.waitForDeployment();

  console.log("Contract deployed to:", await restaurant.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
