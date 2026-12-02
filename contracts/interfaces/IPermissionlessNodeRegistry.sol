// SPDX-License-Identifier: GPL-3.0-or-later
pragma solidity 0.8.16;

interface IPermissionlessNodeRegistry {
    // Errors
    error TransferFailed();
    error InvalidBondEthValue();
    error InSufficientBalance();
    error CooldownNotComplete();
    error NoChangeInState();
    error MaxKeyLimitExceed();

    // Events
    event OnboardedOperator(
        address indexed nodeOperator,
        address nodeRewardAddress,
        uint256 operatorId,
        bool optInForSocializingPool
    );
    event ValidatorMarkedReadyToDeposit(bytes pubkey, uint256 validatorId);
    event UpdatedNextQueuedValidatorIndex(uint256 nextQueuedValidatorIndex);
    event UpdatedSocializingPoolState(uint256 operatorId, bool optedForSocializingPool, uint256 block);
    event TransferredCollateralToPool(uint256 amount);
    event ValidatorAddedViaReferral(uint256 amount, string referralId);
    event UpdateMaxKeysPerOperator(uint256 maxKeysPerOperator);
    event OperatorNonTerminalKeysCountSet(uint256 indexed operatorId, uint64 nonTerminalKeysCount);

    //Getters

    function validatorQueueSize() external view returns (uint256);

    function nextQueuedValidatorIndex() external view returns (uint256);

    function FRONT_RUN_PENALTY() external view returns (uint256);

    function queuedValidators(uint256) external view returns (uint256);

    function nodeELRewardVaultByOperatorId(uint256) external view returns (address);

    function getAllNodeELVaultAddress(uint256 _pageNumber, uint256 _pageSize) external view returns (address[] memory);

    //Setters

    function addValidatorKeys(
        bytes[] calldata _pubkey,
        bytes[] calldata _preDepositSignature,
        bytes[] calldata _depositSignature
    ) external payable;

    function onboardNodeOperator(
        bool _optInForMevSocialize,
        string calldata _operatorName,
        address payable _operatorRewardAddress
    ) external returns (address mevFeeRecipientAddress);

    function addValidatorKeysWithUtilizeSD(
        string calldata _referralId,
        uint256 _amountOfSDToUtilize,
        bytes[] calldata _pubkey,
        bytes[] calldata _preDepositSignature,
        bytes[] calldata _depositSignature
    ) external payable;

    function updateNextQueuedValidatorIndex(uint256 _nextQueuedValidatorIndex) external;

    function updateDepositStatusAndBlock(uint256 _validatorId) external;

    function increaseTotalActiveValidatorCount(uint256 _count) external;

    function transferCollateralToPool(uint256 _amount) external;

    function updateInputKeyCountLimit(uint16 _batchKeyDepositLimit) external;

    function updateMaxNonTerminalKeyPerOperator(uint64 _maxNonTerminalKeyPerOperator) external;

    function proposeRewardAddress(address _operatorAddress, address _newRewardAddress) external;

    function confirmRewardAddressChange(address _operatorAddress) external;

    function updateOperatorName(string calldata _operatorName) external;

    function changeSocializingPoolState(
        bool _optInForSocializingPool
    ) external returns (address mevFeeRecipientAddress);

    function setOperatorNonTerminalKeysCount(uint256 _operatorId, uint64 _nonTerminalKeysCount) external;

    function markInitializedValidatorsInvalid(bytes[] calldata _pubkeys) external;

    function pause() external;

    function unpause() external;
}
