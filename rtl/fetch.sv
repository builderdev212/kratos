import riscv_pkg::*;

module fetch #(
  parameter int DEFAULT_PC_ADDR = 0   
)(
  input logic clk,
  input logic rstn,

  // Instruction Memory Access //
  output logic    instr_ren,
  output i_addr_t instr_raddr,
  input  reg_t    instr_rdata,
  input  logic    instr_rready,

  // Branch Control //
  input logic redirect_en,
  input reg_t redirect_addr,

  // Stall Control //
  input  logic stall_en,
  output logic stall_out,

  // Outputs //
  output reg_t   pc,
  output reg_t   instr,
  output excpt_t excpt
);

  reg_t pc_reg = DEFAULT_PC_ADDR;
  reg_t instr_reg = 0;
  assign excpt.instr_misalign = pc_reg[1:0] == 0;
  assign stall_out = !instr_rready && excpt.instr_misalign;
  assign pc = pc_reg;
  assign instr_ren = 1;
  assign instr_raddr = pc;
  assign instr = instr_rdata;

  always @(posedge clk) begin
    if (!stall_en) begin
      instr_reg <= instr_rdata

      if (redirect_en) begin
        pc_reg <= redirect_addr;
      end
      else begin
        pc_reg <= pc_reg + 4;
      end
    end

    if (!rstn) begin
      pc_reg <= DEFAULT_PC_ADDR;
      instr_reg <= 0;
      stall_reg <= 0;
    end
  end

endmodule
