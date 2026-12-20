import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfd77bf477be477bcf77bb377b9277b6a77b3d77b0a77ad277a9477a5,
        0x177a08779bb7796877911778b577855777f1777887771c776ac77639775c2775,
        0x48774ca7744a773c777342772ba77230771a4771157708576ff376f6076ecb76,
        0xe3576d9e76d0576c6c76bd176b3776a9b769fe76961768c47682676788766ea7,
        0x664b765ac7650e7646f763d17633276294761f676158760bb7601e75f8175ee4,
        0x75e4875dad75d1275c7775bdd75b4375aab75a127597a758e37584d757b77572,
        0x17568d755f975566754d375441753b07531f7528f7520075172750e47505874f,
        0xcb74f4074eb574e2b74da274d1974c9174c0a74b8474afe74a79749f57497274,
        0x8ef7486d747eb7476b746eb7466c745ed7456f744f274476743fa7437f743047,
        0x428b742117419974121740aa7403473fbe73f4973ed473e6073ded73d7a73d08,
        0x73c9773c2673bb673b4673ad773a69739fb7398e73921738b573849737de7377,
        0x47370a736a173638735d073568735017349b73435733cf7336a73306732a2732,
        0x3e731db7317973117730b57305472ff472f9472f3472ed572e7672e1872dba72,
        0xd5d72d0072ca472c4872bed72b9172b3772add72a8372a2a729d172978729207,
        0x28c9728717281b727c47276e72719726c37266f7261a725c6725727251f724cc,
        0x7247a72427723d67238472333722e27229272242721f2721a37215472105720b,
        0x7720697201b71fce71f8171f3571ee871e9c71e5171e0571dba71d7071d2571c,
        0xdb71c9171c4871bff71bb671b6d71b2571add71a9671a4e71a07719c07197a71,
        0x934718ee718a8718637181e717d971794717507170c716c87168571641715fe7,
        0x15bc7157971537714f5714b37147271431713f0713af7136f7132f712ef712af,
        0x7127071230711f1711b37117471136710f8710ba7107c7103f7100270fc570f8,
        0x870f4c70f1070ed370e9870e5c70e2170de570dab70d7070d3570cfb70cc170c,
        0x8770c4d70c1470bda70ba170b6870b3070af770abf70a8770a4f70a17709df70,
        0x9a8709717093a70903708cd70896708607082a707f4707be70789707547071e7,
        0x06ea706b5706807064c70617705e3705b07057c7054870515704e2704af7047c,
        0x7044970416703e4703b2703807034e7031c702eb702b9702887025770226701f,
        0x5701c470194701647013370103700d4700a47007470045700166ffe76ffb86ff,
        0x896ff5a6ff2c6fefd6fecf6fea16fe736fe456fe186fdea6fdbd6fd8f6fd626f,
        0xd356fd096fcdc6fcaf6fc836fc576fc2a6fbfe6fbd36fba76fb7b6fb506fb246,
        0xfaf96face6faa36fa786fa4e6fa236f9f96f9ce6f9a46f97a6f9506f9266f8fd,
        0x6f8d36f8aa6f8806f8576f82e6f8056f7dc6f7b46f78b6f7626f73a6f7126f6e,
        0xa6f6c26f69a6f6726f64a6f6236f5fb6f5d46f5ad6f5866f55f6f5386f5116f4,
        0xeb6f4c46f49e6f4776f4516f42b6f4056f3df6f3ba6f3946f36e6f3496f3246f,
        0x2fe6f2d96f2b46f28f6f26b6f2466f2216f1fd6f1d86f1b46f1906f16c6f1486,
        0xf1246f1006f0dd6f0b96f0966f0726f04f6f02c6f0096efe66efc36efa06ef7d,
        0x6ef5b6ef386ef166eef46eed16eeaf6ee8d6ee6b6ee496ee286ee066ede46edc,
        0x36eda26ed806ed5f6ed3e6ed1d6ecfc6ecdb6ecbb6ec9a6ec7a6ec596ec396ec,
        0x186ebf86ebd86ebb86eb986eb786eb596eb396eb196eafa6eada6eabb6ea9c6e,
        0xa7d6ea5e6ea3f6ea206ea016e9e26e9c46e9a56e9876e9686e94a6e92c6e90e6,
        0xe8f06e8d26e8b46e8966e8786e85a6e83d6e81f6e8026e7e56e7c76e7aa6e78d,
        0x6e7706e7536e7366e71a6e6fd6e6e06e6c46e6a76e68b6e66f6e6526e6366e61,
        0xa6e5fe6e5e26e5c66e5aa6e58f6e5736e5586e53c6e5216e5056e4ea6e4cf6e4,
        0xb46e4996e47e6e4636e4486e42d6e4136e3f86e3de6e3c36e3a96e38e6e3746e,
        0x35a6e3406e3266e30c6e2f26e2d86e2bf6e2a56e28b6e2726e2586e23f6e2266,
        0xe20c6e1f36e1da6e1c16e1a86e18f6e1766e15e6e1456e12c6e1146e0fb6e0e3,
        0x6e0ca6e0b26e09a6e0826e06a6e0526e03a6e0226e00a6dff26dfda6dfc36dfa,
        0xb6df946df7c6df656df4e6df366df1f6df086def16deda6dec36deac6de956de,
        0x7f6de686de516de3b6de246de0e6ddf86dde16ddcb6ddb56dd9f6dd896dd736d,
        0xd5d6dd476dd316dd1c6dd066dcf06dcdb6dcc56dcb06dc9b6dc856dc706dc5b6,
        0xdc466dc316dc1c6dc076dbf26dbdd6dbc86dbb46db9f6db8a6db766db616db4d,
        0x6db396db246db106dafc6dae86dad46dac06daac6da986da846da706da5d6da4,
        0x96da366da226da0f6d9fb6d9e86d9d56d9c16d9ae6d99b6d9886d9756d9626d9,
        0x4f6d93c6d9296d9176d9046d8f26d8df6d8cc6d8ba6d8a86d8956d8836d8716d,
        0x85f6d84d6d83b6d8296d8176d8056d7f36d7e16d7cf6d7be6d7ac6d79b6d7896,
        0xd7786d7666d7556d7446d7326d7216d7106d6ff6d6ee6d6dd6d6cc6d6bb6d6ab,
        0x6d69a6d6896d6796d6686d6586d6476d6376d6266d6166d6066d5f66d5e56d5d,
        0x56d5c56d5b56d5a56d5966d5866d5766d5666d5576d5476d5376d5286d5186d5,
        0x096d4fa6d4ea6d4db6d4cc6d4bd6d4ae6d49f6d4906d4816d4726d4636d4546d,
        0x4466d4376d4286d41a6d40b6d3fd6d3ee6d3e06d3d26d3c36d3b56d3a76d3996,
        0xd38b6d37d6d36f6d3616d3536d3466d3386d32a6d31c6d30f6d3016d2f46d2e6,
        0x6d2d96d2cc6d2be6d2b16d2a46d2976d28a6d27d6d2706d2636d2566d2496d23,
        0xc6d2306d2236d2166d20a6d1fd6d1f16d1e46d1d86d1cc6d1bf6d1b36d1a76d1,
        0x9b6d18f6d1836d1776d16b6d15f6d1536d1486d13c6d1306d1256d1196d10e6d,
        0x1026d0f76d0eb6d0e06d0d56d0c96d0be6d0b36d0a86d09d6d0926d0876d07c6,
        0xd0726d0676d05c6d0516d0476d03c6d0326d0276d01d6d0136d0086cffe6cff4,
        0x6cfea6cfdf6cfd56cfcb6cfc16cfb76cfae6cfa46cf9a6cf906cf876cf7d6cf7,
        0x36cf6a6cf616cf576cf4e6cf446cf3b6cf326cf296cf206cf176cf0e6cf056ce,
        0xfc6cef36ceea6cee16ced96ced06cec76cebf6ceb66ceae6cea56ce9d6ce956c,
        0xe8c6ce846ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3c6ce356ce2d6,
        0xce256ce1e6ce166ce0f6ce086ce006cdf96cdf26cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb36cdac6cda56cd9e6cd986cd916cd8b6cd846cd7e6cd7,
        0x86cd716cd6b6cd656cd5f6cd596cd536cd4d6cd476cd416cd3b6cd356cd306cd,
        0x2a6cd246cd1f6cd196cd146cd0e6cd096cd046ccfe6ccf96ccf46ccef6ccea6c,
        0xce56cce06ccdb6ccd66ccd16cccd6ccc86ccc36ccbf6ccba6ccb66ccb16ccad6,
        0xcca86cca46cca06cc9c6cc986cc946cc906cc8c6cc886cc846cc806cc7c6cc79,
        0x6cc756cc726cc6e6cc6b6cc676cc646cc616cc5d6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc456cc426cc406cc3d6cc3b6cc386cc356cc336cc316cc2e6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc0f6cc0e6cc0d6cc0c6cc0b6cc0a6cc086cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfe77bf877bec77bd977bc177ba277b7e77b5377b2477aee77ab377a7277a2,
        0xc779e1779917793c778e37788577823777bd77752776e477672775fd77584775,
        0x097748a7740977384772fd77274771e97715c770cd7703c76fa976f1576e8076,
        0xde976d5176cb876c1e76b8476ae876a4c769af7691276875767d7767387669a7,
        0x65fb7655d764be7642076381762e376245761a7761097606c75fcf75f3275e96,
        0x75dfa75d5f75cc475c2a75b9075af775a5e759c67592e75898758017576c756d,
        0x775642755af7551c7548a753f875367752d775248751b97512b7509e7501174f,
        0x8574efa74e7074de674d5d74cd574c4e74bc774b4174abc74a37749b37493074,
        0x8ae7482c747ab7472b746ab7462c745ae74530744b474438743bc74341742c77,
        0x424e741d57415d740e57406f73ff973f8373f0e73e9a73e2673db373d4173ccf,
        0x73c5e73bee73b7e73b0f73aa073a32739c473957738eb7387f73814737a97373,
        0xf736d57366c736047359c73535734ce73467734027339c73338732d373270732,
        0x0c731aa73147730e6730847302472fc372f6472f0472ea572e4772de972d8c72,
        0xd2f72cd272c7672c1a72bbf72b6472b0a72ab072a56729fd729a57294c728f47,
        0x289d72846727ef7279972743726ee7269972644725f07259c72549724f5724a3,
        0x72450723fe723ad7235b7230b722ba7226a7221a721ca7217b7212d720de7209,
        0x07204271ff571fa871f5b71f0e71ec271e7671e2b71de071d9571d4a71d0071c,
        0xb671c6d71c2371bda71b9271b4971b0171ab971a7271a2b719e47199d7195771,
        0x911718cb7188571840717fb717b6717727172e716ea716a67166371620715dd7,
        0x159a7155871516714d4714937145171410713d07138f7134f7130f712cf7128f,
        0x7125071211711d2711937115571117710d97109b7105e7102070fe370fa770f6,
        0xa70f2e70ef170eb670e7a70e3e70e0370dc870d8d70d5270d1870cde70ca470c,
        0x6a70c3070bf770bbe70b8570b4c70b1370adb70aa370a6b70a33709fb709c470,
        0x98c709557091f708e8708b17087b708457080f707d9707a47076e70739707047,
        0x06cf7069a7066670632705fd705c970596705627052e704fb704c87049570462,
        0x70430703fd703cb70399703677033570303702d2702a07026f7023e7020d701d,
        0xd701ac7017c7014c7011b700ec700bc7008c7005d7002d6fffe6ffcf6ffa06ff,
        0x716ff436ff146fee66feb86fe8a6fe5c6fe2e6fe016fdd36fda66fd796fd4c6f,
        0xd1f6fcf26fcc66fc996fc6d6fc416fc146fbe96fbbd6fb916fb656fb3a6fb0f6,
        0xfae46fab96fa8e6fa636fa386fa0e6f9e36f9b96f98f6f9656f93b6f9116f8e8,
        0x6f8be6f8956f86c6f8436f81a6f7f16f7c86f79f6f7776f74e6f7266f6fe6f6d,
        0x66f6ae6f6866f65e6f6376f60f6f5e86f5c16f5996f5726f54b6f5256f4fe6f4,
        0xd76f4b16f48b6f4646f43e6f4186f3f26f3cc6f3a76f3816f35c6f3366f3116f,
        0x2ec6f2c76f2a26f27d6f2586f2346f20f6f1eb6f1c66f1a26f17e6f15a6f1366,
        0xf1126f0ee6f0cb6f0a76f0846f0616f03d6f01a6eff76efd46efb16ef8f6ef6c,
        0x6ef496ef276ef056eee26eec06ee9e6ee7c6ee5a6ee396ee176edf56edd46edb,
        0x26ed916ed706ed4f6ed2e6ed0d6ecec6eccb6ecaa6ec8a6ec696ec496ec296ec,
        0x086ebe86ebc86eba86eb886eb686eb496eb296eb0a6eaea6eacb6eaac6ea8c6e,
        0xa6d6ea4e6ea2f6ea106e9f26e9d36e9b46e9966e9776e9596e93b6e91d6e8ff6,
        0xe8e16e8c36e8a56e8876e8696e84c6e82e6e8116e7f36e7d66e7b96e79c6e77f,
        0x6e7626e7456e7286e70b6e6ef6e6d26e6b56e6996e67d6e6606e6446e6286e60,
        0xc6e5f06e5d46e5b86e59d6e5816e5656e54a6e52e6e5136e4f86e4dd6e4c16e4,
        0xa66e48b6e4706e4566e43b6e4206e4056e3eb6e3d06e3b66e39c6e3816e3676e,
        0x34d6e3336e3196e2ff6e2e56e2cb6e2b26e2986e27f6e2656e24c6e2326e2196,
        0xe2006e1e76e1ce6e1b56e19c6e1836e16a6e1516e1396e1206e1076e0ef6e0d7,
        0x6e0be6e0a66e08e6e0766e05e6e0466e02e6e0166dffe6dfe66dfcf6dfb76df9,
        0xf6df886df716df596df426df2b6df146defd6dee66decf6deb86dea16de8a6de,
        0x736de5d6de466de306de196de036dded6ddd66ddc06ddaa6dd946dd7e6dd686d,
        0xd526dd3c6dd266dd116dcfb6dce66dcd06dcbb6dca56dc906dc7b6dc656dc506,
        0xdc3b6dc266dc116dbfc6dbe76dbd36dbbe6dba96db956db806db6c6db576db43,
        0x6db2e6db1a6db066daf26dade6daca6dab66daa26da8e6da7a6da676da536da3,
        0xf6da2c6da186da056d9f16d9de6d9cb6d9b86d9a56d9916d97e6d96b6d9596d9,
        0x466d9336d9206d90d6d8fb6d8e86d8d66d8c36d8b16d89e6d88c6d87a6d8686d,
        0x8566d8446d8326d8206d80e6d7fc6d7ea6d7d86d7c76d7b56d7a36d7926d7806,
        0xd76f6d75e6d74c6d73b6d72a6d7196d7086d6f76d6e66d6d56d6c46d6b36d6a2,
        0x6d6926d6816d6706d6606d64f6d63f6d62f6d61e6d60e6d5fe6d5ee6d5dd6d5c,
        0xd6d5bd6d5ad6d59d6d58e6d57e6d56e6d55e6d54f6d53f6d5306d5206d5116d5,
        0x016d4f26d4e36d4d46d4c46d4b56d4a66d4976d4886d4796d46b6d45c6d44d6d,
        0x43e6d4306d4216d4136d4046d3f66d3e76d3d96d3cb6d3bc6d3ae6d3a06d3926,
        0xd3846d3766d3686d35a6d34c6d33f6d3316d3236d3166d3086d2fb6d2ed6d2e0,
        0x6d2d26d2c56d2b86d2ab6d29d6d2906d2836d2766d2696d25c6d2506d2436d23,
        0x66d2296d21d6d2106d2046d1f76d1eb6d1de6d1d26d1c66d1b96d1ad6d1a16d1,
        0x956d1896d17d6d1716d1656d1596d14d6d1426d1366d12a6d11f6d1136d1086d,
        0x0fc6d0f16d0e66d0da6d0cf6d0c46d0b96d0ae6d0a36d0986d08d6d0826d0776,
        0xd06c6d0616d0576d04c6d0426d0376d02d6d0226d0186d00d6d0036cff96cfef,
        0x6cfe56cfda6cfd06cfc66cfbc6cfb36cfa96cf9f6cf956cf8c6cf826cf786cf6,
        0xf6cf656cf5c6cf526cf496cf406cf376cf2d6cf246cf1b6cf126cf096cf006ce,
        0xf76ceee6cee66cedd6ced46cecc6cec36ceba6ceb26ceaa6cea16ce996ce906c,
        0xe886ce806ce786ce706ce686ce606ce586ce506ce486ce406ce396ce316ce296,
        0xce226ce1a6ce136ce0b6ce046cdfd6cdf56cdee6cde76cde06cdd96cdd26cdcb,
        0x6cdc46cdbd6cdb66cdaf6cda86cda26cd9b6cd956cd8e6cd886cd816cd7b6cd7,
        0x46cd6e6cd686cd626cd5c6cd566cd506cd4a6cd446cd3e6cd386cd326cd2d6cd,
        0x276cd216cd1c6cd166cd116cd0c6cd066cd016ccfc6ccf66ccf16ccec6cce76c,
        0xce26ccdd6ccd86ccd46cccf6ccca6ccc66ccc16ccbc6ccb86ccb36ccaf6ccab6,
        0xcca66cca26cc9e6cc9a6cc966cc926cc8e6cc8a6cc866cc826cc7e6cc7b6cc77,
        0x6cc736cc706cc6c6cc696cc666cc626cc5f6cc5c6cc596cc556cc526cc4f6cc4,
        0xc6cc496cc476cc446cc416cc3e6cc3c6cc396cc376cc346cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 191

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
        checkHeight grid (reachTick 147 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 191 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 191 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 191 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 191 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 191 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 191 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P191
