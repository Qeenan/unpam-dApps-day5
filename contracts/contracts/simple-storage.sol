// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20; // Sesuaikan dengan 0.8.27 jika perlu

contract SimpleStorage {
    // saya ingin menyimpan sebuah nilai dalam bentuk uint256
    uint256 private storedValue;
    
    // pemilik contract
    address public owner;

    // ketika ada update saya akan track perubahannya
    event ValueUpdated(uint256 newValue);
    
    // event ketika owner di-set
    event OwnerSet(address indexed newOwner);

    // constructor akan dijalankan saat deploy
    constructor() {
        owner = msg.sender; // deployer menjadi owner
        emit OwnerSet(msg.sender);
    }

    // simpan nilai ke blockchain (write)
    function setValue(uint256 _value) public {
        storedValue = _value;
        emit ValueUpdated(_value);
    }

    // membaca nilai dari blockchain (read) terakhir kali di update
    function getValue() public view returns (uint256) {
        return storedValue;
    }
}