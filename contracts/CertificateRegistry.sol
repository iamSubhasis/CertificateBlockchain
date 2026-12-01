// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CertificateRegistry {

    address public owner;

    struct Certificate {
        string studentName;
        string registrationNumber;
        string certificateId;
        string course;
        string institution;
        string issueDate;
        string fileHash;
        bool exists;
    }

    mapping(string => Certificate) private certificates;

    constructor() {
        owner = msg.sender;
    }

    function registerCertificate(
        string memory studentName,
        string memory registrationNumber,
        string memory certificateId,
        string memory course,
        string memory institution,
        string memory issueDate,
        string memory fileHash
    ) public {
        require(msg.sender == owner, "Unauthorized issuer");
        require(!certificates[certificateId].exists, "Certificate already exists");

        certificates[certificateId] = Certificate(
            studentName,
            registrationNumber,
            certificateId,
            course,
            institution,
            issueDate,
            fileHash,
            true
        );
    }

    function getCertificate(string memory certificateId)
        public view returns (Certificate memory)
    {
        require(certificates[certificateId].exists, "Certificate not found");

        return certificates[certificateId];
    }

    function certificateExists(string memory certificateId)
        public view returns (bool)
    {
        return certificates[certificateId].exists;
    }
}