/** @type import('hardhat/config').HardhatUserConfig */
require('@openzeppelin/hardhat-upgrades')
const { silenceWarnings } = require('@openzeppelin/upgrades-core')
require('solidity-coverage')
require("hardhat-gas-reporter");
require("hardhat-contract-sizer");
require("@nomicfoundation/hardhat-chai-matchers")

if (process.env.OZ_UPGRADES_SILENCE_WARNINGS !== 'false') {
  const originalConsoleError = console.error
  console.error = () => {}
  silenceWarnings()
  console.error = originalConsoleError
}

const contractSizerRunOnCompile =
  process.env.CONTRACT_SIZER_RUN_ON_COMPILE !== 'false'
const contractSizerStrict = process.env.CONTRACT_SIZER_STRICT !== 'false'
const allowUnlimitedContractSize =
  process.env.HARDHAT_ALLOW_UNLIMITED_CONTRACT_SIZE === 'true'

module.exports = {
  solidity: {
    version: '0.8.30',
    settings: {
      optimizer: {
        enabled: true,
        runs: 200
      },
      evmVersion: 'prague'
    }
  },
  networks: {
    hardhat: {
      allowUnlimitedContractSize
    }
  },
  contractSizer: {
    alphaSort: true,
    disambiguatePaths: false,
    runOnCompile: contractSizerRunOnCompile,
    strict: contractSizerStrict,
    //only: [':ERC20$'],
  }
}
