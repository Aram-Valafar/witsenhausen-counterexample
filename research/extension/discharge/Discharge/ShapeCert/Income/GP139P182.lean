import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fe757f7757eb757db757c6757ad7578f7576d757477571c756ed756b,
        0xa756837564875609755c67557f75535754e87549675442753eb7539075332752,
        0xd27526f75209751a075135750c87505974fe774f7474efe74e8774e0e74d9374,
        0xd1774c9974c1a74b9a74b1874a9674a127498d7490874882747fa74773746ea7,
        0x4661745d87454e744c374439743ae74322742977420b7417f740f47406873fdc,
        0x73f5073ec473e3973dad73d2173c9673c0b73b8073af673a6b739e173958738c,
        0xe73845737bc73734736ac736257359d73517734907340b73385733007327c731,
        0xf873174730f27306f72fed72f6b72eeb72e6a72dea72d6b72cec72c6e72bf072,
        0xb7372af672a7a729fe72983729097288f728157279c72724726ac72635725be7,
        0x2548724d27245d723e972375723017228e7221c721aa72139720c87205771fe8,
        0x71f7871f0a71e9b71e2e71dc071d5471ce871c7c71c1171ba671b3c71ad271a6,
        0x971a007199871930718c971862717fc7179671731716cc7166771603715a0715,
        0x3d714da7147871416713b571354712f47129471235711d67117771119710bb71,
        0x05d7100070fa470f4870eec70e9170e3670ddb70d8170d2770cce70c7570c1d7,
        0x0bc470b6d70b1570abe70a6870a11709bb7096670911708bc7086770813707bf,
        0x7076c70719706c67067470622705d07057f7052e704dd7048d7043d703ed7039,
        0xe7034f70300702b27026470216701c97017c7012f700e2700967004a6ffff6ff,
        0xb36ff696ff1e6fed36fe896fe3f6fdf66fdad6fd646fd1b6fcd36fc8b6fc436f,
        0xbfb6fbb46fb6d6fb266fae06fa9a6fa546fa0e6f9c96f9836f93f6f8fa6f8b66,
        0xf8716f82e6f7ea6f7a76f7636f7216f6de6f69c6f65a6f6186f5d66f5956f553,
        0x6f5126f4d26f4916f4516f4116f3d16f3926f3526f3136f2d46f2966f2576f21,
        0x96f1db6f19d6f1606f1226f0e56f0a86f06c6f02f6eff36efb76ef7b6ef3f6ef,
        0x046eec96ee8e6ee536ee186edde6eda36ed696ed2f6ecf66ecbc6ec836ec4a6e,
        0xc116ebd86eba06eb676eb2f6eaf76eac06ea886ea516ea196e9e26e9ab6e9756,
        0xe93e6e9086e8d26e89c6e8666e8306e7fb6e7c66e7916e75c6e7276e6f26e6be,
        0x6e68a6e6566e6226e5ee6e5ba6e5876e5536e5206e4ed6e4bb6e4886e4566e42,
        0x36e3f16e3bf6e38d6e35b6e32a6e2f96e2c76e2966e2656e2356e2046e1d36e1,
        0xa36e1736e1436e1136e0e36e0b46e0846e0556e0266dff76dfc86df996df6a6d,
        0xf3c6df0e6dedf6deb16de836de566de286ddfb6ddcd6dda06dd736dd466dd196,
        0xdcec6dcc06dc936dc676dc3b6dc0f6dbe36dbb76db8c6db606db356db096dade,
        0x6dab36da886da5d6da336da086d9de6d9b46d9896d95f6d9366d90c6d8e26d8b,
        0x86d88f6d8666d83d6d8136d7ea6d7c26d7996d7706d7486d71f6d6f76d6cf6d6,
        0xa76d67f6d6576d62f6d6086d5e06d5b96d5926d56b6d5446d51d6d4f66d4cf6d,
        0x4a96d4826d45c6d4356d40f6d3e96d3c36d39d6d3786d3526d32c6d3076d2e26,
        0xd2bc6d2976d2726d24d6d2286d2046d1df6d1bb6d1966d1726d14e6d12a6d106,
        0x6d0e26d0be6d09a6d0776d0536d0306d00c6cfe96cfc66cfa36cf806cf5d6cf3,
        0xa6cf186cef56ced36ceb06ce8e6ce6c6ce4a6ce286ce066cde46cdc26cda16cd,
        0x7f6cd5e6cd3c6cd1b6ccfa6ccd96ccb86cc976cc766cc556cc346cc146cbf36c,
        0xbd36cbb36cb936cb726cb526cb326cb136caf36cad36cab46ca946ca756ca556,
        0xca366ca176c9f86c9d96c9ba6c99b6c97c6c95d6c93f6c9206c9026c8e36c8c5,
        0x6c8a76c8896c86b6c84d6c82f6c8116c7f46c7d66c7b86c79b6c77d6c7606c74,
        0x36c7266c7096c6ec6c6cf6c6b26c6956c6786c65c6c63f6c6236c6066c5ea6c5,
        0xce6c5b26c5966c57a6c55e6c5426c5266c50a6c4ef6c4d36c4b86c49c6c4816c,
        0x4666c44b6c4306c4146c3fa6c3df6c3c46c3a96c38e6c3746c3596c33f6c3246,
        0xc30a6c2f06c2d66c2bc6c2a26c2886c26e6c2546c23a6c2206c2076c1ed6c1d4,
        0x6c1ba6c1a16c1886c16f6c1566c13c6c1246c10b6c0f26c0d96c0c06c0a86c08,
        0xf6c0776c05e6c0466c02d6c0156bffd6bfe56bfcd6bfb56bf9d6bf856bf6d6bf,
        0x566bf3e6bf266bf0f6bef76bee06bec96beb16be9a6be836be6c6be556be3e6b,
        0xe276be116bdfa6bde36bdcd6bdb66bd9f6bd896bd736bd5c6bd466bd306bd1a6,
        0xbd046bcee6bcd86bcc26bcac6bc976bc816bc6b6bc566bc406bc2b6bc166bc00,
        0x6bbeb6bbd66bbc16bbac6bb976bb826bb6d6bb586bb436bb2f6bb1a6bb066baf,
        0x16badd6bac86bab46baa06ba8b6ba776ba636ba4f6ba3b6ba276ba136ba006b9,
        0xec6b9d86b9c56b9b16b99e6b98a6b9776b9636b9506b93d6b92a6b9176b9046b,
        0x8f16b8de6b8cb6b8b86b8a56b8936b8806b86e6b85b6b8496b8366b8246b8126,
        0xb7ff6b7ed6b7db6b7c96b7b76b7a56b7936b7816b7706b75e6b74c6b73b6b729,
        0x6b7186b7066b6f56b6e46b6d26b6c16b6b06b69f6b68e6b67d6b66c6b65b6b64,
        0xa6b63a6b6296b6186b6086b5f76b5e76b5d66b5c66b5b56b5a56b5956b5856b5,
        0x756b5656b5556b5456b5356b5256b5156b5066b4f66b4e66b4d76b4c76b4b86b,
        0x4a86b4996b48a6b47b6b46b6b45c6b44d6b43e6b42f6b4206b4116b4036b3f46,
        0xb3e56b3d76b3c86b3b96b3ab6b39d6b38e6b3806b3726b3636b3556b3476b339,
        0x6b32b6b31d6b30f6b3016b2f46b2e66b2d86b2cb6b2bd6b2af6b2a26b2956b28,
        0x76b27a6b26d6b25f6b2526b2456b2386b22b6b21e6b2116b2056b1f86b1eb6b1,
        0xde6b1d26b1c56b1b96b1ac6b1a06b1936b1876b17b6b16f6b1626b1566b14a6b,
        0x13e6b1326b1266b11b6b10f6b1036b0f76b0ec6b0e06b0d56b0c96b0be6b0b26,
        0xb0a76b09c6b0916b0856b07a6b06f6b0646b0596b04e6b0446b0396b02e6b023,
        0x6b0196b00e6b0046aff96afef6afe46afda6afd06afc66afbb6afb16afa76af9,
        0xd6af936af896af7f6af766af6c6af626af596af4f6af456af3c6af326af296af,
        0x206af166af0d6af046aefb6aef26aee96aee06aed76aece6aec56aebd6aeb46a,
        0xeab6aea36ae9a6ae926ae896ae816ae786ae706ae686ae606ae586ae4f6ae476,
        0xae3f6ae386ae306ae286ae206ae186ae116ae096ae026adfa6adf36adeb6ade4,
        0x6addd6add56adce6adc76adc06adb96adb26adab6ada46ad9e6ad976ad906ad8,
        0x96ad836ad7c6ad766ad6f6ad696ad636ad5c6ad566ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcf06acea6ace56ace06acdb6acd66acd16accc6acc86acc36acbe6acba6acb56,
        0xacb06acac6aca86aca36ac9f6ac9b6ac976ac926ac8e6ac8a6ac866ac826ac7f,
        0x6ac7b6ac776ac736ac706ac6c6ac696ac656ac626ac5e6ac5b6ac586ac556ac5,
        0x26ac4e6ac4b6ac496ac466ac436ac406ac3d6ac3b6ac386ac356ac336ac316ac,
        0x2e6ac2c6ac2a6ac276ac256ac236ac216ac1f6ac1d6ac1b6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757ff757fa757f1757e3757d0757ba7579e7577e7575a7573175705756d47569,
        0xe7566575628755e7755a27555a7550e754bf7546c75416753bd7536175302752,
        0xa07523c751d47516b750ff750907502074fad74f3974ec274e4a74dd074d5574,
        0xcd874c5a74bda74b5974ad774a54749d07494a748c47483e747b67472e746a57,
        0x461c74592745087447e743f374368742dc74251741c574139740ad7402273f96,
        0x73f0a73e7e73df273d6773cdc73c5073bc573b3b73ab073a267399c739137388,
        0x97380173778736f073668735e17355a734d37344d733c873343732be7323a731,
        0xb673133730b07302e72fac72f2b72eaa72e2a72daa72d2b72cad72c2f72bb172,
        0xb3472ab872a3c729c072946728cb72852727d972760726e872670725f9725837,
        0x250d7249872423723ae7233b722c772255721e372171721007208f7201f71fb0,
        0x71f4171ed271e6471df771d8a71d1d71cb271c4671bdb71b7171b0771a9d71a3,
        0x4719cc71964718fd718967182f717c971763716fe7169a71635715d27156e715,
        0x0c714a971447713e67138571324712c47126471205711a671148710ea7108c71,
        0x02f70fd270f7670f1a70ebe70e6370e0870dae70d5470cfb70ca270c4970bf07,
        0x0b9870b4170aea70a9370a3c709e6709907093b708e6708917083d707e970796,
        0x70742706f07069d7064b705f9705a87055670506704b57046570415703c67037,
        0x770328702d97028b7023d701ef701a27015570109700bc70070700246ffd96ff,
        0x8e6ff436fef96feae6fe646fe1b6fdd16fd886fd3f6fcf76fcaf6fc676fc1f6f,
        0xbd86fb906fb4a6fb036fabd6fa776fa316f9eb6f9a66f9616f91c6f8d86f8936,
        0xf84f6f80c6f7c86f7856f7426f6ff6f6bd6f67b6f6396f5f76f5b56f5746f533,
        0x6f4f26f4b16f4716f4316f3f16f3b16f3726f3336f2f46f2b56f2766f2386f1f,
        0xa6f1bc6f17f6f1416f1046f0c76f08a6f04d6f0116efd56ef996ef5d6ef226ee,
        0xe66eeab6ee706ee356edfb6edc06ed866ed4c6ed136ecd96eca06ec666ec2d6e,
        0xbf56ebbc6eb846eb4b6eb136eadb6eaa46ea6c6ea356e9fe6e9c76e9906e95a6,
        0xe9236e8ed6e8b76e8816e84b6e8166e7e06e7ab6e7766e7416e70d6e6d86e6a4,
        0x6e6706e63c6e6086e5d46e5a06e56d6e53a6e5076e4d46e4a16e46f6e43c6e40,
        0xa6e3d86e3a66e3746e3436e3116e2e06e2af6e27e6e24d6e21c6e1ec6e1bb6e1,
        0x8b6e15b6e12b6e0fb6e0cb6e09c6e06c6e03d6e00e6dfdf6dfb06df826df536d,
        0xf256def66dec86de9a6de6d6de3f6de116dde46ddb76dd896dd5c6dd2f6dd036,
        0xdcd66dcaa6dc7d6dc516dc256dbf96dbcd6dba16db766db4a6db1f6daf46dac9,
        0x6da9e6da736da486da1e6d9f36d9c96d99f6d9746d94a6d9216d8f76d8cd6d8a,
        0x46d87a6d8516d8286d7ff6d7d66d7ad6d7856d75c6d7346d70b6d6e36d6bb6d6,
        0x936d66b6d6436d61c6d5f46d5cd6d5a56d57e6d5576d5306d5096d4e26d4bc6d,
        0x4956d46f6d4486d4226d3fc6d3d66d3b06d38a6d3656d33f6d31a6d2f46d2cf6,
        0xd2aa6d2856d2606d23b6d2166d1f16d1cd6d1a86d1846d1606d13c6d1186d0f4,
        0x6d0d06d0ac6d0886d0656d0416d01e6cffb6cfd76cfb46cf916cf6e6cf4c6cf2,
        0x96cf066cee46cec16ce9f6ce7d6ce5b6ce396ce176cdf56cdd36cdb16cd906cd,
        0x6e6cd4d6cd2c6cd0a6cce96ccc86cca76cc866cc656cc456cc246cc046cbe36c,
        0xbc36cba36cb826cb626cb426cb236cb036cae36cac36caa46ca846ca656ca466,
        0xca266ca076c9e86c9c96c9aa6c98b6c96d6c94e6c9306c9116c8f36c8d46c8b6,
        0x6c8986c87a6c85c6c83e6c8206c8026c7e56c7c76c7aa6c78c6c76f6c7526c73,
        0x46c7176c6fa6c6dd6c6c06c6a46c6876c66a6c64e6c6316c6156c5f86c5dc6c5,
        0xc06c5a46c5886c56c6c5506c5346c5186c4fd6c4e16c4c66c4aa6c48f6c4736c,
        0x4586c43d6c4226c4076c3ec6c3d16c3b66c39c6c3816c3676c34c6c3326c3176,
        0xc2fd6c2e36c2c96c2af6c2956c27b6c2616c2476c22d6c2146c1fa6c1e16c1c7,
        0x6c1ae6c1946c17b6c1626c1496c1306c1176c0fe6c0e56c0cd6c0b46c09b6c08,
        0x36c06a6c0526c03a6c0216c0096bff16bfd96bfc16bfa96bf916bf796bf616bf,
        0x4a6bf326bf1b6bf036beec6bed46bebd6bea66be8f6be786be616be4a6be336b,
        0xe1c6be056bdee6bdd86bdc16bdab6bd946bd7e6bd686bd516bd3b6bd256bd0f6,
        0xbcf96bce36bccd6bcb76bca16bc8c6bc766bc616bc4b6bc366bc206bc0b6bbf6,
        0x6bbe06bbcb6bbb66bba16bb8c6bb776bb636bb4e6bb396bb246bb106bafb6bae,
        0x76bad26babe6baaa6ba956ba816ba6d6ba596ba456ba316ba1d6ba0a6b9f66b9,
        0xe26b9ce6b9bb6b9a76b9946b9806b96d6b95a6b9476b9336b9206b90d6b8fa6b,
        0x8e76b8d46b8c26b8af6b89c6b8896b8776b8646b8526b83f6b82d6b81b6b8096,
        0xb7f66b7e46b7d26b7c06b7ae6b79c6b78a6b7796b7676b7556b7446b7326b720,
        0x6b70f6b6fe6b6ec6b6db6b6ca6b6b96b6a76b6966b6856b6746b6646b6536b64,
        0x26b6316b6206b6106b5ff6b5ef6b5de6b5ce6b5be6b5ad6b59d6b58d6b57d6b5,
        0x6d6b55d6b54d6b53d6b52d6b51d6b50d6b4fe6b4ee6b4de6b4cf6b4bf6b4b06b,
        0x4a16b4916b4826b4736b4646b4556b4466b4376b4286b4196b40a6b3fb6b3ed6,
        0xb3de6b3cf6b3c16b3b26b3a46b3956b3876b3796b36a6b35c6b34e6b3406b332,
        0x6b3246b3166b3086b2fa6b2ed6b2df6b2d16b2c46b2b66b2a96b29b6b28e6b28,
        0x16b2736b2666b2596b24c6b23f6b2326b2256b2186b20b6b1fe6b1f16b1e56b1,
        0xd86b1cb6b1bf6b1b26b1a66b19a6b18d6b1816b1756b1696b15c6b1506b1446b,
        0x1386b12c6b1216b1156b1096b0fd6b0f26b0e66b0da6b0cf6b0c46b0b86b0ad6,
        0xb0a16b0966b08b6b0806b0756b06a6b05f6b0546b0496b03e6b0336b0296b01e,
        0x6b0136b0096affe6aff46afea6afdf6afd56afcb6afc06afb66afac6afa26af9,
        0x86af8e6af846af7b6af716af676af5d6af546af4a6af416af376af2e6af246af,
        0x1b6af126af096af006aef66aeed6aee46aedb6aed36aeca6aec16aeb86aeb06a,
        0xea76ae9e6ae966ae8d6ae856ae7d6ae746ae6c6ae646ae5c6ae546ae4b6ae436,
        0xae3c6ae346ae2c6ae246ae1c6ae156ae0d6ae056adfe6adf66adef6ade86ade0,
        0x6add96add26adcb6adc46adbd6adb66adaf6ada86ada16ad9a6ad936ad8d6ad8,
        0x66ad806ad796ad736ad6c6ad666ad606ad596ad536ad4d6ad476ad416ad3b6ad,
        0x356ad2f6ad296ad246ad1e6ad186ad136ad0d6ad086ad026acfd6acf76acf26a,
        0xced6ace86ace36acde6acd96acd46accf6acca6acc56acc16acbc6acb76acb36,
        0xacae6acaa6aca56aca16ac9d6ac996ac946ac906ac8c6ac886ac846ac806ac7d,
        0x6ac796ac756ac716ac6e6ac6a6ac676ac636ac606ac5d6ac596ac566ac536ac5,
        0x06ac4d6ac4a6ac476ac446ac416ac3f6ac3c6ac396ac376ac346ac326ac2f6ac,
        0x2d6ac2b6ac296ac266ac246ac226ac206ac1e6ac1c6ac1b6ac196ac176ac156a,
        0xc146ac126ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac066ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 182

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
        checkHeight grid (reachTick 139 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 139 182 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 182 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 139 182 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 182 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 182 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 182 :=
    (Slice.join 142783
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 182 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 182 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 182 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 182 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P182
