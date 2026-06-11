import riscv_pkg::*;

module core (
  input logic clk,
  input logic rstn,

  // Instruction Cache Access //
  output logic    instr_ren,
  output i_addr_t instr_raddr,
  input  reg_t    instr_rdata,
  input  logic    instr_rready,

  // Data Cache Access //
  output logic    data_wen,
  output d_addr_t data_waddr,
  output reg_t    data_wdata,
  input  logic    data_wready,
  output logic    data_ren,
  output d_addr_t data_raddr,
  input  reg_t    data_rdata,
  input  logic    data_rready
);

  // Fetch //
  wire f_redirect_en;
  wire f_redirect_addr;
  wire f_stall_en;
  wire f_stall_out;
  wire f_pc;
  wire f_instr;
  wire f_excpt;

  fetch #(
    .DEFAULT_PC_ADDR(0)
  ) fu (
    .clk(clk),
    .rstn(rstn),
    .instr_ren(instr_ren),
    .instr_raddr(instr_raddr),
    .instr_rdata(instr_rdata),
    .instr_rready(instr_rready),
    .redirect_en(f_redirect_en),
    .redirect_addr(f_redirect_addr),
    .stall_en(f_stall_en),
    .stall_out(f_stall_out),
    .pc(f_pc),
    .instr(f_instr),
    .excpt(f_excpt)
  );

  // Decode //

  // Execute //

  // Memory //

  // Writeback //

endmodule
