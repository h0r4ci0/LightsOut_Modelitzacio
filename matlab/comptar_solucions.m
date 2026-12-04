function nombre = comptar_solucions(m, n, Cs)

    % Nombre total de caselles
    N = m*n;

    % Comprovem la configuració inicial
    if numel(Cs) ~= N
        error('La configuracio inicial ha de tindre m*n elements.');
    end

    if any(Cs(:) ~= 0 & Cs(:) ~= 1)
        error('Les entrades de Cs han de ser 0 o 1.');
    end

    % Matriu d'adjacència
    A = matriu_adjacencia(m,n);

    % Sistema transposat: A' * X' = Cs'
    Ab = [A', Cs(:)];

    % Eliminació de Gauss-Jordan en F2
    fila = 1;
    rangA = 0;

    for col = 1:N

        % Busquem un pivot
        p = find(Ab(fila:N,col) == 1, 1);

        if isempty(p)
            continue;
        end

        p = p + fila - 1;

        % Intercanvi de files
        Ab([fila p],:) = Ab([p fila],:);

        % Eliminem els altres elements de la columna
        for i = 1:N
            if i ~= fila && Ab(i,col) == 1
                Ab(i,:) = mod(Ab(i,:) + Ab(fila,:),2);
            end
        end

        rangA = rangA + 1;
        fila = fila + 1;

        if fila > N
            break;
        end
    end

    % Comprovem si el sistema és incompatible
    incompatible = any( ...
        all(Ab(:,1:N) == 0,2) & Ab(:,N+1) == 1);

    if incompatible
        nombre = 0;
    else
        % Nombre de solucions
        nombre = 2^(N-rangA);
    end

end