//========================================================================
// MusicROM_2KB_RTL
//========================================================================
// A staff-provided memory to supply memory values to play music.

`ifndef MUSIC_ROM_2KB_RTL_V
`define MUSIC_ROM_2KB_RTL_V

module MusicROM_2KB_RTL
(
  (* keep=1 *) input  logic        mem_val,
  (* keep=1 *) input  logic [31:0] mem_addr,
  (* keep=1 *) output logic [31:0] mem_rdata
);

  localparam REST     = 32'h00000000;
  localparam NOTE_G   = 32'h00000001;
  localparam NOTE_A   = 32'h00000002;
  localparam NOTE_B   = 32'h00000003;
  localparam NOTE_C   = 32'h00000004;
  localparam NOTE_D   = 32'h00000005;
  localparam NOTE_E   = 32'h00000006;
  localparam NOTE_F   = 32'h00000007;
  localparam SONG_END = 32'h0000ffff;

  logic [31:0] mem_rdata_pre;

  always_comb begin
    case( mem_addr )

      //----------------------------------------------------------------
      // Song 0
      //----------------------------------------------------------------

      32'h0000: mem_rdata_pre = NOTE_B;
      32'h0004: mem_rdata_pre = REST;
      32'h0008: mem_rdata_pre = NOTE_A;
      32'h000C: mem_rdata_pre = REST;
      32'h0010: mem_rdata_pre = NOTE_G;
      32'h0014: mem_rdata_pre = REST;
      32'h0018: mem_rdata_pre = NOTE_A;
      32'h001C: mem_rdata_pre = REST;

      32'h0020: mem_rdata_pre = NOTE_B;
      32'h0024: mem_rdata_pre = REST;
      32'h0028: mem_rdata_pre = NOTE_B;
      32'h002C: mem_rdata_pre = REST;
      32'h0030: mem_rdata_pre = NOTE_B;
      32'h0034: mem_rdata_pre = REST;
      32'h0038: mem_rdata_pre = REST;
      32'h003C: mem_rdata_pre = REST;

      32'h0040: mem_rdata_pre = NOTE_A;
      32'h0044: mem_rdata_pre = REST;
      32'h0048: mem_rdata_pre = NOTE_A;
      32'h004C: mem_rdata_pre = REST;
      32'h0050: mem_rdata_pre = NOTE_A;
      32'h0054: mem_rdata_pre = REST;
      32'h0058: mem_rdata_pre = REST;
      32'h005C: mem_rdata_pre = REST;

      32'h0060: mem_rdata_pre = NOTE_B;
      32'h0064: mem_rdata_pre = REST;
      32'h0068: mem_rdata_pre = NOTE_D;
      32'h006C: mem_rdata_pre = REST;
      32'h0070: mem_rdata_pre = NOTE_D;
      32'h0074: mem_rdata_pre = REST;
      32'h0078: mem_rdata_pre = REST;
      32'h007C: mem_rdata_pre = REST;

      32'h0080: mem_rdata_pre = NOTE_B;
      32'h0084: mem_rdata_pre = REST;
      32'h0088: mem_rdata_pre = NOTE_A;
      32'h008C: mem_rdata_pre = REST;
      32'h0090: mem_rdata_pre = NOTE_G;
      32'h0094: mem_rdata_pre = REST;
      32'h0098: mem_rdata_pre = NOTE_A;
      32'h009C: mem_rdata_pre = REST;

      32'h00A0: mem_rdata_pre = NOTE_B;
      32'h00A4: mem_rdata_pre = REST;
      32'h00A8: mem_rdata_pre = NOTE_B;
      32'h00AC: mem_rdata_pre = REST;
      32'h00B0: mem_rdata_pre = NOTE_B;
      32'h00B4: mem_rdata_pre = REST;
      32'h00B8: mem_rdata_pre = NOTE_B;
      32'h00BC: mem_rdata_pre = REST;

      32'h00C0: mem_rdata_pre = NOTE_A;
      32'h00C4: mem_rdata_pre = REST;
      32'h00C8: mem_rdata_pre = NOTE_A;
      32'h00CC: mem_rdata_pre = REST;
      32'h00D0: mem_rdata_pre = NOTE_B;
      32'h00D4: mem_rdata_pre = REST;
      32'h00D8: mem_rdata_pre = NOTE_A;
      32'h00DC: mem_rdata_pre = REST;

      32'h00E0: mem_rdata_pre = NOTE_G;
      32'h00E4: mem_rdata_pre = NOTE_G;
      32'h00E8: mem_rdata_pre = NOTE_G;
      32'h00EC: mem_rdata_pre = NOTE_G;
      32'h00F0: mem_rdata_pre = REST;
      32'h00F4: mem_rdata_pre = REST;
      32'h00F8: mem_rdata_pre = REST;
      32'h00FC: mem_rdata_pre = SONG_END;

      //----------------------------------------------------------------
      // Song 1
      //----------------------------------------------------------------

      32'h0200: mem_rdata_pre = NOTE_B;
      32'h0204: mem_rdata_pre = REST;
      32'h0208: mem_rdata_pre = NOTE_B;
      32'h020C: mem_rdata_pre = REST;
      32'h0210: mem_rdata_pre = NOTE_B;
      32'h0214: mem_rdata_pre = REST;
      32'h0218: mem_rdata_pre = REST;
      32'h021C: mem_rdata_pre = REST;

      32'h0220: mem_rdata_pre = NOTE_B;
      32'h0224: mem_rdata_pre = REST;
      32'h0228: mem_rdata_pre = NOTE_B;
      32'h022C: mem_rdata_pre = REST;
      32'h0230: mem_rdata_pre = NOTE_B;
      32'h0234: mem_rdata_pre = REST;
      32'h0238: mem_rdata_pre = REST;
      32'h023C: mem_rdata_pre = REST;

      32'h0240: mem_rdata_pre = NOTE_B;
      32'h0244: mem_rdata_pre = REST;
      32'h0248: mem_rdata_pre = NOTE_D;
      32'h024C: mem_rdata_pre = REST;
      32'h0250: mem_rdata_pre = NOTE_G;
      32'h0254: mem_rdata_pre = REST;
      32'h0258: mem_rdata_pre = NOTE_A;
      32'h025C: mem_rdata_pre = REST;

      32'h0260: mem_rdata_pre = NOTE_B;
      32'h0264: mem_rdata_pre = NOTE_B;
      32'h0268: mem_rdata_pre = NOTE_B;
      32'h026C: mem_rdata_pre = NOTE_B;
      32'h0270: mem_rdata_pre = REST;
      32'h0274: mem_rdata_pre = REST;
      32'h0278: mem_rdata_pre = REST;
      32'h027C: mem_rdata_pre = REST;

      32'h0280: mem_rdata_pre = NOTE_C;
      32'h0284: mem_rdata_pre = REST;
      32'h0288: mem_rdata_pre = NOTE_C;
      32'h028C: mem_rdata_pre = REST;
      32'h0290: mem_rdata_pre = NOTE_C;
      32'h0294: mem_rdata_pre = REST;
      32'h0298: mem_rdata_pre = NOTE_C;
      32'h029C: mem_rdata_pre = REST;

      32'h02A0: mem_rdata_pre = NOTE_C;
      32'h02A4: mem_rdata_pre = REST;
      32'h02A8: mem_rdata_pre = NOTE_B;
      32'h02AC: mem_rdata_pre = REST;
      32'h02B0: mem_rdata_pre = NOTE_B;
      32'h02B4: mem_rdata_pre = REST;
      32'h02B8: mem_rdata_pre = NOTE_B;
      32'h02BC: mem_rdata_pre = REST;

      32'h02C0: mem_rdata_pre = NOTE_D;
      32'h02C4: mem_rdata_pre = REST;
      32'h02C8: mem_rdata_pre = NOTE_D;
      32'h02CC: mem_rdata_pre = REST;
      32'h02D0: mem_rdata_pre = NOTE_C;
      32'h02D4: mem_rdata_pre = REST;
      32'h02D8: mem_rdata_pre = NOTE_A;
      32'h02DC: mem_rdata_pre = REST;

      32'h02E0: mem_rdata_pre = NOTE_G;
      32'h02E4: mem_rdata_pre = NOTE_G;
      32'h02E8: mem_rdata_pre = NOTE_G;
      32'h02EC: mem_rdata_pre = NOTE_G;
      32'h02F0: mem_rdata_pre = REST;
      32'h02F4: mem_rdata_pre = REST;
      32'h02F8: mem_rdata_pre = REST;
      32'h02FC: mem_rdata_pre = SONG_END;

      //----------------------------------------------------------------
      // Song 2
      //----------------------------------------------------------------
      // OPTIONAL: Replace note values to make a new song!

      32'h0400: mem_rdata_pre = SONG_END;
      32'h0404: mem_rdata_pre = SONG_END;
      32'h0408: mem_rdata_pre = SONG_END;
      32'h040C: mem_rdata_pre = SONG_END;
      32'h0410: mem_rdata_pre = SONG_END;
      32'h0414: mem_rdata_pre = SONG_END;
      32'h0418: mem_rdata_pre = SONG_END;
      32'h041C: mem_rdata_pre = SONG_END;

      32'h0420: mem_rdata_pre = SONG_END;
      32'h0424: mem_rdata_pre = SONG_END;
      32'h0428: mem_rdata_pre = SONG_END;
      32'h042C: mem_rdata_pre = SONG_END;
      32'h0430: mem_rdata_pre = SONG_END;
      32'h0434: mem_rdata_pre = SONG_END;
      32'h0438: mem_rdata_pre = SONG_END;
      32'h043C: mem_rdata_pre = SONG_END;

      32'h0440: mem_rdata_pre = SONG_END;
      32'h0444: mem_rdata_pre = SONG_END;
      32'h0448: mem_rdata_pre = SONG_END;
      32'h044C: mem_rdata_pre = SONG_END;
      32'h0450: mem_rdata_pre = SONG_END;
      32'h0454: mem_rdata_pre = SONG_END;
      32'h0458: mem_rdata_pre = SONG_END;
      32'h045C: mem_rdata_pre = SONG_END;

      32'h0460: mem_rdata_pre = SONG_END;
      32'h0464: mem_rdata_pre = SONG_END;
      32'h0468: mem_rdata_pre = SONG_END;
      32'h046C: mem_rdata_pre = SONG_END;
      32'h0470: mem_rdata_pre = SONG_END;
      32'h0474: mem_rdata_pre = SONG_END;
      32'h0478: mem_rdata_pre = SONG_END;
      32'h047C: mem_rdata_pre = SONG_END;

      32'h0480: mem_rdata_pre = SONG_END;
      32'h0484: mem_rdata_pre = SONG_END;
      32'h0488: mem_rdata_pre = SONG_END;
      32'h048C: mem_rdata_pre = SONG_END;
      32'h0490: mem_rdata_pre = SONG_END;
      32'h0494: mem_rdata_pre = SONG_END;
      32'h0498: mem_rdata_pre = SONG_END;
      32'h049C: mem_rdata_pre = SONG_END;

      32'h04A0: mem_rdata_pre = SONG_END;
      32'h04A4: mem_rdata_pre = SONG_END;
      32'h04A8: mem_rdata_pre = SONG_END;
      32'h04AC: mem_rdata_pre = SONG_END;
      32'h04B0: mem_rdata_pre = SONG_END;
      32'h04B4: mem_rdata_pre = SONG_END;
      32'h04B8: mem_rdata_pre = SONG_END;
      32'h04BC: mem_rdata_pre = SONG_END;

      32'h04C0: mem_rdata_pre = SONG_END;
      32'h04C4: mem_rdata_pre = SONG_END;
      32'h04C8: mem_rdata_pre = SONG_END;
      32'h04CC: mem_rdata_pre = SONG_END;
      32'h04D0: mem_rdata_pre = SONG_END;
      32'h04D4: mem_rdata_pre = SONG_END;
      32'h04D8: mem_rdata_pre = SONG_END;
      32'h04DC: mem_rdata_pre = SONG_END;

      32'h04E0: mem_rdata_pre = SONG_END;
      32'h04E4: mem_rdata_pre = SONG_END;
      32'h04E8: mem_rdata_pre = SONG_END;
      32'h04EC: mem_rdata_pre = SONG_END;
      32'h04F0: mem_rdata_pre = SONG_END;
      32'h04F4: mem_rdata_pre = SONG_END;
      32'h04F8: mem_rdata_pre = SONG_END;
      32'h04FC: mem_rdata_pre = SONG_END;

      //----------------------------------------------------------------
      // Song 3
      //----------------------------------------------------------------

      32'h0600: mem_rdata_pre = NOTE_C;
      32'h0604: mem_rdata_pre = NOTE_C;
      32'h0608: mem_rdata_pre = NOTE_C;
      32'h060C: mem_rdata_pre = NOTE_D;
      32'h0610: mem_rdata_pre = NOTE_E;
      32'h0614: mem_rdata_pre = NOTE_E;
      32'h0618: mem_rdata_pre = NOTE_E;
      32'h061C: mem_rdata_pre = NOTE_D;

      32'h0620: mem_rdata_pre = NOTE_C;
      32'h0624: mem_rdata_pre = REST;
      32'h0628: mem_rdata_pre = NOTE_A;
      32'h062C: mem_rdata_pre = REST;
      32'h0630: mem_rdata_pre = NOTE_A;
      32'h0634: mem_rdata_pre = REST;
      32'h0638: mem_rdata_pre = NOTE_G;
      32'h063C: mem_rdata_pre = REST;

      32'h0640: mem_rdata_pre = NOTE_D;
      32'h0644: mem_rdata_pre = NOTE_D;
      32'h0648: mem_rdata_pre = NOTE_D;
      32'h064C: mem_rdata_pre = NOTE_C;
      32'h0650: mem_rdata_pre = NOTE_B;
      32'h0654: mem_rdata_pre = NOTE_B;
      32'h0658: mem_rdata_pre = NOTE_C;
      32'h065C: mem_rdata_pre = NOTE_C;

      32'h0660: mem_rdata_pre = NOTE_D;
      32'h0664: mem_rdata_pre = NOTE_D;
      32'h0668: mem_rdata_pre = NOTE_D;
      32'h066C: mem_rdata_pre = NOTE_D;
      32'h0670: mem_rdata_pre = REST;
      32'h0674: mem_rdata_pre = REST;
      32'h0678: mem_rdata_pre = REST;
      32'h067C: mem_rdata_pre = REST;

      32'h0680: mem_rdata_pre = NOTE_C;
      32'h0684: mem_rdata_pre = NOTE_C;
      32'h0688: mem_rdata_pre = NOTE_C;
      32'h068C: mem_rdata_pre = NOTE_D;
      32'h0690: mem_rdata_pre = NOTE_E;
      32'h0694: mem_rdata_pre = NOTE_E;
      32'h0698: mem_rdata_pre = NOTE_E;
      32'h069C: mem_rdata_pre = NOTE_D;

      32'h06A0: mem_rdata_pre = NOTE_C;
      32'h06A4: mem_rdata_pre = REST;
      32'h06A8: mem_rdata_pre = NOTE_A;
      32'h06AC: mem_rdata_pre = REST;
      32'h06B0: mem_rdata_pre = NOTE_A;
      32'h06B4: mem_rdata_pre = REST;
      32'h06B8: mem_rdata_pre = NOTE_G;
      32'h06BC: mem_rdata_pre = REST;

      32'h06C0: mem_rdata_pre = NOTE_D;
      32'h06C4: mem_rdata_pre = NOTE_D;
      32'h06C8: mem_rdata_pre = NOTE_D;
      32'h06CC: mem_rdata_pre = NOTE_E;
      32'h06D0: mem_rdata_pre = NOTE_F;
      32'h06D4: mem_rdata_pre = NOTE_F;
      32'h06D8: mem_rdata_pre = NOTE_B;
      32'h06DC: mem_rdata_pre = NOTE_B;

      32'h06E0: mem_rdata_pre = NOTE_C;
      32'h06E4: mem_rdata_pre = NOTE_C;
      32'h06E8: mem_rdata_pre = NOTE_C;
      32'h06EC: mem_rdata_pre = NOTE_C;
      32'h06F0: mem_rdata_pre = REST;
      32'h06F4: mem_rdata_pre = REST;
      32'h06F8: mem_rdata_pre = REST;
      32'h06FC: mem_rdata_pre = REST;

      32'h0700: mem_rdata_pre = NOTE_E;
      32'h0704: mem_rdata_pre = NOTE_E;
      32'h0708: mem_rdata_pre = REST;
      32'h070C: mem_rdata_pre = NOTE_E;
      32'h0710: mem_rdata_pre = NOTE_D;
      32'h0714: mem_rdata_pre = REST;
      32'h0718: mem_rdata_pre = NOTE_D;
      32'h071C: mem_rdata_pre = REST;

      32'h0720: mem_rdata_pre = NOTE_C;
      32'h0724: mem_rdata_pre = NOTE_C;
      32'h0728: mem_rdata_pre = REST;
      32'h072C: mem_rdata_pre = NOTE_C;
      32'h0730: mem_rdata_pre = NOTE_B;
      32'h0734: mem_rdata_pre = REST;
      32'h0738: mem_rdata_pre = NOTE_B;
      32'h073C: mem_rdata_pre = REST;

      32'h0740: mem_rdata_pre = NOTE_A;
      32'h0744: mem_rdata_pre = NOTE_A;
      32'h0748: mem_rdata_pre = REST;
      32'h074C: mem_rdata_pre = NOTE_A;
      32'h0750: mem_rdata_pre = NOTE_G;
      32'h0754: mem_rdata_pre = REST;
      32'h0758: mem_rdata_pre = NOTE_C;
      32'h075C: mem_rdata_pre = REST;

      32'h0760: mem_rdata_pre = NOTE_D;
      32'h0764: mem_rdata_pre = NOTE_D;
      32'h0768: mem_rdata_pre = NOTE_D;
      32'h076C: mem_rdata_pre = NOTE_D;
      32'h0770: mem_rdata_pre = REST;
      32'h0774: mem_rdata_pre = REST;
      32'h0778: mem_rdata_pre = REST;
      32'h077C: mem_rdata_pre = REST;

      32'h0780: mem_rdata_pre = NOTE_C;
      32'h0784: mem_rdata_pre = NOTE_C;
      32'h0788: mem_rdata_pre = NOTE_C;
      32'h078C: mem_rdata_pre = NOTE_D;
      32'h0790: mem_rdata_pre = NOTE_E;
      32'h0794: mem_rdata_pre = NOTE_E;
      32'h0798: mem_rdata_pre = NOTE_E;
      32'h079C: mem_rdata_pre = NOTE_D;

      32'h07A0: mem_rdata_pre = NOTE_C;
      32'h07A4: mem_rdata_pre = REST;
      32'h07A8: mem_rdata_pre = NOTE_A;
      32'h07AC: mem_rdata_pre = REST;
      32'h07B0: mem_rdata_pre = NOTE_A;
      32'h07B4: mem_rdata_pre = REST;
      32'h07B8: mem_rdata_pre = NOTE_G;
      32'h07BC: mem_rdata_pre = REST;

      32'h07C0: mem_rdata_pre = NOTE_D;
      32'h07C4: mem_rdata_pre = NOTE_D;
      32'h07C8: mem_rdata_pre = NOTE_D;
      32'h07CC: mem_rdata_pre = NOTE_E;
      32'h07D0: mem_rdata_pre = NOTE_F;
      32'h07D4: mem_rdata_pre = NOTE_F;
      32'h07D8: mem_rdata_pre = NOTE_B;
      32'h07DC: mem_rdata_pre = NOTE_B;

      32'h07E0: mem_rdata_pre = NOTE_C;
      32'h07E4: mem_rdata_pre = NOTE_C;
      32'h07E8: mem_rdata_pre = NOTE_C;
      32'h07EC: mem_rdata_pre = NOTE_C;
      32'h07F0: mem_rdata_pre = REST;
      32'h07F4: mem_rdata_pre = REST;
      32'h07F8: mem_rdata_pre = REST;
      32'h07FC: mem_rdata_pre = SONG_END;

      default:  mem_rdata_pre = 'x;
    endcase

  end

  assign mem_rdata = ( mem_val ) ? mem_rdata_pre : 32'b0;

endmodule

`endif /* MUSIC_ROM_2KB_RTL_V */

