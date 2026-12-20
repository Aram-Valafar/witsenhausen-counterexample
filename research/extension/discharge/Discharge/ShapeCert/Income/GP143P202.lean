import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7ee7a7b97a7627a6e97a6517a59d7a4ca7a3df7a2de7a1c67a09c79f6,
        0x479e1d79cc979b6b79a077989b7972b795b779440792c87915078fd878e5f78c,
        0xe978b7678a04788967872a785c17845d782fc7819f7804777ef177da177c5477,
        0xb0b779c7778877774b77612774df773af772837715a7703676f1676df976ce07,
        0x6bca76ab8769aa7689f7679876693765927649476399762a2761ad760bb75fcc,
        0x75ee075df675d0f75c2b75b4a75a6b7598f758b4757dd7570875635755647549,
        0x6753c9752ff7523775171750ad74feb74f2b74e6d74db174cf674c3e74b8774a,
        0xd274a1e7496d748bd7480e74761746b67460c74564744bd7441874374742d274,
        0x23174191740f37405673fba73f2073e8773def73d5873cc373c2f73b9c73b0a7,
        0x3a79739e97395b738cd73841737b67372b736a27361a735937350c7348773403,
        0x73380732fd7327c731fb7317b730fc7307e7300172f8572f0a72e8f72e1572d9,
        0xc72d2472cad72c3672bc072b4b72ad772a63729f07297e7290d7289c7282c727,
        0xbd7274e726e072673726067259a7252e724c47245a723f0723877231f722b772,
        0x250721ea721847211e720ba7205571ff271f8f71f2c71eca71e6971e0871da77,
        0x1d4771ce871c8971c2b71bcd71b6f71b1271ab671a5a719ff719a471949718ef,
        0x718957183c717e37178b71733716dc716857162e715d8715837152d714d87148,
        0x471430713dc7138971336712e47129271240711ef7119e7114d710fd710ad710,
        0x5e7100f70fc070f7270f2470ed670e8970e3c70def70da370d5770d0b70cc070,
        0xc7570c2a70be070b9670b4c70b0370aba70a7170a28709e070999709517090a7,
        0x08c37087c70836707f0707aa7076570720706db70696706527060e705ca70586,
        0x7054370500704bd7047b70439703f7703b57037470333702f2702b1702717023,
        0x1701f1701b17017270132700f3700b570076700386fffa6ffbc6ff7f6ff426ff,
        0x056fec86fe8b6fe4f6fe136fdd76fd9b6fd606fd246fce96fcae6fc746fc396f,
        0xbff6fbc56fb8b6fb526fb186fadf6faa66fa6d6fa356f9fd6f9c46f98c6f9556,
        0xf91d6f8e66f8af6f8786f8416f80a6f7d46f79d6f7676f7326f6fc6f6c66f691,
        0x6f65c6f6276f5f26f5be6f5896f5556f5216f4ed6f4b96f4866f4526f41f6f3e,
        0xc6f3b96f3866f3546f3226f2ef6f2bd6f28b6f25a6f2286f1f76f1c66f1946f1,
        0x646f1336f1026f0d26f0a16f0716f0416f0126efe26efb26ef836ef546ef256e,
        0xef66eec76ee986ee6a6ee3c6ee0d6eddf6edb26ed846ed566ed296ecfb6ecce6,
        0xeca16ec746ec476ec1b6ebee6ebc26eb966eb6a6eb3e6eb126eae66eabb6ea8f,
        0x6ea646ea396ea0e6e9e36e9b86e98d6e9636e9396e90e6e8e46e8ba6e8906e86,
        0x76e83d6e8136e7ea6e7c16e7986e76f6e7466e71d6e6f46e6cc6e6a36e67b6e6,
        0x536e62b6e6036e5db6e5b46e58c6e5646e53d6e5166e4ef6e4c86e4a16e47a6e,
        0x4536e42d6e4066e3e06e3ba6e3946e36e6e3486e3226e2fc6e2d76e2b16e28c6,
        0xe2676e2426e21d6e1f86e1d36e1ae6e1896e1656e1416e11c6e0f86e0d46e0b0,
        0x6e08c6e0686e0456e0216dffd6dfda6dfb76df946df706df4d6df2b6df086dee,
        0x56dec26dea06de7e6de5b6de396de176ddf56ddd36ddb16dd8f6dd6e6dd4c6dd,
        0x2b6dd096dce86dcc76dca66dc856dc646dc436dc226dc026dbe16dbc16dba06d,
        0xb806db606db406db206db006dae06dac06daa16da816da626da426da236da046,
        0xd9e56d9c56d9a76d9886d9696d94a6d92b6d90d6d8ee6d8d06d8b26d8946d875,
        0x6d8576d8396d81c6d7fe6d7e06d7c26d7a56d7876d76a6d74d6d7306d7126d6f,
        0x56d6d86d6bb6d69f6d6826d6656d6496d62c6d6106d5f36d5d76d5bb6d59f6d5,
        0x836d5676d54b6d52f6d5136d4f86d4dc6d4c06d4a56d48a6d46e6d4536d4386d,
        0x41d6d4026d3e76d3cc6d3b16d3976d37c6d3626d3476d32d6d3126d2f86d2de6,
        0xd2c46d2aa6d2906d2766d25c6d2426d2296d20f6d1f56d1dc6d1c36d1a96d190,
        0x6d1776d15e6d1456d12c6d1136d0fa6d0e16d0c86d0b06d0976d07f6d0666d04,
        0xe6d0366d01d6d0056cfed6cfd56cfbd6cfa56cf8d6cf766cf5e6cf466cf2f6cf,
        0x176cf006cee86ced16ceba6cea36ce8c6ce756ce5e6ce476ce306ce196ce026c,
        0xdec6cdd56cdbf6cda86cd926cd7c6cd656cd4f6cd396cd236cd0d6ccf76cce16,
        0xcccb6ccb66cca06cc8a6cc756cc5f6cc4a6cc346cc1f6cc0a6cbf56cbdf6cbca,
        0x6cbb56cba06cb8b6cb776cb626cb4d6cb396cb246cb0f6cafb6cae76cad26cab,
        0xe6caaa6ca966ca816ca6d6ca596ca466ca326ca1e6ca0a6c9f66c9e36c9cf6c9,
        0xbc6c9a86c9956c9826c96e6c95b6c9486c9356c9226c90f6c8fc6c8e96c8d66c,
        0x8c36c8b16c89e6c88c6c8796c8676c8546c8426c8306c81d6c80b6c7f96c7e76,
        0xc7d56c7c36c7b16c79f6c78e6c77c6c76a6c7596c7476c7356c7246c7136c701,
        0x6c6f06c6df6c6ce6c6bd6c6ac6c69b6c68a6c6796c6686c6576c6466c6366c62,
        0x56c6156c6046c5f46c5e36c5d36c5c36c5b26c5a26c5926c5826c5726c5626c5,
        0x526c5426c5336c5236c5136c5046c4f46c4e56c4d56c4c66c4b66c4a76c4986c,
        0x4896c4796c46a6c45b6c44c6c43d6c42f6c4206c4116c4026c3f46c3e56c3d66,
        0xc3c86c3ba6c3ab6c39d6c38f6c3806c3726c3646c3566c3486c33a6c32c6c31e,
        0x6c3106c3036c2f56c2e76c2da6c2cc6c2bf6c2b16c2a46c2966c2896c27c6c26,
        0xf6c2626c2556c2486c23b6c22e6c2216c2146c2076c1fa6c1ee6c1e16c1d56c1,
        0xc86c1bc6c1af6c1a36c1976c18a6c17e6c1726c1666c15a6c14e6c1426c1366c,
        0x12a6c11f6c1136c1076c0fc6c0f06c0e56c0d96c0ce6c0c26c0b76c0ac6c0a06,
        0xc0956c08a6c07f6c0746c0696c05e6c0536c0496c03e6c0336c0296c01e6c014,
        0x6c0096bfff6bff46bfea6bfe06bfd56bfcb6bfc16bfb76bfad6bfa36bf996bf8,
        0xf6bf856bf7c6bf726bf686bf5f6bf556bf4c6bf426bf396bf2f6bf266bf1d6bf,
        0x146bf0b6bf016bef86beef6bee66bede6bed56becc6bec36bebb6beb26bea96b,
        0xea16be986be906be886be7f6be776be6f6be676be5e6be566be4e6be466be3f6,
        0xbe376be2f6be276be1f6be186be106be096be016bdfa6bdf26bdeb6bde46bddd,
        0x6bdd56bdce6bdc76bdc06bdb96bdb26bdab6bda56bd9e6bd976bd916bd8a6bd8,
        0x36bd7d6bd766bd706bd6a6bd636bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2d6bd286bd226bd1c6bd176bd116bd0c6bd066bd016bcfc6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6a6bc676bc646bc606bc5d6bc5a6bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f77a7d47a78e7a7257a69d7a5f67a5327a4547a35d7a2517a13079fff79eb,
        0xf79d7179c1879ab77994f797e17966f794f9793817920a7909278f1978da278c,
        0x2e78abb7894b787de786747850d783ab7824c780f177f9a77e4777cf977bae77,
        0xa6877926777e7776ad775777744677317771ed770c776fa576e8676d6b76c547,
        0x6b4076a30769247681a767147661276512764167631c76226761337604275f55,
        0x75e6a75d8275c9d75bba75ada759fc7592175848757727569e755cc754fc7542,
        0xf753647529b751d47510f7504c74f8b74ecc74e0e74d5374c9a74be274b2c74a,
        0x78749c57491474865747b77470b74661745b8745107446a743c6743237428174,
        0x1e174142740a47400873f6d73ed373e3b73da373d0d73c7973be573b5273ac17,
        0x3a31739a27391473887737fb73770736e77365e735d67354f734ca73445733c1,
        0x7333e732bc7323b731bb7313c730bd7304072fc372f4772ecc72e5272dd972d6,
        0x072ce872c7172bfb72b8572b1172a9d72a2a729b772945728d472864727f4727,
        0x8572717726a97263c725d072564724f97248e72425723bb72353722eb7228472,
        0x21d721b772151720ec720877202371fc071f5d71efb71e9971e3871dd771d777,
        0x1d1771cb871c5a71bfc71b9e71b4171ae471a8871a2c719d1719767191c718c2,
        0x7186971810717b77175f71708716b07165a71603715ad7155871503714ae7145,
        0xa71406713b3713607130d712bb7126971217711c67117571125710d571085710,
        0x3670fe770f9970f4a70efd70eaf70e6270e1570dc970d7d70d3170ce570c9a70,
        0xc4f70c0570bbb70b7170b2770ade70a9570a4d70a04709bc709757092d708e67,
        0x08a07085970813707cd7078770742706fd706b87067470630705ec705a870565,
        0x70521704df7049c7045a70418703d6703947035370312702d170291702517021,
        0x1701d1701917015270113700d47009670057700196ffdb6ff9e6ff606ff236fe,
        0xe66fea96fe6d6fe316fdf56fdb96fd7d6fd426fd076fccc6fc916fc566fc1c6f,
        0xbe26fba86fb6f6fb356fafc6fac36fa8a6fa516fa196f9e06f9a86f9716f9396,
        0xf9016f8ca6f8936f85c6f8256f7ef6f7b96f7826f74c6f7176f6e16f6ac6f676,
        0x6f6416f60c6f5d86f5a36f56f6f53b6f5076f4d36f49f6f46c6f4396f4056f3d,
        0x36f3a06f36d6f33b6f3086f2d66f2a46f2736f2416f20f6f1de6f1ad6f17c6f1,
        0x4b6f11a6f0ea6f0ba6f0896f0596f0296effa6efca6ef9b6ef6b6ef3c6ef0d6e,
        0xede6eeb06ee816ee536ee256edf66edc86ed9b6ed6d6ed3f6ed126ece56ecb86,
        0xec8b6ec5e6ec316ec056ebd86ebac6eb806eb546eb286eafc6ead06eaa56ea7a,
        0x6ea4e6ea236e9f86e9cd6e9a36e9786e94e6e9236e8f96e8cf6e8a56e87b6e85,
        0x26e8286e7ff6e7d56e7ac6e7836e75a6e7316e7096e6e06e6b86e68f6e6676e6,
        0x3f6e6176e5ef6e5c76e5a06e5786e5516e5296e5026e4db6e4b46e48d6e4676e,
        0x4406e41a6e3f36e3cd6e3a76e3816e35b6e3356e30f6e2ea6e2c46e29f6e2796,
        0xe2546e22f6e20a6e1e56e1c06e19c6e1776e1536e12e6e10a6e0e66e0c26e09e,
        0x6e07a6e0566e0336e00f6dfec6dfc86dfa56df826df5f6df3c6df196def66ded,
        0x46deb16de8f6de6c6de4a6de286de066dde46ddc26dda06dd7f6dd5d6dd3b6dd,
        0x1a6dcf96dcd76dcb66dc956dc746dc536dc336dc126dbf16dbd16dbb16db906d,
        0xb706db506db306db106daf06dad06dab06da916da716da526da336da136d9f46,
        0xd9d56d9b66d9976d9786d9596d93b6d91c6d8fe6d8df6d8c16d8a36d8856d866,
        0x6d8486d82b6d80d6d7ef6d7d16d7b46d7966d7796d75b6d73e6d7216d7046d6e,
        0x76d6ca6d6ad6d6906d6746d6576d63a6d61e6d6016d5e56d5c96d5ad6d5916d5,
        0x756d5596d53d6d5216d5056d4ea6d4ce6d4b36d4976d47c6d4616d4466d42a6d,
        0x40f6d3f46d3da6d3bf6d3a46d3896d36f6d3546d33a6d31f6d3056d2eb6d2d16,
        0xd2b76d29d6d2836d2696d24f6d2356d21c6d2026d1e96d1cf6d1b66d19d6d183,
        0x6d16a6d1516d1386d11f6d1066d0ed6d0d56d0bc6d0a36d08b6d0726d05a6d04,
        0x26d0296d0116cff96cfe16cfc96cfb16cf996cf826cf6a6cf526cf3b6cf236cf,
        0x0c6cef46cedd6cec66ceae6ce976ce806ce696ce526ce3b6ce256ce0e6cdf76c,
        0xde16cdca6cdb46cd9d6cd876cd706cd5a6cd446cd2e6cd186cd026ccec6ccd66,
        0xccc06ccab6cc956cc7f6cc6a6cc546cc3f6cc2a6cc146cbff6cbea6cbd56cbc0,
        0x6cbab6cb966cb816cb6c6cb586cb436cb2e6cb1a6cb056caf16cadc6cac86cab,
        0x46caa06ca8c6ca776ca636ca506ca3c6ca286ca146ca006c9ed6c9d96c9c66c9,
        0xb26c99f6c98b6c9786c9656c9526c93e6c92b6c9186c9056c8f26c8e06c8cd6c,
        0x8ba6c8a76c8956c8826c8706c85d6c84b6c8396c8266c8146c8026c7f06c7de6,
        0xc7cc6c7ba6c7a86c7966c7856c7736c7616c7506c73e6c72d6c71b6c70a6c6f9,
        0x6c6e76c6d66c6c56c6b46c6a36c6926c6816c6706c6606c64f6c63e6c62d6c61,
        0xd6c60c6c5fc6c5eb6c5db6c5cb6c5bb6c5aa6c59a6c58a6c57a6c56a6c55a6c5,
        0x4a6c53b6c52b6c51b6c50b6c4fc6c4ec6c4dd6c4cd6c4be6c4af6c49f6c4906c,
        0x4816c4726c4636c4546c4456c4366c4276c4186c40a6c3fb6c3ec6c3de6c3cf6,
        0xc3c16c3b26c3a46c3966c3876c3796c36b6c35d6c34f6c3416c3336c3256c317,
        0x6c3096c2fc6c2ee6c2e06c2d36c2c56c2b86c2aa6c29d6c2906c2836c2756c26,
        0x86c25b6c24e6c2416c2346c2276c21a6c20e6c2016c1f46c1e86c1db6c1ce6c1,
        0xc26c1b66c1a96c19d6c1916c1846c1786c16c6c1606c1546c1486c13c6c1306c,
        0x1246c1196c10d6c1016c0f66c0ea6c0df6c0d36c0c86c0bd6c0b16c0a66c09b6,
        0xc0906c0856c07a6c06f6c0646c0596c04e6c0436c0396c02e6c0236c0196c00e,
        0x6c0046bff96bfef6bfe56bfda6bfd06bfc66bfbc6bfb26bfa86bf9e6bf946bf8,
        0xa6bf816bf776bf6d6bf636bf5a6bf506bf476bf3d6bf346bf2b6bf216bf186bf,
        0x0f6bf066befd6bef46beeb6bee26bed96bed06bec86bebf6beb66beae6bea56b,
        0xe9d6be946be8c6be836be7b6be736be6b6be636be5a6be526be4a6be426be3b6,
        0xbe336be2b6be236be1c6be146be0c6be056bdfd6bdf66bdef6bde76bde06bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda16bd9b6bd946bd8d6bd876bd8,
        0x06bd7a6bd736bd6d6bd676bd606bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2a6bd256bd1f6bd196bd146bd0e6bd096bd046bcfe6bcf96bcf46bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd16bccc6bcc76bcc26bcbe6bcb96bcb46bcb06,
        0xbcac6bca76bca36bc9f6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 202

private def matrix : ℕ → ℕ → ℕ
    | 0, 0 => eval% (column (codes grid (probes heights) 0 0) - 1)
    | 1, 0 => eval% (column (codes grid (probes heights) 1 0) - 1)
    | 1, 1 => eval% (column (codes grid (probes heights) 1 1) - 1)
    | 2, 0 => eval% (column (codes grid (probes heights) 2 0) - 1)
    | 2, 1 => eval% (column (codes grid (probes heights) 2 1) - 1)
    | 2, 2 => eval% (column (codes grid (probes heights) 2 2) - 1)
    | 3, 0 => eval% (column (codes grid (probes heights) 3 0) - 1)
    | 3, 1 => eval% (column (codes grid (probes heights) 3 1) - 1)
    | 3, 2 => eval% (column (codes grid (probes heights) 3 2) - 1)
    | 3, 3 => eval% (column (codes grid (probes heights) 3 3) - 1)
    | 4, 0 => eval% (column (codes grid (probes heights) 4 0) - 1)
    | 4, 1 => eval% (column (codes grid (probes heights) 4 1) - 1)
    | 4, 2 => eval% (column (codes grid (probes heights) 4 2) - 1)
    | 4, 3 => eval% (column (codes grid (probes heights) 4 3) - 1)
    | 4, 4 => eval% (column (codes grid (probes heights) 4 4) - 1)
    | 5, 0 => eval% (column (codes grid (probes heights) 5 0) - 1)
    | 5, 1 => eval% (column (codes grid (probes heights) 5 1) - 1)
    | 5, 2 => eval% (column (codes grid (probes heights) 5 2) - 1)
    | 5, 3 => eval% (column (codes grid (probes heights) 5 3) - 1)
    | 5, 4 => eval% (column (codes grid (probes heights) 5 4) - 1)
    | 5, 5 => eval% (column (codes grid (probes heights) 5 5) - 1)
    | _, _ => 0

private def raw := totalPlane (fun i => variance grid i (probes middles i)) 10 0

private def speedTable : Plane := ⟨
    ⟨eval% raw.c.a,eval% raw.c.b,eval% raw.c.c,eval% raw.c.d⟩,
    ⟨eval% raw.x.a,eval% raw.x.b,eval% raw.x.c,eval% raw.x.d⟩,
    ⟨eval% raw.y.a,eval% raw.y.b,eval% raw.y.c,eval% raw.y.d⟩⟩

def ledger : Ledger := ⟨matrix,speedTable⟩

private theorem heights_ok :
        checkHeight grid (reachTick 143 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 202 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 202 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 202 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 202 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 202 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 202 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P202
