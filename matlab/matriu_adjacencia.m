function A = matriu_adjacencia(m, n)

    % Matriu d'adjacència horitzontal
    H = diag(ones(n,1)) ...
      + diag(ones(n-1,1), 1) ...
      + diag(ones(n-1,1), -1);

    % Matriu identitat i matriu nul·la
    I = eye(n);

    % Construcció de la matriu per blocs
    A = kron(eye(m), H) ...
      + kron(diag(ones(m-1,1), 1), I) ...
      + kron(diag(ones(m-1,1), -1), I);

    % Reducció mòdul 2
    A = mod(A, 2);

end