algoritmo "n2"
var
   int i=0, plataforma[161], curtidas [161], tempoatuacao[161];
   int maiorlike=0, contInsta=0, contYtb=0, contTiktok=0, contTiktok2anos=0, somaLikeInsta=0, somaLikeYtb=0, somaLikeTiktok=0, somaTempo=0;
   real perInsta=0, perYtb=0, perTiktok=0, perTiktok2anos=0;
   real mediatempo=0, medialikeInsta=0, medialikeYtb=0, medialikeTiktok=0;

// cont equivale a quantidade de influencers :D d:

inicio
{
   para(i=0; i<161; i++)
   {
       escreva("Digite a plataforma: 1-Instagram, 2-YouTube, 3-TikTok: ");
           leia(plataforma[i]);
       escreva("Digite a quantidade de curtidas: ");
           leia(curtidas [i]);
       escreva("Digite o tempo de atuação em meses: ");
           leia(tempoatuacao[i]);
        se(plataforma[i] == 1){
           contInsta++;
           somaLikeInsta += curtidas[i];
              }   
        se(plataforma[i] == 2){
              contYtb++;
              somaLikeYtb += curtidas[i];
              }    
        se(plataforma[i] == 3){
              contTiktok++;
              somaLikeTiktok += curtidas[i];
              }    
            somatempo += tempoatuacao[i];
            se(maiorlike < curtidas[i]){
                maiorlike = curtidas[i];
            }
            se(plataforma[i] == 3 && tempoatuacao[i] < 24){
                contTiktok2anos++;
                }
    }    
mediatempo = somatempo / 161;
mediaLikeInsta = somaLikeInsta / contInsta;
mediaLikeyTB = somaLikeYtb / contYtb;
mediaLikeTiktok = somaLikeTiktok / contTiktok;     
perInsta = (contInsta * 100) / 161;
perTiktok = (contTiktok * 100) / 161;
perYtb = (contYtb * 100) / 161;
perTiktok2Anos = (contTiktok2Anos * 100) / contTiktok;
escreval ("Media de temmpo de atuacao dos influenciadores: ", mediatempo);
escreval ("Percentual de influenciadores em cada plataforma: ", perInsta, "% Instagram. ", perTiktok, "% Tiktok. ", perYtb, "% Youtube. ");
escreval ("Media de curtidas por post em cada plataforma: ", mediaLikeInsta, " curtidas no Instagram. ", mediaLikeyTB, " curtidas no Youtube. ", mediaLikeTiktok, " curtidas no Tiktok. ");
escreval ("Percentual de influenciadores do TikTok com menos de 2 anos de atuação: ", perTiktok2Anos, "%. ");
escreval ("Maior número médio de curtidas por post entre todos os influenciadores: " , maiorlike);
}