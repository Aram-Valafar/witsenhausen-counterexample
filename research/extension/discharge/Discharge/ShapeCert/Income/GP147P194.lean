import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787fc787ee787d8787b9787917876278729786e9786a178651785f97859,
        0xb78535784c878455783dd7835e782da78250781c27812f7809877ffd77f5d77e,
        0xba77e1577d6c77cc077c1277b6177aaf779fa779447788d777d47771a7765f77,
        0x5a3774e77742a7736d772af771f1771347707676fb876efa76e3d76d8076cc37,
        0x6c0776b4c76a91769d77691d76864767ac766f57663e76589764d4764207636d,
        0x762bb7620a7615a760ab75ffd75f5075ea475df975d4f75ca675bfe75b5875ab,
        0x275a0d75969758c77582575785756e575647755a97550d75471753d77533d752,
        0xa57520e75177750e27504d74fba74f2874e9674e0574d7674ce774c5974bcd74,
        0xb4174ab674a2b749a27491a748927480c74786747017467d745fa74578744f67,
        0x4475743f574376742f87427a741fd74181741067408c7401273f9973f2173ea9,
        0x73e3273dbc73d4773cd273c5e73beb73b7873b0673a9473a24739b473944738d,
        0x673867737fa7378d73721736b57364a735e0735767350d734a47343c733d4733,
        0x6d73307732a17323c731d7731737310f730ac7304972fe772f8572f2472ec472,
        0xe6472e0472da572d4672ce872c8a72c2d72bd172b7472b1972abd72a6272a087,
        0x29ae72954728fb728a37284a727f37279b72744726ee7269872642725ed72598,
        0x72543724ef7249b72448723f5723a372350722ff722ad7225c7220b721bb7216,
        0xb7211c720cc7207e7202f71fe171f9371f4671ef871eac71e5f71e1371dc771d,
        0x7c71d3171ce671c9b71c5171c0771bbe71b7471b2b71ae371a9a71a5271a0b71,
        0x9c37197c71935718ef718a8718627181d717d7717927174d71709716c5716817,
        0x163d715f9715b67157371531714ee714ac7146a71429713e7713a67136571325,
        0x712e4712a47126471225711e5711a67116771128710ea710ac7106e7103070ff,
        0x370fb570f7870f3c70eff70ec370e8670e4b70e0f70dd370d9870d5d70d2270c,
        0xe870cad70c7370c3970bff70bc670b8c70b5370b1a70ae170aa970a7070a3870,
        0xa00709c9709917095a70922708eb708b57087e7084870811707db707a5707707,
        0x073a70705706d07069b7066670631705fd705c970595705617052d704f9704c6,
        0x70493704607042d703fa703c8703957036370331702ff702ce7029c7026b7023,
        0x970208701d7701a7701767014670115700e5700b57008570056700266fff76ff,
        0xc86ff996ff6a6ff3b6ff0c6fede6feaf6fe816fe536fe256fdf86fdca6fd9d6f,
        0xd6f6fd426fd156fce86fcbb6fc8f6fc626fc366fc0a6fbde6fbb26fb866fb5a6,
        0xfb2f6fb036fad86faad6fa826fa576fa2c6fa026f9d76f9ad6f9826f9586f92e,
        0x6f9046f8db6f8b16f8886f85e6f8356f80c6f7e36f7ba6f7916f7696f7406f71,
        0x86f6ef6f6c76f69f6f6776f64f6f6286f6006f5d96f5b16f58a6f5636f53c6f5,
        0x156f4ee6f4c86f4a16f47b6f4546f42e6f4086f3e26f3bc6f3976f3716f34b6f,
        0x3266f3006f2db6f2b66f2916f26c6f2476f2236f1fe6f1da6f1b56f1916f16d6,
        0xf1496f1256f1016f0dd6f0b96f0966f0726f04f6f02c6f0086efe56efc26ef9f,
        0x6ef7d6ef5a6ef376ef156eef26eed06eeae6ee8c6ee6a6ee486ee266ee046ede,
        0x36edc16eda06ed7e6ed5d6ed3c6ed1b6ecfa6ecd96ecb86ec976ec776ec566ec,
        0x366ec156ebf56ebd56ebb56eb956eb756eb556eb356eb166eaf66ead76eab76e,
        0xa986ea796ea5a6ea3b6ea1c6e9fd6e9de6e9bf6e9a16e9826e9646e9456e9276,
        0xe9096e8eb6e8cd6e8af6e8916e8736e8556e8386e81a6e7fd6e7df6e7c26e7a5,
        0x6e7886e76b6e74e6e7316e7146e6f76e6da6e6be6e6a16e6856e6696e64c6e63,
        0x06e6146e5f86e5dc6e5c06e5a46e5886e56d6e5516e5366e51a6e4ff6e4e46e4,
        0xc86e4ad6e4926e4776e45c6e4416e4276e40c6e3f16e3d76e3bc6e3a26e3876e,
        0x36d6e3536e3396e31f6e3056e2eb6e2d16e2b76e29e6e2846e26a6e2516e2376,
        0xe21e6e2056e1ec6e1d26e1b96e1a06e1876e16f6e1566e13d6e1246e10c6e0f3,
        0x6e0db6e0c26e0aa6e0926e07a6e0616e0496e0316e01a6e0026dfea6dfd26dfb,
        0xa6dfa36df8b6df746df5c6df456df2e6df176df006dee86ded16debb6dea46de,
        0x8d6de766de5f6de496de326de1c6de056ddef6ddd96ddc26ddac6dd966dd806d,
        0xd6a6dd546dd3e6dd286dd136dcfd6dce76dcd26dcbc6dca76dc926dc7c6dc676,
        0xdc526dc3d6dc286dc136dbfe6dbe96dbd46dbbf6dbaa6db966db816db6d6db58,
        0x6db446db2f6db1b6db076daf36dadf6dacb6dab76daa36da8f6da7b6da676da5,
        0x36da406da2c6da196da056d9f26d9de6d9cb6d9b86d9a56d9926d97f6d96c6d9,
        0x596d9466d9336d9206d90d6d8fb6d8e86d8d66d8c36d8b16d89e6d88c6d87a6d,
        0x8676d8556d8436d8316d81f6d80d6d7fb6d7e96d7d86d7c66d7b46d7a36d7916,
        0xd7806d76e6d75d6d74c6d73a6d7296d7186d7076d6f66d6e56d6d46d6c36d6b2,
        0x6d6a16d6916d6806d66f6d65f6d64e6d63e6d62d6d61d6d60d6d5fc6d5ec6d5d,
        0xc6d5cc6d5bc6d5ac6d59c6d58c6d57c6d56d6d55d6d54d6d53e6d52e6d51f6d5,
        0x0f6d5006d4f06d4e16d4d26d4c36d4b46d4a56d4966d4876d4786d4696d45a6d,
        0x44b6d43c6d42e6d41f6d4116d4026d3f46d3e56d3d76d3c96d3ba6d3ac6d39e6,
        0xd3906d3826d3746d3666d3586d34a6d33d6d32f6d3216d3146d3066d2f86d2eb,
        0x6d2de6d2d06d2c36d2b66d2a86d29b6d28e6d2816d2746d2676d25a6d24d6d24,
        0x16d2346d2276d21a6d20e6d2016d1f56d1e86d1dc6d1d06d1c36d1b76d1ab6d1,
        0x9f6d1936d1866d17a6d16f6d1636d1576d14b6d13f6d1346d1286d11c6d1116d,
        0x1056d0fa6d0ee6d0e36d0d86d0cd6d0c16d0b66d0ab6d0a06d0956d08a6d07f6,
        0xd0746d06a6d05f6d0546d04a6d03f6d0346d02a6d0206d0156d00b6d0006cff6,
        0x6cfec6cfe26cfd86cfce6cfc46cfba6cfb06cfa66cf9c6cf936cf896cf7f6cf7,
        0x66cf6c6cf636cf596cf506cf466cf3d6cf346cf2b6cf226cf196cf106cf076ce,
        0xfe6cef56ceec6cee36ceda6ced26cec96cec06ceb86ceaf6cea76ce9f6ce966c,
        0xe8e6ce866ce7e6ce756ce6d6ce656ce5d6ce556ce4d6ce466ce3e6ce366ce2e6,
        0xce276ce1f6ce186ce106ce096ce016cdfa6cdf36cdec6cde46cddd6cdd66cdcf,
        0x6cdc86cdc16cdba6cdb46cdad6cda66cd9f6cd996cd926cd8c6cd856cd7f6cd7,
        0x96cd726cd6c6cd666cd606cd5a6cd536cd4d6cd486cd426cd3c6cd366cd306cd,
        0x2b6cd256cd1f6cd1a6cd146cd0f6cd0a6cd046ccff6ccfa6ccf56ccef6ccea6c,
        0xce56cce06ccdb6ccd76ccd26cccd6ccc86ccc46ccbf6ccbb6ccb66ccb26ccad6,
        0xcca96cca56cca06cc9c6cc986cc946cc906cc8c6cc886cc846cc816cc7d6cc79,
        0x6cc756cc726cc6e6cc6b6cc676cc646cc616cc5e6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc456cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2e6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fe787f5787e3787c8787a57877a7874578709786c57867978625785ca7856,
        0x8784ff7848f784197839d7831c782957820978178780e37804a77fad77f0b77e,
        0x6777dc077d1677c6877bb977b0777a547799f778e87783077776776bc7760177,
        0x54577488773cb7730d7725077192770d47701676f5976e9b76dde76d2176c657,
        0x6ba976aee76a3376979768c0768087675076699765e37652e7647a763c676314,
        0x76262761b2761027605475fa675efa75e4e75da475cfa75c5275bab75b0475a5,
        0xf759bb7591875876757d57573575696755f87555b754bf754247538a752f1752,
        0x59751c27512c750977500374f7074ede74e4d74dbd74d2e74ca074c1374b8674,
        0xafb74a70749e77495e748d67484f747c974743746bf7463b745b974537744b57,
        0x4435743b674337742b97423c741bf74144740c97404f73fd573f5d73ee573e6d,
        0x73df773d8173d0c73c9873c2473bb173b3f73acd73a5c739ec7397c7390d7389,
        0xe73831737c373757736eb7368073615735ab73541734d87347073408733a1733,
        0x3a732d47326e73209731a573141730dd7307a7301872fb672f5572ef472e9372,
        0xe3472dd472d7572d1772cb972c5c72bff72ba272b4672aeb72a9072a35729db7,
        0x298172928728cf728767281e727c77277072719726c37266d72617725c27256d,
        0x72519724c5724727241f723cc7237972327722d67228572234721e3721937214,
        0x3720f4720a5720567200871fba71f6c71f1f71ed271e8571e3971ded71da171d,
        0x5671d0b71cc071c7671c2c71be271b9971b5071b0771abf71a7671a2e719e771,
        0x9a07195971912718cc7188571840717fa717b5717707172b716e7716a37165f7,
        0x161b715d871595715527150f714cd7148b7144971408713c7713867134571304,
        0x712c4712847124471205711c6711877114871109710cb7108d7104f7101170fd,
        0x470f9770f5a70f1d70ee170ea470e6870e2d70df170db670d7b70d4070d0570c,
        0xca70c9070c5670c1c70be270ba970b7070b3770afe70ac570a8d70a5470a1c70,
        0x9e4709ad709757093e70907708d070899708637082c707f6707c07078a707557,
        0x071f706ea706b5706807064c70617705e3705af7057b7054770513704e0704ac,
        0x704797044670414703e1703ae7037c7034a70318702e6702b570283702527022,
        0x1701f0701bf7018e7015e7012d700fd700cd7009d7006e7003e7000e6ffdf6ff,
        0xb06ff816ff526ff246fef56fec76fe986fe6a6fe3c6fe0e6fde16fdb36fd866f,
        0xd596fd2b6fcff6fcd26fca56fc786fc4c6fc206fbf46fbc86fb9c6fb706fb446,
        0xfb196faee6fac26fa976fa6c6fa416fa176f9ec6f9c26f9976f96d6f9436f919,
        0x6f8f06f8c66f89c6f8736f84a6f8206f7f76f7ce6f7a66f77d6f7546f72c6f70,
        0x46f6db6f6b36f68b6f6636f63c6f6146f5ec6f5c56f59e6f5776f5506f5296f5,
        0x026f4db6f4b46f48e6f4686f4416f41b6f3f56f3cf6f3a96f3846f35e6f3396f,
        0x3136f2ee6f2c96f2a46f27f6f25a6f2356f2106f1ec6f1c76f1a36f17f6f15b6,
        0xf1376f1136f0ef6f0cb6f0a76f0846f0616f03d6f01a6eff76efd46efb16ef8e,
        0x6ef6b6ef496ef266ef046eee16eebf6ee9d6ee7b6ee596ee376ee156edf46edd,
        0x26edb06ed8f6ed6e6ed4d6ed2b6ed0a6ece96ecc96eca86ec876ec676ec466ec,
        0x266ec056ebe56ebc56eba56eb856eb656eb456eb266eb066eae76eac76eaa86e,
        0xa886ea696ea4a6ea2b6ea0c6e9ed6e9cf6e9b06e9926e9736e9556e9366e9186,
        0xe8fa6e8dc6e8be6e8a06e8826e8646e8476e8296e80c6e7ee6e7d16e7b36e796,
        0x6e7796e75c6e73f6e7226e7066e6e96e6cc6e6b06e6936e6776e65a6e63e6e62,
        0x26e6066e5ea6e5ce6e5b26e5966e57b6e55f6e5436e5286e50d6e4f16e4d66e4,
        0xbb6e4a06e4856e46a6e44f6e4346e4196e3ff6e3e46e3c96e3af6e3956e37a6e,
        0x3606e3466e32c6e3126e2f86e2de6e2c46e2aa6e2916e2776e25e6e2446e22b6,
        0xe2116e1f86e1df6e1c66e1ad6e1946e17b6e1626e1496e1316e1186e0ff6e0e7,
        0x6e0cf6e0b66e09e6e0866e06e6e0556e03d6e0256e00e6dff66dfde6dfc66dfa,
        0xf6df976df806df686df516df3a6df226df0b6def46dedd6dec66deaf6de986de,
        0x816de6b6de546de3e6de276de116ddfa6dde46ddcd6ddb76dda16dd8b6dd756d,
        0xd5f6dd496dd336dd1e6dd086dcf26dcdd6dcc76dcb26dc9c6dc876dc726dc5c6,
        0xdc476dc326dc1d6dc086dbf36dbde6dbca6dbb56dba06db8b6db776db626db4e,
        0x6db3a6db256db116dafd6dae96dad56dac16daad6da996da856da716da5d6da4,
        0xa6da366da226da0f6d9fc6d9e86d9d56d9c26d9ae6d99b6d9886d9756d9626d9,
        0x4f6d93c6d92a6d9176d9046d8f16d8df6d8cc6d8ba6d8a76d8956d8836d8716d,
        0x85e6d84c6d83a6d8286d8166d8046d7f26d7e16d7cf6d7bd6d7ac6d79a6d7886,
        0xd7776d7666d7546d7436d7326d7206d70f6d6fe6d6ed6d6dc6d6cb6d6ba6d6aa,
        0x6d6996d6886d6786d6676d6566d6466d6366d6256d6156d6056d5f46d5e46d5d,
        0x46d5c46d5b46d5a46d5946d5846d5756d5656d5556d5456d5366d5266d5176d5,
        0x086d4f86d4e96d4da6d4ca6d4bb6d4ac6d49d6d48e6d47f6d4706d4616d4536d,
        0x4446d4356d4276d4186d4096d3fb6d3ed6d3de6d3d06d3c26d3b36d3a56d3976,
        0xd3896d37b6d36d6d35f6d3516d3436d3366d3286d31a6d30d6d2ff6d2f26d2e4,
        0x6d2d76d2ca6d2bc6d2af6d2a26d2956d2886d27b6d26e6d2616d2546d2476d23,
        0xa6d22d6d2216d2146d2086d1fb6d1ef6d1e26d1d66d1c96d1bd6d1b16d1a56d1,
        0x996d18d6d1806d1756d1696d15d6d1516d1456d1396d12e6d1226d1176d10b6d,
        0x1006d0f46d0e96d0dd6d0d26d0c76d0bc6d0b16d0a66d09b6d0906d0856d07a6,
        0xd06f6d0646d05a6d04f6d0446d03a6d02f6d0256d01a6d0106d0066cffb6cff1,
        0x6cfe76cfdd6cfd36cfc96cfbf6cfb56cfab6cfa16cf976cf8e6cf846cf7a6cf7,
        0x16cf676cf5e6cf556cf4b6cf426cf396cf2f6cf266cf1d6cf146cf0b6cf026ce,
        0xf96cef06cee76cedf6ced66cecd6cec56cebc6ceb46ceab6cea36ce9a6ce926c,
        0xe8a6ce826ce796ce716ce696ce616ce596ce516ce4a6ce426ce3a6ce326ce2b6,
        0xce236ce1b6ce146ce0d6ce056cdfe6cdf66cdef6cde86cde16cdda6cdd36cdcc,
        0x6cdc56cdbe6cdb76cdb06cdaa6cda36cd9c6cd966cd8f6cd896cd826cd7c6cd7,
        0x56cd6f6cd696cd636cd5d6cd576cd506cd4a6cd456cd3f6cd396cd336cd2d6cd,
        0x286cd226cd1d6cd176cd126cd0c6cd076cd026ccfc6ccf76ccf26cced6cce86c,
        0xce36ccde6ccd96ccd46cccf6cccb6ccc66ccc16ccbd6ccb86ccb46ccaf6ccab6,
        0xcca76cca36cc9e6cc9a6cc966cc926cc8e6cc8a6cc866cc826cc7f6cc7b6cc77,
        0x6cc746cc706cc6d6cc696cc666cc626cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc396cc376cc346cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 194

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
        checkHeight grid (reachTick 147 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 194 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 194 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 194 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 194 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 194 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 194 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P194
