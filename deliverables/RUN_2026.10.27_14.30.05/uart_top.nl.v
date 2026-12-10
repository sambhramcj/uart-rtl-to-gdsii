// This is the unpowered netlist.
module uart_top (clk,
    rst_n,
    rx,
    rx_valid,
    tx,
    tx_busy,
    tx_done,
    tx_start,
    rx_data,
    tx_data);
 input clk;
 input rst_n;
 input rx;
 output rx_valid;
 output tx;
 output tx_busy;
 output tx_done;
 input tx_start;
 output [7:0] rx_data;
 input [7:0] tx_data;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire _166_;
 wire _167_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _171_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire _176_;
 wire _177_;
 wire _178_;
 wire _179_;
 wire _180_;
 wire _181_;
 wire _182_;
 wire _183_;
 wire _184_;
 wire _185_;
 wire _186_;
 wire _187_;
 wire _188_;
 wire _189_;
 wire _190_;
 wire _191_;
 wire _192_;
 wire _193_;
 wire _194_;
 wire _195_;
 wire _196_;
 wire _197_;
 wire _198_;
 wire _199_;
 wire _200_;
 wire _201_;
 wire _202_;
 wire _203_;
 wire _204_;
 wire _205_;
 wire _206_;
 wire _207_;
 wire _208_;
 wire _209_;
 wire clknet_0_clk;
 wire clknet_3_0__leaf_clk;
 wire clknet_3_1__leaf_clk;
 wire clknet_3_2__leaf_clk;
 wire clknet_3_3__leaf_clk;
 wire clknet_3_4__leaf_clk;
 wire clknet_3_5__leaf_clk;
 wire clknet_3_6__leaf_clk;
 wire clknet_3_7__leaf_clk;
 wire net1;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net2;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net3;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire \uart_receiver.bit_index[0] ;
 wire \uart_receiver.bit_index[1] ;
 wire \uart_receiver.bit_index[2] ;
 wire \uart_receiver.counter[0] ;
 wire \uart_receiver.counter[1] ;
 wire \uart_receiver.counter[2] ;
 wire \uart_receiver.counter[3] ;
 wire \uart_receiver.counter[4] ;
 wire \uart_receiver.counter[5] ;
 wire \uart_receiver.counter[6] ;
 wire \uart_receiver.counter[7] ;
 wire \uart_receiver.counter[8] ;
 wire \uart_receiver.data_reg[0] ;
 wire \uart_receiver.data_reg[1] ;
 wire \uart_receiver.data_reg[2] ;
 wire \uart_receiver.data_reg[3] ;
 wire \uart_receiver.data_reg[4] ;
 wire \uart_receiver.data_reg[5] ;
 wire \uart_receiver.data_reg[6] ;
 wire \uart_receiver.data_reg[7] ;
 wire \uart_receiver.rx_sync1 ;
 wire \uart_receiver.rx_sync2 ;
 wire \uart_receiver.state[0] ;
 wire \uart_receiver.state[1] ;
 wire \uart_receiver.state[2] ;
 wire \uart_receiver.state[3] ;
 wire \uart_transmitter.baud_gen.counter[0] ;
 wire \uart_transmitter.baud_gen.counter[1] ;
 wire \uart_transmitter.baud_gen.counter[2] ;
 wire \uart_transmitter.baud_gen.counter[3] ;
 wire \uart_transmitter.baud_gen.counter[4] ;
 wire \uart_transmitter.baud_gen.counter[5] ;
 wire \uart_transmitter.baud_gen.counter[6] ;
 wire \uart_transmitter.baud_gen.counter[7] ;
 wire \uart_transmitter.baud_gen.counter[8] ;
 wire \uart_transmitter.bit_index[0] ;
 wire \uart_transmitter.bit_index[1] ;
 wire \uart_transmitter.bit_index[2] ;
 wire \uart_transmitter.data_reg[0] ;
 wire \uart_transmitter.data_reg[1] ;
 wire \uart_transmitter.data_reg[2] ;
 wire \uart_transmitter.data_reg[3] ;
 wire \uart_transmitter.data_reg[4] ;
 wire \uart_transmitter.data_reg[5] ;
 wire \uart_transmitter.data_reg[6] ;
 wire \uart_transmitter.data_reg[7] ;
 wire \uart_transmitter.state[0] ;
 wire \uart_transmitter.state[1] ;
 wire \uart_transmitter.state[2] ;
 wire \uart_transmitter.state[3] ;

 sky130_fd_sc_hd__decap_6 FILLER_0_0_106 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_0_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_0_129 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_0_139 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_0_152 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_0_172 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_0_182 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_0_195 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_0_197 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_0_24 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_0_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_0_47 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_0_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_0_68 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_0_82 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_0_85 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_0_93 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_10_115 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_10_128 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_10_141 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_10_153 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_10_191 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_10_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_10_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_10_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_10_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_10_29 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_10_39 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_10_65 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_10_75 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_10_82 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_10_85 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_10_93 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_11_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_11_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_11_113 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_11_140 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_11_174 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_11_19 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_11_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_11_31 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_11_39 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_11_48 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_11_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_11_9 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_11_91 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_121 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_12_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_12_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_145 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_157 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_169 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_12_18 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_12_190 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_12_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_12_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_12_26 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_41 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_12_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_12_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_12_97 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_113 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_13_125 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_13_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_13_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_154 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_13_166 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_173 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_185 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_13_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_13_205 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_13_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_13_36 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_13_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_13_55 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_13_62 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_13_74 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_13_88 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_14_108 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_14_120 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_14_132 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_14_147 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_14_159 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_14_179 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_14_191 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_14_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_14_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_14_20 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_14_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_26 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_14_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_14_38 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_14_42 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_14_48 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_14_60 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_68 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_14_7 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_14_73 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_14_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_15_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_15_136 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_15_146 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_15_155 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15_193 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_15_205 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15_23 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_15_35 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_15_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_15_52 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_15_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15_64 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_15_76 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_15_90 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_124 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_16_136 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_144 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_156 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_16_168 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_16_172 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_16_176 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_16_18 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_16_182 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_16_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_16_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_16_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_16_26 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_41 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_70 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_16_82 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_16_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_16_97 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_17_104 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_17_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_17_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_17_150 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_156 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_169 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_17_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_17_38 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_17_54 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_62 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_17_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_17_82 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_17_92 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_110 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_122 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_18_134 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_18_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_18_149 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_159 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_18_171 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_18_193 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_18_197 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_18_20 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_18_24 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_18_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_18_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_39 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_51 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_18_63 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_18_7 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_18_75 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_19_101 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_19_106 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_19_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_19_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_19_137 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_19_149 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_19_157 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_19_165 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_19_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_19_187 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_19_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_19_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_19_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_19_67 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_19_79 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_19_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_1_100 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_1_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_1_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_1_14 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_1_140 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_1_144 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_1_163 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_1_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_1_189 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_1_201 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_1_38 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_1_50 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_1_57 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_1_66 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_1_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_1_95 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_20_114 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_20_136 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_20_172 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_20_18 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_20_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_20_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_20_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_20_26 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_20_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_20_37 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_20_59 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_20_6 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_20_83 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_20_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_20_93 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_20_99 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_111 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_21_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_117 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_121 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_133 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_21_15 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_21_169 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_21_177 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_183 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_195 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_207 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_38 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_21_50 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_21_63 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_21_71 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_75 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_21_87 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_21_99 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_22_110 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_22_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_22_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_22_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_22_160 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_22_172 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_22_178 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_22_190 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_22_197 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_22_20 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_22_205 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_22_27 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_22_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_22_38 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_22_42 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_22_64 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_22_68 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_22_7 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_22_82 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_22_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_22_98 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_23_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_23_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_23_127 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_23_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_23_191 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_23_203 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_23_207 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_23_23 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_23_35 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_23_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_23_53 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_23_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_23_84 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_23_96 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_106 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_24_135 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_24_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_159 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_171 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_24_18 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_183 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_24_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_24_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_24_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_24_26 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_24_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_6 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_24_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_24_82 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_24_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_24_94 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_128 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_140 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_25_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_152 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_25_164 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_193 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_25_205 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_25_48 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_25_69 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_25_81 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_12 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_121 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_26_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_177 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_26_189 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_26_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_26_205 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_26_24 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_26_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_32 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_47 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_57 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_26_69 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_73 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_26_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_26_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_26_97 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_27_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_27_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_27_151 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_27_163 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_27_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_27_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_27_193 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_27_205 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_27_32 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_27_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_27_91 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_28_102 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_106 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_28_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_117 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_177 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_28_18 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_28_189 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_28_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_28_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_28_26 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_41 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_48 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_60 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_28_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_78 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_28_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_28_90 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_29_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_13 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_133 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_145 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_29_157 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_29_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_169 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_29_181 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29_187 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_25 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_29_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29_37 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29_41 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_29_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29_84 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_29_9 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_29_91 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_119 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_2_131 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_2_139 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_2_141 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_2_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_174 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_2_186 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_2_19 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_2_195 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_2_206 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_2_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_2_41 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_2_53 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_2_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_2_78 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_2_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_2_89 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_100 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_112 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_124 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_30_136 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_30_177 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_30_189 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_30_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_30_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_30_205 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_30_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_30_27 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_30_29 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_30_53 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_30_61 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_30_82 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_30_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_30_89 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_31_107 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_31_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_137 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_149 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_15 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_31_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_31_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_193 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_31_205 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_31_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_31_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_31_69 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_31_81 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_121 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_32_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_32_139 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_177 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_32_18 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_32_189 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_32_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_32_197 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_32_26 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_41 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_32_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_32_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_32_97 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_33_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_33_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_137 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_149 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_15 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_33_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_33_167 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_169 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_181 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_193 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_33_205 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_33_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_33_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_69 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_81 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_33_93 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_137 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_153 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_165 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_169 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_34_18 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_181 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_193 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_34_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_34_26 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_34_81 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_34_97 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_3_106 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_3_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_3_121 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_3_149 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_3_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_155 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_3_167 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_3_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_3_173 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_3_178 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_3_186 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_3_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_3_55 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_3_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_3_65 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_3_77 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_3_94 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_4_109 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_4_132 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_153 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_165 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_4_177 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_4_18 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_4_183 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_4_187 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_4_195 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_4_197 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_4_26 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_4_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_4_45 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_66 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_4_78 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_4_97 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_5_107 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_113 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_5_125 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_131 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_142 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_167 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_5_169 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_5_23 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_5_28 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_5_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_5_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_5_69 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_7 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_5_83 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_5_91 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_5_95 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_6_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_6_114 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_6_129 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_6_137 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_6_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_6_149 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_6_154 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_6_166 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_6_185 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_6_193 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_6_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_6_205 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_6_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_6_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_6_29 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_6_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_6_61 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_7_106 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_122 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_7_134 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_7_159 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_7_167 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_7_169 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_7_183 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_7_19 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_7_191 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_195 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_7_207 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_7_27 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_7_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_7_48 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_57 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_7_69 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_7_73 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_7_9 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_7_94 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_8_139 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_8_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_8_145 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_8_166 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_173 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_18 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_185 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_8_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_8_26 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_8_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_35 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_8_47 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_8_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_6 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_8_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_8_82 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_8_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_101 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_9_105 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_9_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_128 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_9_149 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_9_156 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_17 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_9_176 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_180 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_9_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_9_54 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_9_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_9_62 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_7 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_9_74 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_9_95 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_49 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_50 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_51 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_52 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_53 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_54 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_55 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_56 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_57 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_58 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_59 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Left_60 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Right_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Left_61 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Right_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Left_62 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Right_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Left_63 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Right_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Left_64 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Right_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Left_65 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Right_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Left_66 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Right_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Left_67 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Right_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Left_68 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Right_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Left_69 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Right_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_70 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_71 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_72 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_73 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_74 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_75 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_76 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_134 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_137 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_146 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_147 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_148 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_149 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_150 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_151 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_152 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_153 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_154 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_155 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_156 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_157 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_158 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_159 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_160 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_161 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_162 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_163 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_164 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_165 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_166 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_167 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_168 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_169 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_170 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_171 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_172 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_173 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_174 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_175 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_176 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_177 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_178 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_179 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_180 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_181 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_182 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_183 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_184 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_185 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_186 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_187 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_188 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_189 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_190 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_191 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_192 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_193 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_194 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_195 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_196 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_197 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_198 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_107 ();
 sky130_fd_sc_hd__and3b_1 _210_ (.A_N(\uart_transmitter.baud_gen.counter[6] ),
    .B(\uart_transmitter.baud_gen.counter[7] ),
    .C(\uart_transmitter.baud_gen.counter[8] ),
    .X(_060_));
 sky130_fd_sc_hd__and2_1 _211_ (.A(\uart_transmitter.baud_gen.counter[5] ),
    .B(\uart_transmitter.baud_gen.counter[4] ),
    .X(_061_));
 sky130_fd_sc_hd__nor4b_2 _212_ (.A(\uart_transmitter.baud_gen.counter[1] ),
    .B(\uart_transmitter.baud_gen.counter[3] ),
    .C(\uart_transmitter.baud_gen.counter[2] ),
    .D_N(\uart_transmitter.baud_gen.counter[0] ),
    .Y(_062_));
 sky130_fd_sc_hd__and4_1 _213_ (.A(net22),
    .B(_060_),
    .C(_061_),
    .D(_062_),
    .X(_063_));
 sky130_fd_sc_hd__clkbuf_2 _214_ (.A(_063_),
    .X(_064_));
 sky130_fd_sc_hd__and2_1 _215_ (.A(\uart_transmitter.state[3] ),
    .B(_064_),
    .X(_065_));
 sky130_fd_sc_hd__buf_1 _216_ (.A(_065_),
    .X(_000_));
 sky130_fd_sc_hd__inv_2 _217_ (.A(net11),
    .Y(_066_));
 sky130_fd_sc_hd__a21o_1 _218_ (.A1(\uart_transmitter.state[0] ),
    .A2(_066_),
    .B1(_000_),
    .X(_005_));
 sky130_fd_sc_hd__inv_2 _219_ (.A(\uart_receiver.counter[1] ),
    .Y(_067_));
 sky130_fd_sc_hd__and3b_1 _220_ (.A_N(\uart_receiver.counter[6] ),
    .B(\uart_receiver.counter[7] ),
    .C(\uart_receiver.counter[4] ),
    .X(_068_));
 sky130_fd_sc_hd__and4bb_1 _221_ (.A_N(\uart_receiver.counter[2] ),
    .B_N(\uart_receiver.counter[3] ),
    .C(\uart_receiver.counter[5] ),
    .D(\uart_receiver.counter[0] ),
    .X(_069_));
 sky130_fd_sc_hd__and4_1 _222_ (.A(\uart_receiver.counter[8] ),
    .B(_067_),
    .C(_068_),
    .D(_069_),
    .X(_070_));
 sky130_fd_sc_hd__inv_2 _223_ (.A(\uart_receiver.state[0] ),
    .Y(_071_));
 sky130_fd_sc_hd__inv_2 _224_ (.A(\uart_receiver.state[2] ),
    .Y(_072_));
 sky130_fd_sc_hd__or2_1 _225_ (.A(\uart_receiver.counter[1] ),
    .B(\uart_receiver.counter[0] ),
    .X(_073_));
 sky130_fd_sc_hd__nand3b_1 _226_ (.A_N(\uart_receiver.counter[5] ),
    .B(\uart_receiver.counter[4] ),
    .C(\uart_receiver.counter[3] ),
    .Y(_074_));
 sky130_fd_sc_hd__or4bb_1 _227_ (.A(\uart_receiver.counter[8] ),
    .B(\uart_receiver.counter[2] ),
    .C_N(\uart_receiver.counter[7] ),
    .D_N(\uart_receiver.counter[6] ),
    .X(_075_));
 sky130_fd_sc_hd__or4_1 _228_ (.A(_072_),
    .B(_073_),
    .C(_074_),
    .D(_075_),
    .X(_076_));
 sky130_fd_sc_hd__inv_2 _229_ (.A(\uart_receiver.rx_sync2 ),
    .Y(_077_));
 sky130_fd_sc_hd__a21oi_1 _230_ (.A1(_071_),
    .A2(_076_),
    .B1(_077_),
    .Y(_078_));
 sky130_fd_sc_hd__a21o_1 _231_ (.A1(\uart_receiver.state[3] ),
    .A2(_070_),
    .B1(_078_),
    .X(_001_));
 sky130_fd_sc_hd__o31a_1 _232_ (.A1(_073_),
    .A2(_074_),
    .A3(_075_),
    .B1(\uart_receiver.state[2] ),
    .X(_079_));
 sky130_fd_sc_hd__a21o_1 _233_ (.A1(\uart_receiver.state[0] ),
    .A2(_077_),
    .B1(_079_),
    .X(_003_));
 sky130_fd_sc_hd__and3_1 _234_ (.A(\uart_transmitter.bit_index[1] ),
    .B(\uart_transmitter.bit_index[0] ),
    .C(\uart_transmitter.bit_index[2] ),
    .X(_080_));
 sky130_fd_sc_hd__nand2_1 _235_ (.A(_064_),
    .B(_080_),
    .Y(_081_));
 sky130_fd_sc_hd__clkbuf_2 _236_ (.A(\uart_transmitter.state[1] ),
    .X(_082_));
 sky130_fd_sc_hd__a22o_1 _237_ (.A1(\uart_transmitter.state[2] ),
    .A2(_064_),
    .B1(_081_),
    .B2(_082_),
    .X(_006_));
 sky130_fd_sc_hd__clkbuf_2 _238_ (.A(\uart_receiver.bit_index[1] ),
    .X(_083_));
 sky130_fd_sc_hd__dlymetal6s2s_1 _239_ (.A(\uart_receiver.bit_index[0] ),
    .X(_084_));
 sky130_fd_sc_hd__and3_1 _240_ (.A(_083_),
    .B(_084_),
    .C(\uart_receiver.bit_index[2] ),
    .X(_085_));
 sky130_fd_sc_hd__and2b_1 _241_ (.A_N(_070_),
    .B(\uart_receiver.state[3] ),
    .X(_086_));
 sky130_fd_sc_hd__a31o_1 _242_ (.A1(\uart_receiver.state[1] ),
    .A2(_070_),
    .A3(_085_),
    .B1(_086_),
    .X(_004_));
 sky130_fd_sc_hd__inv_2 _243_ (.A(\uart_transmitter.state[3] ),
    .Y(_087_));
 sky130_fd_sc_hd__inv_2 _244_ (.A(\uart_transmitter.state[1] ),
    .Y(_088_));
 sky130_fd_sc_hd__o22ai_1 _245_ (.A1(_087_),
    .A2(_064_),
    .B1(_081_),
    .B2(_088_),
    .Y(_008_));
 sky130_fd_sc_hd__inv_2 _246_ (.A(\uart_receiver.state[1] ),
    .Y(_089_));
 sky130_fd_sc_hd__a41o_1 _247_ (.A1(\uart_receiver.counter[8] ),
    .A2(_067_),
    .A3(_068_),
    .A4(_069_),
    .B1(_089_),
    .X(_090_));
 sky130_fd_sc_hd__nand3_1 _248_ (.A(_083_),
    .B(\uart_receiver.bit_index[0] ),
    .C(\uart_receiver.bit_index[2] ),
    .Y(_091_));
 sky130_fd_sc_hd__nand2_1 _249_ (.A(\uart_receiver.state[1] ),
    .B(_091_),
    .Y(_092_));
 sky130_fd_sc_hd__o211ai_1 _250_ (.A1(\uart_receiver.rx_sync2 ),
    .A2(_076_),
    .B1(_090_),
    .C1(_092_),
    .Y(_002_));
 sky130_fd_sc_hd__inv_2 _251_ (.A(\uart_transmitter.state[2] ),
    .Y(_093_));
 sky130_fd_sc_hd__nand2_1 _252_ (.A(\uart_transmitter.state[0] ),
    .B(net11),
    .Y(_094_));
 sky130_fd_sc_hd__buf_2 _253_ (.A(_094_),
    .X(_095_));
 sky130_fd_sc_hd__o21ai_1 _254_ (.A1(_093_),
    .A2(_064_),
    .B1(_095_),
    .Y(_007_));
 sky130_fd_sc_hd__nor3_1 _255_ (.A(\uart_receiver.state[3] ),
    .B(\uart_receiver.state[1] ),
    .C(_079_),
    .Y(_096_));
 sky130_fd_sc_hd__nor2_1 _256_ (.A(\uart_receiver.counter[0] ),
    .B(_096_),
    .Y(_051_));
 sky130_fd_sc_hd__a41oi_4 _257_ (.A1(\uart_receiver.counter[8] ),
    .A2(_067_),
    .A3(_068_),
    .A4(_069_),
    .B1(_089_),
    .Y(_097_));
 sky130_fd_sc_hd__nor3_1 _258_ (.A(\uart_receiver.state[2] ),
    .B(_086_),
    .C(_097_),
    .Y(_098_));
 sky130_fd_sc_hd__nand2_1 _259_ (.A(\uart_receiver.counter[1] ),
    .B(\uart_receiver.counter[0] ),
    .Y(_099_));
 sky130_fd_sc_hd__nand2_1 _260_ (.A(_073_),
    .B(_099_),
    .Y(_100_));
 sky130_fd_sc_hd__nor2_1 _261_ (.A(_098_),
    .B(_100_),
    .Y(_052_));
 sky130_fd_sc_hd__a21o_1 _262_ (.A1(\uart_receiver.counter[1] ),
    .A2(\uart_receiver.counter[0] ),
    .B1(\uart_receiver.counter[2] ),
    .X(_101_));
 sky130_fd_sc_hd__and3_1 _263_ (.A(\uart_receiver.counter[1] ),
    .B(\uart_receiver.counter[0] ),
    .C(\uart_receiver.counter[2] ),
    .X(_102_));
 sky130_fd_sc_hd__inv_2 _264_ (.A(_102_),
    .Y(_103_));
 sky130_fd_sc_hd__o311a_1 _265_ (.A1(\uart_receiver.state[2] ),
    .A2(\uart_receiver.state[3] ),
    .A3(\uart_receiver.state[1] ),
    .B1(_101_),
    .C1(_103_),
    .X(_053_));
 sky130_fd_sc_hd__and4_1 _266_ (.A(\uart_receiver.counter[1] ),
    .B(\uart_receiver.counter[0] ),
    .C(\uart_receiver.counter[2] ),
    .D(\uart_receiver.counter[3] ),
    .X(_104_));
 sky130_fd_sc_hd__nor2_1 _267_ (.A(\uart_receiver.counter[3] ),
    .B(_102_),
    .Y(_105_));
 sky130_fd_sc_hd__nor3_1 _268_ (.A(_096_),
    .B(_104_),
    .C(_105_),
    .Y(_054_));
 sky130_fd_sc_hd__or3_1 _269_ (.A(_079_),
    .B(_086_),
    .C(_097_),
    .X(_106_));
 sky130_fd_sc_hd__nand2_1 _270_ (.A(\uart_receiver.counter[4] ),
    .B(_104_),
    .Y(_107_));
 sky130_fd_sc_hd__or2_1 _271_ (.A(\uart_receiver.counter[4] ),
    .B(_104_),
    .X(_108_));
 sky130_fd_sc_hd__and3_1 _272_ (.A(_106_),
    .B(_107_),
    .C(_108_),
    .X(_109_));
 sky130_fd_sc_hd__clkbuf_1 _273_ (.A(_109_),
    .X(_055_));
 sky130_fd_sc_hd__and3_1 _274_ (.A(\uart_receiver.counter[5] ),
    .B(\uart_receiver.counter[4] ),
    .C(_104_),
    .X(_110_));
 sky130_fd_sc_hd__a21oi_1 _275_ (.A1(\uart_receiver.counter[4] ),
    .A2(_104_),
    .B1(\uart_receiver.counter[5] ),
    .Y(_111_));
 sky130_fd_sc_hd__nor3_1 _276_ (.A(_098_),
    .B(_110_),
    .C(_111_),
    .Y(_056_));
 sky130_fd_sc_hd__xnor2_1 _277_ (.A(\uart_receiver.counter[6] ),
    .B(_110_),
    .Y(_112_));
 sky130_fd_sc_hd__nor2_1 _278_ (.A(_096_),
    .B(_112_),
    .Y(_057_));
 sky130_fd_sc_hd__a21o_1 _279_ (.A1(\uart_receiver.counter[6] ),
    .A2(_110_),
    .B1(\uart_receiver.counter[7] ),
    .X(_113_));
 sky130_fd_sc_hd__nand3_1 _280_ (.A(\uart_receiver.counter[7] ),
    .B(\uart_receiver.counter[6] ),
    .C(_110_),
    .Y(_114_));
 sky130_fd_sc_hd__and3_1 _281_ (.A(_106_),
    .B(_113_),
    .C(_114_),
    .X(_115_));
 sky130_fd_sc_hd__clkbuf_1 _282_ (.A(_115_),
    .X(_058_));
 sky130_fd_sc_hd__xor2_1 _283_ (.A(\uart_receiver.counter[8] ),
    .B(_114_),
    .X(_116_));
 sky130_fd_sc_hd__nor2_1 _284_ (.A(_098_),
    .B(_116_),
    .Y(_059_));
 sky130_fd_sc_hd__inv_2 _285_ (.A(net22),
    .Y(_117_));
 sky130_fd_sc_hd__nor2_1 _286_ (.A(\uart_transmitter.baud_gen.counter[0] ),
    .B(_117_),
    .Y(_010_));
 sky130_fd_sc_hd__a31oi_4 _287_ (.A1(_060_),
    .A2(_061_),
    .A3(_062_),
    .B1(_117_),
    .Y(_118_));
 sky130_fd_sc_hd__o21a_1 _288_ (.A1(\uart_transmitter.baud_gen.counter[1] ),
    .A2(\uart_transmitter.baud_gen.counter[0] ),
    .B1(_118_),
    .X(_119_));
 sky130_fd_sc_hd__a21boi_1 _289_ (.A1(\uart_transmitter.baud_gen.counter[1] ),
    .A2(\uart_transmitter.baud_gen.counter[0] ),
    .B1_N(_119_),
    .Y(_011_));
 sky130_fd_sc_hd__and3_1 _290_ (.A(\uart_transmitter.baud_gen.counter[1] ),
    .B(\uart_transmitter.baud_gen.counter[0] ),
    .C(\uart_transmitter.baud_gen.counter[2] ),
    .X(_120_));
 sky130_fd_sc_hd__a21o_1 _291_ (.A1(\uart_transmitter.baud_gen.counter[1] ),
    .A2(\uart_transmitter.baud_gen.counter[0] ),
    .B1(\uart_transmitter.baud_gen.counter[2] ),
    .X(_121_));
 sky130_fd_sc_hd__and3b_1 _292_ (.A_N(_120_),
    .B(net22),
    .C(_121_),
    .X(_122_));
 sky130_fd_sc_hd__clkbuf_1 _293_ (.A(_122_),
    .X(_012_));
 sky130_fd_sc_hd__and4_1 _294_ (.A(\uart_transmitter.baud_gen.counter[1] ),
    .B(\uart_transmitter.baud_gen.counter[0] ),
    .C(\uart_transmitter.baud_gen.counter[3] ),
    .D(\uart_transmitter.baud_gen.counter[2] ),
    .X(_123_));
 sky130_fd_sc_hd__dlymetal6s2s_1 _295_ (.A(_123_),
    .X(_124_));
 sky130_fd_sc_hd__o21ai_1 _296_ (.A1(\uart_transmitter.baud_gen.counter[3] ),
    .A2(_120_),
    .B1(net22),
    .Y(_125_));
 sky130_fd_sc_hd__nor2_1 _297_ (.A(_124_),
    .B(_125_),
    .Y(_013_));
 sky130_fd_sc_hd__o21a_1 _298_ (.A1(\uart_transmitter.baud_gen.counter[4] ),
    .A2(_124_),
    .B1(_118_),
    .X(_126_));
 sky130_fd_sc_hd__a21boi_1 _299_ (.A1(\uart_transmitter.baud_gen.counter[4] ),
    .A2(_124_),
    .B1_N(_126_),
    .Y(_014_));
 sky130_fd_sc_hd__and2_1 _300_ (.A(_061_),
    .B(_124_),
    .X(_127_));
 sky130_fd_sc_hd__a21o_1 _301_ (.A1(\uart_transmitter.baud_gen.counter[4] ),
    .A2(_124_),
    .B1(\uart_transmitter.baud_gen.counter[5] ),
    .X(_128_));
 sky130_fd_sc_hd__and3b_1 _302_ (.A_N(_127_),
    .B(_118_),
    .C(_128_),
    .X(_129_));
 sky130_fd_sc_hd__clkbuf_1 _303_ (.A(_129_),
    .X(_015_));
 sky130_fd_sc_hd__and3_1 _304_ (.A(\uart_transmitter.baud_gen.counter[6] ),
    .B(_061_),
    .C(_124_),
    .X(_130_));
 sky130_fd_sc_hd__o21ai_1 _305_ (.A1(\uart_transmitter.baud_gen.counter[6] ),
    .A2(_127_),
    .B1(net22),
    .Y(_131_));
 sky130_fd_sc_hd__nor2_1 _306_ (.A(_130_),
    .B(_131_),
    .Y(_016_));
 sky130_fd_sc_hd__and2_1 _307_ (.A(\uart_transmitter.baud_gen.counter[7] ),
    .B(_130_),
    .X(_132_));
 sky130_fd_sc_hd__o21ai_1 _308_ (.A1(\uart_transmitter.baud_gen.counter[7] ),
    .A2(_130_),
    .B1(_118_),
    .Y(_133_));
 sky130_fd_sc_hd__nor2_1 _309_ (.A(_132_),
    .B(_133_),
    .Y(_017_));
 sky130_fd_sc_hd__o21ai_1 _310_ (.A1(\uart_transmitter.baud_gen.counter[8] ),
    .A2(_132_),
    .B1(_118_),
    .Y(_134_));
 sky130_fd_sc_hd__a21oi_1 _311_ (.A1(\uart_transmitter.baud_gen.counter[8] ),
    .A2(_132_),
    .B1(_134_),
    .Y(_018_));
 sky130_fd_sc_hd__nand3_1 _312_ (.A(\uart_receiver.rx_sync2 ),
    .B(\uart_receiver.state[3] ),
    .C(_070_),
    .Y(_135_));
 sky130_fd_sc_hd__clkbuf_4 _313_ (.A(_135_),
    .X(_136_));
 sky130_fd_sc_hd__inv_2 _314_ (.A(_136_),
    .Y(_009_));
 sky130_fd_sc_hd__mux2_1 _315_ (.A0(net3),
    .A1(\uart_transmitter.data_reg[0] ),
    .S(_095_),
    .X(_137_));
 sky130_fd_sc_hd__clkbuf_1 _316_ (.A(_137_),
    .X(_019_));
 sky130_fd_sc_hd__mux2_1 _317_ (.A0(net4),
    .A1(\uart_transmitter.data_reg[1] ),
    .S(_095_),
    .X(_138_));
 sky130_fd_sc_hd__clkbuf_1 _318_ (.A(_138_),
    .X(_020_));
 sky130_fd_sc_hd__mux2_1 _319_ (.A0(net5),
    .A1(\uart_transmitter.data_reg[2] ),
    .S(_095_),
    .X(_139_));
 sky130_fd_sc_hd__clkbuf_1 _320_ (.A(_139_),
    .X(_021_));
 sky130_fd_sc_hd__mux2_1 _321_ (.A0(net6),
    .A1(\uart_transmitter.data_reg[3] ),
    .S(_095_),
    .X(_140_));
 sky130_fd_sc_hd__clkbuf_1 _322_ (.A(_140_),
    .X(_022_));
 sky130_fd_sc_hd__mux2_1 _323_ (.A0(net7),
    .A1(\uart_transmitter.data_reg[4] ),
    .S(_095_),
    .X(_141_));
 sky130_fd_sc_hd__clkbuf_1 _324_ (.A(_141_),
    .X(_023_));
 sky130_fd_sc_hd__mux2_1 _325_ (.A0(net8),
    .A1(\uart_transmitter.data_reg[5] ),
    .S(_095_),
    .X(_142_));
 sky130_fd_sc_hd__clkbuf_1 _326_ (.A(_142_),
    .X(_024_));
 sky130_fd_sc_hd__mux2_1 _327_ (.A0(net9),
    .A1(\uart_transmitter.data_reg[6] ),
    .S(_095_),
    .X(_143_));
 sky130_fd_sc_hd__clkbuf_1 _328_ (.A(_143_),
    .X(_025_));
 sky130_fd_sc_hd__mux2_1 _329_ (.A0(net10),
    .A1(\uart_transmitter.data_reg[7] ),
    .S(_094_),
    .X(_144_));
 sky130_fd_sc_hd__clkbuf_1 _330_ (.A(_144_),
    .X(_026_));
 sky130_fd_sc_hd__and2b_1 _331_ (.A_N(\uart_transmitter.bit_index[0] ),
    .B(_082_),
    .X(_145_));
 sky130_fd_sc_hd__or2b_1 _332_ (.A(_080_),
    .B_N(_064_),
    .X(_146_));
 sky130_fd_sc_hd__o21a_1 _333_ (.A1(\uart_transmitter.state[0] ),
    .A2(_088_),
    .B1(_094_),
    .X(_147_));
 sky130_fd_sc_hd__a21o_1 _334_ (.A1(_082_),
    .A2(_146_),
    .B1(_147_),
    .X(_148_));
 sky130_fd_sc_hd__mux2_1 _335_ (.A0(_145_),
    .A1(\uart_transmitter.bit_index[0] ),
    .S(_148_),
    .X(_149_));
 sky130_fd_sc_hd__clkbuf_1 _336_ (.A(_149_),
    .X(_027_));
 sky130_fd_sc_hd__xor2_1 _337_ (.A(\uart_transmitter.bit_index[1] ),
    .B(\uart_transmitter.bit_index[0] ),
    .X(_150_));
 sky130_fd_sc_hd__and2_1 _338_ (.A(_082_),
    .B(_150_),
    .X(_151_));
 sky130_fd_sc_hd__mux2_1 _339_ (.A0(_151_),
    .A1(\uart_transmitter.bit_index[1] ),
    .S(_148_),
    .X(_152_));
 sky130_fd_sc_hd__clkbuf_1 _340_ (.A(_152_),
    .X(_028_));
 sky130_fd_sc_hd__a21oi_1 _341_ (.A1(\uart_transmitter.bit_index[1] ),
    .A2(\uart_transmitter.bit_index[0] ),
    .B1(\uart_transmitter.bit_index[2] ),
    .Y(_153_));
 sky130_fd_sc_hd__nor3b_1 _342_ (.A(_080_),
    .B(_153_),
    .C_N(_082_),
    .Y(_154_));
 sky130_fd_sc_hd__mux2_1 _343_ (.A0(_154_),
    .A1(\uart_transmitter.bit_index[2] ),
    .S(_148_),
    .X(_155_));
 sky130_fd_sc_hd__clkbuf_1 _344_ (.A(_155_),
    .X(_029_));
 sky130_fd_sc_hd__or3b_1 _345_ (.A(\uart_transmitter.state[3] ),
    .B(net11),
    .C_N(\uart_transmitter.state[0] ),
    .X(_156_));
 sky130_fd_sc_hd__o221a_1 _346_ (.A1(net22),
    .A2(\uart_transmitter.state[0] ),
    .B1(_118_),
    .B2(_087_),
    .C1(_156_),
    .X(_030_));
 sky130_fd_sc_hd__nor2_1 _347_ (.A(\uart_transmitter.bit_index[1] ),
    .B(\uart_transmitter.bit_index[0] ),
    .Y(_157_));
 sky130_fd_sc_hd__mux2_1 _348_ (.A0(\uart_transmitter.data_reg[7] ),
    .A1(\uart_transmitter.data_reg[6] ),
    .S(\uart_transmitter.bit_index[0] ),
    .X(_158_));
 sky130_fd_sc_hd__and2b_1 _349_ (.A_N(\uart_transmitter.bit_index[2] ),
    .B(\uart_transmitter.data_reg[4] ),
    .X(_159_));
 sky130_fd_sc_hd__a221o_1 _350_ (.A1(\uart_transmitter.data_reg[5] ),
    .A2(_157_),
    .B1(_150_),
    .B2(_158_),
    .C1(_159_),
    .X(_160_));
 sky130_fd_sc_hd__or3_1 _351_ (.A(_080_),
    .B(_153_),
    .C(_160_),
    .X(_161_));
 sky130_fd_sc_hd__mux2_1 _352_ (.A0(\uart_transmitter.data_reg[3] ),
    .A1(\uart_transmitter.data_reg[2] ),
    .S(\uart_transmitter.bit_index[0] ),
    .X(_162_));
 sky130_fd_sc_hd__a21bo_1 _353_ (.A1(_150_),
    .A2(_162_),
    .B1_N(_153_),
    .X(_163_));
 sky130_fd_sc_hd__a21o_1 _354_ (.A1(\uart_transmitter.data_reg[1] ),
    .A2(_157_),
    .B1(_163_),
    .X(_164_));
 sky130_fd_sc_hd__and3_1 _355_ (.A(_082_),
    .B(_161_),
    .C(_164_),
    .X(_165_));
 sky130_fd_sc_hd__o31ai_1 _356_ (.A1(\uart_transmitter.state[3] ),
    .A2(_082_),
    .A3(\uart_transmitter.state[2] ),
    .B1(_064_),
    .Y(_166_));
 sky130_fd_sc_hd__a211o_1 _357_ (.A1(\uart_transmitter.state[2] ),
    .A2(\uart_transmitter.data_reg[0] ),
    .B1(_166_),
    .C1(\uart_transmitter.state[3] ),
    .X(_167_));
 sky130_fd_sc_hd__or4b_1 _358_ (.A(\uart_transmitter.state[3] ),
    .B(_082_),
    .C(\uart_transmitter.state[2] ),
    .D_N(\uart_transmitter.state[0] ),
    .X(_168_));
 sky130_fd_sc_hd__nand2_1 _359_ (.A(net21),
    .B(_168_),
    .Y(_169_));
 sky130_fd_sc_hd__o211ai_1 _360_ (.A1(net11),
    .A2(_168_),
    .B1(_169_),
    .C1(_166_),
    .Y(_170_));
 sky130_fd_sc_hd__o21a_1 _361_ (.A1(_165_),
    .A2(_167_),
    .B1(_170_),
    .X(_031_));
 sky130_fd_sc_hd__or3_1 _362_ (.A(\uart_receiver.state[0] ),
    .B(\uart_receiver.state[2] ),
    .C(\uart_receiver.state[3] ),
    .X(_171_));
 sky130_fd_sc_hd__or2_1 _363_ (.A(_097_),
    .B(_171_),
    .X(_172_));
 sky130_fd_sc_hd__or2_1 _364_ (.A(\uart_receiver.bit_index[1] ),
    .B(\uart_receiver.bit_index[0] ),
    .X(_173_));
 sky130_fd_sc_hd__or3_1 _365_ (.A(\uart_receiver.bit_index[2] ),
    .B(_172_),
    .C(_173_),
    .X(_174_));
 sky130_fd_sc_hd__mux2_1 _366_ (.A0(\uart_receiver.rx_sync2 ),
    .A1(\uart_receiver.data_reg[0] ),
    .S(_174_),
    .X(_175_));
 sky130_fd_sc_hd__clkbuf_1 _367_ (.A(_175_),
    .X(_032_));
 sky130_fd_sc_hd__o21a_1 _368_ (.A1(\uart_receiver.bit_index[2] ),
    .A2(_173_),
    .B1(\uart_receiver.rx_sync2 ),
    .X(_176_));
 sky130_fd_sc_hd__xor2_1 _369_ (.A(\uart_receiver.bit_index[2] ),
    .B(_173_),
    .X(_177_));
 sky130_fd_sc_hd__or3b_1 _370_ (.A(_097_),
    .B(_171_),
    .C_N(_177_),
    .X(_178_));
 sky130_fd_sc_hd__or3b_1 _371_ (.A(_178_),
    .B(_083_),
    .C_N(_084_),
    .X(_179_));
 sky130_fd_sc_hd__mux2_1 _372_ (.A0(_176_),
    .A1(\uart_receiver.data_reg[1] ),
    .S(_179_),
    .X(_180_));
 sky130_fd_sc_hd__clkbuf_1 _373_ (.A(_180_),
    .X(_033_));
 sky130_fd_sc_hd__or3b_1 _374_ (.A(_084_),
    .B(_178_),
    .C_N(_083_),
    .X(_181_));
 sky130_fd_sc_hd__mux2_1 _375_ (.A0(_176_),
    .A1(\uart_receiver.data_reg[2] ),
    .S(_181_),
    .X(_182_));
 sky130_fd_sc_hd__clkbuf_1 _376_ (.A(_182_),
    .X(_034_));
 sky130_fd_sc_hd__nand2_1 _377_ (.A(_083_),
    .B(_084_),
    .Y(_183_));
 sky130_fd_sc_hd__or2_1 _378_ (.A(_183_),
    .B(_178_),
    .X(_184_));
 sky130_fd_sc_hd__mux2_1 _379_ (.A0(\uart_receiver.rx_sync2 ),
    .A1(\uart_receiver.data_reg[3] ),
    .S(_184_),
    .X(_185_));
 sky130_fd_sc_hd__clkbuf_1 _380_ (.A(_185_),
    .X(_035_));
 sky130_fd_sc_hd__or2_1 _381_ (.A(_173_),
    .B(_178_),
    .X(_186_));
 sky130_fd_sc_hd__mux2_1 _382_ (.A0(\uart_receiver.rx_sync2 ),
    .A1(\uart_receiver.data_reg[4] ),
    .S(_186_),
    .X(_187_));
 sky130_fd_sc_hd__clkbuf_1 _383_ (.A(_187_),
    .X(_036_));
 sky130_fd_sc_hd__or3_1 _384_ (.A(_097_),
    .B(_171_),
    .C(_177_),
    .X(_188_));
 sky130_fd_sc_hd__or3b_1 _385_ (.A(_188_),
    .B(_083_),
    .C_N(_084_),
    .X(_189_));
 sky130_fd_sc_hd__mux2_1 _386_ (.A0(_176_),
    .A1(\uart_receiver.data_reg[5] ),
    .S(_189_),
    .X(_190_));
 sky130_fd_sc_hd__clkbuf_1 _387_ (.A(_190_),
    .X(_037_));
 sky130_fd_sc_hd__or3b_1 _388_ (.A(_084_),
    .B(_188_),
    .C_N(_083_),
    .X(_191_));
 sky130_fd_sc_hd__mux2_1 _389_ (.A0(_176_),
    .A1(\uart_receiver.data_reg[6] ),
    .S(_191_),
    .X(_192_));
 sky130_fd_sc_hd__clkbuf_1 _390_ (.A(_192_),
    .X(_038_));
 sky130_fd_sc_hd__or2_1 _391_ (.A(_091_),
    .B(_172_),
    .X(_193_));
 sky130_fd_sc_hd__mux2_1 _392_ (.A0(\uart_receiver.rx_sync2 ),
    .A1(\uart_receiver.data_reg[7] ),
    .S(_193_),
    .X(_194_));
 sky130_fd_sc_hd__clkbuf_1 _393_ (.A(_194_),
    .X(_039_));
 sky130_fd_sc_hd__and2b_1 _394_ (.A_N(_084_),
    .B(\uart_receiver.counter[8] ),
    .X(_195_));
 sky130_fd_sc_hd__or2_1 _395_ (.A(_072_),
    .B(_100_),
    .X(_196_));
 sky130_fd_sc_hd__and3_1 _396_ (.A(_090_),
    .B(_002_),
    .C(_196_),
    .X(_197_));
 sky130_fd_sc_hd__mux2_1 _397_ (.A0(_084_),
    .A1(_195_),
    .S(_197_),
    .X(_198_));
 sky130_fd_sc_hd__clkbuf_1 _398_ (.A(_198_),
    .X(_040_));
 sky130_fd_sc_hd__and3_1 _399_ (.A(\uart_receiver.state[1] ),
    .B(_183_),
    .C(_173_),
    .X(_199_));
 sky130_fd_sc_hd__mux2_1 _400_ (.A0(_083_),
    .A1(_199_),
    .S(_197_),
    .X(_200_));
 sky130_fd_sc_hd__clkbuf_1 _401_ (.A(_200_),
    .X(_041_));
 sky130_fd_sc_hd__and4b_1 _402_ (.A_N(_183_),
    .B(_090_),
    .C(_002_),
    .D(_196_),
    .X(_201_));
 sky130_fd_sc_hd__o2bb2a_1 _403_ (.A1_N(_092_),
    .A2_N(_197_),
    .B1(_201_),
    .B2(\uart_receiver.bit_index[2] ),
    .X(_042_));
 sky130_fd_sc_hd__mux2_1 _404_ (.A0(\uart_receiver.data_reg[0] ),
    .A1(net12),
    .S(_136_),
    .X(_202_));
 sky130_fd_sc_hd__clkbuf_1 _405_ (.A(_202_),
    .X(_043_));
 sky130_fd_sc_hd__mux2_1 _406_ (.A0(\uart_receiver.data_reg[1] ),
    .A1(net13),
    .S(_136_),
    .X(_203_));
 sky130_fd_sc_hd__clkbuf_1 _407_ (.A(_203_),
    .X(_044_));
 sky130_fd_sc_hd__mux2_1 _408_ (.A0(\uart_receiver.data_reg[2] ),
    .A1(net14),
    .S(_136_),
    .X(_204_));
 sky130_fd_sc_hd__clkbuf_1 _409_ (.A(_204_),
    .X(_045_));
 sky130_fd_sc_hd__mux2_1 _410_ (.A0(\uart_receiver.data_reg[3] ),
    .A1(net15),
    .S(_136_),
    .X(_205_));
 sky130_fd_sc_hd__clkbuf_1 _411_ (.A(_205_),
    .X(_046_));
 sky130_fd_sc_hd__mux2_1 _412_ (.A0(\uart_receiver.data_reg[4] ),
    .A1(net16),
    .S(_136_),
    .X(_206_));
 sky130_fd_sc_hd__clkbuf_1 _413_ (.A(_206_),
    .X(_047_));
 sky130_fd_sc_hd__mux2_1 _414_ (.A0(\uart_receiver.data_reg[5] ),
    .A1(net17),
    .S(_136_),
    .X(_207_));
 sky130_fd_sc_hd__clkbuf_1 _415_ (.A(_207_),
    .X(_048_));
 sky130_fd_sc_hd__mux2_1 _416_ (.A0(\uart_receiver.data_reg[6] ),
    .A1(net18),
    .S(_136_),
    .X(_208_));
 sky130_fd_sc_hd__clkbuf_1 _417_ (.A(_208_),
    .X(_049_));
 sky130_fd_sc_hd__mux2_1 _418_ (.A0(\uart_receiver.data_reg[7] ),
    .A1(net19),
    .S(_135_),
    .X(_209_));
 sky130_fd_sc_hd__clkbuf_1 _419_ (.A(_209_),
    .X(_050_));
 sky130_fd_sc_hd__dfrtp_1 _420_ (.CLK(clknet_3_1__leaf_clk),
    .D(_019_),
    .RESET_B(net1),
    .Q(\uart_transmitter.data_reg[0] ));
 sky130_fd_sc_hd__dfrtp_1 _421_ (.CLK(clknet_3_0__leaf_clk),
    .D(_020_),
    .RESET_B(net1),
    .Q(\uart_transmitter.data_reg[1] ));
 sky130_fd_sc_hd__dfrtp_1 _422_ (.CLK(clknet_3_1__leaf_clk),
    .D(_021_),
    .RESET_B(net1),
    .Q(\uart_transmitter.data_reg[2] ));
 sky130_fd_sc_hd__dfrtp_1 _423_ (.CLK(clknet_3_1__leaf_clk),
    .D(_022_),
    .RESET_B(net1),
    .Q(\uart_transmitter.data_reg[3] ));
 sky130_fd_sc_hd__dfrtp_1 _424_ (.CLK(clknet_3_4__leaf_clk),
    .D(_023_),
    .RESET_B(net1),
    .Q(\uart_transmitter.data_reg[4] ));
 sky130_fd_sc_hd__dfrtp_1 _425_ (.CLK(clknet_3_5__leaf_clk),
    .D(_024_),
    .RESET_B(net1),
    .Q(\uart_transmitter.data_reg[5] ));
 sky130_fd_sc_hd__dfrtp_1 _426_ (.CLK(clknet_3_5__leaf_clk),
    .D(_025_),
    .RESET_B(net1),
    .Q(\uart_transmitter.data_reg[6] ));
 sky130_fd_sc_hd__dfrtp_1 _427_ (.CLK(clknet_3_5__leaf_clk),
    .D(_026_),
    .RESET_B(net1),
    .Q(\uart_transmitter.data_reg[7] ));
 sky130_fd_sc_hd__dfstp_1 _428_ (.CLK(clknet_3_5__leaf_clk),
    .D(_005_),
    .SET_B(net1),
    .Q(\uart_transmitter.state[0] ));
 sky130_fd_sc_hd__dfrtp_1 _429_ (.CLK(clknet_3_4__leaf_clk),
    .D(_006_),
    .RESET_B(net1),
    .Q(\uart_transmitter.state[1] ));
 sky130_fd_sc_hd__dfrtp_1 _430_ (.CLK(clknet_3_4__leaf_clk),
    .D(_007_),
    .RESET_B(net1),
    .Q(\uart_transmitter.state[2] ));
 sky130_fd_sc_hd__dfrtp_1 _431_ (.CLK(clknet_3_5__leaf_clk),
    .D(_008_),
    .RESET_B(net1),
    .Q(\uart_transmitter.state[3] ));
 sky130_fd_sc_hd__dfrtp_2 _432_ (.CLK(clknet_3_5__leaf_clk),
    .D(_010_),
    .RESET_B(net1),
    .Q(\uart_transmitter.baud_gen.counter[0] ));
 sky130_fd_sc_hd__dfrtp_2 _433_ (.CLK(clknet_3_7__leaf_clk),
    .D(_011_),
    .RESET_B(net1),
    .Q(\uart_transmitter.baud_gen.counter[1] ));
 sky130_fd_sc_hd__dfrtp_1 _434_ (.CLK(clknet_3_7__leaf_clk),
    .D(_012_),
    .RESET_B(net1),
    .Q(\uart_transmitter.baud_gen.counter[2] ));
 sky130_fd_sc_hd__dfrtp_1 _435_ (.CLK(clknet_3_7__leaf_clk),
    .D(_013_),
    .RESET_B(net1),
    .Q(\uart_transmitter.baud_gen.counter[3] ));
 sky130_fd_sc_hd__dfrtp_1 _436_ (.CLK(clknet_3_7__leaf_clk),
    .D(_014_),
    .RESET_B(net1),
    .Q(\uart_transmitter.baud_gen.counter[4] ));
 sky130_fd_sc_hd__dfrtp_1 _437_ (.CLK(clknet_3_7__leaf_clk),
    .D(_015_),
    .RESET_B(net1),
    .Q(\uart_transmitter.baud_gen.counter[5] ));
 sky130_fd_sc_hd__dfrtp_1 _438_ (.CLK(clknet_3_6__leaf_clk),
    .D(_016_),
    .RESET_B(net1),
    .Q(\uart_transmitter.baud_gen.counter[6] ));
 sky130_fd_sc_hd__dfrtp_1 _439_ (.CLK(clknet_3_6__leaf_clk),
    .D(_017_),
    .RESET_B(net1),
    .Q(\uart_transmitter.baud_gen.counter[7] ));
 sky130_fd_sc_hd__dfrtp_1 _440_ (.CLK(clknet_3_4__leaf_clk),
    .D(_018_),
    .RESET_B(net1),
    .Q(\uart_transmitter.baud_gen.counter[8] ));
 sky130_fd_sc_hd__dfrtp_4 _441_ (.CLK(clknet_3_4__leaf_clk),
    .D(_027_),
    .RESET_B(net1),
    .Q(\uart_transmitter.bit_index[0] ));
 sky130_fd_sc_hd__dfrtp_1 _442_ (.CLK(clknet_3_1__leaf_clk),
    .D(_028_),
    .RESET_B(net1),
    .Q(\uart_transmitter.bit_index[1] ));
 sky130_fd_sc_hd__dfrtp_1 _443_ (.CLK(clknet_3_1__leaf_clk),
    .D(_029_),
    .RESET_B(net1),
    .Q(\uart_transmitter.bit_index[2] ));
 sky130_fd_sc_hd__dfrtp_4 _444_ (.CLK(clknet_3_5__leaf_clk),
    .D(_030_),
    .RESET_B(net1),
    .Q(net22));
 sky130_fd_sc_hd__dfrtp_1 _445_ (.CLK(clknet_3_7__leaf_clk),
    .D(_000_),
    .RESET_B(net1),
    .Q(net23));
 sky130_fd_sc_hd__dfstp_1 _446_ (.CLK(clknet_3_5__leaf_clk),
    .D(_031_),
    .SET_B(net1),
    .Q(net21));
 sky130_fd_sc_hd__dfrtp_1 _447_ (.CLK(clknet_3_0__leaf_clk),
    .D(_032_),
    .RESET_B(net1),
    .Q(\uart_receiver.data_reg[0] ));
 sky130_fd_sc_hd__dfrtp_1 _448_ (.CLK(clknet_3_0__leaf_clk),
    .D(_033_),
    .RESET_B(net1),
    .Q(\uart_receiver.data_reg[1] ));
 sky130_fd_sc_hd__dfrtp_1 _449_ (.CLK(clknet_3_0__leaf_clk),
    .D(_034_),
    .RESET_B(net1),
    .Q(\uart_receiver.data_reg[2] ));
 sky130_fd_sc_hd__dfrtp_1 _450_ (.CLK(clknet_3_0__leaf_clk),
    .D(_035_),
    .RESET_B(net1),
    .Q(\uart_receiver.data_reg[3] ));
 sky130_fd_sc_hd__dfrtp_1 _451_ (.CLK(clknet_3_2__leaf_clk),
    .D(_036_),
    .RESET_B(net1),
    .Q(\uart_receiver.data_reg[4] ));
 sky130_fd_sc_hd__dfrtp_1 _452_ (.CLK(clknet_3_2__leaf_clk),
    .D(_037_),
    .RESET_B(net1),
    .Q(\uart_receiver.data_reg[5] ));
 sky130_fd_sc_hd__dfrtp_1 _453_ (.CLK(clknet_3_3__leaf_clk),
    .D(_038_),
    .RESET_B(net1),
    .Q(\uart_receiver.data_reg[6] ));
 sky130_fd_sc_hd__dfrtp_1 _454_ (.CLK(clknet_3_3__leaf_clk),
    .D(_039_),
    .RESET_B(net1),
    .Q(\uart_receiver.data_reg[7] ));
 sky130_fd_sc_hd__dfstp_1 _455_ (.CLK(clknet_3_3__leaf_clk),
    .D(_001_),
    .SET_B(net1),
    .Q(\uart_receiver.state[0] ));
 sky130_fd_sc_hd__dfrtp_2 _456_ (.CLK(clknet_3_1__leaf_clk),
    .D(_002_),
    .RESET_B(net1),
    .Q(\uart_receiver.state[1] ));
 sky130_fd_sc_hd__dfrtp_2 _457_ (.CLK(clknet_3_3__leaf_clk),
    .D(_003_),
    .RESET_B(net1),
    .Q(\uart_receiver.state[2] ));
 sky130_fd_sc_hd__dfrtp_1 _458_ (.CLK(clknet_3_3__leaf_clk),
    .D(_004_),
    .RESET_B(net1),
    .Q(\uart_receiver.state[3] ));
 sky130_fd_sc_hd__dfstp_1 _459_ (.CLK(clknet_3_0__leaf_clk),
    .D(net2),
    .SET_B(net1),
    .Q(\uart_receiver.rx_sync1 ));
 sky130_fd_sc_hd__dfrtp_1 _460_ (.CLK(clknet_3_1__leaf_clk),
    .D(_040_),
    .RESET_B(net1),
    .Q(\uart_receiver.bit_index[0] ));
 sky130_fd_sc_hd__dfrtp_1 _461_ (.CLK(clknet_3_1__leaf_clk),
    .D(_041_),
    .RESET_B(net1),
    .Q(\uart_receiver.bit_index[1] ));
 sky130_fd_sc_hd__dfrtp_2 _462_ (.CLK(clknet_3_4__leaf_clk),
    .D(_042_),
    .RESET_B(net1),
    .Q(\uart_receiver.bit_index[2] ));
 sky130_fd_sc_hd__dfrtp_1 _463_ (.CLK(clknet_3_0__leaf_clk),
    .D(_043_),
    .RESET_B(net1),
    .Q(net12));
 sky130_fd_sc_hd__dfrtp_1 _464_ (.CLK(clknet_3_0__leaf_clk),
    .D(_044_),
    .RESET_B(net1),
    .Q(net13));
 sky130_fd_sc_hd__dfrtp_1 _465_ (.CLK(clknet_3_0__leaf_clk),
    .D(_045_),
    .RESET_B(net1),
    .Q(net14));
 sky130_fd_sc_hd__dfrtp_1 _466_ (.CLK(clknet_3_2__leaf_clk),
    .D(_046_),
    .RESET_B(net1),
    .Q(net15));
 sky130_fd_sc_hd__dfrtp_1 _467_ (.CLK(clknet_3_2__leaf_clk),
    .D(_047_),
    .RESET_B(net1),
    .Q(net16));
 sky130_fd_sc_hd__dfrtp_1 _468_ (.CLK(clknet_3_2__leaf_clk),
    .D(_048_),
    .RESET_B(net1),
    .Q(net17));
 sky130_fd_sc_hd__dfrtp_1 _469_ (.CLK(clknet_3_2__leaf_clk),
    .D(_049_),
    .RESET_B(net1),
    .Q(net18));
 sky130_fd_sc_hd__dfrtp_1 _470_ (.CLK(clknet_3_3__leaf_clk),
    .D(_050_),
    .RESET_B(net1),
    .Q(net19));
 sky130_fd_sc_hd__dfrtp_1 _471_ (.CLK(clknet_3_6__leaf_clk),
    .D(_051_),
    .RESET_B(net1),
    .Q(\uart_receiver.counter[0] ));
 sky130_fd_sc_hd__dfrtp_2 _472_ (.CLK(clknet_3_6__leaf_clk),
    .D(_052_),
    .RESET_B(net1),
    .Q(\uart_receiver.counter[1] ));
 sky130_fd_sc_hd__dfrtp_1 _473_ (.CLK(clknet_3_3__leaf_clk),
    .D(_053_),
    .RESET_B(net1),
    .Q(\uart_receiver.counter[2] ));
 sky130_fd_sc_hd__dfrtp_1 _474_ (.CLK(clknet_3_7__leaf_clk),
    .D(_054_),
    .RESET_B(net1),
    .Q(\uart_receiver.counter[3] ));
 sky130_fd_sc_hd__dfrtp_1 _475_ (.CLK(clknet_3_7__leaf_clk),
    .D(_055_),
    .RESET_B(net1),
    .Q(\uart_receiver.counter[4] ));
 sky130_fd_sc_hd__dfrtp_1 _476_ (.CLK(clknet_3_6__leaf_clk),
    .D(_056_),
    .RESET_B(net1),
    .Q(\uart_receiver.counter[5] ));
 sky130_fd_sc_hd__dfrtp_1 _477_ (.CLK(clknet_3_6__leaf_clk),
    .D(_057_),
    .RESET_B(net1),
    .Q(\uart_receiver.counter[6] ));
 sky130_fd_sc_hd__dfrtp_1 _478_ (.CLK(clknet_3_3__leaf_clk),
    .D(_058_),
    .RESET_B(net1),
    .Q(\uart_receiver.counter[7] ));
 sky130_fd_sc_hd__dfrtp_4 _479_ (.CLK(clknet_3_3__leaf_clk),
    .D(_059_),
    .RESET_B(net1),
    .Q(\uart_receiver.counter[8] ));
 sky130_fd_sc_hd__dfrtp_1 _480_ (.CLK(clknet_3_2__leaf_clk),
    .D(_009_),
    .RESET_B(net1),
    .Q(net20));
 sky130_fd_sc_hd__dfstp_2 _481_ (.CLK(clknet_3_0__leaf_clk),
    .D(\uart_receiver.rx_sync1 ),
    .SET_B(net1),
    .Q(\uart_receiver.rx_sync2 ));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_0__f_clk (.A(clknet_0_clk),
    .X(clknet_3_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_1__f_clk (.A(clknet_0_clk),
    .X(clknet_3_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_2__f_clk (.A(clknet_0_clk),
    .X(clknet_3_2__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_3__f_clk (.A(clknet_0_clk),
    .X(clknet_3_3__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_4__f_clk (.A(clknet_0_clk),
    .X(clknet_3_4__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_5__f_clk (.A(clknet_0_clk),
    .X(clknet_3_5__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_6__f_clk (.A(clknet_0_clk),
    .X(clknet_3_6__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_7__f_clk (.A(clknet_0_clk),
    .X(clknet_3_7__leaf_clk));
 sky130_fd_sc_hd__dlygate4sd3_1 hold1 (.A(rx),
    .X(net24));
 sky130_fd_sc_hd__dlygate4sd3_1 hold10 (.A(tx_start),
    .X(net33));
 sky130_fd_sc_hd__dlygate4sd3_1 hold2 (.A(tx_data[1]),
    .X(net25));
 sky130_fd_sc_hd__dlygate4sd3_1 hold3 (.A(tx_data[7]),
    .X(net26));
 sky130_fd_sc_hd__dlygate4sd3_1 hold4 (.A(tx_data[6]),
    .X(net27));
 sky130_fd_sc_hd__dlygate4sd3_1 hold5 (.A(tx_data[4]),
    .X(net28));
 sky130_fd_sc_hd__dlygate4sd3_1 hold6 (.A(tx_data[3]),
    .X(net29));
 sky130_fd_sc_hd__dlygate4sd3_1 hold7 (.A(tx_data[5]),
    .X(net30));
 sky130_fd_sc_hd__dlygate4sd3_1 hold8 (.A(tx_data[2]),
    .X(net31));
 sky130_fd_sc_hd__dlygate4sd3_1 hold9 (.A(tx_data[0]),
    .X(net32));
 sky130_fd_sc_hd__buf_12 input1 (.A(rst_n),
    .X(net1));
 sky130_fd_sc_hd__clkbuf_1 input10 (.A(net26),
    .X(net10));
 sky130_fd_sc_hd__clkbuf_2 input11 (.A(net33),
    .X(net11));
 sky130_fd_sc_hd__clkbuf_1 input2 (.A(net24),
    .X(net2));
 sky130_fd_sc_hd__clkbuf_1 input3 (.A(net32),
    .X(net3));
 sky130_fd_sc_hd__clkbuf_1 input4 (.A(net25),
    .X(net4));
 sky130_fd_sc_hd__clkbuf_1 input5 (.A(net31),
    .X(net5));
 sky130_fd_sc_hd__clkbuf_1 input6 (.A(net29),
    .X(net6));
 sky130_fd_sc_hd__clkbuf_1 input7 (.A(net28),
    .X(net7));
 sky130_fd_sc_hd__clkbuf_1 input8 (.A(net30),
    .X(net8));
 sky130_fd_sc_hd__clkbuf_1 input9 (.A(net27),
    .X(net9));
 sky130_fd_sc_hd__buf_1 output12 (.A(net12),
    .X(rx_data[0]));
 sky130_fd_sc_hd__buf_1 output13 (.A(net13),
    .X(rx_data[1]));
 sky130_fd_sc_hd__buf_1 output14 (.A(net14),
    .X(rx_data[2]));
 sky130_fd_sc_hd__buf_1 output15 (.A(net15),
    .X(rx_data[3]));
 sky130_fd_sc_hd__buf_1 output16 (.A(net16),
    .X(rx_data[4]));
 sky130_fd_sc_hd__buf_1 output17 (.A(net17),
    .X(rx_data[5]));
 sky130_fd_sc_hd__buf_1 output18 (.A(net18),
    .X(rx_data[6]));
 sky130_fd_sc_hd__buf_1 output19 (.A(net19),
    .X(rx_data[7]));
 sky130_fd_sc_hd__buf_1 output20 (.A(net20),
    .X(rx_valid));
 sky130_fd_sc_hd__buf_1 output21 (.A(net21),
    .X(tx));
 sky130_fd_sc_hd__buf_1 output22 (.A(net22),
    .X(tx_busy));
 sky130_fd_sc_hd__buf_1 output23 (.A(net23),
    .X(tx_done));
endmodule

