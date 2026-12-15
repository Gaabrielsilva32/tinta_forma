//estado da porta
estado = "parada"

//tempo em que a porta vai ficar subindo 
timer = 60;

//velocidade da porta
velv = 0.55;


//onde estão os estados da porta
maquina_de_estados = function()
{
    
    //movo a porta de acordo com a velv
    y -= velv;
    
    //subitraindo o timer gradualmente
    timer--;
    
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
            //velv atualizada
            velv = velv;  
            
            timer = timer;
            
            show_debug_message(timer);
            
            //se o tempo ainda não acabou
            if (timer < 0)
            {
                 estado = "parada";
            }
           
        }
        break;
    
        case ("parada"):
        {
            //zero a velv
            velv = 0;
            
        }    
        break; 
    }
    
    
}

