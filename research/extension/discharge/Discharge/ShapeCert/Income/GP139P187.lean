import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfc76bef76bdb76bbe76b9976b6c76b3776afb76ab876a6d76a1a769c,
        0x276962768fc768907681e767a676729766a776620765947650576471763d8763,
        0x3d7629e761fc76158760b07600675f5a75eac75dfc75d4a75c9775be275b2d75,
        0xa76759be759067584d75793756d97561f75564754aa753ef753357527a751c07,
        0x51067504c74f9474edb74e2374d6b74cb474bfd74b4874a93749de7492b74878,
        0x747c67471574665745b57450774459743ad7430174256741ac741037405b73fb,
        0x473f0e73e6973dc573d2273c8073bdf73b3e73a9f73a0173963738c77382b737,
        0x91736f87365f735c7735317349b7340673372732df7324d731bc7312b7309c73,
        0x00e72f8072ef372e6772ddc72d5272cc972c4072bb972b3272aac72a27729a27,
        0x291f7289c7281a7279972718726997261a7259c7251e724a172425723aa72330,
        0x722b67223d721c47214d720d67205f71fea71f7571f0071e8d71e1a71da771d3,
        0x571cc471c5471be471b7571b0671a9871a2a719be71951718e67187b71810717,
        0xa67173d716d47166b716047159c71536714d07146a71405713a07133c712d971,
        0x27671213711b171150710ef7108e7102e70fce70f6f70f1070eb270e5470df77,
        0x0d9a70d3e70ce270c8670c2b70bd170b7670b1d70ac370a6a70a12709b970962,
        0x7090a708b47085d70807707b17075c70707706b27065e7060a705b7705647051,
        0x1704bf7046d7041b703ca7037970329702d87028970239701ea7019b7014d700,
        0xfe700b170063700166ffc96ff7d6ff316fee56fe996fe4e6fe036fdb86fd6e6f,
        0xd246fcda6fc916fc486fbff6fbb66fb6e6fb266fadf6fa976fa506fa096f9c36,
        0xf97d6f9376f8f16f8ac6f8666f8226f7dd6f7996f7556f7116f6cd6f68a6f647,
        0x6f6046f5c26f57f6f53d6f4fb6f4ba6f4796f4386f3f76f3b66f3766f3366f2f,
        0x66f2b66f2776f2386f1f96f1ba6f17c6f13e6f0ff6f0c26f0846f0476f00a6ef,
        0xcd6ef906ef546ef176eedb6eea06ee646ee286eded6edb26ed786ed3d6ed036e,
        0xcc86ec8e6ec556ec1b6ebe26eba96eb706eb376eafe6eac66ea8e6ea566ea1e6,
        0xe9e66e9af6e9776e9406e9096e8d36e89c6e8666e8306e7fa6e7c46e78e6e759,
        0x6e7236e6ee6e6b96e6856e6506e61c6e5e76e5b36e57f6e54c6e5186e4e56e4b,
        0x16e47e6e44b6e4196e3e66e3b46e3816e34f6e31d6e2ec6e2ba6e2886e2576e2,
        0x266e1f56e1c46e1936e1636e1326e1026e0d26e0a26e0726e0436e0136dfe46d,
        0xfb56df866df576df286def96decb6de9c6de6e6de406de126dde46ddb76dd896,
        0xdd5c6dd2f6dd026dcd56dca86dc7b6dc4e6dc226dbf66dbca6db9e6db726db46,
        0x6db1a6daef6dac36da986da6d6da426da176d9ec6d9c26d9976d96d6d9436d91,
        0x86d8ee6d8c56d89b6d8716d8486d81e6d7f56d7cc6d7a36d77a6d7516d7286d7,
        0x006d6d76d6af6d6876d65f6d6376d60f6d5e76d5c06d5986d5716d5496d5226d,
        0x4fb6d4d46d4ad6d4866d4606d4396d4136d3ec6d3c66d3a06d37a6d3546d32f6,
        0xd3096d2e36d2be6d2996d2736d24e6d2296d2046d1df6d1bb6d1966d1716d14d,
        0x6d1296d1046d0e06d0bc6d0986d0756d0516d02d6d00a6cfe66cfc36cfa06cf7,
        0xd6cf5a6cf376cf146cef16cece6ceac6ce896ce676ce456ce236ce016cddf6cd,
        0xbd6cd9b6cd796cd586cd366cd156ccf36ccd26ccb16cc906cc6f6cc4e6cc2d6c,
        0xc0c6cbec6cbcb6cbab6cb8a6cb6a6cb4a6cb2a6cb0a6caea6caca6caaa6ca8b6,
        0xca6b6ca4c6ca2c6ca0d6c9ee6c9cf6c9b06c9916c9726c9536c9346c9166c8f7,
        0x6c8d86c8ba6c89c6c87e6c85f6c8416c8236c8056c7e86c7ca6c7ac6c78f6c77,
        0x16c7546c7366c7196c6fc6c6df6c6c26c6a56c6886c66b6c64f6c6326c6156c5,
        0xf96c5dd6c5c06c5a46c5886c56c6c5506c5346c5186c4fc6c4e06c4c56c4a96c,
        0x48e6c4726c4576c43c6c4216c4056c3ea6c3cf6c3b56c39a6c37f6c3646c34a6,
        0xc32f6c3156c2fa6c2e06c2c66c2ac6c2916c2776c25e6c2446c22a6c2106c1f6,
        0x6c1dd6c1c36c1aa6c1906c1776c15e6c1456c12c6c1136c0fa6c0e16c0c86c0a,
        0xf6c0966c07e6c0656c04d6c0346c01c6c0046bfeb6bfd36bfbb6bfa36bf8b6bf,
        0x736bf5b6bf446bf2c6bf146befd6bee56bece6beb76be9f6be886be716be5a6b,
        0xe436be2c6be156bdfe6bde76bdd16bdba6bda36bd8d6bd766bd606bd4a6bd336,
        0xbd1d6bd076bcf16bcdb6bcc56bcaf6bc996bc846bc6e6bc586bc436bc2d6bc18,
        0x6bc026bbed6bbd86bbc36bbae6bb996bb846bb6f6bb5a6bb456bb306bb1b6bb0,
        0x76baf26bade6bac96bab56baa06ba8c6ba786ba646ba506ba3c6ba286ba146ba,
        0x006b9ec6b9d86b9c56b9b16b99e6b98a6b9776b9636b9506b93d6b9296b9166b,
        0x9036b8f06b8dd6b8ca6b8b76b8a56b8926b87f6b86d6b85a6b8476b8356b8236,
        0xb8106b7fe6b7ec6b7da6b7c86b7b56b7a46b7926b7806b76e6b75c6b74a6b739,
        0x6b7276b7166b7046b6f36b6e16b6d06b6bf6b6ae6b69c6b68b6b67a6b6696b65,
        0x86b6486b6376b6266b6156b6056b5f46b5e46b5d36b5c36b5b26b5a26b5926b5,
        0x826b5716b5616b5516b5416b5316b5226b5126b5026b4f26b4e36b4d36b4c46b,
        0x4b46b4a56b4956b4866b4776b4676b4586b4496b43a6b42b6b41c6b40d6b3ff6,
        0xb3f06b3e16b3d26b3c46b3b56b3a76b3986b38a6b37c6b36d6b35f6b3516b343,
        0x6b3356b3276b3196b30b6b2fd6b2ef6b2e16b2d46b2c66b2b86b2ab6b29d6b29,
        0x06b2826b2756b2686b25b6b24d6b2406b2336b2266b2196b20c6b2006b1f36b1,
        0xe66b1d96b1cd6b1c06b1b46b1a76b19b6b18e6b1826b1766b1696b15d6b1516b,
        0x1456b1396b12d6b1216b1156b10a6b0fe6b0f26b0e76b0db6b0cf6b0c46b0b96,
        0xb0ad6b0a26b0976b08b6b0806b0756b06a6b05f6b0546b0496b03e6b0336b029,
        0x6b01e6b0136b0096affe6aff46afe96afdf6afd56afca6afc06afb66afac6afa,
        0x26af986af8e6af846af7a6af706af676af5d6af536af4a6af406af376af2d6af,
        0x246af1a6af116af086aeff6aef66aeed6aee46aedb6aed26aec96aec06aeb76a,
        0xeaf6aea66ae9d6ae956ae8c6ae846ae7b6ae736ae6b6ae636ae5b6ae526ae4a6,
        0xae426ae3a6ae326ae2b6ae236ae1b6ae136ae0c6ae046adfd6adf56adee6ade6,
        0x6addf6add86add16adc96adc26adbb6adb46adad6ada66ada06ad996ad926ad8,
        0xb6ad856ad7e6ad786ad716ad6b6ad646ad5e6ad586ad526ad4c6ad456ad3f6ad,
        0x396ad346ad2e6ad286ad226ad1c6ad176ad116ad0c6ad066ad016acfb6acf66a,
        0xcf16acec6ace66ace16acdc6acd76acd26accd6acc96acc46acbf6acba6acb66,
        0xacb16acad6aca86aca46aca06ac9b6ac976ac936ac8f6ac8b6ac876ac836ac7f,
        0x6ac7b6ac786ac746ac706ac6d6ac696ac666ac626ac5f6ac5c6ac586ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac406ac3e6ac3b6ac386ac366ac336ac316ac,
        0x2e6ac2c6ac2a6ac286ac256ac236ac216ac1f6ac1d6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfe76bf676be576bcc76bab76b8376b5276b1976ad976a9276a43769ee7699,
        0x27692f768c676857767e276767766e876663765da7654c764ba764247638a762,
        0xed7624d761aa761037605b75fb075f0275e5375da375cf075c3c75b8775ad175,
        0xa1a75962758a9757ef757367567c755c1755077544c75391752d77521d751637,
        0x50a974ff074f3774e7e74dc674d0f74c5874ba274aed74a3874984748d17481f,
        0x7476d746bd7460d7455e744b07440374356742ab7420174157740af7400773f6,
        0x173ebb73e1773d7373cd073c2f73b8e73aee73a4f739b27391573879737de737,
        0x44736ab736137357c734e573450733bc73328732967320473173730e47305572,
        0xfc772f3972ead72e2272d9772d0d72c8472bfc72b7572aef72a69729e4729607,
        0x28dd7285b727d972758726d872659725da7255d724e072463723e87236d722f3,
        0x722797220072188721117209a7202471faf71f3a71ec671e5371de071d6e71cf,
        0xd71c8c71c1c71bac71b3d71acf71a61719f4719877191b718b071845717db717,
        0x71717087169f71637715d071569715037149d71437713d37136e7130a712a771,
        0x244711e2711807111f710be7105e70ffe70f9f70f4070ee170e8370e2670dc97,
        0x0d6c70d1070cb470c5970bfe70ba370b4970af070a9770a3e709e57098e70936,
        0x708df7088870832707dc7078670731706dd7068870634705e17058d7053a704e,
        0x87049670444703f3703a17035170300702b07026170211701c27017470125700,
        0xd87008a7003d6fff06ffa36ff576ff0b6febf6fe736fe286fdde6fd936fd496f,
        0xcff6fcb66fc6c6fc236fbdb6fb926fb4a6fb026fabb6fa746fa2d6f9e66f9a06,
        0xf95a6f9146f8ce6f8896f8446f7ff6f7bb6f7776f7336f6ef6f6ab6f6686f625,
        0x6f5e36f5a06f55e6f51c6f4db6f4996f4586f4176f3d66f3966f3566f3166f2d,
        0x66f2976f2576f2186f1d96f19b6f15d6f11e6f0e16f0a36f0656f0286efeb6ef,
        0xae6ef726ef356eef96eebd6ee826ee466ee0b6edd06ed956ed5a6ed206ece56e,
        0xcab6ec716ec386ebfe6ebc56eb8c6eb536eb1a6eae26eaaa6ea726ea3a6ea026,
        0xe9ca6e9936e95c6e9256e8ee6e8b76e8816e84b6e8156e7df6e7a96e7736e73e,
        0x6e7096e6d46e69f6e66a6e6366e6016e5cd6e5996e5666e5326e4fe6e4cb6e49,
        0x86e4656e4326e3ff6e3cd6e39b6e3686e3366e3046e2d36e2a16e2706e23f6e2,
        0x0d6e1dd6e1ac6e17b6e14b6e11a6e0ea6e0ba6e08a6e05b6e02b6dffc6dfcc6d,
        0xf9d6df6e6df3f6df116dee26deb46de856de576de296ddfb6ddce6dda06dd736,
        0xdd456dd186dceb6dcbe6dc916dc656dc386dc0c6dbe06dbb46db886db5c6db30,
        0x6db046dad96daae6da826da576da2c6da026d9d76d9ac6d9826d9586d92e6d90,
        0x36d8da6d8b06d8866d85c6d8336d80a6d7e06d7b76d78e6d7656d73d6d7146d6,
        0xec6d6c36d69b6d6736d64b6d6236d5fb6d5d36d5ac6d5846d55d6d5366d50e6d,
        0x4e76d4c16d49a6d4736d44c6d4266d4006d3d96d3b36d38d6d3676d3416d31c6,
        0xd2f66d2d16d2ab6d2866d2616d23c6d2176d1f26d1cd6d1a86d1846d15f6d13b,
        0x6d1176d0f26d0ce6d0aa6d0866d0636d03f6d01b6cff86cfd56cfb16cf8e6cf6,
        0xb6cf486cf256cf026cee06cebd6ce9b6ce786ce566ce346ce126cdf06cdce6cd,
        0xac6cd8a6cd686cd476cd256cd046cce36ccc16cca06cc7f6cc5e6cc3d6cc1d6c,
        0xbfc6cbdb6cbbb6cb9b6cb7a6cb5a6cb3a6cb1a6cafa6cada6caba6ca9b6ca7b6,
        0xca5b6ca3c6ca1d6c9fd6c9de6c9bf6c9a06c9816c9626c9436c9256c9066c8e8,
        0x6c8c96c8ab6c88d6c86e6c8506c8326c8146c7f76c7d96c7bb6c79d6c7806c76,
        0x26c7456c7286c70b6c6ed6c6d06c6b36c6966c67a6c65d6c6406c6246c6076c5,
        0xeb6c5ce6c5b26c5966c57a6c55e6c5426c5266c50a6c4ee6c4d36c4b76c49b6c,
        0x4806c4656c4496c42e6c4136c3f86c3dd6c3c26c3a76c38c6c3726c3576c33c6,
        0xc3226c3076c2ed6c2d36c2b96c29f6c2846c26a6c2516c2376c21d6c2036c1ea,
        0x6c1d06c1b76c19d6c1846c16a6c1516c1386c11f6c1066c0ed6c0d46c0bb6c0a,
        0x36c08a6c0716c0596c0406c0286c0106bff86bfdf6bfc76bfaf6bf976bf7f6bf,
        0x676bf506bf386bf206bf096bef16beda6bec26beab6be946be7d6be656be4e6b,
        0xe376be206be0a6bdf36bddc6bdc56bdaf6bd986bd826bd6b6bd556bd3f6bd286,
        0xbd126bcfc6bce66bcd06bcba6bca46bc8f6bc796bc636bc4e6bc386bc236bc0d,
        0x6bbf86bbe36bbcd6bbb86bba36bb8e6bb796bb646bb4f6bb3a6bb266bb116baf,
        0xc6bae86bad36babf6baab6ba966ba826ba6e6ba5a6ba466ba326ba1e6ba0a6b9,
        0xf66b9e26b9cf6b9bb6b9a76b9946b9806b96d6b95a6b9466b9336b9206b90d6b,
        0x8fa6b8e76b8d46b8c16b8ae6b89b6b8896b8766b8636b8516b83e6b82c6b8196,
        0xb8076b7f56b7e36b7d16b7bf6b7ac6b79b6b7896b7776b7656b7536b7426b730,
        0x6b71e6b70d6b6fb6b6ea6b6d96b6c76b6b66b6a56b6946b6836b6726b6616b65,
        0x06b63f6b62e6b61e6b60d6b5fc6b5ec6b5db6b5cb6b5bb6b5aa6b59a6b58a6b5,
        0x7a6b5696b5596b5496b5396b52a6b51a6b50a6b4fa6b4ea6b4db6b4cb6b4bc6b,
        0x4ac6b49d6b48e6b47e6b46f6b4606b4516b4426b4336b4246b4156b4066b3f76,
        0xb3e86b3da6b3cb6b3bc6b3ae6b39f6b3916b3836b3746b3666b3586b34a6b33c,
        0x6b32e6b3206b3126b3046b2f66b2e86b2da6b2cd6b2bf6b2b26b2a46b2976b28,
        0x96b27c6b26e6b2616b2546b2476b23a6b22d6b2206b2136b2066b1f96b1ec6b1,
        0xe06b1d36b1c66b1ba6b1ad6b1a16b1946b1886b17c6b1706b1636b1576b14b6b,
        0x13f6b1336b1276b11b6b1106b1046b0f86b0ec6b0e16b0d56b0ca6b0be6b0b36,
        0xb0a76b09c6b0916b0866b07b6b0706b0646b0596b04f6b0446b0396b02e6b023,
        0x6b0196b00e6b0046aff96afef6afe46afda6afcf6afc56afbb6afb16afa76af9,
        0xd6af936af896af7f6af756af6b6af626af586af4e6af456af3b6af326af286af,
        0x1f6af166af0d6af036aefa6aef16aee86aedf6aed66aecd6aec46aebc6aeb36a,
        0xeaa6aea26ae996ae916ae886ae806ae776ae6f6ae676ae5f6ae566ae4e6ae466,
        0xae3e6ae366ae2f6ae276ae1f6ae176ae106ae086ae006adf96adf16adea6ade3,
        0x6addb6add46adcd6adc66adbf6adb86adb16adaa6ada36ad9c6ad956ad8f6ad8,
        0x86ad816ad7b6ad746ad6e6ad686ad616ad5b6ad556ad4f6ad496ad426ad3c6ad,
        0x376ad316ad2b6ad256ad1f6ad1a6ad146ad0e6ad096ad036acfe6acf96acf36a,
        0xcee6ace96ace46acdf6acda6acd56acd06accb6acc66acc26acbd6acb86acb46,
        0xacaf6acab6aca66aca26ac9e6ac996ac956ac916ac8d6ac896ac856ac816ac7d,
        0x6ac796ac766ac726ac6e6ac6b6ac676ac646ac616ac5d6ac5a6ac576ac546ac5,
        0x06ac4d6ac4a6ac476ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac246ac226ac206ac1e6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac126ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 187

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
        checkHeight grid (reachTick 139 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 187 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 187 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 187 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 187 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 187 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 187 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P187
