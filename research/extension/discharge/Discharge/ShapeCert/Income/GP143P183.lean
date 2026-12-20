import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfe75bf975bf075be475bd475bc075baa75b8f75b7275b5175b2d75b0,
        0x575adb75aad75a7c75a4875a11759d87599b7595b75919758d57588e75844757,
        0xf7757a97575875705756b075659755ff755a475547754e97548875426753c275,
        0x35d752f77528f75225751bb7514f750e2750747500674f9674f2574eb474e417,
        0x4dce74d5a74ce674c7174bfc74b8674b0f74a9874a21749a974931748b974841,
        0x747c87474f746d67465d745e47456a744f174478743ff743857430c742937421,
        0xa741a174128740af7403773fbf73f4773ecf73e5773ddf73d6873cf173c7b73c,
        0x0473b8e73b1873aa373a2e739b973944738d07385c737e973776737037369173,
        0x61e735ad7353c734cb7345a733ea7337b7330b7329c7322e731c073152730e57,
        0x30787300c72fa072f3472ec972e5e72df472d8a72d2172cb872c4f72be772b7f,
        0x72b1872ab172a4a729e47297e72919728b472850727ec7278872725726c27265,
        0xf725fd7259c7253b724da7247a7241a723ba7235b722fc7229e72240721e2721,
        0x8572128720cb7206f7201471fb871f5e71f0371ea971e4f71df671d9d71d4471,
        0xcec71c9471c3c71be571b8e71b3771ae171a8b71a36719e17198c71938718e47,
        0x18907183d717ea7179771745716f2716a17164f715fe715ae7155d7150d714bd,
        0x7146e7141f713d07138171333712e5712987124b711fe711b17116571118710c,
        0xd710817103670feb70fa170f5670f0c70ec270e7970e3070de770d9e70d5670d,
        0x0e70cc670c7f70c3770bf070baa70b6370b1d70ad770a9170a4c70a07709c270,
        0x97d70939708f5708b17086d7082a707e7707a4707617071f706dd7069b706597,
        0x0617705d6705957055570514704d4704947045470414703d5703967035770318,
        0x702da7029b7025d7021f701e2701a4701677012a700ed700b170075700386fff,
        0xc6ffc16ff856ff4a6ff0f6fed46fe996fe5f6fe246fdea6fdb06fd766fd3d6fd,
        0x046fcca6fc916fc596fc206fbe86fbaf6fb776fb406fb086fad16fa996fa626f,
        0xa2b6f9f46f9be6f9876f9516f91b6f8e56f8b06f87a6f8456f8106f7db6f7a66,
        0xf7716f73d6f7086f6d46f6a06f66c6f6396f6056f5d26f59f6f56c6f5396f506,
        0x6f4d46f4a16f46f6f43d6f40b6f3d96f3a86f3766f3456f3146f2e36f2b26f28,
        0x16f2516f2206f1f06f1c06f1906f1606f1316f1016f0d26f0a36f0746f0456f0,
        0x166efe76efb96ef8a6ef5c6ef2e6ef006eed26eea56ee776ee4a6ee1c6edef6e,
        0xdc26ed956ed696ed3c6ed106ece36ecb76ec8b6ec5f6ec336ec076ebdc6ebb06,
        0xeb856eb5a6eb2f6eb046ead96eaaf6ea846ea5a6ea2f6ea056e9db6e9b16e987,
        0x6e95e6e9346e90a6e8e16e8b86e88f6e8666e83d6e8146e7ec6e7c36e79b6e77,
        0x26e74a6e7226e6fa6e6d26e6ab6e6836e65b6e6346e60d6e5e66e5bf6e5986e5,
        0x716e54a6e5236e4fd6e4d66e4b06e48a6e4646e43e6e4186e3f26e3cd6e3a76e,
        0x3826e35c6e3376e3126e2ed6e2c86e2a36e27e6e25a6e2356e2116e1ec6e1c86,
        0xe1a46e1806e15c6e1386e1156e0f16e0cd6e0aa6e0876e0636e0406e01d6dffa,
        0x6dfd76dfb56df926df6f6df4d6df2a6df086dee66dec46dea26de806de5e6de3,
        0xc6de1b6ddf96ddd86ddb66dd956dd746dd536dd326dd116dcf06dccf6dcaf6dc,
        0x8e6dc6e6dc4d6dc2d6dc0d6dbec6dbcc6dbac6db8d6db6d6db4d6db2d6db0e6d,
        0xaee6dacf6dab06da916da716da526da346da156d9f66d9d76d9b96d99a6d97c6,
        0xd95d6d93f6d9216d9036d8e56d8c76d8a96d88b6d86d6d84f6d8326d8146d7f7,
        0x6d7da6d7bc6d79f6d7826d7656d7486d72b6d70f6d6f26d6d56d6b96d69c6d68,
        0x06d6636d6476d62b6d60f6d5f36d5d76d5bb6d59f6d5846d5686d54c6d5316d5,
        0x156d4fa6d4df6d4c46d4a86d48d6d4726d4586d43d6d4226d4076d3ed6d3d26d,
        0x3b86d39d6d3836d3686d34e6d3346d31a6d3006d2e66d2cc6d2b36d2996d27f6,
        0xd2666d24c6d2336d2196d2006d1e76d1ce6d1b56d19c6d1836d16a6d1516d138,
        0x6d11f6d1076d0ee6d0d66d0bd6d0a56d08d6d0756d05c6d0446d02c6d0146cff,
        0xc6cfe56cfcd6cfb56cf9e6cf866cf6f6cf576cf406cf286cf116cefa6cee36ce,
        0xcc6ceb56ce9e6ce876ce706ce5a6ce436ce2c6ce166cdff6cde96cdd36cdbc6c,
        0xda66cd906cd7a6cd646cd4e6cd386cd226cd0c6ccf76cce16cccb6ccb66cca06,
        0xcc8b6cc756cc606cc4b6cc366cc216cc0c6cbf76cbe26cbcd6cbb86cba36cb8e,
        0x6cb7a6cb656cb516cb3c6cb286cb136caff6caeb6cad76cac36caaf6ca9b6ca8,
        0x76ca736ca5f6ca4b6ca386ca246ca106c9fd6c9e96c9d66c9c36c9af6c99c6c9,
        0x896c9766c9636c9506c93d6c92a6c9176c9046c8f26c8df6c8cc6c8ba6c8a76c,
        0x8956c8826c8706c85e6c84c6c8396c8276c8156c8036c7f16c7df6c7ce6c7bc6,
        0xc7aa6c7996c7876c7756c7646c7526c7416c7306c71e6c70d6c6fc6c6eb6c6da,
        0x6c6c96c6b86c6a76c6966c6856c6756c6646c6536c6436c6326c6226c6126c60,
        0x16c5f16c5e16c5d06c5c06c5b06c5a06c5906c5806c5706c5616c5516c5416c5,
        0x326c5226c5126c5036c4f36c4e46c4d56c4c56c4b66c4a76c4986c4896c47a6c,
        0x46b6c45c6c44d6c43e6c4306c4216c4126c4046c3f56c3e76c3d86c3ca6c3bb6,
        0xc3ad6c39f6c3916c3836c3746c3666c3586c34b6c33d6c32f6c3216c3136c306,
        0x6c2f86c2eb6c2dd6c2d06c2c26c2b56c2a86c29a6c28d6c2806c2736c2666c25,
        0x96c24c6c23f6c2326c2256c2196c20c6c1ff6c1f36c1e66c1da6c1cd6c1c16c1,
        0xb56c1a86c19c6c1906c1846c1786c16c6c1606c1546c1486c13c6c1306c1256c,
        0x1196c10d6c1026c0f66c0eb6c0e06c0d46c0c96c0be6c0b26c0a76c09c6c0916,
        0xc0866c07b6c0706c0656c05b6c0506c0456c03a6c0306c0256c01b6c0106c006,
        0x6bffc6bff16bfe76bfdd6bfd36bfc96bfbf6bfb56bfab6bfa16bf976bf8d6bf8,
        0x46bf7a6bf706bf676bf5d6bf546bf4a6bf416bf376bf2e6bf256bf1c6bf136bf,
        0x0a6bf016bef86beef6bee66bedd6bed46becb6bec36beba6beb26bea96bea16b,
        0xe986be906be886be7f6be776be6f6be676be5f6be576be4f6be476be3f6be376,
        0xbe306be286be206be196be116be0a6be026bdfb6bdf36bdec6bde56bdde6bdd7,
        0x6bdcf6bdc86bdc16bdbb6bdb46bdad6bda66bd9f6bd996bd926bd8c6bd856bd7,
        0xf6bd786bd726bd6b6bd656bd5f6bd596bd536bd4d6bd476bd416bd3b6bd356bd,
        0x2f6bd2a6bd246bd1e6bd196bd136bd0e6bd086bd036bcfe6bcf86bcf36bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccc6bcc76bcc26bcbe6bcb96bcb46bcb06,
        0xbcac6bca76bca36bc9f6bc9b6bc966bc926bc8e6bc8a6bc866bc836bc7f6bc7b,
        0x6bc776bc746bc706bc6d6bc696bc666bc626bc5f6bc5c6bc596bc556bc526bc4,
        0xf6bc4c6bc496bc476bc446bc416bc3e6bc3c6bc396bc366bc346bc326bc2f6bc,
        0x2d6bc2b6bc286bc266bc246bc226bc206bc1e6bc1d6bc1b6bc196bc176bc166b,
        0xc146bc136bc116bc106bc0e6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bff75bfc75bf475bea75bdc75bca75bb575b9c75b8175b6175b3f75b1975af,
        0x075ac475a9475a6275a2d759f4759b97597b7593a758f7758b1758697581e757,
        0xd0757817572f756da756847562c755d27557675518754b875457753f47539075,
        0x32a752c27525a751f07518575119750ab7503d74fce74f5d74eec74e7a74e077,
        0x4d9474d2074cab74c3674bc074b4a74ad374a5c749e57496d748f57487d74804,
        0x7478b747127469974620745a77452e744b47443b743c274348742cf74256741d,
        0xd74164740ec7407373ffb73f8273f0a73e9373e1b73da473d2d73cb673c3f73b,
        0xc973b5373add73a68739f37397e7390a7389673822737af7373c736ca7365773,
        0x5e573574735037349273422733b273343732d473265731f7731897311c730af7,
        0x304272fd672f6a72eff72e9472e2972dbf72d5572cec72c8372c1b72bb372b4b,
        0x72ae472a7d72a17729b17294b728e6728827281d727ba72756726f3726917262,
        0xe725cd7256b7250a724aa72449723ea7238a7232b722cd7226e72211721b3721,
        0x56720fa7209d7204171fe671f8b71f3071ed671e7c71e2271dc971d7071d1871,
        0xcc071c6871c1071bb971b6371b0c71ab671a6171a0b719b7719627190e718ba7,
        0x186671813717c07176e7171b716ca7167871627715d67158571535714e571496,
        0x71446713f7713a97135a7130c712bf7127171224711d77118b7113e710f3710a,
        0x77105c7101170fc670f7b70f3170ee770e9e70e5470e0b70dc370d7a70d3270c,
        0xea70ca270c5b70c1470bcd70b8670b4070afa70ab470a6f70a29709e47099f70,
        0x95b70917708d37088f7084b70808707c57078270740706fe706bc7067a706387,
        0x05f7705b67057570534704f4704b47047470434703f4703b57037670337702f9,
        0x702ba7027c7023e70201701c370186701497010c700cf70093700567001a6ffd,
        0xf6ffa36ff676ff2c6fef16feb66fe7c6fe416fe076fdcd6fd936fd5a6fd206fc,
        0xe76fcae6fc756fc3c6fc046fbcc6fb936fb5c6fb246faec6fab56fa7e6fa476f,
        0xa106f9d96f9a36f96c6f9366f9006f8ca6f8956f85f6f82a6f7f56f7c06f78b6,
        0xf7576f7226f6ee6f6ba6f6866f6526f61f6f5eb6f5b86f5856f5526f51f6f4ed,
        0x6f4ba6f4886f4566f4246f3f26f3c06f38f6f35e6f32c6f2fb6f2ca6f29a6f26,
        0x96f2396f2086f1d86f1a86f1786f1496f1196f0e96f0ba6f08b6f05c6f02d6ef,
        0xfe6efd06efa16ef736ef456ef176eee96eebb6ee8e6ee606ee336ee066edd96e,
        0xdac6ed7f6ed526ed266ecf96eccd6eca16ec756ec496ec1d6ebf26ebc66eb9b6,
        0xeb706eb446eb196eaef6eac46ea996ea6f6ea446ea1a6e9f06e9c66e99c6e972,
        0x6e9496e91f6e8f66e8cc6e8a36e87a6e8516e8296e8006e7d76e7af6e7866e75,
        0xe6e7366e70e6e6e66e6be6e6976e66f6e6486e6206e5f96e5d26e5ab6e5846e5,
        0x5d6e5376e5106e4ea6e4c36e49d6e4776e4516e42b6e4056e3df6e3ba6e3946e,
        0x36f6e34a6e3246e2ff6e2da6e2b66e2916e26c6e2476e2236e1ff6e1da6e1b66,
        0xe1926e16e6e14a6e1266e1036e0df6e0bc6e0986e0756e0526e02f6e00c6dfe9,
        0x6dfc66dfa36df816df5e6df3c6df196def76ded56deb36de916de6f6de4d6de2,
        0xc6de0a6dde86ddc76dda66dd846dd636dd426dd216dd006dce06dcbf6dc9e6dc,
        0x7e6dc5d6dc3d6dc1d6dbfc6dbdc6dbbc6db9c6db7d6db5d6db3d6db1e6dafe6d,
        0xadf6dabf6daa06da816da626da436da246da056d9e76d9c86d9a96d98b6d96c6,
        0xd94e6d9306d9126d8f46d8d66d8b86d89a6d87c6d85e6d8416d8236d8066d7e8,
        0x6d7cb6d7ae6d7916d7746d7576d73a6d71d6d7006d6e46d6c76d6aa6d68e6d67,
        0x26d6556d6396d61d6d6016d5e56d5c96d5ad6d5916d5766d55a6d53f6d5236d5,
        0x086d4ec6d4d16d4b66d49b6d4806d4656d44a6d42f6d4156d3fa6d3df6d3c56d,
        0x3aa6d3906d3766d35b6d3416d3276d30d6d2f36d2d96d2bf6d2a66d28c6d2726,
        0xd2596d23f6d2266d20d6d1f36d1da6d1c16d1a86d18f6d1766d15d6d1456d12c,
        0x6d1136d0fb6d0e26d0ca6d0b16d0996d0816d0686d0506d0386d0206d0086cff,
        0x16cfd96cfc16cfa96cf926cf7a6cf636cf4b6cf346cf1d6cf066ceee6ced76ce,
        0xc06cea96ce936ce7c6ce656ce4e6ce386ce216ce0b6cdf46cdde6cdc76cdb16c,
        0xd9b6cd856cd6f6cd596cd436cd2d6cd176cd016ccec6ccd66ccc06ccab6cc956,
        0xcc806cc6b6cc556cc406cc2b6cc166cc016cbec6cbd76cbc26cbae6cb996cb84,
        0x6cb6f6cb5b6cb466cb326cb1e6cb096caf56cae16cacd6cab96caa56ca916ca7,
        0xd6ca696ca556ca416ca2e6ca1a6ca076c9f36c9e06c9cc6c9b96c9a66c9936c9,
        0x7f6c96c6c9596c9466c9336c9206c90e6c8fb6c8e86c8d66c8c36c8b06c89e6c,
        0x88c6c8796c8676c8556c8436c8306c81e6c80c6c7fa6c7e86c7d76c7c56c7b36,
        0xc7a16c7906c77e6c76d6c75b6c74a6c7386c7276c7166c7056c6f46c6e26c6d1,
        0x6c6c06c6b06c69f6c68e6c67d6c66c6c65c6c64b6c63b6c62a6c61a6c6096c5f,
        0x96c5e96c5d96c5c86c5b86c5a86c5986c5886c5786c5696c5596c5496c5396c5,
        0x2a6c51a6c50b6c4fb6c4ec6c4dc6c4cd6c4be6c4af6c49f6c4906c4816c4726c,
        0x4636c4556c4466c4376c4286c41a6c40b6c3fc6c3ee6c3df6c3d16c3c36c3b46,
        0xc3a66c3986c38a6c37c6c36d6c35f6c3526c3446c3366c3286c31a6c30d6c2ff,
        0x6c2f16c2e46c2d66c2c96c2bc6c2ae6c2a16c2946c2876c2796c26c6c25f6c25,
        0x26c2456c2396c22c6c21f6c2126c2066c1f96c1ed6c1e06c1d46c1c76c1bb6c1,
        0xaf6c1a26c1966c18a6c17e6c1726c1666c15a6c14e6c1426c1366c12b6c11f6c,
        0x1136c1086c0fc6c0f16c0e56c0da6c0cf6c0c36c0b86c0ad6c0a26c0976c08c6,
        0xc0816c0766c06b6c0606c0556c04a6c0406c0356c02b6c0206c0166c00b6c001,
        0x6bff76bfec6bfe26bfd86bfce6bfc46bfba6bfb06bfa66bf9c6bf926bf886bf7,
        0xf6bf756bf6b6bf626bf586bf4f6bf456bf3c6bf336bf2a6bf206bf176bf0e6bf,
        0x056befc6bef36beea6bee16bed96bed06bec76bebf6beb66bead6bea56be9c6b,
        0xe946be8c6be836be7b6be736be6b6be636be5b6be536be4b6be436be3b6be336,
        0xbe2c6be246be1c6be156be0d6be066bdfe6bdf76bdf06bde86bde16bdda6bdd3,
        0x6bdcc6bdc56bdbe6bdb76bdb06bda96bda36bd9c6bd956bd8f6bd886bd826bd7,
        0xb6bd756bd6f6bd686bd626bd5c6bd566bd506bd4a6bd446bd3e6bd386bd326bd,
        0x2c6bd276bd216bd1c6bd166bd106bd0b6bd066bd006bcfb6bcf66bcf16bcec6b,
        0xce66bce16bcdc6bcd86bcd36bcce6bcc96bcc46bcc06bcbb6bcb76bcb26bcae6,
        0xbca96bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc856bc816bc7d6bc79,
        0x6bc766bc726bc6e6bc6b6bc676bc646bc616bc5d6bc5a6bc576bc546bc516bc4,
        0xe6bc4b6bc486bc456bc426bc406bc3d6bc3a6bc386bc356bc336bc306bc2e6bc,
        0x2c6bc2a6bc276bc256bc236bc216bc1f6bc1d6bc1c6bc1a6bc186bc166bc156b,
        0xc136bc126bc106bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc056,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 183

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
        checkHeight grid (reachTick 143 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 143 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 143 183 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 143 183 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 183 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P183
