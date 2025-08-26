// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.26;

contract Voting{
    address public  officialAddress;
    string[] public candidateList;
    mapping (string => uint256) public  votesReceived;
    mapping (address => bool) public isVoted;
    enum State {
        Started,
        Voting,
        Ended
    }

    State public state;

    ____________(string[] memory _candidateList) {
        officialAddress = msg.sender;
        candidateList = _candidateList;
        state = State.Created;
    }

    modifier onlyOfficial() {
        require(msg.sender == officialAddress, "ONLY Official");
        _;
    }

    modifier inState(State _state){
        require(state == _state, "INCORRECT STATE");
        _______________
    }

    function startVote() public inState(State.Created) ________________{
        //require(officialAddress == msg.sender, "ONLY Official");  - move to be modifier
        //require(state == _state);  - move to be modifier
        _________ = State.Voting;
    }

    function endVote() public inState(State.___________) _________________ {
        _________ = _________.Ended;
    }

    function voteForCandidate(_________________________) public inState(State._______) {         
        
        votesReceived[________________] += 1;
    }

    function totalVotesFor(string __________ candidate) public inState(________.Ended) ______ _______ (uint) {
        return ___________[___________];
    }
}