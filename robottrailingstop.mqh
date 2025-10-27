//+------------------------------------------------------------------+
//|                                            RobotTrailingStop.mq4 |
//|                                  Copyright 2025, MetaQuotes Ltd. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2025, MetaQuotes Ltd."
#property link      "https://www.mql5.com"
#property version   "1.00"
#property strict

double DistanciaSL;
int Ticket;
//double NuevoSL;
//+------------------------------------------------------------------+
//| Expert initialization function                                   |
//+------------------------------------------------------------------+
int OnInit()
  {
//---

//---
   return(INIT_SUCCEEDED);
  }
//+------------------------------------------------------------------+
//| Expert deinitialization function                                 |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
  {
//---

  }
//+------------------------------------------------------------------+
//| Expert tick function                                             |
//+------------------------------------------------------------------+
void OnTick()
  {
//---

   if( OperacionesAbiertas()==0 )
   {
       DistanciaSL = (50*10)*MarketInfo(NULL,MODE_POINT); //50 PIPS
       Ticket = OrderSend(NULL,OP_BUY,1.0,Ask,1,Ask-DistanciaSL,0);
   }
   else
   {
      OrderSelect(Ticket, SELECT_BY_TICKET);     
      
      double NuevoSL = Ask-DistanciaSL;
      if( NuevoSL>OrderStopLoss() )
        OrderModify(OrderTicket(),OrderOpenPrice(),NuevoSL,OrderTakeProfit(),0);
   }
    
  }
 //-----------------------------------------------------------------+
 
int OperacionesAbiertas()
 {
    int CantidadOrdenes=0;
    for(int i=0;i<OrdersTotal();i++)
    {
       OrderSelect(i, SELECT_BY_POS, MODE_TRADES);
       if( OrderSymbol()==Symbol() )
       {
          CantidadOrdenes++;
          break;
       }
    }
 
    return CantidadOrdenes;
 
 }
 //+------
