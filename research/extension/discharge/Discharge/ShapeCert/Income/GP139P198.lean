import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f0797c2797747970979681795e07952479452793697926d7915e7904,
        0x278f1678dde78c9c78b51789ff788a87874b785ea7848778324781bf7805877e,
        0xf377d9077c2d77acc7796d77811776b7775617740e772be771717702876ee276,
        0xda076c6276b27769f0768bc7678d766607653876412762f1761d3760b975fa17,
        0x5e8e75d7d75c7075b6675a607595c7585b7575e756637556c754777538575296,
        0x751a9750c074fd874ef474e1274d3274c5574b7a74aa1749cb748f7748257475,
        0x674688745bd744f47442c74367742a4741e2741227406573fa973eef73e3673d,
        0x8073ccb73c1773b6673ab573a077395a738af738057375c736b5736107356b73,
        0x4c97342773387732e87324b731af731147307a72fe272f4b72eb572e2072d8c7,
        0x2cf972c6872bd872b4872aba72a2d729a1729167288c728037277b726f37266d,
        0x725e872564724e17245e723dd7235c722dc7225d721df72162720e67206a71fe,
        0xf71f7571efc71e8471e0c71d9571d1f71caa71c3571bc171b4e71adb71a6a719,
        0xf97198871918718a97183b717cd71760716f4716887161d715b271548714df71,
        0x4767140e713a67133f712d9712737120e711a971145710e17107e7101b70fb97,
        0x0f5870ef770e9670e3670dd770d7870d1970cbb70c5e70c0170ba470b4870aec,
        0x70a9170a36709dc7098270929708d07087870820707c8707717071a706c37066,
        0xe70618705c37056e7051a704c6704727041f703cc7037a70328702d670285702,
        0x34701e37019370143700f4700a570056700086ffba6ff6c6ff1f6fed26fe856f,
        0xe396fdec6fda16fd556fd0a6fcc06fc756fc2b6fbe16fb986fb4f6fb066fabd6,
        0xfa756fa2d6f9e56f99e6f9576f9106f8ca6f8836f83d6f7f86f7b26f76d6f728,
        0x6f6e46f6a06f65c6f6186f5d46f5916f54e6f50c6f4c96f4876f4456f4046f3c,
        0x26f3816f3406f2ff6f2bf6f27f6f23f6f1ff6f1c06f1816f1426f1036f0c46f0,
        0x866f0486f00a6efcd6ef8f6ef526ef156eed96ee9c6ee606ee246ede86edad6e,
        0xd716ed366ecfb6ecc06ec866ec4c6ec126ebd86eb9e6eb646eb2b6eaf26eab96,
        0xea806ea486ea106e9d76e9a06e9686e9306e8f96e8c26e88b6e8546e81d6e7e7,
        0x6e7b16e77b6e7456e70f6e6da6e6a46e66f6e63a6e6056e5d16e59c6e5686e53,
        0x46e5006e4cc6e4996e4656e4326e3ff6e3cc6e3996e3676e3346e3026e2d06e2,
        0x9e6e26c6e23b6e2096e1d86e1a76e1766e1456e1146e0e46e0b36e0836e0536e,
        0x0236dff46dfc46df946df656df366df076ded86dea96de7b6de4c6de1e6ddf06,
        0xddc26dd946dd666dd396dd0b6dcde6dcb16dc846dc576dc2a6dbfe6dbd16dba5,
        0x6db786db4c6db206daf56dac96da9d6da726da476da1c6d9f06d9c66d99b6d97,
        0x06d9466d91b6d8f16d8c76d89d6d8736d8496d81f6d7f66d7cd6d7a36d77a6d7,
        0x516d7286d6ff6d6d76d6ae6d6866d65d6d6356d60d6d5e56d5bd6d5956d56e6d,
        0x5466d51f6d4f86d4d06d4a96d4826d45b6d4356d40e6d3e86d3c16d39b6d3756,
        0xd34f6d3296d3036d2dd6d2b76d2926d26c6d2476d2226d1fd6d1d86d1b36d18e,
        0x6d1696d1456d1206d0fc6d0d86d0b46d08f6d06b6d0486d0246d0006cfdd6cfb,
        0x96cf966cf726cf4f6cf2c6cf096cee66cec36cea16ce7e6ce5c6ce396ce176cd,
        0xf56cdd36cdb16cd8f6cd6d6cd4b6cd296cd086cce66ccc56cca46cc836cc626c,
        0xc416cc206cbff6cbde6cbbd6cb9d6cb7c6cb5c6cb3c6cb1c6cafb6cadb6cabb6,
        0xca9c6ca7c6ca5c6ca3d6ca1d6c9fe6c9de6c9bf6c9a06c9816c9626c9436c924,
        0x6c9066c8e76c8c86c8aa6c88b6c86d6c84f6c8316c8136c7f56c7d76c7b96c79,
        0xb6c77e6c7606c7436c7256c7086c6eb6c6cd6c6b06c6936c6766c6596c63d6c6,
        0x206c6036c5e76c5ca6c5ae6c5926c5756c5596c53d6c5216c5056c4e96c4ce6c,
        0x4b26c4966c47b6c45f6c4446c4296c40d6c3f26c3d76c3bc6c3a16c3866c36c6,
        0xc3516c3366c31c6c3016c2e76c2cc6c2b26c2986c27e6c2646c24a6c2306c216,
        0x6c1fc6c1e26c1c96c1af6c1966c17c6c1636c14a6c1306c1176c0fe6c0e56c0c,
        0xc6c0b36c09b6c0826c0696c0516c0386c0206c0076bfef6bfd76bfbe6bfa66bf,
        0x8e6bf766bf5e6bf476bf2f6bf176beff6bee86bed06beb96bea26be8a6be736b,
        0xe5c6be456be2e6be176be006bde96bdd26bdbb6bda56bd8e6bd786bd616bd4b6,
        0xbd346bd1e6bd086bcf26bcdc6bcc66bcb06bc9a6bc846bc6e6bc596bc436bc2d,
        0x6bc186bc026bbed6bbd86bbc26bbad6bb986bb836bb6e6bb596bb446bb2f6bb1,
        0xb6bb066baf16badd6bac86bab46ba9f6ba8b6ba776ba626ba4e6ba3a6ba266ba,
        0x126b9fe6b9ea6b9d76b9c36b9af6b99c6b9886b9746b9616b94e6b93a6b9276b,
        0x9146b9016b8ee6b8db6b8c86b8b56b8a26b88f6b87c6b86a6b8576b8456b8326,
        0xb8206b80d6b7fb6b7e96b7d66b7c46b7b26b7a06b78e6b77c6b76a6b7596b747,
        0x6b7356b7246b7126b7006b6ef6b6de6b6cc6b6bb6b6aa6b6996b6876b6766b66,
        0x56b6546b6436b6336b6226b6116b6006b5f06b5df6b5cf6b5be6b5ae6b59e6b5,
        0x8d6b57d6b56d6b55d6b54d6b53d6b52d6b51d6b50d6b4fd6b4ee6b4de6b4ce6b,
        0x4bf6b4af6b4a06b4906b4816b4726b4626b4536b4446b4356b4266b4176b4086,
        0xb3f96b3eb6b3dc6b3cd6b3bf6b3b06b3a16b3936b3856b3766b3686b35a6b34b,
        0x6b33d6b32f6b3216b3136b3056b2f76b2e96b2dc6b2ce6b2c06b2b36b2a56b29,
        0x86b28a6b27d6b26f6b2626b2556b2486b23b6b22e6b2216b2146b2076b1fa6b1,
        0xed6b1e06b1d46b1c76b1ba6b1ae6b1a16b1956b1886b17c6b1706b1646b1576b,
        0x14b6b13f6b1336b1276b11b6b1106b1046b0f86b0ec6b0e16b0d56b0ca6b0be6,
        0xb0b36b0a76b09c6b0916b0856b07a6b06f6b0646b0596b04e6b0436b0386b02e,
        0x6b0236b0186b00d6b0036aff86afee6afe36afd96afcf6afc46afba6afb06afa,
        0x66af9c6af926af886af7e6af746af6a6af616af576af4d6af446af3a6af316af,
        0x276af1e6af156af0b6af026aef96aef06aee76aede6aed56aecc6aec36aeba6a,
        0xeb26aea96aea06ae986ae8f6ae876ae7e6ae766ae6e6ae656ae5d6ae556ae4d6,
        0xae456ae3d6ae356ae2d6ae256ae1d6ae166ae0e6ae066adff6adf76adf06ade8,
        0x6ade16adda6add36adcb6adc46adbd6adb66adaf6ada86ada16ad9b6ad946ad8,
        0xd6ad866ad806ad796ad736ad6c6ad666ad606ad596ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad236ad1e6ad186ad126ad0d6ad076ad026acfc6acf76a,
        0xcf26aced6ace76ace26acdd6acd86acd36acce6acca6acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca06ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac216ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797f8797d97979b7973e796c57963079582794ba793dd792ea791e5790cf78fa,
        0xb78e7978d3b78bf578aa678951787f77869978537783d47826f7810a77fa477e,
        0x4077cdc77b7b77a1b778bd777627760b774b67736477216770cb76f8376e4076,
        0xcff76bc376a8a7695476823766f5765cb764a47638176261761457602c75f167,
        0x5e0475cf675bea75ae2759dd758db757dc756e0755e7754f1753fd7530d7521f,
        0x751347504b74f6574e8274da174cc374be774b0d74a36749617488e747bd746e,
        0xe74622745587448f743c9743057424274182740c37400673f4b73e9273dda73d,
        0x2573c7173bbe73b0d73a5e739b07390473859737b07370873662735bd7351a73,
        0x478733d77333773299731fd73161730c77302e72f9672eff72e6a72dd572d427,
        0x2cb072c1f72b9072b0172a73729e77295b728d072847727be72737726b07262a,
        0x725a6725227249f7241d7239c7231c7229c7221e721a072124720a87202c71fb,
        0x271f3871ec071e4871dd071d5a71ce471c6f71bfb71b8771b1571aa271a31719,
        0xc071950718e17187271804717977172a716be71652715e77157d71513714aa71,
        0x442713da713737130c712a671240711db7117771113710af7104c70fea70f887,
        0x0f2770ec670e6670e0670da770d4870cea70c8c70c2f70bd270b7670b1a70abf,
        0x70a6470a09709af70956708fc708a47084b707f47079c70745706ef706987064,
        0x3705ed7059870544704f07049c70449703f6703a370351702ff702ad7025c702,
        0x0c701bb7016b7011c700cc7007d7002f6ffe16ff936ff456fef86feab6fe5f6f,
        0xe126fdc76fd7b6fd306fce56fc9a6fc506fc066fbbc6fb736fb2a6fae16fa996,
        0xfa516fa096f9c26f97a6f9336f8ed6f8a66f8606f81b6f7d56f7906f74b6f706,
        0x6f6c26f67e6f63a6f5f66f5b36f5706f52d6f4ea6f4a86f4666f4246f3e36f3a,
        0x26f3616f3206f2df6f29f6f25f6f21f6f1e06f1a06f1616f1226f0e46f0a56f0,
        0x676f0296efec6efae6ef716ef346eef76eebb6ee7e6ee426ee066edca6ed8f6e,
        0xd546ed196ecde6eca36ec696ec2f6ebf56ebbb6eb816eb486eb0f6ead66ea9d6,
        0xea646ea2c6e9f36e9bb6e9846e94c6e9156e8dd6e8a66e86f6e8396e8026e7cc,
        0x6e7966e7606e72a6e6f46e6bf6e68a6e6556e6206e5eb6e5b76e5826e54e6e51,
        0xa6e4e66e4b36e47f6e44c6e4196e3e66e3b36e3806e34e6e31b6e2e96e2b76e2,
        0x856e2536e2226e1f16e1bf6e18e6e15d6e12d6e0fc6e0cc6e09b6e06b6e03b6e,
        0x00b6dfdc6dfac6df7d6df4e6df1e6def06dec16de926de646de356de076ddd96,
        0xddab6dd7d6dd506dd226dcf56dcc76dc9a6dc6d6dc416dc146dbe76dbbb6db8f,
        0x6db626db366db0b6dadf6dab36da886da5c6da316da066d9db6d9b06d9856d95,
        0xb6d9306d9066d8dc6d8b26d8886d85e6d8346d80b6d7e16d7b86d78f6d7666d7,
        0x3d6d7146d6eb6d6c26d69a6d6716d6496d6216d5f96d5d16d5a96d5826d55a6d,
        0x5326d50b6d4e46d4bd6d4966d46f6d4486d4216d3fb6d3d46d3ae6d3886d3626,
        0xd33c6d3166d2f06d2ca6d2a56d27f6d25a6d2356d20f6d1ea6d1c56d1a16d17c,
        0x6d1576d1336d10e6d0ea6d0c66d0a16d07d6d05a6d0366d0126cfee6cfcb6cfa,
        0x76cf846cf616cf3e6cf1b6cef86ced56ceb26ce8f6ce6d6ce4a6ce286ce066cd,
        0xe46cdc26cda06cd7e6cd5c6cd3a6cd196ccf76ccd66ccb46cc936cc726cc516c,
        0xc306cc0f6cbee6cbce6cbad6cb8d6cb6c6cb4c6cb2c6cb0b6caeb6cacb6caac6,
        0xca8c6ca6c6ca4c6ca2d6ca0d6c9ee6c9cf6c9b06c9906c9716c9526c9346c915,
        0x6c8f66c8d86c8b96c89b6c87c6c85e6c8406c8226c8046c7e66c7c86c7aa6c78,
        0xc6c76f6c7516c7346c7166c6f96c6dc6c6bf6c6a26c6856c6686c64b6c62e6c6,
        0x126c5f56c5d96c5bc6c5a06c5846c5676c54b6c52f6c5136c4f76c4dc6c4c06c,
        0x4a46c4896c46d6c4526c4366c41b6c4006c3e56c3ca6c3af6c3946c3796c35e6,
        0xc3436c3296c30e6c2f46c2d96c2bf6c2a56c28b6c2716c2576c23d6c2236c209,
        0x6c1ef6c1d66c1bc6c1a26c1896c1706c1566c13d6c1246c10b6c0f26c0d96c0c,
        0x06c0a76c08e6c0756c05d6c0446c02c6c0136bffb6bfe36bfcb6bfb26bf9a6bf,
        0x826bf6a6bf526bf3b6bf236bf0b6bef46bedc6bec56bead6be966be7f6be676b,
        0xe506be396be226be0b6bdf46bddd6bdc76bdb06bd996bd836bd6c6bd566bd406,
        0xbd296bd136bcfd6bce76bcd16bcbb6bca56bc8f6bc796bc636bc4e6bc386bc23,
        0x6bc0d6bbf86bbe26bbcd6bbb86bba36bb8e6bb786bb636bb4f6bb3a6bb256bb1,
        0x06bafb6bae76bad26babe6baa96ba956ba816ba6c6ba586ba446ba306ba1c6ba,
        0x086b9f46b9e06b9cd6b9b96b9a56b9926b97e6b96b6b9576b9446b9316b91d6b,
        0x90a6b8f76b8e46b8d16b8be6b8ab6b8996b8866b8736b8606b84e6b83b6b8296,
        0xb8166b8046b7f26b7e06b7cd6b7bb6b7a96b7976b7856b7736b7626b7506b73e,
        0x6b72c6b71b6b7096b6f86b6e66b6d56b6c46b6b26b6a16b6906b67f6b66e6b65,
        0xd6b64c6b63b6b62a6b6196b6096b5f86b5e86b5d76b5c76b5b66b5a66b5956b5,
        0x856b5756b5656b5556b5456b5356b5256b5156b5056b4f56b4e66b4d66b4c66b,
        0x4b76b4a76b4986b4896b4796b46a6b45b6b44c6b43d6b42e6b41f6b4106b4016,
        0xb3f26b3e36b3d46b3c66b3b76b3a96b39a6b38c6b37d6b36f6b3616b3526b344,
        0x6b3366b3286b31a6b30c6b2fe6b2f06b2e36b2d56b2c76b2ba6b2ac6b29e6b29,
        0x16b2846b2766b2696b25c6b24e6b2416b2346b2276b21a6b20d6b2006b1f36b1,
        0xe76b1da6b1cd6b1c16b1b46b1a76b19b6b18f6b1826b1766b16a6b15e6b1516b,
        0x1456b1396b12d6b1216b1156b10a6b0fe6b0f26b0e66b0db6b0cf6b0c46b0b86,
        0xb0ad6b0a26b0966b08b6b0806b0756b06a6b05f6b0546b0496b03e6b0336b028,
        0x6b01d6b0136b0086affe6aff36afe96afde6afd46afca6afbf6afb56afab6afa,
        0x16af976af8d6af836af796af6f6af666af5c6af526af496af3f6af366af2c6af,
        0x236af196af106af076aefe6aef46aeeb6aee26aed96aed06aec86aebf6aeb66a,
        0xead6aea56ae9c6ae936ae8b6ae836ae7a6ae726ae6a6ae616ae596ae516ae496,
        0xae416ae396ae316ae296ae216ae1a6ae126ae0a6ae036adfb6adf46adec6ade5,
        0x6addd6add66adcf6adc86adc16adba6adb36adac6ada56ad9e6ad976ad906ad8,
        0xa6ad836ad7d6ad766ad706ad696ad636ad5d6ad566ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf46a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb46,
        0xacb06acab6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 198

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
        checkHeight grid (reachTick 139 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 198 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 198 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 198 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 198 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 198 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 198 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P198
