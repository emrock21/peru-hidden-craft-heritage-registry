// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

/// @title Peru Hidden Craft Heritage Registry
/// @notice On-chain registry of real, lesser-known regional crafts and artisanal traditions from Peru, with community voting.
/// @dev Country-specific: focused on Peru's hyper-local craft culture, Andean techniques, and regional identity.

contract PeruHiddenCraftHeritage {

    struct Craft {
        string region;          // e.g., Cusco, Ayacucho, Puno
        string town;            // specific town or community
        string craftName;       // name of the craft or technique
        string material;        // primary material (alpaca fiber, clay, gourd, silver, etc.)
        string culturalNote;    // brief factual context or tradition
        string whyItMatters;    // cultural significance
        address creator;
        uint256 likes;
        uint256 dislikes;
        uint256 createdAt;
    }

    Craft[] public crafts;

    mapping(uint256 => mapping(address => bool)) public hasVoted;

    event CraftRecorded(uint256 indexed id, string craftName, string town, address indexed creator);
    event CraftVoted(uint256 indexed id, bool like, uint256 likes, uint256 dislikes);

    constructor() {
        crafts.push(
            Craft({
                region: "Cusco",
                town: "Example Town",
                craftName: "Example Craft (replace with real entries)",
                material: "example material",
                culturalNote: "This is an example entry to illustrate the format.",
                whyItMatters: "Real entries should describe cultural and artisanal relevance.",
                creator: address(0),
                likes: 0,
                dislikes: 0,
                createdAt: block.timestamp
            })
        );
    }

    /// @notice Record a new hidden regional craft from Peru.
    function recordCraft(
        string calldata region,
        string calldata town,
        string calldata craftName,
        string calldata material,
        string calldata culturalNote,
        string calldata whyItMatters
    ) external {
        require(bytes(region).length > 0, "Region required");
        require(bytes(town).length > 0, "Town required");
        require(bytes(craftName).length > 0, "Craft name required");

        crafts.push(
            Craft({
                region: region,
                town: town,
                craftName: craftName,
                material: material,
                culturalNote: culturalNote,
                whyItMatters: whyItMatters,
                creator: msg.sender,
                likes: 0,
                dislikes: 0,
                createdAt: block.timestamp
            })
        );

        emit CraftRecorded(crafts.length - 1, craftName, town, msg.sender);
    }

    /// @notice Vote on whether a recorded craft is culturally relevant or useful.
    function voteCraft(uint256 id, bool like) external {
        require(id < crafts.length, "Invalid ID");
        require(!hasVoted[id][msg.sender], "Already voted");

        hasVoted[id][msg.sender] = true;

        Craft storage c = crafts[id];

        if (like) {
            c.likes += 1;
        } else {
            c.dislikes += 1;
        }

        emit CraftVoted(id, like, c.likes, c.dislikes);
    }

    /// @notice Returns the total number of recorded crafts.
    function totalCrafts() external view returns (uint256) {
        return crafts.length;
    }
}
