import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P180

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074ffe74ff974fef74fe274fd274fbe74fa674f8b74f6c74f4a74f2574ef,
        0xc74ed074ea074e6d74e3874dff74dc374d8474d4274cfe74cb774c6d74c2074b,
        0xd174b8074b2c74ad674a7e74a24749c77496974909748a774843747de7477774,
        0x70e746a474639745cc7455e744ef7447e7440d7439b74327742b37423e741c87,
        0x4151740da7406273fe973f7073ef773e7c73e0273d8773d0c73c9173c1573b99,
        0x73b1d73aa073a24739a77392a738ae73831737b473738736bb7363e735c27354,
        0x5734c97344d733d173355732da7325e731e373168730ee7307372ff972f7f72f,
        0x0672e8d72e1472d9b72d2372cab72c3472bbd72b4672ad072a59729e47296f72,
        0x8fa72885728117279d7272a726b772645725d372561724f07247f7240f7239f7,
        0x2330722c172252721e472176721097209c7203071fc471f5871eed71e8271e18,
        0x71dae71d4571cdc71c7371c0b71ba371b3c71ad571a6f71a09719a37193e718d,
        0xa7187571811717ae7174b716e87168671624715c37156271501714a171441713,
        0xe27138371325712c6712697120b711ae71152710f57109a7103e70fe370f8870,
        0xf2e70ed470e7b70e2170dc870d7070d1870cc070c6970c1270bbb70b6570b0f7,
        0x0ab970a6470a0f709bb7096670912708bf7086c70819707c67077470722706d1,
        0x7067f7062e705de7058e7053e704ee7049f7045070401703b37036570317702c,
        0x97027c7022f701e3701967014a700ff700b3700687001d6ffd36ff896ff3f6fe,
        0xf56feac6fe636fe1a6fdd16fd896fd416fcf96fcb26fc6a6fc236fbdd6fb966f,
        0xb506fb0a6fac56fa7f6fa3a6f9f56f9b06f96c6f9286f8e46f8a06f85d6f81a6,
        0xf7d76f7946f7526f7106f6ce6f68c6f64a6f6096f5c86f5876f5476f5066f4c6,
        0x6f4866f4476f4076f3c86f3896f34a6f30c6f2cd6f28f6f2516f2146f1d66f19,
        0x96f15c6f11f6f0e26f0a66f06a6f02e6eff26efb66ef7b6ef406ef056eeca6ee,
        0x8f6ee556ee1a6ede06eda66ed6d6ed336ecfa6ecc16ec886ec4f6ec176ebde6e,
        0xba66eb6e6eb376eaff6eac76ea906ea596ea226e9ec6e9b56e97f6e9486e9126,
        0xe8dd6e8a76e8716e83c6e8076e7d26e79d6e7686e7346e7006e6cb6e6976e664,
        0x6e6306e5fc6e5c96e5966e5636e5306e4fd6e4cb6e4986e4666e4346e4026e3d,
        0x06e39e6e36d6e33c6e30a6e2d96e2a96e2786e2476e2176e1e76e1b66e1866e1,
        0x576e1276e0f76e0c86e0996e0696e03a6e00c6dfdd6dfae6df806df526df236d,
        0xef56dec76de9a6de6c6de3f6de116dde46ddb76dd8a6dd5d6dd306dd046dcd76,
        0xdcab6dc7f6dc536dc276dbfb6dbd06dba46db796db4d6db226daf76dacc6daa1,
        0x6da776da4c6da226d9f86d9cd6d9a36d9796d9506d9266d8fc6d8d36d8a96d88,
        0x06d8576d82e6d8056d7dd6d7b46d78b6d7636d73b6d7126d6ea6d6c26d69b6d6,
        0x736d64b6d6246d5fc6d5d56d5ae6d5876d5606d5396d5126d4eb6d4c56d49e6d,
        0x4786d4526d42c6d4066d3e06d3ba6d3946d36f6d3496d3246d2ff6d2da6d2b46,
        0xd2906d26b6d2466d2216d1fd6d1d86d1b46d1906d16b6d1476d1236d0ff6d0dc,
        0x6d0b86d0946d0716d04e6d02a6d0076cfe46cfc16cf9e6cf7b6cf586cf366cf1,
        0x36cef16cecf6ceac6ce8a6ce686ce466ce246ce026cde16cdbf6cd9e6cd7c6cd,
        0x5b6cd3a6cd186ccf76ccd66ccb56cc956cc746cc536cc336cc126cbf26cbd26c,
        0xbb16cb916cb716cb516cb316cb126caf26cad26cab36ca936ca746ca556ca366,
        0xca176c9f86c9d96c9ba6c99b6c97c6c95e6c93f6c9216c9026c8e46c8c66c8a8,
        0x6c88a6c86c6c84e6c8306c8136c7f56c7d76c7ba6c79d6c77f6c7626c7456c72,
        0x86c70b6c6ee6c6d16c6b46c6976c67b6c65e6c6426c6256c6096c5ed6c5d16c5,
        0xb56c5996c57d6c5616c5456c5296c50e6c4f26c4d76c4bb6c4a06c4856c4696c,
        0x44e6c4336c4186c3fd6c3e36c3c86c3ad6c3926c3786c35d6c3436c3296c30e6,
        0xc2f46c2da6c2c06c2a66c28c6c2726c2596c23f6c2256c20c6c1f26c1d96c1bf,
        0x6c1a66c18d6c1746c15b6c1426c1296c1106c0f76c0de6c0c66c0ad6c0956c07,
        0xc6c0646c04b6c0336c01b6c0036bfeb6bfd36bfbb6bfa36bf8b6bf736bf5c6bf,
        0x446bf2d6bf156befe6bee66becf6beb86bea16be8a6be736be5c6be456be2e6b,
        0xe176be006bdea6bdd36bdbd6bda66bd906bd7a6bd636bd4d6bd376bd216bd0b6,
        0xbcf56bcdf6bcc96bcb36bc9e6bc886bc736bc5d6bc486bc326bc1d6bc086bbf2,
        0x6bbdd6bbc86bbb36bb9e6bb896bb746bb606bb4b6bb366bb226bb0d6baf96bae,
        0x46bad06babc6baa76ba936ba7f6ba6b6ba576ba436ba2f6ba1b6ba076b9f46b9,
        0xe06b9cd6b9b96b9a56b9926b97f6b96b6b9586b9456b9326b91f6b90c6b8f96b,
        0x8e66b8d36b8c06b8ae6b89b6b8886b8766b8636b8516b83e6b82c6b81a6b8086,
        0xb7f56b7e36b7d16b7bf6b7ad6b79c6b78a6b7786b7666b7556b7436b7326b720,
        0x6b70f6b6fd6b6ec6b6db6b6c96b6b86b6a76b6966b6856b6746b6636b6536b64,
        0x26b6316b6216b6106b5ff6b5ef6b5df6b5ce6b5be6b5ae6b59d6b58d6b57d6b5,
        0x6d6b55d6b54d6b53d6b52d6b51e6b50e6b4fe6b4ef6b4df6b4d06b4c06b4b16b,
        0x4a16b4926b4836b4746b4656b4566b4476b4386b4296b41a6b40b6b3fc6b3ee6,
        0xb3df6b3d06b3c26b3b36b3a56b3976b3886b37a6b36c6b35e6b34f6b3416b333,
        0x6b3256b3186b30a6b2fc6b2ee6b2e06b2d36b2c56b2b86b2aa6b29d6b28f6b28,
        0x26b2756b2686b25a6b24d6b2406b2336b2266b2196b20d6b2006b1f36b1e66b1,
        0xda6b1cd6b1c16b1b46b1a86b19b6b18f6b1836b1776b16a6b15e6b1526b1466b,
        0x13a6b12e6b1236b1176b10b6b0ff6b0f46b0e86b0dc6b0d16b0c66b0ba6b0af6,
        0xb0a46b0986b08d6b0826b0776b06c6b0616b0566b04b6b0406b0366b02b6b020,
        0x6b0166b00b6b0016aff66afec6afe16afd76afcd6afc36afb96afae6afa46af9,
        0xa6af916af876af7d6af736af696af606af566af4c6af436af396af306af276af,
        0x1d6af146af0b6af026aef96aef06aee76aede6aed56aecc6aec36aebb6aeb26a,
        0xea96aea16ae986ae906ae876ae7f6ae776ae6e6ae666ae5e6ae566ae4e6ae466,
        0xae3e6ae366ae2e6ae266ae1f6ae176ae0f6ae086ae006adf96adf16adea6ade3,
        0x6addb6add46adcd6adc66adbf6adb86adb16adaa6ada36ad9c6ad966ad8f6ad8,
        0x86ad826ad7b6ad756ad6e6ad686ad626ad5b6ad556ad4f6ad496ad436ad3d6ad,
        0x376ad316ad2b6ad266ad206ad1a6ad156ad0f6ad0a6ad046acff6acf96acf46a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac776ac736ac6f6ac6c6ac686ac656ac616ac5e6ac5b6ac586ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac436ac406ac3d6ac3a6ac386ac356ac336ac306ac,
        0x2e6ac2c6ac2a6ac276ac256ac236ac216ac1f6ac1d6ac1b6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac026ac026ac026ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74fff74ffb74ff474fe974fda74fc874fb274f9974f7c74f5b74f3774f1074ee,
        0x674eb874e8774e5274e1b74de174da374d6374d2074cda74c9274c4674bf974b,
        0xa974b5674b0174aaa74a51749f57499874939748d87487574810747aa7474274,
        0x6d97466e746027459574526744b674446743d474361742ed74278742037418c7,
        0x41157409e7402573fad73f3373eb973e3f73dc473d4973cce73c5273bd773b5a,
        0x73ade73a62739e573969738ec7386f737f273776736f97367c73600735837350,
        0x77348b7340f73393733177329c73221731a67312b730b07303672fbc72f4372e,
        0xc972e5072dd772d5f72ce772c6f72bf872b8172b0b72a9472a1e729a97293472,
        0x8bf7284b727d772764726f17267e7260c7259a72529724b872447723d7723677,
        0x22f8722897221b721ad7213f720d27206671ff971f8e71f2271eb771e4d71de3,
        0x71d7971d1071ca771c3f71bd771b7071b0971aa271a3c719d6719717190c718a,
        0x771843717e07177c71719716b771655715f37159271532714d17147171412713,
        0xb371354712f5712977123a711dd7118071123710c77106c7101070fb670f5b70,
        0xf0170ea770e4e70df570d9c70d4470cec70c9470c3d70be670b9070b3a70ae47,
        0x0a8f70a39709e5709907093c708e97089570842707ef7079d7074b706f9706a8,
        0x7065770606705b67056670516704c67047770428703da7038c7033e702f0702a,
        0x37025670209701bd7017070125700d97008e700436fff86ffae6ff646ff1a6fe,
        0xd06fe876fe3e6fdf56fdad6fd656fd1d6fcd56fc8e6fc476fc006fbb96fb736f,
        0xb2d6fae76faa26fa5c6fa176f9d36f98e6f94a6f9066f8c26f87f6f83b6f7f86,
        0xf7b66f7736f7316f6ef6f6ad6f66b6f62a6f5e96f5a86f5676f5276f4e66f4a6,
        0x6f4676f4276f3e86f3a96f36a6f32b6f2ed6f2ae6f2706f2336f1f56f1b86f17,
        0xa6f13d6f1016f0c46f0886f04c6f0106efd46ef986ef5d6ef226eee76eeac6ee,
        0x726ee376edfd6edc36ed8a6ed506ed176ecdd6eca46ec6c6ec336ebfb6ebc26e,
        0xb8a6eb526eb1b6eae36eaac6ea756ea3e6ea076e9d06e99a6e9636e92d6e8f76,
        0xe8c26e88c6e8576e8216e7ec6e7b76e7836e74e6e71a6e6e56e6b16e67d6e64a,
        0x6e6166e5e36e5af6e57c6e5496e5166e4e46e4b16e47f6e44d6e41b6e3e96e3b,
        0x76e3866e3546e3236e2f26e2c16e2906e2606e22f6e1ff6e1ce6e19e6e16e6e1,
        0x3f6e10f6e0e06e0b06e0816e0526e0236dff46dfc66df976df696df3a6df0c6d,
        0xede6deb16de836de556de286ddfb6ddcd6dda06dd746dd476dd1a6dcee6dcc16,
        0xdc956dc696dc3d6dc116dbe56dbba6db8e6db636db386db0d6dae26dab76da8c,
        0x6da626da376da0d6d9e26d9b86d98e6d9646d93b6d9116d8e86d8be6d8956d86,
        0xc6d8436d81a6d7f16d7c86d7a06d7776d74f6d7276d6fe6d6d66d6ae6d6876d6,
        0x5f6d6376d6106d5e96d5c16d59a6d5736d54c6d5256d4ff6d4d86d4b26d48b6d,
        0x4656d43f6d4196d3f36d3cd6d3a76d3826d35c6d3376d3116d2ec6d2c76d2a26,
        0xd27d6d2586d2346d20f6d1ea6d1c66d1a26d17d6d1596d1356d1116d0ee6d0ca,
        0x6d0a66d0836d05f6d03c6d0196cff56cfd26cfaf6cf8d6cf6a6cf476cf256cf0,
        0x26cee06cebd6ce9b6ce796ce576ce356ce136cdf26cdd06cdae6cd8d6cd6b6cd,
        0x4a6cd296cd086cce76ccc66cca56cc846cc646cc436cc226cc026cbe26cbc16c,
        0xba16cb816cb616cb416cb226cb026cae26cac36caa36ca846ca656ca456ca266,
        0xca076c9e86c9c96c9aa6c98c6c96d6c94f6c9306c9126c8f36c8d56c8b76c899,
        0x6c87b6c85d6c83f6c8216c8046c7e66c7c96c7ab6c78e6c7716c7536c7366c71,
        0x96c6fc6c6df6c6c36c6a66c6896c66d6c6506c6346c6176c5fb6c5df6c5c36c5,
        0xa76c58b6c56f6c5536c5376c51c6c5006c4e46c4c96c4ae6c4926c4776c45c6c,
        0x4416c4266c40b6c3f06c3d56c3ba6c3a06c3856c36b6c3506c3366c31c6c3016,
        0xc2e76c2cd6c2b36c2996c27f6c2666c24c6c2326c2196c1ff6c1e66c1cc6c1b3,
        0x6c19a6c1806c1676c14e6c1356c11c6c1046c0eb6c0d26c0b96c0a16c0886c07,
        0x06c0586c03f6c0276c00f6bff76bfdf6bfc76bfaf6bf976bf7f6bf686bf506bf,
        0x386bf216bf096bef26bedb6bec36beac6be956be7e6be676be506be396be236b,
        0xe0c6bdf56bddf6bdc86bdb16bd9b6bd856bd6e6bd586bd426bd2c6bd166bd006,
        0xbcea6bcd46bcbe6bca96bc936bc7d6bc686bc526bc3d6bc286bc126bbfd6bbe8,
        0x6bbd36bbbe6bba96bb946bb7f6bb6a6bb556bb416bb2c6bb176bb036baee6bad,
        0xa6bac66bab16ba9d6ba896ba756ba616ba4d6ba396ba256ba116b9fe6b9ea6b9,
        0xd66b9c36b9af6b99c6b9886b9756b9626b94f6b93b6b9286b9156b9026b8ef6b,
        0x8dc6b8ca6b8b76b8a46b8926b87f6b86c6b85a6b8486b8356b8236b8116b7ff6,
        0xb7ec6b7da6b7c86b7b66b7a46b7936b7816b76f6b75d6b74c6b73a6b7296b717,
        0x6b7066b6f56b6e36b6d26b6c16b6b06b69f6b68e6b67d6b66c6b65b6b64a6b63,
        0xa6b6296b6186b6086b5f76b5e76b5d66b5c66b5b66b5a56b5956b5856b5756b5,
        0x656b5556b5456b5356b5266b5166b5066b4f66b4e76b4d76b4c86b4b86b4a96b,
        0x49a6b48b6b47b6b46c6b45d6b44e6b43f6b4306b4216b4126b4046b3f56b3e66,
        0xb3d86b3c96b3bb6b3ac6b39e6b38f6b3816b3736b3656b3566b3486b33a6b32c,
        0x6b31e6b3116b3036b2f56b2e76b2da6b2cc6b2be6b2b16b2a46b2966b2896b27,
        0xc6b26e6b2616b2546b2476b23a6b22d6b2206b2136b2066b1f96b1ed6b1e06b1,
        0xd36b1c76b1ba6b1ae6b1a26b1956b1896b17d6b1706b1646b1586b14c6b1406b,
        0x1346b1286b11d6b1116b1056b0f96b0ee6b0e26b0d76b0cb6b0c06b0b56b0a96,
        0xb09e6b0936b0886b07d6b0716b0666b05c6b0516b0466b03b6b0306b0266b01b,
        0x6b0106b0066affb6aff16afe76afdc6afd26afc86afbe6afb46afa96af9f6af9,
        0x56af8c6af826af786af6e6af646af5b6af516af486af3e6af356af2b6af226af,
        0x196af106af066aefd6aef46aeeb6aee26aed96aed06aec86aebf6aeb66aeae6a,
        0xea56ae9c6ae946ae8b6ae836ae7b6ae726ae6a6ae626ae5a6ae526ae4a6ae426,
        0xae3a6ae326ae2a6ae226ae1b6ae136ae0b6ae046adfc6adf56adee6ade66addf,
        0x6add86add16adc96adc26adbb6adb46adad6ada76ada06ad996ad926ad8c6ad8,
        0x56ad7e6ad786ad726ad6b6ad656ad5f6ad586ad526ad4c6ad466ad406ad3a6ad,
        0x346ad2e6ad286ad236ad1d6ad176ad126ad0c6ad076ad016acfc6acf76acf26a,
        0xcec6ace76ace26acdd6acd86acd36acce6acc96acc56acc06acbb6acb76acb26,
        0xacae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac806ac7c,
        0x6ac796ac756ac716ac6e6ac6a6ac676ac636ac606ac5c6ac596ac566ac536ac5,
        0x06ac4d6ac4a6ac476ac446ac416ac3e6ac3c6ac396ac376ac346ac326ac2f6ac,
        0x2d6ac2b6ac286ac266ac246ac226ac206ac1e6ac1c6ac1b6ac196ac176ac156a,
        0xc146ac126ac116ac0f6ac0e6ac0d6ac0c6ac0a6ac096ac086ac076ac066ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 180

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
        checkHeight grid (reachTick 139 180) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 180 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 139 180 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 139 180 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 180 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 180 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 180 :=
    (Slice.join 142783
        range330_0
        range330_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 180 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P180
