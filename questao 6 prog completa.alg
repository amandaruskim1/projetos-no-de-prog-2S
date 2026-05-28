//Uma empresa de manutenção de equipamentos deseja fazer um estudo em relação um conjunto de
//250 Ordens de Serviço executadas, para isso ofereceu um arquivo contendo o Número da OS a
//quantidade de dias previstos par a entrega, a quantidade de dias gastos e o tipo do serviço 
//(1 – Manutenção ou 2 – Reparo) . Fazer um algoritmo utilizando vetores que leia as informações e calcule:
//O percentual de ordens de serviço de cada tipo entregue fora do prazo e o número da OS com maior atraso.
algoritmo "questao 6 prog"
var 
    int i=0, OS[250], diasprevistos[250], diasgastos[250], tiposervico[250], contatrasado=0, contnoprazo=0;
    int cont1=0, cont2=0, cont1atrasado=0, cont2atrasado=0, diasmaioratraso=0, osmaioratraso=0, diasatraso=0;
    real peros1atrasado=0, peros2atrasado=0;
inicio
{
    para(i=0; i<250; i++){
      leia(OS[i], diasprevistos[i], diasgastos[i], tiposervico[i]);
        se(diasgastos[i] > diasprevistos[i]){
         contatrasado++;
           se(tiposervico[i] == 1){
              cont1atrasado++;
              }
           se(tiposervico[i] == 2){
              cont2atrasado++;
              }
        diasatraso = diasgastos[i]-diasprevistos[i];  

        se(diasmaioratraso < diasatraso ){
           diasmaioratraso = diasatraso;
           osmaioratraso = OS[i];
           }      
        }
        se(diasgastos[i] < diasprevistos[i]){
        contnoprazo++;
        }
        se(tiposervico[i] == 1){
             cont1++;
              }
        se (tiposervico[i] == 2){
           cont2++;
              }  
    }
peros1atrasado = (cont1atrasado * 100) / cont1;
peros2atrasado = (cont2atrasado * 100) / cont2;
escreval("Percentual de ordens de serviço de Manutenção entregues fora do prazo: ", peros1atrasado, "%.");
escreval("Percentual de ordens de serviço de Reparo entregues fora do prazo: ", peros2atrasado, "%.");
escreval("OS com maior atraso: ", osmaioratraso);
}


            

          


         



