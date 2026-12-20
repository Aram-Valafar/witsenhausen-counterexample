import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bef78bbc78b6778af278a5e789af788e1787fd78701785f0784cc7839,
        0x9782577810877fae77e4d77ce477b7677a047788d777167759e77425772ab771,
        0x3376fbe76e4976cd776b67769fb768927672d765cb7646e76312761bc7606a75,
        0xf1b75dd175c8a75b4775a09758ce7579775665755357540a752e3751bf7509f7,
        0x4f8274e6974d5474c4174b3374a277491f7481a74718746197451d744247432e,
        0x7423a7414a7405c73f7173e8873da273cbf73bde73b0073a247394a738727379,
        0xd736ca735f97352a7345e73393732cb732047313f7307d72fbc72efd72e3f72d,
        0x8472cca72c1272b5c72aa7729f47294372893727e5727387268d725e37253a72,
        0x493723ee7234a722a77220572165720c77202971f8d71ef271e5871dbf71d287,
        0x1c9171bfc71b6871ad571a44719b37192371895718077177b716ef71665715db,
        0x71552714cb71444713be7133a712b671233711b17112f710af7102f70fb170f3,
        0x370eb670e3a70dbe70d4470cca70c5170bd870b6170aea70a74709fe7098a709,
        0x16708a270830707be7074d706dc7066c705fd7058f70521704b370447703db70,
        0x36f703047029a70231701c87015f700f770090700296ffc36ff5d6fef86fe946,
        0xfe306fdcc6fd696fd076fca56fc436fbe26fb826fb226fac36fa646fa056f9a7,
        0x6f94a6f8ed6f8906f8346f7d86f77d6f7226f6c86f66e6f6146f5bb6f5636f50,
        0xb6f4b36f45b6f4046f3ae6f3586f3026f2ad6f2586f2036f1af6f15b6f1086f0,
        0xb56f0626f0106efbe6ef6d6ef1b6eecb6ee7a6ee2a6edda6ed8b6ed3c6eced6e,
        0xc9f6ec516ec036ebb66eb696eb1c6eacf6ea836ea386e9ec6e9a16e9566e90c6,
        0xe8c26e8786e82e6e7e56e79c6e7536e70b6e6c36e67b6e6346e5ec6e5a56e55f,
        0x6e5186e4d26e48c6e4476e4026e3bd6e3786e3336e2ef6e2ab6e2686e2246e1e,
        0x16e19e6e15c6e1196e0d76e0956e0536e0126dfd16df906df4f6df0f6decf6de,
        0x8f6de4f6de106ddd06dd916dd536dd146dcd66dc986dc5a6dc1c6dbdf6dba16d,
        0xb646db286daeb6daaf6da736da376d9fb6d9c06d9846d9496d90e6d8d46d8996,
        0xd85f6d8256d7eb6d7b16d7786d73f6d7066d6cd6d6946d65c6d6236d5eb6d5b3,
        0x6d57b6d5446d50d6d4d56d49e6d4686d4316d3fb6d3c46d38e6d3586d3236d2e,
        0xd6d2b86d2826d24d6d2196d1e46d1af6d17b6d1476d1136d0df6d0ab6d0786d0,
        0x456d0116cfde6cfac6cf796cf466cf146cee26ceb06ce7e6ce4c6ce1b6cde96c,
        0xdb86cd876cd566cd256ccf46ccc46cc946cc636cc336cc036cbd46cba46cb756,
        0xcb456cb166cae76cab86ca8a6ca5b6ca2d6c9fe6c9d06c9a26c9746c9466c919,
        0x6c8eb6c8be6c8916c8646c8376c80a6c7dd6c7b16c7846c7586c72c6c7006c6d,
        0x46c6a86c67d6c6516c6266c5fb6c5d06c5a56c57a6c54f6c5246c4fa6c4d06c4,
        0xa56c47b6c4516c4276c3fe6c3d46c3ab6c3816c3586c32f6c3066c2dd6c2b46c,
        0x28b6c2636c23a6c2126c1ea6c1c26c19a6c1726c14a6c1236c0fb6c0d46c0ac6,
        0xc0856c05e6c0376c0106bfea6bfc36bf9c6bf766bf506bf296bf036bedd6beb8,
        0x6be926be6c6be476be216bdfc6bdd76bdb16bd8c6bd676bd436bd1e6bcf96bcd,
        0x56bcb06bc8c6bc686bc446bc206bbfc6bbd86bbb46bb916bb6d6bb4a6bb266bb,
        0x036bae06babd6ba9a6ba776ba546ba326ba0f6b9ed6b9ca6b9a86b9866b9646b,
        0x9426b9206b8fe6b8dc6b8bb6b8996b8786b8576b8356b8146b7f36b7d26b7b16,
        0xb7906b7706b74f6b72f6b70e6b6ee6b6ce6b6ad6b68d6b66d6b64d6b62e6b60e,
        0x6b5ee6b5cf6b5af6b5906b5706b5516b5326b5136b4f46b4d56b4b66b4986b47,
        0x96b45a6b43c6b41e6b3ff6b3e16b3c36b3a56b3876b3696b34b6b32e6b3106b2,
        0xf26b2d56b2b76b29a6b27d6b2606b2436b2266b2096b1ec6b1cf6b1b26b1966b,
        0x1796b15d6b1406b1246b1086b0ec6b0d06b0b46b0986b07c6b0606b0446b0296,
        0xb00d6aff26afd66afbb6afa06af856af6a6af4f6af346af196aefe6aee36aec9,
        0x6aeae6ae946ae796ae5f6ae456ae2a6ae106adf66addc6adc26ada86ad8f6ad7,
        0x56ad5b6ad426ad286ad0f6acf56acdc6acc36acaa6ac916ac786ac5f6ac466ac,
        0x2d6ac146abfc6abe36abcb6abb26ab9a6ab826ab696ab516ab396ab216ab096a,
        0xaf16aad96aac26aaaa6aa926aa7b6aa636aa4c6aa346aa1d6aa066a9ef6a9d86,
        0xa9c16a9aa6a9936a97c6a9656a94f6a9386a9216a90b6a8f46a8de6a8c86a8b1,
        0x6a89b6a8856a86f6a8596a8436a82d6a8186a8026a7ec6a7d76a7c16a7ab6a79,
        0x66a7816a76b6a7566a7416a72c6a7176a7026a6ed6a6d86a6c36a6af6a69a6a6,
        0x856a6716a65c6a6486a6346a61f6a60b6a5f76a5e36a5cf6a5bb6a5a76a5936a,
        0x57f6a56b6a5586a5446a5316a51d6a50a6a4f66a4e36a4d06a4bc6a4a96a4966,
        0xa4836a4706a45d6a44b6a4386a4256a4126a4006a3ed6a3db6a3c86a3b66a3a4,
        0x6a3916a37f6a36d6a35b6a3496a3376a3256a3136a3026a2f06a2de6a2cd6a2b,
        0xb6a2a96a2986a2876a2756a2646a2536a2426a2316a2206a20f6a1fe6a1ed6a1,
        0xdc6a1cb6a1bb6a1aa6a1996a1896a1796a1686a1586a1476a1376a1276a1176a,
        0x1076a0f76a0e76a0d76a0c76a0b76a0a86a0986a0886a0796a0696a05a6a04b6,
        0xa03b6a02c6a01d6a00e69fff69ff069fe169fd269fc369fb469fa569f9669f88,
        0x69f7969f6b69f5c69f4e69f3f69f3169f2369f1569f0669ef869eea69edc69ec,
        0xe69ec069eb369ea569e9769e8969e7c69e6e69e6169e5369e4669e3969e2b69e,
        0x1e69e1169e0469df769dea69ddd69dd069dc369db669daa69d9d69d9069d8469,
        0xd7769d6b69d5e69d5269d4669d3a69d2d69d2169d1569d0969cfd69cf169ce56,
        0x9cda69cce69cc269cb769cab69c9f69c9469c8969c7d69c7269c6769c5b69c50,
        0x69c4569c3a69c2f69c2469c1969c0f69c0469bf969bee69be469bd969bcf69bc,
        0x469bba69bb069ba569b9b69b9169b8769b7d69b7369b6969b5f69b5569b4b69b,
        0x4269b3869b2e69b2569b1b69b1269b0869aff69af669aec69ae369ada69ad169,
        0xac869abf69ab669aad69aa569a9c69a9369a8a69a8269a7969a7169a6869a606,
        0x9a5869a5069a4769a3f69a3769a2f69a2769a1f69a1769a1069a0869a00699f8,
        0x699f1699e9699e2699da699d3699cc699c4699bd699b6699af699a8699a16999,
        0xa699936998c699866997f69978699726996b699656995e69958699526994b699,
        0x456993f69939699336992d69927699216991b69916699106990a69905698ff69,
        0x8fa698f4698ef698ea698e4698df698da698d5698d0698cb698c6698c1698bd6,
        0x98b8698b3698af698aa698a6698a16989d6989969894698906988c6988869884,
        0x698806987c6987869874698716986d6986969866698626985f6985c698586985,
        0x5698526984f6984c698496984669843698406983d6983a698386983569833698,
        0x306982e6982b69829698276982569823698216981f6981d6981b698196981769,
        0x8166981469812698116980f6980e6980d6980c6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bf778bd578b9178b2c78aa778a06789477886e7877e786777855c78431782f,
        0x6781ae7805977efc77d9677c2b77abb77947777d077658774df77366771ed770,
        0x7676f0176d8e76c1d76aaf76945767de7667a7651b763be762667611175fc175,
        0xe7475d2c75be775aa67596a75832756fd755cc7549f75375752507512e7500f7,
        0x4ef574ddd74cca74bb974aac749a27489b74798746977459a7449f743a8742b3,
        0x741c1740d273fe673efc73e1573d3073c4e73b6e73a91739b6738dd738077373,
        0x37366173591734c4733f87332e73267731a1730dd7301c72f5c72e9e72de172d,
        0x2772c6e72bb772b0172a4d7299b728ea7283b7278e726e2726377258e724e772,
        0x4407239b722f872256721b5721167207871fdb71f3f71ea471e0b71d7371cdc7,
        0x1c4771bb271b1e71a8c719fb7196b718dc7184e717c171735716a97161f71596,
        0x7150e71487714017137c712f771274711f171170710ef7106f70ff070f7270ef,
        0x470e7870dfc70d8170d0670c8d70c1470b9c70b2570aaf70a39709c470950708,
        0xdc70869707f77078570714706a470635705c670558704ea7047d70411703a570,
        0x33a702cf70265701fc701937012b700c37005c6fff66ff906ff2b6fec66fe626,
        0xfdfe6fd9a6fd386fcd66fc746fc136fbb26fb526faf26fa936fa346f9d66f978,
        0x6f91b6f8be6f8626f8066f7aa6f74f6f6f56f69b6f6416f5e86f58f6f5376f4d,
        0xf6f4876f4306f3d96f3836f32d6f2d76f2826f22d6f1d96f1856f1326f0de6f0,
        0x8c6f0396efe76ef956ef446eef36eea26ee526ee026edb36ed636ed146ecc66e,
        0xc786ec2a6ebdc6eb8f6eb426eaf66eaa96ea5d6ea126e9c76e97c6e9316e8e76,
        0xe89d6e8536e80a6e7c06e7786e72f6e6e76e69f6e6576e6106e5c96e5826e53b,
        0x6e4f56e4af6e46a6e4246e3df6e39a6e3566e3116e2cd6e2896e2466e2036e1c,
        0x06e17d6e13a6e0f86e0b66e0746e0336dff16dfb06df706df2f6deef6deaf6de,
        0x6f6de2f6ddf06ddb16dd726dd336dcf56dcb76dc796dc3b6dbfd6dbc06db836d,
        0xb466db096dacd6da916da556da196d9dd6d9a26d9676d92c6d8f16d8b66d87c6,
        0xd8426d8086d7ce6d7956d75b6d7226d6e96d6b06d6786d63f6d6076d5cf6d597,
        0x6d5606d5286d4f16d4ba6d4836d44c6d4166d3df6d3a96d3736d33d6d3086d2d,
        0x26d29d6d2686d2336d1fe6d1ca6d1956d1616d12d6d0f96d0c56d0926d05e6d0,
        0x2b6cff86cfc56cf926cf606cf2d6cefb6cec96ce976ce656ce336ce026cdd16c,
        0xd9f6cd6e6cd3d6cd0d6ccdc6ccac6cc7c6cc4b6cc1b6cbec6cbbc6cb8c6cb5d6,
        0xcb2e6caff6cad06caa16ca726ca446ca156c9e76c9b96c98b6c95d6c9306c902,
        0x6c8d56c8a76c87a6c84d6c8206c7f46c7c76c79b6c76e6c7426c7166c6ea6c6b,
        0xe6c6936c6676c63c6c6106c5e56c5ba6c58f6c5646c53a6c50f6c4e56c4ba6c4,
        0x906c4666c43c6c4136c3e96c3bf6c3966c36d6c3436c31a6c2f16c2c86c2a06c,
        0x2776c24f6c2266c1fe6c1d66c1ae6c1866c15e6c1366c10f6c0e76c0c06c0996,
        0xc0726c04b6c0246bffd6bfd66bfb06bf896bf636bf3d6bf166bef06beca6bea5,
        0x6be7f6be596be346be0e6bde96bdc46bd9f6bd7a6bd556bd306bd0c6bce76bcc,
        0x26bc9e6bc7a6bc566bc326bc0e6bbea6bbc66bba26bb7f6bb5b6bb386bb156ba,
        0xf16bace6baab6ba896ba666ba436ba206b9fe6b9dc6b9b96b9976b9756b9536b,
        0x9316b90f6b8ed6b8cc6b8aa6b8896b8676b8466b8256b8046b7e36b7c26b7a16,
        0xb7806b75f6b73f6b71e6b6fe6b6de6b6bd6b69d6b67d6b65d6b63d6b61e6b5fe,
        0x6b5de6b5bf6b59f6b5806b5616b5426b5226b5036b4e56b4c66b4a76b4886b46,
        0xa6b44b6b42d6b40e6b3f06b3d26b3b46b3966b3786b35a6b33c6b31f6b3016b2,
        0xe46b2c66b2a96b28b6b26e6b2516b2346b2176b1fa6b1dd6b1c16b1a46b1876b,
        0x16b6b14f6b1326b1166b0fa6b0de6b0c26b0a66b08a6b06e6b0526b0376b01b6,
        0xb0006afe46afc96afad6af926af776af5c6af416af266af0b6aef16aed66aebb,
        0x6aea16ae866ae6c6ae526ae376ae1d6ae036ade96adcf6adb56ad9b6ad826ad6,
        0x86ad4e6ad356ad1c6ad026ace96acd06acb66ac9d6ac846ac6b6ac526ac3a6ac,
        0x216ac086abf06abd76abbf6aba66ab8e6ab766ab5d6ab456ab2d6ab156aafd6a,
        0xae56aace6aab66aa9e6aa876aa6f6aa586aa406aa296aa126a9fa6a9e36a9cc6,
        0xa9b56a99e6a9876a9716a95a6a9436a92d6a9166a9006a8e96a8d36a8bd6a8a6,
        0x6a8906a87a6a8646a84e6a8386a8226a80d6a7f76a7e16a7cc6a7b66a7a16a78,
        0xb6a7766a7616a74c6a7366a7216a70c6a6f76a6e36a6ce6a6b96a6a46a6906a6,
        0x7b6a6676a6526a63e6a6296a6156a6016a5ed6a5d96a5c56a5b16a59d6a5896a,
        0x5756a5626a54e6a53a6a5276a5136a5006a4ed6a4d96a4c66a4b36a4a06a48d6,
        0xa47a6a4676a4546a4416a42e6a41c6a4096a3f66a3e46a3d26a3bf6a3ad6a39b,
        0x6a3886a3766a3646a3526a3406a32e6a31c6a30a6a2f96a2e76a2d56a2c46a2b,
        0x26a2a16a28f6a27e6a26d6a25b6a24a6a2396a2286a2176a2066a1f56a1e46a1,
        0xd46a1c36a1b26a1a26a1916a1816a1706a1606a1506a13f6a12f6a11f6a10f6a,
        0x0ff6a0ef6a0df6a0cf6a0bf6a0b06a0a06a0906a0816a0716a0626a0526a0436,
        0xa0346a0246a0156a00669ff769fe869fd969fca69fbb69fac69f9e69f8f69f80,
        0x69f7269f6369f5569f4669f3869f2a69f1c69f0d69eff69ef169ee369ed569ec,
        0x769eb969eac69e9e69e9069e8369e7569e6869e5a69e4d69e3f69e3269e2569e,
        0x1869e0a69dfd69df069de369dd669dca69dbd69db069da369d9769d8a69d7e69,
        0xd7169d6569d5869d4c69d4069d3369d2769d1b69d0f69d0369cf769ceb69ce06,
        0x9cd469cc869cbc69cb169ca569c9a69c8e69c8369c7869c6c69c6169c5669c4b,
        0x69c4069c3569c2a69c1f69c1469c0969bfe69bf469be969bdf69bd469bca69bb,
        0xf69bb569baa69ba069b9669b8c69b8269b7869b6e69b6469b5a69b5069b4669b,
        0x3d69b3369b2a69b2069b1669b0d69b0469afa69af169ae869adf69ad669acd69,
        0xac469abb69ab269aa969aa069a9769a8f69a8669a7e69a7569a6d69a6469a5c6,
        0x9a5469a4b69a4369a3b69a3369a2b69a2369a1b69a1369a0c69a04699fc699f5,
        0x699ed699e6699de699d7699cf699c8699c1699ba699b3699ab699a46999e6999,
        0x76999069989699826997c699756996e69968699616995b699556994e69948699,
        0x426993c69936699306992a699246991e69918699136990d6990769902698fc69,
        0x8f7698f2698ec698e7698e2698dd698d8698d3698ce698c9698c4698bf698ba6,
        0x98b6698b1698ac698a8698a36989f6989b69896698926988e6988a6988669882,
        0x6987e6987a69876698736986f6986b6986869864698616985d6985a698576985,
        0x3698506984d6984a6984769844698416983e6983c69839698366983469831698,
        0x2f6982d6982a69828698266982469822698206981e6981c6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 195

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
        checkHeight grid (reachTick 134 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 134 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 134 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 195 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 195 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 134 195 :=
    (Slice.join 137663
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 195 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 195 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 134 195 :=
    (Slice.join 137663
        range430_0
        range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 134 195 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P195
