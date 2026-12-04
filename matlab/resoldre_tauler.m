function [te_solucio, X] = resoldre_tauler(m, n, Cs)

% Nombre total de caselles
N = m*n;

% Comprovem la configuracio inicial
if numel(Cs) ~= N
    error('La configuracio inicial ha de tindre m*n elements.');
end

if any(Cs(:) ~= 0 & Cs(:) ~= 1)
    error('Les entrades de Cs han de ser 0 o 1.');
end

% Construim el sistema
A = matriu_adjacencia(m,n);
Ab = [A', Cs(:)];

% Eliminacio de Gauss-Jordan en F2
fila = 1;
rangA = 0;
columnes_pivot = [];

for col = 1:N

    if fila > N
        break;
    end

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
    columnes_pivot(end+1) = col;

    fila = fila + 1;
end

% Comprovem si el sistema es incompatible
incompatible = any( ...
    all(Ab(:,1:N) == 0,2) & Ab(:,N+1) == 1);

if incompatible
    te_solucio = false;
    X = [];
    return;
end

% Calculem una solucio particular
te_solucio = true;
X = zeros(N,1);

X(columnes_pivot) = Ab(1:rangA,N+1);

end