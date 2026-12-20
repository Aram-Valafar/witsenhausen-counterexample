import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bfa79be879bc979b9f79b6879b2779ada79a8379a21799b57993e798c,
        0x079838797a87971079671795cb7951f7946d793b5792f97923979174790aa78f,
        0xde78f0f78e3e78d6a78c9378bbc78ae378a097892d788527877578698785bc78,
        0x4df78402783267824a7816e7809477fb977ee077e0877d3177c5a77b8577ab17,
        0x79de7790c7783c7776d7769f775d3775077743e77376772af771e97712577063,
        0x76fa276ee276e2476d6776cac76bf276b3976a82769cd7691876865767b47670,
        0x476655765a8764fc76451763a8762ff76259761b37610f7606c75fca75f2a75e,
        0x8b75dec75d5075cb475c1975b8075ae875a51759bb7592675892757ff7576e75,
        0x6dd7564e755bf75532754a57541a75390753067527e751f67516f750ea750657,
        0x4fe174f5e74edc74e5b74dda74d5b74cdc74c5f74be274b6574aea74a70749f6,
        0x7497d749057488d74817747a17472c746b774644745d17455e744ed7447c7440,
        0xc7439c7432d742bf74252741e5741787410d740a27403873fce73f6573efc73e,
        0x9473e2d73dc673d6073cfb73c9673c3173bcd73b6a73b0773aa573a43739e273,
        0x98173921738c27386373804737a673748736eb7368f73633735d77357c735217,
        0x34c77346d73414733bb733627330a732b37325c73205731af7315973103730ae,
        0x7305a7300672fb272f5f72f0c72eb972e6772e1572dc472d7372d2272cd272c8,
        0x272c3272be372b9472b4672af872aaa72a5d72a10729c3729777292b728df728,
        0x9472849727fe727b47276a72720726d77268e72645725fd725b57256d7252672,
        0x4de72498724517240b723c57237f7233a722f5722b07226b72227721e37219f7,
        0x215c72119720d672093720517200f71fcd71f8c71f4a71f0971ec871e8871e48,
        0x71e0871dc871d8971d4971d0a71ccb71c8d71c4f71c1171bd371b9571b5871b1,
        0xb71ade71aa171a6571a29719ed719b1719767193a718ff718c47188a7184f718,
        0x15717db717a1717687172f716f5716bc716847164b71613715db715a37156b71,
        0x534714fc714c57148e7145871421713eb713b47137f7134971313712de712a87,
        0x12737123f7120a711d5711a17116d7113971105710d27109e7106b7103871005,
        0x70fd270fa070f6d70f3b70f0970ed770ea570e7470e4270e1170de070daf70d7,
        0xe70d4e70d1d70ced70cbd70c8d70c5d70c2e70bfe70bcf70ba070b7070b4270b,
        0x1370ae470ab670a8870a5970a2b709fe709d0709a270975709487091a708ee70,
        0x8c170894708677083b7080f707e3707b77078b7075f7073370708706dd706b17,
        0x06867065b7063170606705db705b1705877055c7053270509704df704b57048c,
        0x704627043970410703e7703be703957036c703447031c702f3702cb702a37027,
        0xb702537022c70204701dd701b57018e701677014070119700f2700cc700a5700,
        0x7f70058700327000c6ffe66ffc06ff9a6ff756ff4f6ff2a6ff056fedf6feba6f,
        0xe956fe706fe4c6fe276fe026fdde6fdb96fd956fd716fd4d6fd296fd056fce16,
        0xfcbe6fc9a6fc776fc546fc306fc0d6fbea6fbc76fba46fb826fb5f6fb3c6fb1a,
        0x6faf86fad56fab36fa916fa6f6fa4d6fa2c6fa0a6f9e86f9c76f9a56f9846f96,
        0x36f9426f9216f9006f8df6f8be6f89e6f87d6f85d6f83c6f81c6f7fc6f7dc6f7,
        0xbc6f79c6f77c6f75c6f73c6f71d6f6fd6f6de6f6bf6f69f6f6806f6616f6426f,
        0x6236f6056f5e66f5c76f5a96f58a6f56c6f54e6f52f6f5116f4f36f4d56f4b76,
        0xf49a6f47c6f45e6f4416f4236f4066f3e86f3cb6f3ae6f3916f3746f3576f33a,
        0x6f31e6f3016f2e46f2c86f2ab6f28f6f2736f2566f23a6f21e6f2026f1e66f1c,
        0xb6f1af6f1936f1786f15c6f1416f1256f10a6f0ef6f0d46f0b96f09e6f0836f0,
        0x686f04d6f0326f0186effd6efe36efc86efae6ef946ef7a6ef5f6ef456ef2b6e,
        0xf126eef86eede6eec46eeab6ee916ee786ee5e6ee456ee2c6ee126edf96ede06,
        0xedc76edae6ed956ed7d6ed646ed4b6ed336ed1a6ed026ece96ecd16ecb96eca1,
        0x6ec896ec706ec596ec416ec296ec116ebf96ebe26ebca6ebb36eb9b6eb846eb6,
        0xc6eb556eb3e6eb276eb106eaf96eae26eacb6eab46ea9d6ea876ea706ea5a6ea,
        0x436ea2d6ea166ea006e9ea6e9d46e9be6e9a86e9926e97c6e9666e9506e93a6e,
        0x9256e90f6e8f96e8e46e8cf6e8b96e8a46e88f6e8796e8646e84f6e83a6e8256,
        0xe8116e7fc6e7e76e7d26e7be6e7a96e7956e7806e76c6e7576e7436e72f6e71b,
        0x6e7076e6f36e6df6e6cb6e6b76e6a36e68f6e67b6e6686e6546e6416e62d6e61,
        0xa6e6076e5f36e5e06e5cd6e5ba6e5a76e5946e5816e56e6e55b6e5486e5356e5,
        0x236e5106e4fe6e4eb6e4d96e4c66e4b46e4a26e4906e47d6e46b6e4596e4476e,
        0x4356e4236e4126e4006e3ee6e3dc6e3cb6e3b96e3a86e3966e3856e3746e3626,
        0xe3516e3406e32f6e31e6e30d6e2fc6e2eb6e2da6e2c96e2b86e2a86e2976e287,
        0x6e2766e2666e2556e2456e2356e2246e2146e2046e1f46e1e46e1d46e1c46e1b,
        0x46e1a46e1946e1856e1756e1656e1566e1466e1376e1276e1186e1096e0f96e0,
        0xea6e0db6e0cc6e0bd6e0ae6e09f6e0906e0816e0726e0646e0556e0466e0386e,
        0x0296e01b6e00c6dffe6dff06dfe16dfd36dfc56dfb76dfa96df9b6df8d6df7f6,
        0xdf716df636df556df486df3a6df2c6df1f6df116df046def66dee96dedc6decf,
        0x6dec16deb46dea76de9a6de8d6de806de736de666de5a6de4d6de406de336de2,
        0x76de1a6de0e6de016ddf56dde96dddc6ddd06ddc46ddb86ddab6dd9f6dd936dd,
        0x876dd7c6dd706dd646dd586dd4c6dd416dd356dd2a6dd1e6dd136dd076dcfc6d,
        0xcf16dce56dcda6dccf6dcc46dcb96dcae6dca36dc986dc8d6dc826dc776dc6d6,
        0xdc626dc576dc4d6dc426dc386dc2d6dc236dc196dc0e6dc046dbfa6dbf06dbe6,
        0x6dbdc6dbd26dbc86dbbe6dbb46dbaa6dba16db976db8d6db846db7a6db716db6,
        0x76db5e6db556db4b6db426db396db306db276db1e6db156db0c6db036dafa6da,
        0xf16dae86dae06dad76dace6dac66dabd6dab56daad6daa46da9c6da946da8b6d,
        0xa836da7b6da736da6b6da636da5b6da536da4c6da446da3c6da356da2d6da256,
        0xda1e6da166da0f6da086da006d9f96d9f26d9eb6d9e46d9dd6d9d66d9cf6d9c8,
        0x6d9c16d9ba6d9b36d9ad6d9a66d99f6d9996d9926d98c6d9856d97f6d9796d97,
        0x26d96c6d9666d9606d95a6d9546d94e6d9486d9426d93c6d9376d9316d92b6d9,
        0x266d9206d91b6d9156d9106d90a6d9056d9006d8fb6d8f66d8f16d8eb6d8e66d,
        0x8e26d8dd6d8d86d8d36d8ce6d8ca6d8c56d8c06d8bc6d8b76d8b36d8af6d8aa6,
        0xd8a66d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87e6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8626d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2b6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bfd79bf179bd879bb479b8379b4879b0179aae79a52799ea79979798ff7987,
        0xc797f07975c796c07961e79575794c6794117935779298791d57910e7904478f,
        0x7678ea678dd378cfe78c2778b4f78a757899a788bf787e378706786297854c78,
        0x47078393782b7781db781007802677f4c77e7377d9b77cc577bef77b1a77a477,
        0x7974778a3777d477705776387756c774a2773d9773127724c77187770c477002,
        0x76f4176e8276dc576d0976c4e76b9576add76a2776972768be7680c7675b766a,
        0xc765fe76551764a6763fc76353762ac7620676161760bd7601b75f7a75eda75e,
        0x3b75d9e75d0175c6675bcc75b3475a9c75a0575970758dc75848757b67572575,
        0x6957560675578754eb7545f753d47534b752c275239751b27512c750a7750237,
        0x4f9f74f1d74e9b74e1a74d9a74d1b74c9d74c2074ba374b2874aad74a32749b9,
        0x74941748c974852747dc74766746f17467d7460a7459774525744b474444743d,
        0x474365742f6742887421b741ae74143740d77406d7400373f9973f3073ec873e,
        0x6173dfa73d9373d2d73cc873c6373bff73b9c73b3973ad673a7473a13739b273,
        0x951738f17389273833737d5737777371a736bd7366073605735a97354e734f47,
        0x349a73440733e77338e73336732de7328773230731da731847312e730d973084,
        0x7303072fdc72f8872f3572ee272e9072e3e72dec72d9b72d4a72cfa72caa72c5,
        0xa72c0b72bbc72b6d72b1f72ad172a8372a36729e97299d7295172905728ba728,
        0x6e72824727d97278f72745726fc726b27266a72621725d972591725497250272,
        0x4bb724747242e723e8723a27235c72317722d27228d7224972205721c17217e7,
        0x213a720f7720b5720727203071fee71fac71f6b71f2a71ee971ea871e6871e28,
        0x71de871da871d6971d2a71ceb71cac71c6e71c3071bf271bb471b7771b3971af,
        0xc71ac071a8371a4771a0b719cf71993719587191d718e2718a77186d71832717,
        0xf8717be717857174b71712716d9716a0716677162f715f7715bf715877154f71,
        0x518714e1714aa714737143c71406713d071399713647132e712f8712c37128e7,
        0x125971224711f0711bb71187711537111f710eb710b871085710517101e70fec,
        0x70fb970f8670f5470f2270ef070ebe70e8d70e5b70e2a70df970dc870d9770d6,
        0x670d3670d0570cd570ca570c7570c4570c1670be670bb770b8870b5970b2a70a,
        0xfc70acd70a9f70a7070a4270a14709e7709b97098c7095e7093170904708d770,
        0x8aa7087e7085170825707f9707cd707a170775707497071e706f2706c77069c7,
        0x0671706467061b705f1705c67059c70572705477051d704f4704ca704a070477,
        0x7044e70424703fb703d2703a970381703587033070307702df702b77028f7026,
        0x77023f70218701f0701c9701a27017a701537012c70106700df700b870092700,
        0x6b700457001f6fff96ffd36ffad6ff886ff626ff3d6ff176fef26fecd6fea86f,
        0xe836fe5e6fe396fe156fdf06fdcc6fda76fd836fd5f6fd3b6fd176fcf36fcd06,
        0xfcac6fc896fc656fc426fc1f6fbfc6fbd96fbb66fb936fb706fb4e6fb2b6fb09,
        0x6fae76fac46faa26fa806fa5e6fa3c6fa1b6f9f96f9d86f9b66f9956f9746f95,
        0x26f9316f9106f8ef6f8cf6f8ae6f88d6f86d6f84c6f82c6f80c6f7ec6f7cc6f7,
        0xac6f78c6f76c6f74c6f72d6f70d6f6ee6f6ce6f6af6f6906f6716f6526f6336f,
        0x6146f5f56f5d76f5b86f5996f57b6f55d6f53e6f5206f5026f4e46f4c66f4a86,
        0xf48b6f46d6f44f6f4326f4146f3f76f3da6f3bd6f3a06f3836f3666f3496f32c,
        0x6f30f6f2f36f2d66f2ba6f29d6f2816f2656f2486f22c6f2106f1f46f1d96f1b,
        0xd6f1a16f1856f16a6f14e6f1336f1186f0fc6f0e16f0c66f0ab6f0906f0756f0,
        0x5a6f0406f0256f00a6eff06efd66efbb6efa16ef876ef6c6ef526ef386ef1e6e,
        0xf056eeeb6eed16eeb76ee9e6ee846ee6b6ee516ee386ee1f6ee066eded6edd46,
        0xedbb6eda26ed896ed706ed586ed3f6ed266ed0e6ecf66ecdd6ecc56ecad6ec95,
        0x6ec7d6ec646ec4d6ec356ec1d6ec056ebed6ebd66ebbe6eba76eb8f6eb786eb6,
        0x16eb4a6eb326eb1b6eb046eaed6ead66eac06eaa96ea926ea7c6ea656ea4e6ea,
        0x386ea226ea0b6e9f56e9df6e9c96e9b36e99d6e9876e9716e95b6e9456e92f6e,
        0x91a6e9046e8ef6e8d96e8c46e8af6e8996e8846e86f6e85a6e8456e8306e81b6,
        0xe8066e7f16e7dd6e7c86e7b36e79f6e78a6e7766e7616e74d6e7396e7256e711,
        0x6e6fd6e6e96e6d56e6c16e6ad6e6996e6856e6726e65e6e64a6e6376e6246e61,
        0x06e5fd6e5ea6e5d66e5c36e5b06e59d6e58a6e5776e5646e5526e53f6e52c6e5,
        0x196e5076e4f46e4e26e4d06e4bd6e4ab6e4996e4866e4746e4626e4506e43e6e,
        0x42c6e41a6e4096e3f76e3e56e3d46e3c26e3b06e39f6e38e6e37c6e36b6e35a6,
        0xe3486e3376e3266e3156e3046e2f36e2e26e2d26e2c16e2b06e29f6e28f6e27e,
        0x6e26e6e25d6e24d6e23d6e22c6e21c6e20c6e1fc6e1ec6e1dc6e1cc6e1bc6e1a,
        0xc6e19c6e18c6e17d6e16d6e15e6e14e6e13e6e12f6e1206e1106e1016e0f26e0,
        0xe36e0d46e0c46e0b56e0a66e0986e0896e07a6e06b6e05c6e04e6e03f6e0316e,
        0x0226e0146e0056dff76dfe96dfda6dfcc6dfbe6dfb06dfa26df946df866df786,
        0xdf6a6df5c6df4f6df416df336df266df186df0b6defd6def06dee26ded56dec8,
        0x6debb6deae6dea16de946de876de7a6de6d6de606de536de466de3a6de2d6de2,
        0x16de146de076ddfb6ddef6dde26ddd66ddca6ddbe6ddb26dda56dd996dd8d6dd,
        0x826dd766dd6a6dd5e6dd526dd476dd3b6dd2f6dd246dd186dd0d6dd026dcf66d,
        0xceb6dce06dcd46dcc96dcbe6dcb36dca86dc9d6dc926dc886dc7d6dc726dc676,
        0xdc5d6dc526dc486dc3d6dc336dc286dc1e6dc146dc096dbff6dbf56dbeb6dbe1,
        0x6dbd76dbcd6dbc36dbb96dbaf6dba66db9c6db926db896db7f6db766db6c6db6,
        0x36db596db506db476db3d6db346db2b6db226db196db106db076dafe6daf66da,
        0xed6dae46dadb6dad36daca6dac26dab96dab16daa86daa06da986da906da876d,
        0xa7f6da776da6f6da676da5f6da576da506da486da406da386da316da296da226,
        0xda1a6da136da0b6da046d9fd6d9f56d9ee6d9e76d9e06d9d96d9d26d9cb6d9c4,
        0x6d9bd6d9b76d9b06d9a96d9a36d99c6d9956d98f6d9896d9826d97c6d9766d96,
        0xf6d9696d9636d95d6d9576d9516d94b6d9456d93f6d93a6d9346d92e6d9286d9,
        0x236d91d6d9186d9136d90d6d9086d9036d8fd6d8f86d8f36d8ee6d8e96d8e46d,
        0x8df6d8da6d8d56d8d16d8cc6d8c76d8c36d8be6d8ba6d8b56d8b16d8ad6d8a86,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8806d87d6d8796d875,
        0x6d8726d86e6d86b6d8676d8646d8616d85e6d85a6d8576d8546d8516d84e6d84,
        0xb6d8486d8466d8436d8406d83e6d83b6d8386d8366d8346d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81c6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 199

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
        checkHeight grid (reachTick 150 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 199 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 199 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 199 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 199 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P199
