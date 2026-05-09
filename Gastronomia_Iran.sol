// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title Gastronomia_Iran
 * @dev Registro de termodinámica del vapor y formación de costra basal.
 * Serie: Sabores de Asia (#11) - Nodo Altiplano Persa
 */
contract Gastronomia_Iran {

    error RangoExcedido(string parametro, uint256 valor);
    error YaVotado(address voter);
    error IDInvalido(uint256 id);
    error NombreRequerido();

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 espesorCostraTahdig;      // Milímetros de costra Maillard (1-20)
        uint256 minutosVaporizacion;      // Tiempo de cocción sellada (1-120)
        bool utilizaInfusionAzafran;      // Validador de transferencia aromática
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    mapping(uint256 => mapping(address => bool)) public hasVoted;
    
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Inauguramos con el Chelow (Ingeniería del Vapor y Tahdig)
        registrarPlato(
            "Chelow con Tahdig", 
            "Arroz Basmati de grano largo, azafran, mantequilla, yogur (opcional para costra).",
            "Coccion en dos etapas: hervido parcial y vaporizacion lenta con sellado hermetico de la tapa.",
            5, 
            45, 
            true
        );
    }

    function registrarPlato(
        string memory _n, 
        string memory _i, 
        string memory _p, 
        uint256 _costra, 
        uint256 _vapor,
        bool _azafran
    ) public {
        if (bytes(_n).length == 0) revert NombreRequerido();
        if (_costra > 20) revert RangoExcedido("Espesor Tahdig", _costra);
        if (_vapor > 120) revert RangoExcedido("Minutos Vapor", _vapor);

        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _n,
            ingredientes: _i,
            preparacion: _p,
            espesorCostraTahdig: _costra,
            minutosVaporizacion: _vapor,
            utilizaInfusionAzafran: _azafran,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        if (_id == 0 || _id > totalRegistros) revert IDInvalido(_id);
        if (hasVoted[_id][msg.sender]) revert YaVotado(msg.sender);
        
        registroCulinario[_id].likes++;
        hasVoted[_id][msg.sender] = true;
    }

    function darDislike(uint256 _id) public {
        if (_id == 0 || _id > totalRegistros) revert IDInvalido(_id);
        if (hasVoted[_id][msg.sender]) revert YaVotado(msg.sender);
        
        registroCulinario[_id].dislikes++;
        hasVoted[_id][msg.sender] = true;
    }
}
