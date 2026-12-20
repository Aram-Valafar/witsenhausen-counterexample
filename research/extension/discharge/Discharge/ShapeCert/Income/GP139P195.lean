import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bf578bd578b9f78b5478af578a84789ff78969788c27880b787457867,
        0x378594784a9783b4782b7781b1780a577f9277e7a77d5d77c3d77b1a779f3778,
        0xcb777a3776787754e77423772f8771cf770a676f7e76e5876d3376c1076aef76,
        0x9cf768b2767977667e76567764547634276233761267601c75f1475e0f75d0c7,
        0x5c0c75b0e75a137591b75825757317563f75551754647537a75293751ad750ca,
        0x74fe974f0b74e2e74d5474c7c74ba674ad274a01749317486374797746cd7460,
        0x67453f7447b743b9742f8742397417c740c17400773f4f73e9973de473d3173c,
        0x8073bd073b2173a74739c87391e73876737ce7372973684735e17353f7349f73,
        0x3ff73361732c5732297318f730f67305e72fc872f3272e9e72e0a72d7872ce77,
        0x2c5772bc872b3a72aad72a22729977290d72884727fc72775726ef7266a725e6,
        0x72563724e07245f723de7235e722df72261721e472168720ec7207171ff771f7,
        0xe71f0571e8e71e1771da171d2b71cb671c4271bcf71b5c71aea71a7971a08719,
        0x9971929718bb7184d717e071773717077169b71631715c67155d714f47148b71,
        0x424713bc71356712f07128a71225711c17115d710f9710967103470fd270f717,
        0x0f1070eb070e5070df170d9270d3470cd670c7970c1c70bc070b6470b0870aad,
        0x70a53709f97099f70946708ed708957083d707e57078e70737706e17068b7063,
        0x6705e17058c70538704e4704917043e703eb7039970347702f5702a470253702,
        0x03701b37016370113700c470076700276ffd96ff8c6ff3e6fef16fea56fe586f,
        0xe0c6fdc16fd766fd2a6fce06fc956fc4b6fc026fbb86fb6f6fb266fade6fa956,
        0xfa4d6fa066f9be6f9776f9316f8ea6f8a46f85e6f8186f7d36f78e6f7496f705,
        0x6f6c06f67c6f6396f5f56f5b26f56f6f52c6f4ea6f4a86f4666f4246f3e36f3a,
        0x26f3616f3206f2e06f2a06f2606f2206f1e16f1a16f1626f1246f0e56f0a76f0,
        0x696f02b6efed6efb06ef736ef366eef96eebd6ee816ee456ee096edcd6ed926e,
        0xd576ed1c6ece16eca66ec6c6ec326ebf86ebbe6eb856eb4b6eb126ead96eaa06,
        0xea686ea306e9f76e9c06e9886e9506e9196e8e26e8ab6e8746e83d6e8076e7d0,
        0x6e79a6e7656e72f6e6f96e6c46e68f6e65a6e6256e5f06e5bc6e5876e5536e51,
        0xf6e4ec6e4b86e4856e4516e41e6e3eb6e3b86e3866e3536e3216e2ef6e2bd6e2,
        0x8b6e2596e2286e1f76e1c56e1946e1646e1336e1026e0d26e0a26e0726e0426e,
        0x0126dfe26dfb36df836df546df256def66dec76de996de6a6de3c6de0e6dde06,
        0xddb26dd846dd566dd296dcfc6dcce6dca16dc746dc486dc1b6dbee6dbc26db96,
        0x6db6a6db3e6db126dae66daba6da8f6da646da386da0d6d9e26d9b86d98d6d96,
        0x26d9386d90e6d8e36d8b96d88f6d8666d83c6d8126d7e96d7bf6d7966d76d6d7,
        0x446d71b6d6f36d6ca6d6a26d6796d6516d6296d6016d5d96d5b16d5896d5626d,
        0x53a6d5136d4ec6d4c56d49e6d4776d4506d4296d4036d3dc6d3b66d3906d36a6,
        0xd3446d31e6d2f86d2d26d2ad6d2876d2626d23d6d2176d1f26d1cd6d1a96d184,
        0x6d15f6d13b6d1166d0f26d0ce6d0aa6d0866d0626d03e6d01a6cff66cfd36cfb,
        0x06cf8c6cf696cf466cf236cf006cedd6ceba6ce986ce756ce536ce306ce0e6cd,
        0xec6cdca6cda86cd866cd646cd436cd216ccff6ccde6ccbd6cc9b6cc7a6cc596c,
        0xc386cc176cbf76cbd66cbb56cb956cb746cb546cb346cb146caf46cad46cab46,
        0xca946ca746ca556ca356ca166c9f66c9d76c9b86c9996c97a6c95b6c93c6c91d,
        0x6c8fe6c8e06c8c16c8a36c8846c8666c8486c82a6c80c6c7ee6c7d06c7b26c79,
        0x56c7776c7596c73c6c71f6c7016c6e46c6c76c6aa6c68d6c6706c6536c6366c6,
        0x1a6c5fd6c5e16c5c46c5a86c58c6c56f6c5536c5376c51b6c4ff6c4e46c4c86c,
        0x4ac6c4916c4756c45a6c43e6c4236c4086c3ed6c3d26c3b76c39c6c3816c3666,
        0xc34c6c3316c3166c2fc6c2e16c2c76c2ad6c2936c2796c25f6c2456c22b6c211,
        0x6c1f76c1dd6c1c46c1aa6c1916c1776c15e6c1456c12c6c1136c0fa6c0e16c0c,
        0x86c0af6c0966c07d6c0656c04c6c0346c01b6c0036bfeb6bfd26bfba6bfa26bf,
        0x8a6bf726bf5a6bf426bf2b6bf136befb6bee46becc6beb56be9e6be866be6f6b,
        0xe586be416be2a6be136bdfc6bde56bdce6bdb86bda16bd8a6bd746bd5d6bd476,
        0xbd316bd1a6bd046bcee6bcd86bcc26bcac6bc966bc816bc6b6bc556bc3f6bc2a,
        0x6bc146bbff6bbea6bbd46bbbf6bbaa6bb956bb806bb6b6bb566bb416bb2c6bb1,
        0x76bb036baee6bada6bac56bab16ba9c6ba886ba746ba5f6ba4b6ba376ba236ba,
        0x0f6b9fb6b9e86b9d46b9c06b9ac6b9996b9856b9726b95e6b94b6b9386b9246b,
        0x9116b8fe6b8eb6b8d86b8c56b8b26b89f6b88d6b87a6b8676b8556b8426b8306,
        0xb81d6b80b6b7f96b7e66b7d46b7c26b7b06b79e6b78c6b77a6b7686b7566b745,
        0x6b7336b7216b7106b6fe6b6ed6b6db6b6ca6b6b96b6a86b6966b6856b6746b66,
        0x36b6526b6416b6316b6206b60f6b5ff6b5ee6b5dd6b5cd6b5bc6b5ac6b59c6b5,
        0x8b6b57b6b56b6b55b6b54b6b53b6b52b6b51b6b50b6b4fc6b4ec6b4dc6b4cd6b,
        0x4bd6b4ae6b49e6b48f6b47f6b4706b4616b4526b4436b4346b4256b4166b4076,
        0xb3f86b3e96b3da6b3cc6b3bd6b3ae6b3a06b3916b3836b3756b3666b3586b34a,
        0x6b33c6b32e6b3206b3126b3046b2f66b2e86b2da6b2cd6b2bf6b2b16b2a46b29,
        0x66b2896b27c6b26e6b2616b2546b2476b2396b22c6b21f6b2126b2066b1f96b1,
        0xec6b1df6b1d26b1c66b1b96b1ad6b1a06b1946b1876b17b6b16f6b1636b1566b,
        0x14a6b13e6b1326b1266b11a6b10f6b1036b0f76b0eb6b0e06b0d46b0c96b0bd6,
        0xb0b26b0a66b09b6b0906b0856b0796b06e6b0636b0586b04d6b0426b0386b02d,
        0x6b0226b0176b00d6b0026aff86afed6afe36afd86afce6afc46afba6afaf6afa,
        0x56af9b6af916af876af7d6af746af6a6af606af566af4d6af436af3a6af306af,
        0x276af1d6af146af0b6af026aef86aeef6aee66aedd6aed46aecb6aec36aeba6a,
        0xeb16aea86aea06ae976ae8f6ae866ae7e6ae766ae6d6ae656ae5d6ae556ae4d6,
        0xae446ae3c6ae356ae2d6ae256ae1d6ae156ae0e6ae066adff6adf76adf06ade8,
        0x6ade16adda6add26adcb6adc46adbd6adb66adaf6ada86ada16ad9a6ad946ad8,
        0xd6ad866ad806ad796ad736ad6c6ad666ad5f6ad596ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad236ad1d6ad186ad126ad0d6ad076ad026acfc6acf76a,
        0xcf26acec6ace76ace26acdd6acd86acd36acce6acc96acc56acc06acbb6acb76,
        0xacb26acad6aca96aca56aca06ac9c6ac986ac946ac906ac8b6ac876ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac696ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac216ac1f6ac1e6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfb78be578bba78b7a78b2578abd78a41789b37891578866787a7786db7860,
        0x37851e7842e78335782337812a7801b77f0577dea77ccc77baa77a857795e778,
        0x367770c775e2774b77738c77262771397701176eea76dc476ca076b7e76a5e76,
        0x9407682476709765f2764dd763ca762b9761ab760a075f9775e9175d8d75c8b7,
        0x5b8c75a90759967589f757aa756b7755c7754da753ef753067521f7513b75059,
        0x74f7974e9c74dc174ce874c1174b3c74a6974998748c9747fd7473274669745a,
        0x2744dd7441a7435874298741da7411e7406473fab73ef473e3e73d8a73cd873c,
        0x2773b7873aca73a1e73973738ca738227377b736d67363273590734ef7344f73,
        0x3b07331373277731dc73142730aa7301372f7d72ee872e5472dc172d2f72c9f7,
        0x2c0f72b8172af472a67729dc72952728c872840727b872732726ac72628725a4,
        0x725217249f7241e7239e7231f722a072223721a67212a720ae7203471fba71f4,
        0x271ec971e5271ddc71d6671cf171c7c71c0871b9571b2371ab271a41719d0719,
        0x61718f27188471816717a97173d716d171666715fb7159171528714bf7145771,
        0x3f07138971322712bd71257711f37118e7112b710c8710657100370fa270f417,
        0x0ee070e8070e2170dc170d6370d0570ca770c4a70bee70b9270b3670adb70a80,
        0x70a25709cc7097270919708c17086870811707b9707637070c706b6706607060,
        0xb705b6705627050e704ba7046770414703c2703707031e702cc7027b7022b701,
        0xdb7018b7013b700ec7009d7004e700006ffb26ff656ff186fecb6fe7f6fe326f,
        0xde76fd9b6fd506fd056fcbb6fc706fc266fbdd6fb936fb4b6fb026fab96fa716,
        0xfa2a6f9e26f99b6f9546f90d6f8c76f8816f83b6f7f66f7b06f76b6f7276f6e2,
        0x6f69e6f65a6f6176f5d46f5906f54e6f50b6f4c96f4876f4456f4046f3c26f38,
        0x16f3406f3006f2c06f2806f2406f2006f1c16f1826f1436f1046f0c66f0886f0,
        0x4a6f00c6efcf6ef916ef546ef186eedb6ee9f6ee636ee276edeb6edaf6ed746e,
        0xd396ecfe6ecc46ec896ec4f6ec156ebdb6eba16eb686eb2f6eaf66eabd6ea846,
        0xea4c6ea146e9db6e9a46e96c6e9346e8fd6e8c66e88f6e8586e8226e7ec6e7b5,
        0x6e77f6e74a6e7146e6df6e6a96e6746e63f6e60b6e5d66e5a26e56d6e5396e50,
        0x56e4d26e49e6e46b6e4386e4056e3d26e39f6e36c6e33a6e3086e2d66e2a46e2,
        0x726e2416e20f6e1de6e1ad6e17c6e14b6e11b6e0ea6e0ba6e08a6e05a6e02a6d,
        0xffa6dfca6df9b6df6c6df3d6df0e6dedf6deb06de816de536de256ddf76ddc96,
        0xdd9b6dd6d6dd406dd126dce56dcb86dc8b6dc5e6dc316dc056dbd86dbac6db80,
        0x6db546db286dafc6dad06daa56da796da4e6da236d9f86d9cd6d9a26d9786d94,
        0xd6d9236d8f86d8ce6d8a46d87a6d8516d8276d7fe6d7d46d7ab6d7826d7596d7,
        0x306d7076d6de6d6b66d68d6d6656d63d6d6156d5ed6d5c56d59d6d5766d54e6d,
        0x5276d4ff6d4d86d4b16d48a6d4636d43d6d4166d3f06d3c96d3a36d37d6d3576,
        0xd3316d30b6d2e56d2bf6d29a6d2756d24f6d22a6d2056d1e06d1bb6d1966d172,
        0x6d14d6d1286d1046d0e06d0bc6d0986d0746d0506d02c6d0086cfe56cfc16cf9,
        0xe6cf7b6cf576cf346cf116ceee6cecc6cea96ce866ce646ce426ce1f6cdfd6cd,
        0xdb6cdb96cd976cd756cd536cd326cd106ccef6cccd6ccac6cc8b6cc6a6cc496c,
        0xc286cc076cbe66cbc66cba56cb856cb646cb446cb246cb046cae46cac46caa46,
        0xca846ca646ca456ca256ca066c9e76c9c76c9a86c9896c96a6c94b6c92c6c90e,
        0x6c8ef6c8d16c8b26c8946c8756c8576c8396c81b6c7fd6c7df6c7c16c7a36c78,
        0x66c7686c74b6c72d6c7106c6f36c6d66c6b86c69b6c67e6c6626c6456c6286c6,
        0x0c6c5ef6c5d36c5b66c59a6c57e6c5616c5456c5296c50d6c4f26c4d66c4ba6c,
        0x49e6c4836c4676c44c6c4316c4166c3fa6c3df6c3c46c3a96c38e6c3746c3596,
        0xc33e6c3246c3096c2ef6c2d46c2ba6c2a06c2866c26c6c2526c2386c21e6c204,
        0x6c1ea6c1d16c1b76c19e6c1846c16b6c1516c1386c11f6c1066c0ed6c0d46c0b,
        0xb6c0a26c08a6c0716c0586c0406c0276c00f6bff76bfde6bfc66bfae6bf966bf,
        0x7e6bf666bf4e6bf366bf1f6bf076bef06bed86bec16bea96be926be7b6be636b,
        0xe4c6be356be1e6be076bdf06bdda6bdc36bdac6bd966bd7f6bd696bd526bd3c6,
        0xbd266bd0f6bcf96bce36bccd6bcb76bca16bc8b6bc766bc606bc4a6bc356bc1f,
        0x6bc0a6bbf46bbdf6bbca6bbb56bb9f6bb8a6bb756bb606bb4b6bb376bb226bb0,
        0xd6baf86bae46bacf6babb6baa66ba926ba7e6ba6a6ba556ba416ba2d6ba196ba,
        0x056b9f16b9de6b9ca6b9b66b9a36b98f6b97b6b9686b9556b9416b92e6b91b6b,
        0x9086b8f56b8e26b8cf6b8bc6b8a96b8966b8836b8716b85e6b84b6b8396b8266,
        0xb8146b8026b7ef6b7dd6b7cb6b7b96b7a76b7956b7836b7716b75f6b74e6b73c,
        0x6b72a6b7196b7076b6f66b6e46b6d36b6c16b6b06b69f6b68e6b67d6b66c6b65,
        0xb6b64a6b6396b6286b6186b6076b5f66b5e66b5d56b5c56b5b46b5a46b5946b5,
        0x836b5736b5636b5536b5436b5336b5236b5136b5036b4f46b4e46b4d46b4c56b,
        0x4b56b4a66b4966b4876b4786b4686b4596b44a6b43b6b42c6b41d6b40e6b3ff6,
        0xb3f06b3e26b3d36b3c46b3b66b3a76b3996b38a6b37c6b36e6b35f6b3516b343,
        0x6b3356b3276b3196b30b6b2fd6b2ef6b2e16b2d46b2c66b2b86b2ab6b29d6b29,
        0x06b2826b2756b2686b25a6b24d6b2406b2336b2266b2196b20c6b1ff6b1f26b1,
        0xe66b1d96b1cc6b1c06b1b36b1a66b19a6b18e6b1816b1756b1696b15d6b1506b,
        0x1446b1386b12c6b1206b1156b1096b0fd6b0f16b0e66b0da6b0ce6b0c36b0b76,
        0xb0ac6b0a16b0956b08a6b07f6b0746b0696b05e6b0536b0486b03d6b0326b027,
        0x6b01d6b0126b0076affd6aff26afe86afde6afd36afc96afbf6afb56afaa6afa,
        0x06af966af8c6af826af796af6f6af656af5b6af526af486af3e6af356af2b6af,
        0x226af196af0f6af066aefd6aef46aeeb6aee26aed96aed06aec76aebe6aeb66a,
        0xead6aea46ae9c6ae936ae8b6ae826ae7a6ae716ae696ae616ae596ae516ae486,
        0xae406ae396ae316ae296ae216ae196ae126ae0a6ae026adfb6adf36adec6ade4,
        0x6addd6add66adcf6adc86adc06adb96adb26adab6ada56ad9e6ad976ad906ad8,
        0xa6ad836ad7c6ad766ad6f6ad696ad636ad5c6ad566ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad206ad1b6ad156ad0f6ad0a6ad046acff6acfa6acf46a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb46,
        0xacb06acab6aca76aca26ac9e6ac9a6ac966ac926ac8d6ac896ac856ac826ac7e,
        0x6ac7a6ac766ac726ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac226ac206ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 195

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
        checkHeight grid (reachTick 139 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 195 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 195 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 195 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 195 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 195 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 195 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P195
