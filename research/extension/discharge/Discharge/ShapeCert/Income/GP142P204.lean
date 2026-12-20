import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afe77af9c7af217ae787ada37acaa7ab8a7aa4c7a8f37a7817a5fb7a46,
        0x67a2c37a11679f6079da679be979a2a7986b796ac794f0793387918378fd178e,
        0x2478c7d78ada7893e787a6786157848a78305781857800c77e9777d2977bc177,
        0xa5e77901777a97765677509773c17727d7713f7700576ed176da076c7476b4c7,
        0x6a297690a767ef766d8765c4764b5763a9762a17619c7609b75f9d75ea275daa,
        0x75cb675bc575ad6759eb759027581c75739756597557b754a0753c7752f17521,
        0xd7514b7507c74faf74ee474e1c74d5574c9174bce74b0e74a4f74993748d8748,
        0x1f74768746b3745ff7454d7449d743ef7434274296741ed741447409e73ff973,
        0xf5573eb273e1173d7273cd473c3773b9b73b0173a68739d07393a738a5738117,
        0x377e736ec7365b735cc7353e734b073424733997330f73286731fe73177730f1,
        0x7306c72fe872f6572ee272e6172de172d6172ce372c6572be872b6c72af172a7,
        0x6729fd729847290c728957281e727a972734726c07264c725da72568724f6724,
        0x8672416723a772338722cb7225d721f1721857211a720af7204571fdc71f7371,
        0xf0b71ea471e3d71dd771d7171d0c71ca771c4371be071b7d71b1a71ab871a577,
        0x19f67199671936718d7718787181a717bc7175f71702716a67164a715ef71594,
        0x7153a714e0714867142d713d57137c71325712cd7127771220711ca711757111,
        0xf710cb710767102270fcf70f7c70f2970ed770e8570e3370de270d9170d4070c,
        0xf070ca170c5170c0270bb470b6570b1770aca70a7d70a30709e3709977094b70,
        0x8ff708b4708697081f707d57078b70741706f8706af706667061e705d67058e7,
        0x0546704ff704b8704727042c703e6703a07035a70315702d07028c7024870204,
        0x701c07017c70139700f6700b4700717002f6ffed6ffac6ff6a6ff296fee86fea,
        0x86fe676fe276fde76fda86fd686fd296fcea6fcac6fc6d6fc2f6fbf16fbb36fb,
        0x766fb396fafc6fabf6fa826fa466fa0a6f9ce6f9926f9576f91b6f8e06f8a66f,
        0x86b6f8316f7f66f7bc6f7836f7496f7106f6d76f69e6f6656f62c6f5f46f5bc6,
        0xf5846f54c6f5146f4dd6f4a66f46f6f4386f4016f3cb6f3956f35f6f3296f2f3,
        0x6f2be6f2886f2536f21e6f1e96f1b56f1806f14c6f1186f0e46f0b16f07d6f04,
        0xa6f0166efe36efb06ef7e6ef4b6ef196eee76eeb56ee836ee516ee1f6edee6ed,
        0xbd6ed8c6ed5b6ed2a6ecf96ecc96ec996ec696ec396ec096ebd96eba96eb7a6e,
        0xb4b6eb1c6eaed6eabe6ea8f6ea616ea336ea046e9d66e9a86e97b6e94d6e9206,
        0xe8f26e8c56e8986e86b6e83e6e8126e7e56e7b96e78c6e7606e7346e7096e6dd,
        0x6e6b16e6866e65b6e62f6e6046e5d96e5af6e5846e5596e52f6e5056e4db6e4b,
        0x16e4876e45d6e4336e40a6e3e06e3b76e38e6e3656e33c6e3136e2ea6e2c26e2,
        0x996e2716e2496e2216e1f96e1d16e1a96e1826e15a6e1336e10c6e0e46e0bd6e,
        0x0976e0706e0496e0226dffc6dfd66dfaf6df896df636df3d6df176def26decc6,
        0xdea76de816de5c6de376de126dded6ddc86dda36dd7e6dd5a6dd366dd116dced,
        0x6dcc96dca56dc816dc5d6dc396dc166dbf26dbcf6dbab6db886db656db426db1,
        0xf6dafc6dada6dab76da946da726da506da2d6da0b6d9e96d9c76d9a56d9846d9,
        0x626d9406d91f6d8fd6d8dc6d8bb6d89a6d8796d8586d8376d8166d7f66d7d56d,
        0x7b46d7946d7746d7546d7336d7136d6f36d6d46d6b46d6946d6756d6556d6366,
        0xd6166d5f76d5d86d5b96d59a6d57b6d55c6d53d6d51f6d5006d4e26d4c36d4a5,
        0x6d4876d4696d44a6d42c6d40f6d3f16d3d36d3b56d3986d37a6d35d6d33f6d32,
        0x26d3056d2e86d2cb6d2ae6d2916d2746d2586d23b6d21f6d2026d1e66d1c96d1,
        0xad6d1916d1756d1596d13d6d1216d1056d0ea6d0ce6d0b36d0976d07c6d0606d,
        0x0456d02a6d00f6cff46cfd96cfbe6cfa36cf896cf6e6cf536cf396cf1e6cf046,
        0xceea6ced06ceb56ce9b6ce816ce676ce4e6ce346ce1a6ce006cde76cdcd6cdb4,
        0x6cd9b6cd816cd686cd4f6cd366cd1d6cd046cceb6ccd26ccba6cca16cc886cc7,
        0x06cc576cc3f6cc276cc0e6cbf66cbde6cbc66cbae6cb966cb7e6cb676cb4f6cb,
        0x376cb206cb086caf16cad96cac26caab6ca946ca7c6ca656ca4e6ca376ca216c,
        0xa0a6c9f36c9dc6c9c66c9af6c9996c9826c96c6c9566c9406c9296c9136c8fd6,
        0xc8e76c8d16c8bc6c8a66c8906c87b6c8656c84f6c83a6c8256c80f6c7fa6c7e5,
        0x6c7d06c7bb6c7a66c7916c77c6c7676c7526c73d6c7296c7146c7006c6eb6c6d,
        0x76c6c26c6ae6c69a6c6866c6716c65d6c6496c6366c6226c60e6c5fa6c5e66c5,
        0xd36c5bf6c5ac6c5986c5856c5716c55e6c54b6c5386c5256c5126c4ff6c4ec6c,
        0x4d96c4c66c4b36c4a16c48e6c47b6c4696c4566c4446c4326c41f6c40d6c3fb6,
        0xc3e96c3d76c3c56c3b36c3a16c38f6c37d6c36c6c35a6c3486c3376c3256c314,
        0x6c3026c2f16c2e06c2cf6c2bd6c2ac6c29b6c28a6c2796c2686c2586c2476c23,
        0x66c2266c2156c2046c1f46c1e36c1d36c1c36c1b26c1a26c1926c1826c1726c1,
        0x626c1526c1426c1326c1226c1136c1036c0f36c0e46c0d46c0c56c0b66c0a66c,
        0x0976c0886c0786c0696c05a6c04b6c03c6c02d6c01f6c0106c0016bff26bfe46,
        0xbfd56bfc66bfb86bfaa6bf9b6bf8d6bf7f6bf706bf626bf546bf466bf386bf2a,
        0x6bf1c6bf0e6bf016bef36bee56bed86beca6bebc6beaf6bea16be946be876be7,
        0xa6be6c6be5f6be526be456be386be2b6be1e6be116be056bdf86bdeb6bdde6bd,
        0xd26bdc56bdb96bdac6bda06bd946bd876bd7b6bd6f6bd636bd576bd4b6bd3f6b,
        0xd336bd276bd1b6bd106bd046bcf86bced6bce16bcd66bcca6bcbf6bcb46bca86,
        0xbc9d6bc926bc876bc7c6bc716bc666bc5b6bc506bc456bc3a6bc306bc256bc1a,
        0x6bc106bc056bbfb6bbf06bbe66bbdc6bbd26bbc76bbbd6bbb36bba96bb9f6bb9,
        0x56bb8b6bb826bb786bb6e6bb646bb5b6bb516bb486bb3e6bb356bb2b6bb226bb,
        0x196bb106bb066bafd6baf46baeb6bae26bad96bad16bac86babf6bab66baae6b,
        0xaa56ba9d6ba946ba8c6ba836ba7b6ba736ba6b6ba626ba5a6ba526ba4a6ba426,
        0xba3a6ba336ba2b6ba236ba1b6ba146ba0c6ba056b9fd6b9f66b9ee6b9e76b9e0,
        0x6b9d86b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a16b99a6b9936b98d6b98,
        0x66b97f6b9796b9736b96c6b9666b9606b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b92a6b9246b91e6b9196b9136b90d6b9086b9036b8fd6b8f86b8f36b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8cb6b8c66b8c16b8bd6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8156b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7aff37afc17af5e7aecc7ae0d7ad267ac197aae97a99e7a8387a6bb7a52e7a39,
        0x27a1ea7a03879e8079cc479b067994879789795cb794117925a790a778ef878d,
        0x4e78ba978a0a78870786db7854d783c578243780c677f4f77dde77c7377b0e77,
        0x9ae77853776fe775ae774637731e771dd770a176f6976e3776d0976bdf76ab97,
        0x69987687b767627664d7653b7642e763247621d7611a7601b75f1e75e2575d2f,
        0x75c3d75b4d75a60759767588f757aa756c9755e97550d754337535c75286751b,
        0x4750e37501574f4974e8074db874cf274c2f74b6d74aae749f1749357487b747,
        0xc37470d74659745a6744f57444574398742ec7424174198740f17404b73fa673,
        0xf0373e6273dc173d2273c8573be973b4e73ab473a1c73985738ef7385a737c77,
        0x3735736a37361373585734f77346a733de73354732ca73242731ba73134730ae,
        0x7302a72fa672f2372ea272e2172da172d2272ca372c2672baa72b2e72ab372a3,
        0x9729c072948728d072859727e37276e726fa7268672613725a17252f724be724,
        0x4e723de72370723017229472227721bb7214f720e57207a7201171fa871f3f71,
        0xed771e7071e0a71da471d3e71cd971c7571c1171bae71b4b71ae971a8871a277,
        0x19c67196671907718a871849717eb7178e71731716d4716787161c715c171567,
        0x7150d714b37145a71401713a871350712f9712a27124b711f57119f7114a710f,
        0x5710a07104c70ff970fa570f5270f0070eae70e5c70e0a70db970d6970d1870c,
        0xc870c7970c2a70bdb70b8c70b3e70af170aa370a5670a09709bd709717092570,
        0x8da7088f70844707fa707b0707667071c706d37068a70642705fa705b27056a7,
        0x0523704dc704957044f70409703c37037d70338702f3702ae7026a70226701e2,
        0x7019e7015b70118700d570092700507000e6ffcc6ff8b6ff4a6ff096fec86fe8,
        0x76fe476fe076fdc76fd886fd496fd0a6fccb6fc8c6fc4e6fc106fbd26fb956fb,
        0x576fb1a6fadd6faa06fa646fa286f9ec6f9b06f9746f9396f8fe6f8c36f8886f,
        0x84e6f8136f7d96f79f6f7666f72c6f6f36f6ba6f6816f6486f6106f5d86f5a06,
        0xf5686f5306f4f96f4c16f48a6f4536f41d6f3e66f3b06f37a6f3446f30e6f2d8,
        0x6f2a36f26e6f2396f2046f1cf6f19b6f1666f1326f0fe6f0ca6f0976f0636f03,
        0x06effd6efca6ef976ef646ef326ef006eece6ee9c6ee6a6ee386ee076edd56ed,
        0xa46ed736ed426ed126ece16ecb16ec816ec506ec216ebf16ebc16eb926eb626e,
        0xb336eb046ead56eaa76ea786ea4a6ea1b6e9ed6e9bf6e9926e9646e9366e9096,
        0xe8dc6e8ae6e8816e8556e8286e7fb6e7cf6e7a36e7766e74a6e71e6e6f36e6c7,
        0x6e69c6e6706e6456e61a6e5ef6e5c46e5996e56f6e5446e51a6e4f06e4c66e49,
        0xc6e4726e4486e41e6e3f56e3cc6e3a26e3796e3506e3286e2ff6e2d66e2ae6e2,
        0x856e25d6e2356e20d6e1e56e1bd6e1966e16e6e1476e11f6e0f86e0d16e0aa6e,
        0x0836e05c6e0366e00f6dfe96dfc26df9c6df766df506df2a6df056dedf6deb96,
        0xde946de6f6de496de246ddff6ddda6ddb56dd916dd6c6dd486dd236dcff6dcdb,
        0x6dcb76dc936dc6f6dc4b6dc276dc046dbe06dbbd6db9a6db776db546db316db0,
        0xe6daeb6dac86daa66da836da616da3e6da1c6d9fa6d9d86d9b66d9946d9736d9,
        0x516d9306d90e6d8ed6d8cb6d8aa6d8896d8686d8476d8276d8066d7e56d7c56d,
        0x7a46d7846d7646d7446d7236d7036d6e46d6c46d6a46d6846d6656d6456d6266,
        0xd6076d5e76d5c86d5a96d58a6d56b6d54d6d52e6d50f6d4f16d4d26d4b46d496,
        0x6d4786d4596d43b6d41d6d4006d3e26d3c46d3a76d3896d36c6d34e6d3316d31,
        0x46d2f76d2d96d2bc6d2a06d2836d2666d2496d22d6d2106d1f46d1d86d1bb6d1,
        0x9f6d1836d1676d14b6d12f6d1136d0f86d0dc6d0c06d0a56d0896d06e6d0536d,
        0x0386d01c6d0016cfe66cfcb6cfb16cf966cf7b6cf616cf466cf2c6cf116cef76,
        0xcedd6cec26cea86ce8e6ce746ce5a6ce416ce276ce0d6cdf46cdda6cdc16cda7,
        0x6cd8e6cd756cd5c6cd426cd296cd106ccf76ccdf6ccc66ccad6cc956cc7c6cc6,
        0x46cc4b6cc336cc1a6cc026cbea6cbd26cbba6cba26cb8a6cb726cb5b6cb436cb,
        0x2b6cb146cafc6cae56cace6cab66ca9f6ca886ca716ca5a6ca436ca2c6ca156c,
        0x9fe6c9e86c9d16c9bb6c9a46c98e6c9776c9616c94b6c9346c91e6c9086c8f26,
        0xc8dc6c8c76c8b16c89b6c8856c8706c85a6c8456c82f6c81a6c8056c7ef6c7da,
        0x6c7c56c7b06c79b6c7866c7716c75c6c7486c7336c71e6c70a6c6f56c6e16c6c,
        0xc6c6b86c6a46c6906c67c6c6676c6536c63f6c62c6c6186c6046c5f06c5dd6c5,
        0xc96c5b56c5a26c58f6c57b6c5686c5556c5416c52e6c51b6c5086c4f56c4e26c,
        0x4cf6c4bd6c4aa6c4976c4856c4726c4606c44d6c43b6c4286c4166c4046c3f26,
        0xc3e06c3ce6c3bc6c3aa6c3986c3866c3746c3636c3516c3406c32e6c31d6c30b,
        0x6c2fa6c2e86c2d76c2c66c2b56c2a46c2936c2826c2716c2606c24f6c23f6c22,
        0xe6c21d6c20d6c1fc6c1ec6c1db6c1cb6c1bb6c1aa6c19a6c18a6c17a6c16a6c1,
        0x5a6c14a6c13a6c12a6c11b6c10b6c0fb6c0ec6c0dc6c0cd6c0bd6c0ae6c09f6c,
        0x08f6c0806c0716c0626c0536c0446c0356c0266c0176c0086bffa6bfeb6bfdc6,
        0xbfce6bfbf6bfb16bfa26bf946bf866bf786bf696bf5b6bf4d6bf3f6bf316bf23,
        0x6bf156bf076befa6beec6bede6bed16bec36beb66bea86be9b6be8d6be806be7,
        0x36be666be596be4c6be3f6be326be256be186be0b6bdfe6bdf16bde56bdd86bd,
        0xcc6bdbf6bdb36bda66bd9a6bd8e6bd816bd756bd696bd5d6bd516bd456bd396b,
        0xd2d6bd216bd166bd0a6bcfe6bcf36bce76bcdb6bcd06bcc56bcb96bcae6bca36,
        0xbc976bc8c6bc816bc766bc6b6bc606bc556bc4b6bc406bc356bc2a6bc206bc15,
        0x6bc0b6bc006bbf66bbeb6bbe16bbd76bbcc6bbc26bbb86bbae6bba46bb9a6bb9,
        0x06bb866bb7d6bb736bb696bb606bb566bb4c6bb436bb396bb306bb276bb1d6bb,
        0x146bb0b6bb026baf96baf06bae76bade6bad56bacc6bac46babb6bab26baaa6b,
        0xaa16ba986ba906ba886ba7f6ba776ba6f6ba676ba5e6ba566ba4e6ba466ba3e6,
        0xba376ba2f6ba276ba1f6ba186ba106ba086ba016b9f96b9f26b9eb6b9e36b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
        0x36b97c6b9766b96f6b9696b9636b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92c6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8706b86d6b8696b8666b8636b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 204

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
        checkHeight grid (reachTick 142 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 204 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 204 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 204 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 204 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 204 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 204 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P204
