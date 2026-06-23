//shallow_copy
//creating a class
class my_packet;
  bit [31:0] addr;
  bit [31:0] data;
  bit write;
  string pkt_type;
  //constructor
  function new();
    addr =32'h10;
    data =32'hff;
    write =1;
    pkt_type = "good_pkt";
  endfunction
  
  function void display();
    $display("-------------------------------");
    $display("\t addr=%0d",addr);
    $display("\t data=%0h",data);
    $display("\t write=%0d",write);
    $display("\t pkt_type =%0s",pkt_type);
    $display("-----------------------------");
     endfunction
     endclass
             
             module classassignment;
               my_packet pkt_1;
               my_packet pkt_2;
               initial begin
                 pkt_1=new();
                 $display("\t ***calling pky_1***");
                 pkt_1.display();
                 //assigning pkt_1 to pkt_2
                 pkt_2=pkt_1;
                 $display("\t *** calling pkt_2***");
                 pkt_2.display();
                 //changing the values in the pkt_2
                 pkt_2.addr=32'hab;
                 pkt_2.write=0;
                 pkt_2.pkt_type="bad_pkt";
                 //changes made with in the pkt_2 wii reflect in pkt_1
                 $display("\t*** calling pkt_1 display***");
                 pkt_1.display();
               end
             endmodule
             
    
    
    
  
    

