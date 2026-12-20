import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783fc783f2783e0783c7783a778381783537831f782e5782a47825d7821,
        0x0781be7816578107780a47803b77fcf77f5d77ee777e6c77dee77d6c77ce677c,
        0x5d77bd177b4277ab077a1c77985778ec77850777b37771577674775d27752f77,
        0x48b773e67733f77298771f0771487709f76ff676f4d76ea376df976d4f76ca57,
        0x6bfc76b5276aa9769ff76956768ae768057675e766b67661076569764c47641e,
        0x7637a762d67623376190760ef7604e75fad75f0e75e6f75dd175d3475c9775bf,
        0xc75b6175ac775a2e75995758fe75867757d17573c756a87561575582754f1754,
        0x60753d075341752b375225751987510d7508274ff774f6e74ee674e5e74dd774,
        0xd5174ccb74c4774bc374b4074abe74a3c749bc7493c748bc7483e747c0747437,
        0x46c77464b745d174556744dd74464743ec74375742fe74289742137419f7412b,
        0x740b77404573fd373f6173ef173e8173e1173da273d3473cc673c5973bed73b8,
        0x173b1673aab73a41739d87396f739067389f73837737d17376b73705736a0736,
        0x3b735d77357473511734ae7344c733eb7338a73329732c97326a7320b731ac73,
        0x14e730f0730937303772fda72f7f72f2372ec872e6e72e1472dbb72d6172d097,
        0x2cb172c5972c0172baa72b5472afd72aa872a52729fd729a97295572901728ad,
        0x7285a72808727b57276472712726c17267072620725d07258072531724e27249,
        0x372445723f7723a97235c7230f722c2722767222a721de7219372148720fd720,
        0xb3720697201f71fd671f8d71f4471efc71eb371e6c71e2471ddd71d9671d4f71,
        0xd0971cc271c7d71c3771bf271bad71b6871b2471adf71a9c71a5871a15719d17,
        0x198f7194c7190a718c8718867184471803717c2717817174171700716c071681,
        0x7164171602715c3715847154571507714c97148b7144d71410713d3713967135,
        0x97131c712e0712a4712687122d711f1711b67117b7114071106710cb71091710,
        0x577101d70fe470faa70f7170f3870f0070ec770e8f70e5770e1f70de770db070,
        0xd7870d4170d0a70cd370c9d70c6670c3070bfa70bc470b8f70b5970b2470aef7,
        0x0aba70a8570a5170a1c709e8709b4709807094c70919708e5708b27087f7084c,
        0x7081a707e7707b570783707517071f706ed706bc7068a7065970628705f7705c,
        0x670596705657053570505704d5704a5704767044670417703e8703b97038a703,
        0x5b7032c702fe702d0702a1702737024670218701ea701bd70190701627013570,
        0x108700dc700af70083700567002a6fffe6ffd26ffa66ff7b6ff4f6ff246fef86,
        0xfecd6fea26fe776fe4d6fe226fdf86fdcd6fda36fd796fd4f6fd256fcfb6fcd2,
        0x6fca86fc7f6fc566fc2d6fc046fbdb6fbb26fb896fb616fb386fb106fae86fac,
        0x06fa986fa706fa496fa216f9fa6f9d26f9ab6f9846f95d6f9366f90f6f8e96f8,
        0xc26f89c6f8756f84f6f8296f8036f7dd6f7b86f7926f76c6f7476f7226f6fc6f,
        0x6d76f6b26f68d6f6686f6446f61f6f5fb6f5d66f5b26f58e6f56a6f5466f5226,
        0xf4fe6f4da6f4b76f4936f4706f44d6f42a6f4066f3e46f3c16f39e6f37b6f359,
        0x6f3366f3146f2f16f2cf6f2ad6f28b6f2696f2476f2266f2046f1e26f1c16f1a,
        0x06f17e6f15d6f13c6f11b6f0fa6f0d96f0b96f0986f0786f0576f0376f0176ef,
        0xf66efd66efb66ef966ef776ef576ef376ef186eef86eed96eeb96ee9a6ee7b6e,
        0xe5c6ee3d6ee1e6edff6ede16edc26eda46ed856ed676ed486ed2a6ed0c6ecee6,
        0xecd06ecb26ec946ec776ec596ec3c6ec1e6ec016ebe36ebc66eba96eb8c6eb6f,
        0x6eb526eb356eb186eafc6eadf6eac36eaa66ea8a6ea6e6ea516ea356ea196e9f,
        0xd6e9e16e9c56e9aa6e98e6e9726e9576e93b6e9206e9056e8ea6e8ce6e8b36e8,
        0x986e87d6e8626e8486e82d6e8126e7f86e7dd6e7c36e7a96e78e6e7746e75a6e,
        0x7406e7266e70c6e6f26e6d86e6bf6e6a56e68b6e6726e6586e63f6e6266e60d6,
        0xe5f36e5da6e5c16e5a86e58f6e5776e55e6e5456e52d6e5146e4fc6e4e36e4cb,
        0x6e4b36e49a6e4826e46a6e4526e43a6e4226e40b6e3f36e3db6e3c46e3ac6e39,
        0x56e37d6e3666e34f6e3376e3206e3096e2f26e2db6e2c46e2ad6e2976e2806e2,
        0x696e2536e23c6e2266e20f6e1f96e1e36e1cd6e1b66e1a06e18a6e1746e15f6e,
        0x1496e1336e11d6e1086e0f26e0dd6e0c76e0b26e09c6e0876e0726e05d6e0486,
        0xe0336e01e6e0096dff46dfdf6dfca6dfb66dfa16df8d6df786df646df4f6df3b,
        0x6df276df126defe6deea6ded66dec26deae6de9b6de876de736de5f6de4c6de3,
        0x86de256de116ddfe6ddeb6ddd76ddc46ddb16dd9e6dd8b6dd786dd656dd526dd,
        0x3f6dd2d6dd1a6dd076dcf56dce26dcd06dcbd6dcab6dc996dc866dc746dc626d,
        0xc506dc3e6dc2c6dc1a6dc086dbf66dbe56dbd36dbc16dbb06db9e6db8d6db7b6,
        0xdb6a6db596db476db366db256db146db036daf26dae16dad06dabf6daaf6da9e,
        0x6da8d6da7d6da6c6da5c6da4b6da3b6da2a6da1a6da0a6d9fa6d9ea6d9d96d9c,
        0x96d9ba6d9aa6d99a6d98a6d97a6d96a6d95b6d94b6d93c6d92c6d91d6d90d6d8,
        0xfe6d8ef6d8e06d8d06d8c16d8b26d8a36d8946d8856d8766d8686d8596d84a6d,
        0x83c6d82d6d81e6d8106d8016d7f36d7e56d7d66d7c86d7ba6d7ac6d79e6d7906,
        0xd7826d7746d7666d7586d74a6d73d6d72f6d7216d7146d7066d6f96d6eb6d6de,
        0x6d6d16d6c36d6b66d6a96d69c6d68f6d6826d6756d6686d65b6d64e6d6416d63,
        0x56d6286d61b6d60f6d6026d5f66d5ea6d5dd6d5d16d5c56d5b86d5ac6d5a06d5,
        0x946d5886d57c6d5706d5646d5596d54d6d5416d5356d52a6d51e6d5136d5076d,
        0x4fc6d4f06d4e56d4da6d4cf6d4c46d4b86d4ad6d4a26d4976d48c6d4826d4776,
        0xd46c6d4616d4576d44c6d4426d4376d42d6d4226d4186d40d6d4036d3f96d3ef,
        0x6d3e56d3db6d3d16d3c76d3bd6d3b36d3a96d39f6d3966d38c6d3826d3796d36,
        0xf6d3666d35c6d3536d34a6d3406d3376d32e6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e66d2de6d2d56d2cc6d2c46d2bb6d2b36d2aa6d2a26d29a6d2916d,
        0x2896d2816d2796d2716d2696d2616d2596d2516d2496d2416d23a6d2326d22a6,
        0xd2236d21b6d2146d20c6d2056d1fe6d1f66d1ef6d1e86d1e16d1da6d1d36d1cc,
        0x6d1c56d1be6d1b76d1b06d1aa6d1a36d19c6d1966d18f6d1896d1826d17c6d17,
        0x66d1706d1696d1636d15d6d1576d1516d14b6d1456d13f6d1396d1346d12e6d1,
        0x286d1236d11d6d1186d1126d10d6d1086d1026d0fd6d0f86d0f36d0ee6d0e96d,
        0x0e46d0df6d0da6d0d56d0d06d0cc6d0c76d0c26d0be6d0b96d0b56d0b06d0ac6,
        0xd0a86d0a36d09f6d09b6d0976d0936d08f6d08b6d0876d0836d0806d07c6d078,
        0x6d0756d0716d06e6d06a6d0676d0636d0606d05d6d05a6d0576d0536d0506d04,
        0xd6d04b6d0486d0456d0426d03f6d03d6d03a6d0386d0356d0336d0306d02e6d0,
        0x2c6d02a6d0286d0256d0236d0216d0206d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0076d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fe783f7783e9783d3783b7783947836a7833978302782c57828178237781e,
        0x77819178136780d57806f7800577f9677f2277ea977e2d77dad77d2977ca277c,
        0x1777b8977af977a66779d0779387789e7780177764776c47762377580774dd77,
        0x43877392772eb772447719c770f47704a76fa176ef876e4e76da476cfa76c507,
        0x6ba676afd76a53769aa7690276859767b17670a76663765bc7651676471763cc,
        0x7632876284761e17613f7609e75ffd75f5d75ebe75e2075d8275ce575c4975ba,
        0xe75b1475a7a759e175949758b27581c75787756f27565e755cb75539754a8754,
        0x1875388752f97526c751de75152750c77503c74fb374f2a74ea174e1a74d9474,
        0xd0e74c8974c0574b8174aff74a7d749fc7497b748fc7487d747ff74781747057,
        0x46897460e745937451a744a174428743b17433a742c37424e741d974164740f1,
        0x7407e7400c73f9a73f2973eb873e4973dda73d6b73cfd73c9073c2373bb773b4,
        0xb73ae173a7673a0c739a37393b738d27386b738047379d73738736d27366d736,
        0x09735a573542734df7347d7341b733ba73359732f9732997323a731db7317d73,
        0x11f730c2730657300872fac72f5172ef672e9b72e4172de772d8e72d3572cdd7,
        0x2c8472c2d72bd672b7f72b2872ad372a7d72a28729d37297f7292b728d772884,
        0x72831727df7278c7273b726e97269872648725f8725a87255872509724ba7246,
        0xc7241e723d07238272335722e87229c7225072204721b97216e72123720d8720,
        0x8e7204471ffb71fb171f6871f2071ed771e8f71e4871e0071db971d7271d2c71,
        0xce571c9f71c5a71c1471bcf71b8a71b4671b0171abd71a7a71a36719f3719b07,
        0x196d7192b718e9718a77186571824717e3717a27176171721716e0716a071661,
        0x71621715e2715a37156571526714e8714aa7146c7142f713f1713b4713777133,
        0xb712fe712c2712867124a7120f711d3711987115d71123710e8710ae71074710,
        0x3a7100170fc770f8e70f5570f1c70ee370eab70e7370e3b70e0370dcb70d9470,
        0xd5d70d2670cef70cb870c8270c4b70c1570bdf70ba970b7470b3f70b0970ad47,
        0x0a9f70a6b70a3670a02709ce7099a7096670933708ff708cc708997086670833,
        0x70800707ce7079c7076a7073870706706d4706a3706727064170610705df705a,
        0xe7057e7054d7051d704ed704bd7048e7045e7042f703ff703d0703a170372703,
        0x4470315702e7702b97028a7025c7022f70201701d4701a6701797014c7011f70,
        0x0f2700c5700997006c70040700146ffe86ffbc6ff906ff656ff396ff0e6fee36,
        0xfeb86fe8d6fe626fe376fe0d6fde26fdb86fd8e6fd646fd3a6fd106fce76fcbd,
        0x6fc946fc6a6fc416fc186fbef6fbc66fb9e6fb756fb4d6fb246fafc6fad46faa,
        0xc6fa846fa5c6fa356fa0d6f9e66f9bf6f9986f9716f94a6f9236f8fc6f8d56f8,
        0xaf6f8896f8626f83c6f8166f7f06f7ca6f7a56f77f6f75a6f7346f70f6f6ea6f,
        0x6c56f6a06f67b6f6566f6316f60d6f5e86f5c46f5a06f57c6f5586f5346f5106,
        0xf4ec6f4c96f4a56f4826f45e6f43b6f4186f3f56f3d26f3af6f38c6f36a6f347,
        0x6f3256f3036f2e06f2be6f29c6f27a6f2586f2366f2156f1f36f1d26f1b06f18,
        0xf6f16e6f14d6f12c6f10b6f0ea6f0c96f0a86f0886f0676f0476f0276f0066ef,
        0xe66efc66efa66ef866ef676ef476ef276ef086eee86eec96eeaa6ee8b6ee6c6e,
        0xe4d6ee2e6ee0f6edf06edd16edb36ed946ed766ed586ed396ed1b6ecfd6ecdf6,
        0xecc16eca36ec866ec686ec4a6ec2d6ec0f6ebf26ebd56ebb86eb9a6eb7d6eb60,
        0x6eb446eb276eb0a6eaed6ead16eab46ea986ea7c6ea5f6ea436ea276ea0b6e9e,
        0xf6e9d36e9b86e99c6e9806e9656e9496e92e6e9126e8f76e8dc6e8c16e8a66e8,
        0x8b6e8706e8556e83a6e8206e8056e7eb6e7d06e7b66e79b6e7816e7676e74d6e,
        0x7336e7196e6ff6e6e56e6cb6e6b26e6986e67f6e6656e64c6e6326e6196e6006,
        0xe5e76e5ce6e5b56e59c6e5836e56a6e5526e5396e5206e5086e4ef6e4d76e4bf,
        0x6e4a76e48e6e4766e45e6e4466e42e6e4176e3ff6e3e76e3cf6e3b86e3a06e38,
        0x96e3726e35a6e3436e32c6e3156e2fe6e2e76e2d06e2b96e2a26e28b6e2756e2,
        0x5e6e2476e2316e21b6e2046e1ee6e1d86e1c26e1ab6e1956e17f6e1696e1546e,
        0x13e6e1286e1126e0fd6e0e76e0d26e0bc6e0a76e0926e07c6e0676e0526e03d6,
        0xe0286e0136dffe6dfe96dfd56dfc06dfab6df976df826df6e6df596df456df31,
        0x6df1d6df086def46dee06decc6deb86dea46de916de7d6de696de566de426de2,
        0xe6de1b6de086ddf46dde16ddce6ddbb6dda76dd946dd816dd6e6dd5c6dd496dd,
        0x366dd236dd106dcfe6dceb6dcd96dcc66dcb46dca26dc8f6dc7d6dc6b6dc596d,
        0xc476dc356dc236dc116dbff6dbed6dbdc6dbca6dbb86dba76db956db846db736,
        0xdb616db506db3f6db2e6db1c6db0b6dafa6dae96dad96dac86dab76daa66da95,
        0x6da856da746da646da536da436da336da226da126da026d9f26d9e26d9d16d9c,
        0x16d9b26d9a26d9926d9826d9726d9636d9536d9436d9346d9256d9156d9066d8,
        0xf66d8e76d8d86d8c96d8ba6d8ab6d89c6d88d6d87e6d86f6d8606d8526d8436d,
        0x8346d8266d8176d8096d7fa6d7ec6d7de6d7cf6d7c16d7b36d7a56d7976d7896,
        0xd77b6d76d6d75f6d7516d7436d7366d7286d71b6d70d6d6ff6d6f26d6e56d6d7,
        0x6d6ca6d6bd6d6b06d6a26d6956d6886d67b6d66e6d6616d6556d6486d63b6d62,
        0xe6d6226d6156d6096d5fc6d5f06d5e36d5d76d5cb6d5be6d5b26d5a66d59a6d5,
        0x8e6d5826d5766d56a6d55e6d5536d5476d53b6d5306d5246d5186d50d6d5026d,
        0x4f66d4eb6d4e06d4d46d4c96d4be6d4b36d4a86d49d6d4926d4876d47c6d4716,
        0xd4676d45c6d4516d4476d43c6d4326d4276d41d6d4136d4086d3fe6d3f46d3ea,
        0x6d3e06d3d66d3cc6d3c26d3b86d3ae6d3a46d39a6d3916d3876d37d6d3746d36,
        0xa6d3616d3586d34e6d3456d33c6d3336d3296d3206d3176d30e6d3056d2fc6d2,
        0xf46d2eb6d2e26d2d96d2d16d2c86d2c06d2b76d2af6d2a66d29e6d2966d28d6d,
        0x2856d27d6d2756d26d6d2656d25d6d2556d24d6d2456d23e6d2366d22e6d2276,
        0xd21f6d2186d2106d2096d2016d1fa6d1f36d1ec6d1e46d1dd6d1d66d1cf6d1c8,
        0x6d1c16d1bb6d1b46d1ad6d1a66d1a06d1996d1936d18c6d1866d17f6d1796d17,
        0x36d16c6d1666d1606d15a6d1546d14e6d1486d1426d13c6d1376d1316d12b6d1,
        0x266d1206d11a6d1156d1106d10a6d1056d1006d0fa6d0f56d0f06d0eb6d0e66d,
        0x0e16d0dc6d0d76d0d36d0ce6d0c96d0c56d0c06d0bb6d0b76d0b36d0ae6d0aa6,
        0xd0a66d0a16d09d6d0996d0956d0916d08d6d0896d0856d0816d07e6d07a6d076,
        0x6d0736d06f6d06c6d0686d0656d0626d05e6d05b6d0586d0556d0526d04f6d04,
        0xc6d0496d0466d0446d0416d03e6d03c6d0396d0366d0346d0326d02f6d02d6d0,
        0x2b6d0296d0276d0246d0226d0206d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0116d0106d00f6d00d6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 193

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
        checkHeight grid (reachTick 148 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 193 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 193 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 193 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 193 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 193 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 193 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P193
