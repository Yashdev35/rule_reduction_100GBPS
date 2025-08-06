-- VHDL Testbench for division_ckt

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY division_ckt_tb IS
END division_ckt_tb;

ARCHITECTURE behavior OF division_ckt_tb IS

    -- Component Declaration for the Unit Under Test (UUT)
    COMPONENT division_ckt
        GENERIC (
            w     : INTEGER := 8;
            w_cnt : INTEGER := 4
        );
        PORT (
            clk       : IN STD_LOGIC;
            rst       : IN STD_LOGIC;
            start     : IN STD_LOGIC;
            dvsr      : IN STD_LOGIC_VECTOR(w - 1 DOWNTO 0);
            dvnd      : IN STD_LOGIC_VECTOR(w - 1 DOWNTO 0);
            ready     : OUT STD_LOGIC;
            done_tick : OUT STD_LOGIC;
            quo       : OUT STD_LOGIC_VECTOR(w - 1 DOWNTO 0);
            rmdr      : OUT STD_LOGIC_VECTOR(w - 1 DOWNTO 0)
        );
    END COMPONENT;

    -- Constants
    CONSTANT C_W      : INTEGER   := 8;
    CONSTANT C_CLK_PERIOD : TIME := 20 ns;

    -- Signals
    SIGNAL s_clk       : STD_LOGIC := '0';
    SIGNAL s_rst       : STD_LOGIC;
    SIGNAL s_start     : STD_LOGIC;
    SIGNAL s_dvsr      : STD_LOGIC_VECTOR(C_W - 1 DOWNTO 0);
    SIGNAL s_dvnd      : STD_LOGIC_VECTOR(C_W - 1 DOWNTO 0);
    SIGNAL s_ready     : STD_LOGIC;
    SIGNAL s_done_tick : STD_LOGIC;
    SIGNAL s_quo       : STD_LOGIC_VECTOR(C_W - 1 DOWNTO 0);
    SIGNAL s_rmdr      : STD_LOGIC_VECTOR(C_W - 1 DOWNTO 0);

BEGIN

    -- Instantiate the Unit Under Test (UUT)
    uut : division_ckt
        GENERIC MAP(
            w     => C_W,
            w_cnt => 4  -- w_cnt should be ceil(log2(w+1)) + 1, so 4 is appropriate for w=8
        )
        PORT MAP(
            clk       => s_clk,
            rst       => s_rst,
            start     => s_start,
            dvsr      => s_dvsr,
            dvnd      => s_dvnd,
            ready     => s_ready,
            done_tick => s_done_tick,
            quo       => s_quo,
            rmdr      => s_rmdr
        );

    -- Clock process definition
    clk_process : PROCESS
    BEGIN
        s_clk <= '0';
        WAIT FOR C_CLK_PERIOD / 2;
        s_clk <= '1';
        WAIT FOR C_CLK_PERIOD / 2;
    END PROCESS clk_process;

    -- Stimulus process
    stim_proc : PROCESS
    BEGIN
        -- Initialize signals
        s_rst   <= '1';
        s_start <= '0';
        s_dvsr  <= (OTHERS => '0');
        s_dvnd  <= (OTHERS => '0');
        WAIT FOR C_CLK_PERIOD * 2; -- Hold reset for a couple of clock cycles

        s_rst <= '0';
        WAIT FOR C_CLK_PERIOD;

        -- Test Case 1: 27 / 5 = 5 rem 2
        REPORT "Test Case 1: 27 / 5" SEVERITY NOTE;
        s_start <= '1';
        s_dvnd  <= std_logic_vector(to_unsigned(27, C_W));
        s_dvsr  <= std_logic_vector(to_unsigned(5, C_W));
        wait for 100ns;
        WAIT UNTIL rising_edge(s_clk);
        s_start <= '0';
        WAIT UNTIL s_done_tick = '1';
        WAIT UNTIL rising_edge(s_clk); -- Wait one more cycle for outputs to settle

        -- Test Case 2: 100 / 10 = 10 rem 0
        REPORT "Test Case 2: 100 / 10" SEVERITY NOTE;
        s_start <= '1';
        s_dvnd  <= std_logic_vector(to_unsigned(100, C_W));
        s_dvsr  <= std_logic_vector(to_unsigned(10, C_W));
        wait for 100ns;
        WAIT UNTIL rising_edge(s_clk);
        s_start <= '0';
        WAIT UNTIL s_done_tick = '1';
        WAIT UNTIL rising_edge(s_clk);

        -- Test Case 3: 8 / 12 = 0 rem 8
        REPORT "Test Case 3: 8 / 12" SEVERITY NOTE;
        s_start <= '1';
        s_dvnd  <= std_logic_vector(to_unsigned(8, C_W));
        s_dvsr  <= std_logic_vector(to_unsigned(12, C_W));
        wait for 100ns;
        WAIT UNTIL rising_edge(s_clk);
        s_start <= '0';
        WAIT UNTIL s_done_tick = '1';
        WAIT UNTIL rising_edge(s_clk);

        -- Test Case 4: 255 / 1 = 255 rem 0
        REPORT "Test Case 4: 255 / 1" SEVERITY NOTE;
        WAIT UNTIL s_ready = '1';
        s_dvnd  <= std_logic_vector(to_unsigned(255, C_W));
        s_dvsr  <= std_logic_vector(to_unsigned(1, C_W));
        s_start <= '1';
        WAIT UNTIL rising_edge(s_clk);
        s_start <= '0';
        WAIT UNTIL s_done_tick = '1';
        WAIT UNTIL rising_edge(s_clk);
        
        -- Test Case 5: 0 / 7 = 0 rem 0
        REPORT "Test Case 5: 0 / 7" SEVERITY NOTE;
        WAIT UNTIL s_ready = '1';
        s_dvnd  <= std_logic_vector(to_unsigned(0, C_W));
        s_dvsr  <= std_logic_vector(to_unsigned(7, C_W));
        s_start <= '1';
        WAIT UNTIL rising_edge(s_clk);
        s_start <= '0';
        WAIT UNTIL s_done_tick = '1';
        WAIT UNTIL rising_edge(s_clk);

        REPORT "Simulation Finished" SEVERITY NOTE;
        WAIT; -- will wait forever
    END PROCESS stim_proc;

END behavior;
