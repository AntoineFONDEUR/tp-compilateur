let n = 100;

// Initialisation de est_premier
let est_premier[100];
let i = 0;
while (n-i){
    est_premier[i] = 1;
    i = i + 1;
}
est_premier[0] = 0;
est_premier[1] = 0;

// Boucle principale
let l[100];
let j = 2;
while (n-j*j){
    if (est_premier[j]){
        l[j] = j;
        while (n - l[j] * j){
            est_premier[l[j] * j] = 0;
            l[j] = l[j] + 1;
        }
    }
    j = j + 1;
}

let k = 0;
while (n-k){
    if (est_premier[k]){
        print(k);
    }
    k = k + 1;
}
