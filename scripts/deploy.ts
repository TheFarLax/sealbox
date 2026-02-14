import { ethers } from "hardhat";

async function main() {
  const SealBox = await ethers.getContractFactory("SealBox");
  const sealBox = await SealBox.deploy();

  await sealBox.deployed();

  console.log("SealBox deployed to:", sealBox.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
