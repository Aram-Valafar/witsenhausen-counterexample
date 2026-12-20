import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783f8783de783b4783797832e782d57826b781f37816e780db7803c77f9,
        0x177edc77e1c77d5277c8077ba777ac6779df778f2778007770b7761077512774,
        0x127730f7720a7710476ffc76ef476deb76ce276bd976ad0769c7768c0767b976,
        0x6b3765ae764ab763a8762a8761a9760ab75faf75eb575dbd75cc675bd275adf7,
        0x59ee758ff75813757287563f755587547375390752af751d0750f37501874f3f,
        0x74e6774d9274cbf74bed74b1d74a5074984748b9747f17472a74665745a2744e,
        0x17442174363742a6741eb741327407a73fc473f0f73e5c73dab73cfa73c4c73b,
        0x9f73af373a487399f738f873851737ac7370973666735c57352673487733ea73,
        0x34e732b37321973180730e97305372fbd72f2972e9672e0472d7472ce472c557,
        0x2bc772b3a72aaf72a247299a7291172889728027277c726f772673725f07256d,
        0x724ec7246b723eb7236c722ee72271721f472178720fd720837200a71f9171f1,
        0x971ea271e2b71db671d4171ccc71c5971be671b7471b0271a9171a21719b2719,
        0x43718d571867717fa7178e71722716b77164c715e37157971511714a87144171,
        0x3da713737130e712a871243711df7117c71118710b67105470ff270f9170f307,
        0x0ed070e7170e1270db370d5570cf770c9a70c3d70be170b8570b2a70acf70a75,
        0x70a1b709c1709687090f708b77085f70808707b17075a70704706ae706597060,
        0x4705af7055b70507704b4704617040e703bc7036a70319702c87027770226701,
        0xd67018770137700e87009a7004b6fffd6ffb06ff626ff166fec96fe7d6fe316f,
        0xde56fd9a6fd4f6fd046fcba6fc706fc266fbdc6fb936fb4a6fb026faba6fa726,
        0xfa2a6f9e36f99c6f9556f90e6f8c86f8826f83c6f7f76f7b26f76d6f7296f6e4,
        0x6f6a06f65d6f6196f5d66f5936f5506f50e6f4cc6f48a6f4486f4076f3c56f38,
        0x56f3446f3036f2c36f2836f2446f2046f1c56f1866f1476f1096f0ca6f08c6f0,
        0x4e6f0116efd36ef966ef596ef1c6eee06eea46ee686ee2c6edf06edb56ed796e,
        0xd3e6ed046ecc96ec8f6ec556ec1b6ebe16eba76eb6e6eb356eafc6eac36ea8a6,
        0xea526ea1a6e9e26e9aa6e9726e93b6e9046e8cd6e8966e85f6e8296e7f26e7bc,
        0x6e7866e7516e71b6e6e66e6b06e67b6e6466e6126e5dd6e5a96e5756e5416e50,
        0xd6e4d96e4a66e4726e43f6e40c6e3d96e3a76e3746e3426e3106e2de6e2ac6e2,
        0x7a6e2486e2176e1e66e1b56e1846e1536e1226e0f26e0c26e0926e0626e0326e,
        0x0026dfd26dfa36df746df456df166dee76deb86de8a6de5b6de2d6ddff6ddd16,
        0xdda36dd766dd486dd1b6dced6dcc06dc936dc666dc3a6dc0d6dbe16dbb46db88,
        0x6db5c6db306db046dad96daad6da826da576da2c6da016d9d66d9ab6d9806d95,
        0x66d92b6d9016d8d76d8ad6d8836d8596d8306d8066d7dd6d7b46d78b6d7626d7,
        0x396d7106d6e76d6bf6d6966d66e6d6466d61e6d5f66d5ce6d5a66d57f6d5576d,
        0x5306d5086d4e16d4ba6d4936d46c6d4466d41f6d3f96d3d26d3ac6d3866d3606,
        0xd33a6d3146d2ee6d2c96d2a36d27e6d2586d2336d20e6d1e96d1c46d19f6d17b,
        0x6d1566d1326d10d6d0e96d0c56d0a16d07d6d0596d0356d0116cfee6cfca6cfa,
        0x76cf846cf606cf3d6cf1a6cef86ced56ceb26ce8f6ce6d6ce4b6ce286ce066cd,
        0xe46cdc26cda06cd7e6cd5c6cd3b6cd196ccf86ccd66ccb56cc946cc736cc526c,
        0xc316cc106cbef6cbcf6cbae6cb8e6cb6d6cb4d6cb2d6cb0d6caed6cacd6caad6,
        0xca8d6ca6d6ca4e6ca2e6ca0f6c9f06c9d06c9b16c9926c9736c9546c9356c917,
        0x6c8f86c8d96c8bb6c89d6c87e6c8606c8426c8246c8066c7e86c7ca6c7ac6c78,
        0xf6c7716c7546c7366c7196c6fc6c6de6c6c16c6a46c6876c66a6c64e6c6316c6,
        0x146c5f86c5db6c5bf6c5a36c5866c56a6c54e6c5326c5166c4fa6c4de6c4c36c,
        0x4a76c48c6c4706c4556c4396c41e6c4036c3e86c3cd6c3b26c3976c37c6c3616,
        0xc3476c32c6c3126c2f76c2dd6c2c36c2a86c28e6c2746c25a6c2406c2266c20c,
        0x6c1f36c1d96c1bf6c1a66c18d6c1736c15a6c1416c1276c10e6c0f56c0dc6c0c,
        0x36c0ab6c0926c0796c0616c0486c0306c0176bfff6bfe76bfce6bfb66bf9e6bf,
        0x866bf6e6bf566bf3f6bf276bf0f6bef86bee06bec96beb16be9a6be836be6b6b,
        0xe546be3d6be266be0f6bdf86bde26bdcb6bdb46bd9e6bd876bd716bd5a6bd446,
        0xbd2d6bd176bd016bceb6bcd56bcbf6bca96bc936bc7d6bc686bc526bc3c6bc27,
        0x6bc116bbfc6bbe76bbd16bbbc6bba76bb926bb7d6bb686bb536bb3e6bb296bb1,
        0x56bb006baeb6bad76bac26baae6ba9a6ba856ba716ba5d6ba496ba356ba216ba,
        0x0d6b9f96b9e56b9d16b9be6b9aa6b9966b9836b96f6b95c6b9496b9356b9226b,
        0x90f6b8fc6b8e96b8d66b8c36b8b06b89d6b88a6b8786b8656b8526b8406b82d6,
        0xb81b6b8096b7f66b7e46b7d26b7c06b7ae6b79c6b78a6b7786b7666b7546b743,
        0x6b7316b71f6b70e6b6fc6b6eb6b6da6b6c86b6b76b6a66b6956b6836b6726b66,
        0x16b6516b6406b62f6b61e6b60d6b5fd6b5ec6b5dc6b5cb6b5bb6b5aa6b59a6b5,
        0x8a6b57a6b5696b5596b5496b5396b5296b51a6b50a6b4fa6b4ea6b4db6b4cb6b,
        0x4bc6b4ac6b49d6b48d6b47e6b46f6b45f6b4506b4416b4326b4236b4146b4056,
        0xb3f66b3e86b3d96b3ca6b3bc6b3ad6b39f6b3906b3826b3736b3656b3576b349,
        0x6b33b6b32d6b31f6b3116b3036b2f56b2e76b2d96b2cc6b2be6b2b06b2a36b29,
        0x56b2886b27b6b26d6b2606b2536b2466b2386b22b6b21e6b2116b2056b1f86b1,
        0xeb6b1de6b1d16b1c56b1b86b1ac6b19f6b1936b1866b17a6b16e6b1626b1566b,
        0x1496b13d6b1316b1256b11a6b10e6b1026b0f66b0eb6b0df6b0d36b0c86b0bc6,
        0xb0b16b0a66b09a6b08f6b0846b0796b06e6b0636b0586b04d6b0426b0376b02c,
        0x6b0216b0176b00c6b0016aff76afed6afe26afd86afcd6afc36afb96afaf6afa,
        0x56af9b6af916af876af7d6af736af696af606af566af4c6af436af396af306af,
        0x266af1d6af146af0a6af016aef86aeef6aee66aedd6aed46aecb6aec26aeb96a,
        0xeb16aea86ae9f6ae976ae8e6ae866ae7d6ae756ae6d6ae656ae5c6ae546ae4c6,
        0xae446ae3c6ae346ae2c6ae256ae1d6ae156ae0d6ae066adfe6adf76adef6ade8,
        0x6ade16add96add26adcb6adc46adbd6adb66adaf6ada86ada16ad9a6ad936ad8,
        0xd6ad866ad7f6ad796ad726ad6c6ad666ad5f6ad596ad536ad4d6ad466ad406ad,
        0x3a6ad356ad2f6ad296ad236ad1d6ad186ad126ad0c6ad076ad026acfc6acf76a,
        0xcf26acec6ace76ace26acdd6acd86acd36acce6acc96acc46acc06acbb6acb66,
        0xacb26acad6aca96aca56aca06ac9c6ac986ac946ac8f6ac8b6ac876ac836ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac696ac666ac626ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac386ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac236ac216ac1f6ac1e6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fc783eb783c9783967835478301782a07822f781b0781247808b77fe677f3,
        0x677e7b77db677ce977c1377b3677a527796877878777857768d7759177491773,
        0x907728c771867707f76f7776e6e76d6676c5c76b5476a4b769437683b7673576,
        0x6307652c764297632776227761297602c75f3175e3875d4175c4b75b5875a667,
        0x5976758887579c756b3755cb754e5754017531f7523f751617508574fab74ed3,
        0x74dfc74d2874c5574b8574ab6749e97491e748557478d746c774603745417448,
        0x0743c174304742487418e740d57401f73f6973eb573e0373d5273ca373bf573b,
        0x4873a9d739f47394b738a4737ff7375a736b77361673575734d6734387339b73,
        0x30073265731cc731347309d7300872f7372ee072e4d72dbc72d2b72c9c72c0e7,
        0x2b8172af472a69729df72956728cd72846727bf7273a726b572631725ae7252c,
        0x724ab7242b723ac7232d722af72232721b67213b720c07204671fcd71f5571ed,
        0xd71e6671df071d7b71d0671c9271c1f71bad71b3b71aca71a59719e97197a719,
        0x0c7189e71830717c471758716ec7168271617715ae71545714dc714747140d71,
        0x3a671340712db7127671211711ad7114a710e7710857102370fc170f6170f007,
        0x0ea070e4170de270d8470d2670cc870c6c70c0f70bb370b5770afc70aa270a47,
        0x709ee709947093b708e37088b70833707dc707857072f706d9706837062e705d,
        0xa7058570531704de7048a70438703e57039370341702f07029f7024f701fe701,
        0xae7015f70110700c170072700246ffd66ff896ff3c6feef6fea36fe576fe0b6f,
        0xdbf6fd746fd296fcdf6fc946fc4b6fc016fbb86fb6f6fb266fade6fa966fa4e6,
        0xfa066f9bf6f9786f9316f8eb6f8a56f85f6f81a6f7d56f7906f74b6f7066f6c2,
        0x6f67e6f63b6f5f86f5b46f5726f52f6f4ed6f4ab6f4696f4276f3e66f3a56f36,
        0x46f3246f2e36f2a36f2636f2246f1e46f1a56f1666f1286f0e96f0ab6f06d6f0,
        0x306eff26efb56ef786ef3b6eefe6eec26ee866ee4a6ee0e6edd26ed976ed5c6e,
        0xd216ece66ecac6ec726ec376ebfe6ebc46eb8a6eb516eb186eadf6eaa76ea6e6,
        0xea366e9fe6e9c66e98e6e9576e91f6e8e86e8b16e87a6e8446e80d6e7d76e7a1,
        0x6e76b6e7366e7006e6cb6e6966e6616e62c6e5f76e5c36e58f6e55b6e5276e4f,
        0x36e4bf6e48c6e4596e4266e3f36e3c06e38d6e35b6e3296e2f76e2c56e2936e2,
        0x616e2306e1fe6e1cd6e19c6e16b6e13b6e10a6e0da6e0aa6e07a6e04a6e01a6d,
        0xfea6dfbb6df8b6df5c6df2d6defe6ded06dea16de736de446de166dde86ddba6,
        0xdd8c6dd5f6dd316dd046dcd76dcaa6dc7d6dc506dc236dbf76dbcb6db9e6db72,
        0x6db466db1a6daef6dac36da986da6c6da416da166d9eb6d9c06d9966d96b6d94,
        0x16d9166d8ec6d8c26d8986d86e6d8456d81b6d7f26d7c86d79f6d7766d74d6d7,
        0x246d6fc6d6d36d6aa6d6826d65a6d6326d60a6d5e26d5ba6d5926d56b6d5436d,
        0x51c6d4f56d4ce6d4a76d4806d4596d4326d40c6d3e56d3bf6d3996d3736d34d6,
        0xd3276d3016d2db6d2b66d2906d26b6d2466d2206d1fb6d1d76d1b26d18d6d168,
        0x6d1446d11f6d0fb6d0d76d0b36d08f6d06b6d0476d0236d0006cfdc6cfb96cf9,
        0x56cf726cf4f6cf2c6cf096cee66cec36cea16ce7e6ce5c6ce396ce176cdf56cd,
        0xd36cdb16cd8f6cd6d6cd4c6cd2a6cd086cce76ccc66cca46cc836cc626cc416c,
        0xc206cc006cbdf6cbbe6cb9e6cb7d6cb5d6cb3d6cb1d6cafd6cadd6cabd6ca9d6,
        0xca7d6ca5e6ca3e6ca1f6c9ff6c9e06c9c16c9a26c9836c9646c9456c9266c907,
        0x6c8e96c8ca6c8ac6c88d6c86f6c8516c8336c8156c7f76c7d96c7bb6c79d6c78,
        0x06c7626c7456c7276c70a6c6ed6c6d06c6b36c6966c6796c65c6c63f6c6236c6,
        0x066c5e96c5cd6c5b16c5946c5786c55c6c5406c5246c5086c4ec6c4d16c4b56c,
        0x4996c47e6c4626c4476c42c6c4116c3f56c3da6c3bf6c3a46c38a6c36f6c3546,
        0xc3396c31f6c3046c2ea6c2d06c2b56c29b6c2816c2676c24d6c2336c2196c200,
        0x6c1e66c1cc6c1b36c1996c1806c1666c14d6c1346c11b6c1026c0e96c0d06c0b,
        0x76c09e6c0866c06d6c0546c03c6c0236c00b6bff36bfda6bfc26bfaa6bf926bf,
        0x7a6bf626bf4b6bf336bf1b6bf036beec6bed46bebd6bea66be8e6be776be606b,
        0xe496be326be1b6be046bded6bdd66bdc06bda96bd926bd7c6bd656bd4f6bd396,
        0xbd226bd0c6bcf66bce06bcca6bcb46bc9e6bc886bc736bc5d6bc476bc326bc1c,
        0x6bc076bbf16bbdc6bbc76bbb26bb9c6bb876bb726bb5d6bb496bb346bb1f6bb0,
        0xa6baf66bae16bacd6bab86baa46ba8f6ba7b6ba676ba536ba3f6ba2b6ba176ba,
        0x036b9ef6b9db6b9c76b9b46b9a06b98d6b9796b9666b9526b93f6b92c6b9186b,
        0x9056b8f26b8df6b8cc6b8b96b8a76b8946b8816b86e6b85c6b8496b8376b8246,
        0xb8126b8006b7ed6b7db6b7c96b7b76b7a56b7936b7816b76f6b75d6b74b6b73a,
        0x6b7286b7176b7056b6f46b6e26b6d16b6c06b6ae6b69d6b68c6b67b6b66a6b65,
        0x96b6486b6376b6266b6166b6056b5f46b5e46b5d36b5c36b5b36b5a26b5926b5,
        0x826b5726b5616b5516b5416b5316b5216b5126b5026b4f26b4e26b4d36b4c36b,
        0x4b46b4a46b4956b4866b4766b4676b4586b4496b43a6b42b6b41c6b40d6b3fe6,
        0xb3ef6b3e06b3d26b3c36b3b46b3a66b3976b3896b37b6b36c6b35e6b3506b342,
        0x6b3346b3266b3186b30a6b2fc6b2ee6b2e06b2d26b2c56b2b76b2aa6b29c6b28,
        0xf6b2816b2746b2676b2596b24c6b23f6b2326b2256b2186b20b6b1fe6b1f16b1,
        0xe56b1d86b1cb6b1bf6b1b26b1a66b1996b18d6b1806b1746b1686b15c6b1506b,
        0x1436b1376b12b6b1206b1146b1086b0fc6b0f06b0e56b0d96b0ce6b0c26b0b76,
        0xb0ab6b0a06b0956b0896b07e6b0736b0686b05d6b0526b0476b03c6b0316b027,
        0x6b01c6b0116b0076affc6aff26afe76afdd6afd36afc86afbe6afb46afaa6afa,
        0x06af966af8c6af826af786af6e6af646af5b6af516af476af3e6af346af2b6af,
        0x226af186af0f6af066aefd6aef36aeea6aee16aed86aecf6aec76aebe6aeb56a,
        0xeac6aea46ae9b6ae936ae8a6ae826ae796ae716ae696ae606ae586ae506ae486,
        0xae406ae386ae306ae286ae216ae196ae116ae0a6ae026adfa6adf36adec6ade4,
        0x6addd6add66adce6adc76adc06adb96adb26adab6ada46ad9d6ad976ad906ad8,
        0x96ad836ad7c6ad766ad6f6ad696ad626ad5c6ad566ad506ad4a6ad436ad3d6ad,
        0x376ad326ad2c6ad266ad206ad1a6ad156ad0f6ad0a6ad046acff6acf96acf46a,
        0xcef6acea6ace56acdf6acda6acd56acd16accc6acc76acc26acbd6acb96acb46,
        0xacb06acab6aca76aca26ac9e6ac9a6ac966ac916ac8d6ac896ac856ac816ac7e,
        0x6ac7a6ac766ac726ac6f6ac6b6ac686ac646ac616ac5d6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac226ac206ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 193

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
        checkHeight grid (reachTick 139 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 193 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 193 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 193 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 193 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 193 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 193 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P193
