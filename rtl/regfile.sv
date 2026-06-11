import riscv_pkg::*;

module regfile (
  input logic clk,
  input logic rstn,

  // Write Interface //
  input logic     wr_en,
  input rf_addr_t wr_addr,
  input reg_t     wr_data,

  // Read Interface //
  input  rf_addr_t rd1_addr,
  input  rf_addr_t rd2_addr,
  output reg_t     rd1_data,
  output reg_t     rd2_data,
);

  reg_t mem [REG_FILE_SIZE-1];
  logic i_wr_en;
  assign i_wr_en = wr_en && (wr_addr != 0);

  // Read Logic //
  assign rd1_data = (i_wr_en && (wr_addr == rd1_addr)) ? wr_data : mem[rd1_addr];
  assign rd2_data = (i_wr_en && (wr_addr == rd2_addr)) ? wr_data : mem[rd2_addr];

  // Write Logic //
  integer j;
  always_ff @(posedge clk) begin
    if (i_wr_en) begin
      mem[wr_addr] <= wr_data;
    end

    if (!rstn) begin
      for (j = 0; j < REG_FILE_SIZE-1; j++) begin
        mem[j] <= 0;
      end
    end
  end

endmodule
