// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

interface IPC2Contrato {
    function esUnSocio(address cuenta) external view returns (bool);
    function obtenerDonacion(address cuenta) external view returns (uint256);
}

contract ConsultaSocios {

    address public addressExterno;

    constructor(address _addressExterno) {
        addressExterno = _addressExterno;
    }

    function consultarSocio(address cuenta) public view returns (bool) {
        IPC2Contrato externo = IPC2Contrato(addressExterno);
        return externo.esUnSocio(cuenta);
    }

    function consultarDonacion(address cuenta) public view returns (uint256) {
        IPC2Contrato externo = IPC2Contrato(addressExterno);
        return externo.obtenerDonacion(cuenta);
    }
}