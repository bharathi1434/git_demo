module tb_top();
  logic clk;
  logic rst_n;

  initial begin
    fork 
      clock_generation();
      reset_generation();
    join_none
  end

  task clock_generation();
    clk = 0;
    forever begin
      #5;
      clk = ~clk;
    end
  endtask

  task reset_generation();
    rst_n = 1;
    @(posedge clk);
    rst_n = 0;
    repeat(2) begin 
      @(posedge clk);
    end
    rst_n = 1;
  endtask

  initial begin
    #300;
    $finish;
  end

endmodule: tb_top
