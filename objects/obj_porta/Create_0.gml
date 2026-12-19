//estado da porta
estado = "fechada"

//tempo em que a porta vai ficar subindo 
timer = 60;

//velocidade da porta
velv = 0;

//var pra guardar o sistema de particula
ps = noone;

//onde estão os estados da porta
maquina_de_estados = function()
{
    
    //iniciando o switch
    //estou verificando a var estado
    switch (estado) 
    {
        //caso o estado seja o fechado
    	case ("fechada"):
        {
            
            //velv é 0
            //a porta fica parada
            velv = 0;
            
        }
        //quebrando o looping  
        //nn lembro o pq usar isso. vou procurar mais tarde  
        break;
    
        case ("abrindo"):
        {
            
            //definindo um novo valor para a velv
            velv = 0.55;
            
            //movo a porta
            y -= velv;
            
            
            //se o sistema de particula não existe
            if (!part_system_exists(ps))
            {
                //eu crio ele
                ps = part_system_create(ps_particula_porta);
                
                //posição certa
                part_system_position(ps, x, y - sprite_height / 2);
                
            }
            
            
            //screanshake
            screenshake(3);
            
            //tremendo um pouco a porta
            x = xstart + random_range(-1, 1);
            
            
            //timer é igual ao valor de cima (60)
            timer = timer;
            
            //subitraindo o timer gradualmente
            timer--;
            
            //se o tempo acabou
            if (timer < 0)
            {
                //vou para o estado de parado
                 estado = "aberta";
            }
           
        }
        break;
    
        case ("aberta"):
        {
            
            //destuo a particula da porta
            part_system_destroy(ps);
            
            
            //zero a velv
            //paro
            velv = 0;
            
            //retomo o x para o valor inicial
            x = xstart;
        }    
        break; 
    }
    
    
}

