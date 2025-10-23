----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 21.10.2025 10:23:12
-- Design Name: 
-- Module Name: tb_fifo - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use ieee.std_logic_textio.all;

entity tb_lena_fifo is
end tb_lena_fifo;

architecture sim of tb_lena_fifo is
  signal CLK  : std_logic := '0';
  constant CLK_PERIOD : time := 20 ns;
  signal RST  : std_logic := '0';
  signal din, dout : std_logic_vector(7 downto 0);
  signal wr_en, rd_en : std_logic := '0';
  signal full, empty : std_logic;
  signal wr_rst_busy, rd_rst_busy : std_logic;
  signal DATA_AVAILABLE : std_logic := '0';
  signal O1 : std_logic_vector(7 downto 0);
begin
  CLK <= not CLK after CLK_PERIOD / 2;

  FIFO_INST : entity work.fifo_generator_0
    port map (
      clk              => CLK,
      rst              => RST,
      din              => din,
      wr_en            => wr_en,
      rd_en            => rd_en,
      dout             => dout,
      full             => full,
      empty            => empty,
      prog_full_thresh => (others => '0'),
      prog_full        => open,
      wr_rst_busy      => wr_rst_busy,
      rd_rst_busy      => rd_rst_busy
    );

  LENA_INST : entity work.lena_dupliq
    port map (
      CLK            => CLK,
      RST            => RST,
      DATA_AVAILABLE => DATA_AVAILABLE,
      I1             => dout,
      O1             => O1
    );

  p_read : process
    file vectors : text;
    variable Iline : line;
    variable pixel : std_logic_vector(7 downto 0);
  begin
    file_open(vectors, "C:\Users\lenovo\Desktop\temp_jd\lena128x128g_8bits.dat", read_mode);
    RST <= '1';
    wait for 40 ns;
    RST <= '0';
    wait for 60 ns;
    while not endfile(vectors) loop
      readline(vectors, Iline);
      read(Iline, pixel);
      if full = '0' then
        din   <= pixel;
        wr_en <= '1';
      else
        wr_en <= '0';
      end if;
      wait for CLK_PERIOD;
    end loop;
    wr_en <= '0';
    file_close(vectors);
    wait;
  end process;

  p_write : process
    file results : text;
    variable Oline : line;
  begin
    file_open(results, "C:\Users\lenovo\Desktop\temp_jd\Lena128x128g_8bits_r.dat", write_mode);
    wait for 100 ns;
    loop
      if empty = '0' then
        rd_en <= '1';
        DATA_AVAILABLE <= '1';
      else
        rd_en <= '0';
        DATA_AVAILABLE <= '0';
      end if;
      wait for CLK_PERIOD;
      if DATA_AVAILABLE = '1' then
        write(Oline, O1, right, 2);
        writeline(results, Oline);
      end if;
    end loop;
    file_close(results);
    wait;
  end process;

end sim;

