function index = RouletteWheelSelection(N,Fitness)
%RouletteWheelSelection - Roulette-wheel selection.
%
%   P = RouletteWheelSelection(N,fitness) returns the indices of N
%   solutions by roulette-wheel selection based on fitness. A smaller
%   fitness value indicates a larger probability to be selected.
%
%   Example:
%       P = RouletteWheelSelection(100,FrontNo)



    Fitness = reshape(Fitness,1,[]);
    Fitness = Fitness - min(min(Fitness),0) + 1e-6;
    Fitness = cumsum(1./Fitness);
    Fitness = Fitness./max(Fitness);
    index   = arrayfun(@(S)find(rand<=Fitness,1),1:N);
end