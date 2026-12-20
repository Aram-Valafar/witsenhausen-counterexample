import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abea7aba87ab3b7aaa57a9e97a90c7a80a7a6ed7a5b67a4677a3047a19,
        0x37a01379e8779cf279b58799b87981779673794cd7932a7918978fe978e4b78c,
        0xb178b1c7898b787fe78675784f278374781fb7808777f1977dae77c4a77aeb77,
        0x9907783b776eb775a07745977318771da770a276f6d76e3e76d1376bec76ac87,
        0x69a97688e767777666376554764487633f7623a761387603a75f3f75e4675d52,
        0x75c5f75b7175a847599b758b4757d1756f075611755357545c75384752b0751d,
        0xd7510d7503f74f7474eaa74de374d1e74c5a74b9974ada74a1c74961748a7747,
        0xef7473974685745d27452174472743c4743187426d741c47411d7407773fd273,
        0xf2f73e8e73ded73d4e73cb173c1573b7a73ae073a48739b07391a73886737f27,
        0x3760736cf7363e735af7352273495734097337e732f57326c731e47315e730d8,
        0x7305372fd072f4d72ecb72e4a72dca72d4b72ccc72c4f72bd272b5672adc72a6,
        0x1729e872970728f8728817280b7279672721726ad7263a725c772556724e5724,
        0x74724057239672328722ba7224d721e1721757210a720a07203671fcd71f6471,
        0xefc71e9571e2e71dc871d6271cfd71c9971c3571bd271b6f71b0d71aab71a4a7,
        0x19e97198971929718ca7186c7180e717b071753716f67169a7163e715e371588,
        0x7152e714d47147b71422713ca713727131a712c37126c71216711c07116a7111,
        0x5710c17106c7101970fc570f7270f1f70ecd70e7b70e2a70dd970d8870d3770c,
        0xe770c9870c4870bfa70bab70b5d70b0f70ac170a7470a27709db7098f7094370,
        0x8f7708ac7086270817707cd7078370739706f0706a77065f70616705ce705877,
        0x053f704f8704b17046b70425703df70399703547030f702ca7028570241701fd,
        0x701b97017670133700f0700ad7006b700296ffe76ffa56ff646ff236fee26fea,
        0x26fe616fe216fde26fda26fd636fd246fce56fca66fc686fc2a6fbec6fbae6fb,
        0x716fb336faf66faba6fa7d6fa416fa056f9c96f98d6f9526f9166f8db6f8a16f,
        0x8666f82c6f7f26f7b86f77e6f7446f70b6f6d26f6996f6606f6286f5ef6f5b76,
        0xf57f6f5486f5106f4d96f4a26f46b6f4346f3fd6f3c76f3916f35b6f3256f2ef,
        0x6f2ba6f2846f24f6f21a6f1e66f1b16f17d6f1486f1146f0e06f0ad6f0796f04,
        0x66f0136efe06efad6ef7a6ef486ef156eee36eeb16ee7f6ee4d6ee1c6edeb6ed,
        0xb96ed886ed576ed276ecf66ecc66ec956ec656ec356ec056ebd66eba66eb776e,
        0xb486eb196eaea6eabb6ea8c6ea5e6ea306ea016e9d36e9a56e9786e94a6e91d6,
        0xe8ef6e8c26e8956e8686e83b6e80f6e7e26e7b66e78a6e75e6e7326e7066e6da,
        0x6e6af6e6836e6586e62d6e6026e5d76e5ac6e5816e5576e52c6e5026e4d86e4a,
        0xe6e4846e45a6e4316e4076e3de6e3b56e38b6e3626e33a6e3116e2e86e2c06e2,
        0x976e26f6e2476e21f6e1f76e1cf6e1a76e1806e1586e1316e1096e0e26e0bb6e,
        0x0946e06e6e0476e0206dffa6dfd36dfad6df876df616df3b6df156def06deca6,
        0xdea56de7f6de5a6de356de106ddeb6ddc66dda16dd7d6dd586dd346dd0f6dceb,
        0x6dcc76dca36dc7f6dc5b6dc386dc146dbf06dbcd6dbaa6db866db636db406db1,
        0xd6dafb6dad86dab56da936da706da4e6da2c6da0a6d9e86d9c66d9a46d9826d9,
        0x606d93f6d91d6d8fc6d8db6d8b96d8986d8776d8566d8356d8156d7f46d7d36d,
        0x7b36d7936d7726d7526d7326d7126d6f26d6d26d6b26d6936d6736d6546d6346,
        0xd6156d5f66d5d76d5b76d5986d57a6d55b6d53c6d51d6d4ff6d4e06d4c26d4a4,
        0x6d4856d4676d4496d42b6d40d6d3ef6d3d26d3b46d3976d3796d35c6d33e6d32,
        0x16d3046d2e76d2ca6d2ad6d2906d2736d2576d23a6d21d6d2016d1e56d1c86d1,
        0xac6d1906d1746d1586d13c6d1206d1046d0e96d0cd6d0b16d0966d07b6d05f6d,
        0x0446d0296d00e6cff36cfd86cfbd6cfa26cf886cf6d6cf526cf386cf1d6cf036,
        0xcee96cecf6ceb46ce9a6ce806ce666ce4d6ce336ce196ce006cde66cdcc6cdb3,
        0x6cd9a6cd806cd676cd4e6cd356cd1c6cd036ccea6ccd16ccb96cca06cc876cc6,
        0xf6cc566cc3e6cc266cc0e6cbf56cbdd6cbc56cbad6cb956cb7e6cb666cb4e6cb,
        0x366cb1f6cb076caf06cad86cac16caaa6ca936ca7c6ca656ca4e6ca376ca206c,
        0xa096c9f26c9dc6c9c56c9af6c9986c9826c96b6c9556c93f6c9296c9136c8fd6,
        0xc8e76c8d16c8bb6c8a56c8906c87a6c8646c84f6c8396c8246c80f6c7f96c7e4,
        0x6c7cf6c7ba6c7a56c7906c77b6c7666c7516c73d6c7286c7136c6ff6c6ea6c6d,
        0x66c6c26c6ad6c6996c6856c6716c65d6c6496c6356c6216c60d6c5fa6c5e66c5,
        0xd26c5bf6c5ab6c5986c5846c5716c55e6c54a6c5376c5246c5116c4fe6c4eb6c,
        0x4d86c4c66c4b36c4a06c48e6c47b6c4686c4566c4446c4316c41f6c40d6c3fb6,
        0xc3e86c3d66c3c46c3b26c3a06c38f6c37d6c36b6c3596c3486c3366c3256c313,
        0x6c3026c2f16c2df6c2ce6c2bd6c2ac6c29b6c28a6c2796c2686c2576c2476c23,
        0x66c2256c2156c2046c1f46c1e36c1d36c1c26c1b26c1a26c1926c1826c1726c1,
        0x626c1526c1426c1326c1226c1126c1036c0f36c0e46c0d46c0c56c0b56c0a66c,
        0x0976c0876c0786c0696c05a6c04b6c03c6c02d6c01e6c00f6c0016bff26bfe36,
        0xbfd56bfc66bfb86bfa96bf9b6bf8d6bf7e6bf706bf626bf546bf466bf386bf2a,
        0x6bf1c6bf0e6bf006bef36bee56bed76beca6bebc6beaf6bea16be946be876be7,
        0x96be6c6be5f6be526be456be386be2b6be1e6be116be046bdf86bdeb6bdde6bd,
        0xd26bdc56bdb96bdac6bda06bd946bd876bd7b6bd6f6bd636bd576bd4b6bd3f6b,
        0xd336bd276bd1b6bd0f6bd046bcf86bced6bce16bcd66bcca6bcbf6bcb36bca86,
        0xbc9d6bc926bc876bc7c6bc716bc666bc5b6bc506bc456bc3a6bc2f6bc256bc1a,
        0x6bc106bc056bbfb6bbf06bbe66bbdc6bbd16bbc76bbbd6bbb36bba96bb9f6bb9,
        0x56bb8b6bb816bb786bb6e6bb646bb5b6bb516bb486bb3e6bb356bb2b6bb226bb,
        0x196bb106bb066bafd6baf46baeb6bae26bad96bad16bac86babf6bab66baae6b,
        0xaa56ba9d6ba946ba8c6ba836ba7b6ba736ba6b6ba626ba5a6ba526ba4a6ba426,
        0xba3a6ba336ba2b6ba236ba1b6ba146ba0c6ba056b9fd6b9f66b9ee6b9e76b9e0,
        0x6b9d86b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a16b99a6b9936b98c6b98,
        0x66b97f6b9796b9726b96c6b9666b9606b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b92a6b9246b91e6b9186b9136b90d6b9086b9036b8fd6b8f86b8f36b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8cb6b8c66b8c16b8bd6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a26b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf57abc97ab717aaf07aa477a9797a88a7a77a7a6507a50d7a3b47a24a7a0d,
        0x179f4b79dba79c2379a86798e5797427959d793f979257790b678f1778d7c78b,
        0xe478a51788c278737785b178430782b57813f77fce77e6177cfa77b9877a3c77,
        0x8e47779277644774fb773b7772787713d7700676ed476da776c7e76b5976a377,
        0x691a76802766ec765db764cd763c2762bb761b8760b875fbb75ec275dcb75cd8,
        0x75be775afa75a0f75927758427575f75680755a2754c8753ef75319752467517,
        0x5750a674fd974f0e74e4674d8074cbb74bf974b3974a7a749be749037484b747,
        0x94746de7462b74579744c97441a7436e742c27421974170740ca7402473f8173,
        0xede73e3d73d9e73cff73c6273bc773b2d73a94739fc73965738d07383c737a97,
        0x371773686735f773568734db7344f733c373339732b073228731a17311b73095,
        0x7301172f8e72f0c72e8a72e0a72d8a72d0b72c8d72c1072b9472b1972a9e72a2,
        0x5729ac72934728bc72846727d07275b726e772673726007258e7251d724ac724,
        0x3c723cd7235e722f17228372217721ab7213f720d57206b7200171f9871f3071,
        0xec871e6171dfb71d9571d3071ccb71c6771c0371ba071b3e71adc71a7a71a197,
        0x19b971959718fa7189b7183d717df7178171725716c87166c71611715b67155b,
        0x71501714a87144e713f67139e71346712ee7129771241711eb7119571140710e,
        0xb710967104270fef70f9b70f4970ef670ea470e5270e0170db070d6070d0f70c,
        0xc070c7070c2170bd270b8470b3670ae870a9b70a4e70a01709b5709697091d70,
        0x8d2708877083c707f2707a87075e70715706cc706837063a705f2705aa705637,
        0x051c704d57048e7044870402703bc7037670331702ec702a8702637021f701db,
        0x701987015470111700cf7008c7004a700086ffc66ff856ff446ff036fec26fe8,
        0x26fe416fe016fdc26fd826fd436fd046fcc56fc876fc496fc0b6fbcd6fb8f6fb,
        0x526fb156fad86fa9b6fa5f6fa236f9e76f9ab6f96f6f9346f8f96f8be6f8836f,
        0x8496f80f6f7d56f79b6f7616f7286f6ee6f6b56f67d6f6446f60c6f5d36f59b6,
        0xf5636f52c6f4f46f4bd6f4866f44f6f4196f3e26f3ac6f3766f3406f30a6f2d4,
        0x6f29f6f26a6f2356f2006f1cb6f1976f1626f12e6f0fa6f0c76f0936f05f6f02,
        0xc6eff96efc66ef936ef616ef2e6eefc6eeca6ee986ee666ee356ee036edd26ed,
        0xa16ed706ed3f6ed0e6ecde6ecad6ec7d6ec4d6ec1d6ebee6ebbe6eb8f6eb5f6e,
        0xb306eb016ead26eaa46ea756ea476ea186e9ea6e9bc6e98f6e9616e9336e9066,
        0xe8d96e8ac6e87f6e8526e8256e7f86e7cc6e7a06e7746e7486e71c6e6f06e6c4,
        0x6e6996e66d6e6426e6176e5ec6e5c16e5976e56c6e5426e5176e4ed6e4c36e49,
        0x96e46f6e4466e41c6e3f36e3c96e3a06e3776e34e6e3256e2fc6e2d46e2ab6e2,
        0x836e25b6e2336e20b6e1e36e1bb6e1936e16c6e1446e11d6e0f66e0cf6e0a86e,
        0x0816e05a6e0346e00d6dfe76dfc06df9a6df746df4e6df286df036dedd6deb76,
        0xde926de6d6de476de226ddfd6ddd86ddb46dd8f6dd6a6dd466dd216dcfd6dcd9,
        0x6dcb56dc916dc6d6dc496dc266dc026dbdf6dbbb6db986db756db526db2f6db0,
        0xc6dae96dac76daa46da816da5f6da3d6da1b6d9f96d9d76d9b56d9936d9716d9,
        0x4f6d92e6d90d6d8eb6d8ca6d8a96d8886d8676d8466d8256d8046d7e46d7c36d,
        0x7a36d7826d7626d7426d7226d7026d6e26d6c26d6a36d6836d6636d6446d6256,
        0xd6056d5e66d5c76d5a86d5896d56a6d54b6d52d6d50e6d4f06d4d16d4b36d494,
        0x6d4766d4586d43a6d41c6d3fe6d3e16d3c36d3a56d3886d36a6d34d6d3306d31,
        0x26d2f56d2d86d2bb6d29e6d2826d2656d2486d22c6d20f6d1f36d1d66d1ba6d1,
        0x9e6d1826d1666d14a6d12e6d1126d0f66d0db6d0bf6d0a46d0886d06d6d0526d,
        0x0366d01b6d0006cfe56cfca6cfb06cf956cf7a6cf606cf456cf2b6cf106cef66,
        0xcedc6cec16cea76ce8d6ce736ce5a6ce406ce266ce0c6cdf36cdd96cdc06cda6,
        0x6cd8d6cd746cd5b6cd426cd286cd106ccf76ccde6ccc56ccac6cc946cc7b6cc6,
        0x36cc4a6cc326cc1a6cc016cbe96cbd16cbb96cba16cb896cb726cb5a6cb426cb,
        0x2b6cb136cafc6cae46cacd6cab66ca9e6ca876ca706ca596ca426ca2b6ca146c,
        0x9fe6c9e76c9d06c9ba6c9a36c98d6c9776c9606c94a6c9346c91e6c9086c8f26,
        0xc8dc6c8c66c8b06c89a6c8856c86f6c85a6c8446c82f6c8196c8046c7ef6c7da,
        0x6c7c46c7af6c79a6c7856c7716c75c6c7476c7326c71e6c7096c6f56c6e06c6c,
        0xc6c6b86c6a36c68f6c67b6c6676c6536c63f6c62b6c6176c6036c5f06c5dc6c5,
        0xc86c5b56c5a16c58e6c57b6c5676c5546c5416c52e6c51b6c5086c4f56c4e26c,
        0x4cf6c4bc6c4a96c4976c4846c4726c45f6c44d6c43a6c4286c4166c4046c3f16,
        0xc3df6c3cd6c3bb6c3a96c3986c3866c3746c3626c3516c33f6c32e6c31c6c30b,
        0x6c2f96c2e86c2d76c2c66c2b56c2a36c2926c2816c2716c2606c24f6c23e6c22,
        0xd6c21d6c20c6c1fc6c1eb6c1db6c1cb6c1ba6c1aa6c19a6c18a6c17a6c16a6c1,
        0x5a6c14a6c13a6c12a6c11a6c10b6c0fb6c0eb6c0dc6c0cc6c0bd6c0ae6c09e6c,
        0x08f6c0806c0716c0626c0526c0436c0356c0266c0176c0086bff96bfeb6bfdc6,
        0xbfcd6bfbf6bfb16bfa26bf946bf856bf776bf696bf5b6bf4d6bf3f6bf316bf23,
        0x6bf156bf076bef96beec6bede6bed06bec36beb56bea86be9b6be8d6be806be7,
        0x36be666be586be4b6be3e6be316be246be186be0b6bdfe6bdf16bde56bdd86bd,
        0xcb6bdbf6bdb26bda66bd9a6bd8d6bd816bd756bd696bd5d6bd516bd456bd396b,
        0xd2d6bd216bd156bd0a6bcfe6bcf26bce76bcdb6bcd06bcc46bcb96bcae6bca36,
        0xbc976bc8c6bc816bc766bc6b6bc606bc556bc4a6bc406bc356bc2a6bc206bc15,
        0x6bc0a6bc006bbf66bbeb6bbe16bbd76bbcc6bbc26bbb86bbae6bba46bb9a6bb9,
        0x06bb866bb7d6bb736bb696bb5f6bb566bb4c6bb436bb396bb306bb276bb1d6bb,
        0x146bb0b6bb026baf96baf06bae76bade6bad56bacc6bac36babb6bab26baa96b,
        0xaa16ba986ba906ba886ba7f6ba776ba6f6ba666ba5e6ba566ba4e6ba466ba3e6,
        0xba366ba2f6ba276ba1f6ba176ba106ba086ba016b9f96b9f26b9eb6b9e36b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9966b9906b9896b98,
        0x36b97c6b9766b96f6b9696b9636b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92c6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8786b8746b8706b86d6b8696b8666b8636b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 203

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
        checkHeight grid (reachTick 142 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 203 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 203 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 203 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 203 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 203 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 203 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P203
