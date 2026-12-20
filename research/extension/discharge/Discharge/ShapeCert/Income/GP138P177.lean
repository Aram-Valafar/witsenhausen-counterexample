import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P177

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000743ff743fa743f3743e9743dc743cc743ba743a47438c74372743547433,
        0x474311742ec742c3742997426c7423c7420b741d6741a0741677412c740ef740,
        0xaf7406e7402b73fe573f9e73f5573f0a73ebe73e6f73e1f73dcd73d7a73d2673,
        0xcd073c7873c1f73bc573b6a73b0e73ab073a51739f1739907392f738cc738687,
        0x38047379f73739736d27366b736037359a73531734c77345d733f2733877331c,
        0x732b073243731d77316a730fd730907302272fb472f4672ed872e6a72dfc72d8,
        0xe72d1f72cb172c4272bd472b6572af772a8872a1a729ac7293d728cf72861727,
        0xf37278672718726ab7263d725d072563724f77248a7241e723b272346722da72,
        0x26f72204721997212e720c47205a71ff071f8771f1d71eb571e4c71de471d7c7,
        0x1d1471cac71c4571bde71b7871b1271aac71a46719e17197c71918718b471850,
        0x717ec7178971726716c471661716007159e7153d714dc7147c7141b713bc7135,
        0xc712fd7129e71240711e27118471127710c97106d7101070fb470f5870efd70e,
        0xa270e4770ded70d9370d3970ce070c8770c2e70bd670b7d70b2670ace70a7770,
        0xa20709ca709747091e708c9708737081f707ca7077670722706ce7067b706287,
        0x05d57058370531704df7048e7043d703ec7039b7034b702fb702ac7025c7020d,
        0x701be7017070122700d470086700396ffec6ff9f6ff536ff066febb6fe6f6fe2,
        0x46fdd86fd8e6fd436fcf96fcaf6fc656fc1c6fbd26fb896fb416faf86fab06fa,
        0x686fa216f9d96f9926f94b6f9046f8be6f8786f8326f7ec6f7a76f7626f71d6f,
        0x6d86f6946f6506f60c6f5c86f5856f5416f4fe6f4bb6f4796f4376f3f56f3b36,
        0xf3716f3306f2ee6f2ae6f26d6f22c6f1ec6f1ac6f16c6f12c6f0ed6f0ae6f06f,
        0x6f0306eff16efb36ef756ef376eef96eebc6ee7e6ee416ee046edc76ed8b6ed4,
        0xf6ed126ecd76ec9b6ec5f6ec246ebe96ebae6eb736eb386eafe6eac46ea8a6ea,
        0x506ea166e9dd6e9a46e96b6e9326e8f96e8c16e8886e8506e8186e7e06e7a96e,
        0x7716e73a6e7036e6cc6e6956e65e6e6286e5f26e5bc6e5866e5506e51a6e4e56,
        0xe4b06e47b6e4466e4116e3dd6e3a86e3746e3406e30c6e2d86e2a46e2716e23e,
        0x6e20a6e1d76e1a56e1726e13f6e10d6e0db6e0a96e0776e0456e0136dfe26dfb,
        0x16df7f6df4e6df1d6deed6debc6de8c6de5b6de2b6ddfb6ddcb6dd9c6dd6c6dd,
        0x3d6dd0d6dcde6dcaf6dc806dc516dc236dbf46dbc66db986db6a6db3c6db0e6d,
        0xae06dab36da856da586da2b6d9fe6d9d16d9a46d9776d94b6d91f6d8f26d8c66,
        0xd89a6d86e6d8436d8176d7eb6d7c06d7956d76a6d73f6d7146d6e96d6be6d694,
        0x6d6696d63f6d6156d5eb6d5c16d5976d56e6d5446d51a6d4f16d4c86d49f6d47,
        0x66d44d6d4246d3fc6d3d36d3ab6d3826d35a6d3326d30a6d2e26d2ba6d2936d2,
        0x6b6d2446d21c6d1f56d1ce6d1a76d1806d1596d1336d10c6d0e66d0bf6d0996d,
        0x0736d04d6d0276d0016cfdb6cfb66cf906cf6b6cf456cf206cefb6ced66ceb16,
        0xce8c6ce676ce436ce1e6cdfa6cdd66cdb16cd8d6cd696cd456cd216ccfe6ccda,
        0x6ccb66cc936cc706cc4c6cc296cc066cbe36cbc06cb9d6cb7b6cb586cb366cb1,
        0x36caf16cacf6caac6ca8a6ca686ca476ca256ca036c9e16c9c06c99f6c97d6c9,
        0x5c6c93b6c91a6c8f96c8d86c8b76c8966c8766c8556c8356c8146c7f46c7d46c,
        0x7b46c7946c7746c7546c7346c7146c6f56c6d56c6b66c6966c6776c6586c6396,
        0xc61a6c5fb6c5dc6c5bd6c59e6c5806c5616c5436c5246c5066c4e86c4ca6c4ac,
        0x6c48e6c4706c4526c4346c4176c3f96c3dc6c3be6c3a16c3846c3666c3496c32,
        0xc6c30f6c2f26c2d66c2b96c29c6c2806c2636c2476c22a6c20e6c1f26c1d66c1,
        0xba6c19e6c1826c1666c14a6c12e6c1136c0f76c0dc6c0c06c0a56c08a6c06f6c,
        0x0546c0396c01e6c0036bfe86bfcd6bfb36bf986bf7d6bf636bf496bf2e6bf146,
        0xbefa6bee06bec66beac6be926be786be5e6be456be2b6be126bdf86bddf6bdc5,
        0x6bdac6bd936bd7a6bd616bd486bd2f6bd166bcfd6bce46bccc6bcb36bc9b6bc8,
        0x26bc6a6bc516bc396bc216bc096bbf16bbd96bbc16bba96bb916bb796bb626bb,
        0x4a6bb336bb1b6bb046baec6bad56babe6baa76ba906ba796ba626ba4b6ba346b,
        0xa1d6ba066b9f06b9d96b9c36b9ac6b9966b9806b9696b9536b93d6b9276b9116,
        0xb8fb6b8e56b8cf6b8b96b8a46b88e6b8786b8636b84d6b8386b8236b80d6b7f8,
        0x6b7e36b7ce6b7b96b7a46b78f6b77a6b7656b7516b73c6b7276b7136b6fe6b6e,
        0xa6b6d66b6c16b6ad6b6996b6856b6716b65d6b6496b6356b6216b60d6b5f96b5,
        0xe66b5d26b5bf6b5ab6b5986b5846b5716b55e6b54a6b5376b5246b5116b4fe6b,
        0x4eb6b4d86b4c66b4b36b4a06b48e6b47b6b4696b4566b4446b4316b41f6b40d6,
        0xb3fb6b3e96b3d76b3c56b3b36b3a16b38f6b37d6b36b6b35a6b3486b3376b325,
        0x6b3146b3026b2f16b2e06b2ce6b2bd6b2ac6b29b6b28a6b2796b2686b2576b24,
        0x76b2366b2256b2156b2046b1f46b1e36b1d36b1c26b1b26b1a26b1926b1826b1,
        0x726b1626b1526b1426b1326b1226b1126b1036b0f36b0e36b0d46b0c46b0b56b,
        0x0a66b0966b0876b0786b0696b05a6b04b6b03c6b02d6b01e6b00f6b0006aff26,
        0xafe36afd46afc66afb76afa96af9a6af8c6af7e6af6f6af616af536af456af37,
        0x6af296af1b6af0d6aeff6aef26aee46aed66aec96aebb6aeae6aea06ae936ae8,
        0x66ae786ae6b6ae5e6ae516ae446ae376ae2a6ae1d6ae106ae036adf66adea6ad,
        0xdd6add06adc46adb76adab6ad9e6ad926ad866ad796ad6d6ad616ad556ad496a,
        0xd3d6ad316ad256ad196ad0e6ad026acf66aceb6acdf6acd46acc86acbd6acb16,
        0xaca66ac9b6ac906ac856ac796ac6e6ac636ac586ac4e6ac436ac386ac2d6ac23,
        0x6ac186ac0d6ac036abf86abee6abe46abd96abcf6abc56abbb6abb16aba66ab9,
        0xc6ab936ab896ab7f6ab756ab6b6ab626ab586ab4e6ab456ab3b6ab326ab296ab,
        0x1f6ab166ab0d6ab046aafa6aaf16aae86aadf6aad66aace6aac56aabc6aab36a,
        0xaab6aaa26aa9a6aa916aa896aa806aa786aa706aa676aa5f6aa576aa4f6aa476,
        0xaa3f6aa376aa2f6aa286aa206aa186aa106aa096aa016a9fa6a9f26a9eb6a9e4,
        0x6a9dc6a9d56a9ce6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9976a9906a98,
        0x96a9836a97c6a9766a96f6a9696a9636a95c6a9566a9506a94a6a9446a93e6a9,
        0x386a9326a92c6a9266a9216a91b6a9156a9106a90a6a9056a8ff6a8fa6a8f56a,
        0x8ef6a8ea6a8e56a8e06a8db6a8d66a8d16a8cc6a8c86a8c36a8be6a8ba6a8b56,
        0xa8b06a8ac6a8a86a8a36a89f6a89b6a8966a8926a88e6a88a6a8866a8826a87e,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85e6a85b6a8586a8556a85,
        0x26a84e6a84b6a8486a8466a8436a8406a83d6a83b6a8386a8356a8336a8316a8,
        0x2e6a82c6a82a6a8276a8256a8236a8216a81f6a81d6a81b6a81a6a8186a8166a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x743ff743fc743f7743ee743e2743d4743c3743af743987437f74363743447432,
        0x2742fe742d7742ae742827425474224741f0741bb741837414a7410d740cf740,
        0x8f7404c7400873fc273f7973f2f73ee473e9673e4773df673da473d5073cfb73,
        0xca473c4c73bf273b9873b3c73adf73a8073a21739c17395f738fd7389a738367,
        0x37d17376b737057369e73636735ce73565734fc7349273427733bc73351732e5,
        0x732797320d731a073133730c67305972feb72f7d72f0f72ea172e3372dc572d5,
        0x672ce872c7972c0b72b9c72b2e72abf72a51729e37297472906728987282a727,
        0xbc7274f726e172674726077259a7252d724c072454723e87237c72310722a572,
        0x239721ce72164720f97208f7202571fbb71f5271ee971e8071e1871daf71d487,
        0x1ce071c7971c1271bab71b4571adf71a7971a14719af7194a718e6718827181e,
        0x717bb71758716f57169271630715cf7156d7150c714ac7144b713eb7138c7132,
        0xd712ce7126f71211711b371155710f87109b7103e70fe270f8670f2b70ecf70e,
        0x7570e1a70dc070d6670d0c70cb370c5a70c0270ba970b5270afa70aa370a4c70,
        0x9f57099f70949708f37089e70849707f4707a07074c706f8706a570652705ff7,
        0x05ac7055a70508704b77046570414703c47037370323702d37028470235701e6,
        0x7019770149700fb700ad70060700126ffc56ff796ff2c6fee06fe956fe496fdf,
        0xe6fdb36fd686fd1e6fcd46fc8a6fc406fbf76fbae6fb656fb1c6fad46fa8c6fa,
        0x446f9fd6f9b66f96f6f9286f8e16f89b6f8556f80f6f7ca6f7846f73f6f6fb6f,
        0x6b66f6726f62e6f5ea6f5a66f5636f5206f4dd6f49a6f4586f4166f3d46f3926,
        0xf3506f30f6f2ce6f28d6f24c6f20c6f1cc6f18c6f14c6f10d6f0cd6f08e6f04f,
        0x6f0116efd26ef946ef566ef186eeda6ee9d6ee606ee236ede66eda96ed6d6ed3,
        0x06ecf46ecb96ec7d6ec426ec066ebcb6eb906eb566eb1b6eae16eaa76ea6d6ea,
        0x336e9fa6e9c06e9876e94e6e9156e8dd6e8a46e86c6e8346e7fc6e7c46e78d6e,
        0x7556e71e6e6e76e6b06e67a6e6436e60d6e5d76e5a16e56b6e5356e5006e4ca6,
        0xe4956e4606e42b6e3f76e3c26e38e6e35a6e3266e2f26e2be6e28b6e2576e224,
        0x6e1f16e1be6e18b6e1596e1266e0f46e0c26e0906e05e6e02c6dffb6dfc96df9,
        0x86df676df366df056ded46dea46de746de436de136dde36ddb36dd846dd546dd,
        0x256dcf66dcc76dc986dc696dc3a6dc0b6dbdd6dbaf6db816db536db256daf76d,
        0xac96da9c6da6f6da416da146d9e76d9ba6d98e6d9616d9356d9086d8dc6d8b06,
        0xd8846d8586d82d6d8016d7d66d7aa6d77f6d7546d7296d6fe6d6d46d6a96d67f,
        0x6d6546d62a6d6006d5d66d5ac6d5826d5596d52f6d5066d4dd6d4b36d48a6d46,
        0x16d4396d4106d3e76d3bf6d3966d36e6d3466d31e6d2f66d2ce6d2a66d27f6d2,
        0x576d2306d2096d1e26d1bb6d1946d16d6d1466d11f6d0f96d0d26d0ac6d0866d,
        0x0606d03a6d0146cfee6cfc86cfa36cf7d6cf586cf336cf0e6cee86cec36ce9f6,
        0xce7a6ce556ce316ce0c6cde86cdc36cd9f6cd7b6cd576cd336cd106ccec6ccc8,
        0x6cca56cc816cc5e6cc3b6cc186cbf56cbd26cbaf6cb8c6cb696cb476cb246cb0,
        0x26cae06cabe6ca9b6ca796ca576ca366ca146c9f26c9d16c9af6c98e6c96d6c9,
        0x4b6c92a6c9096c8e86c8c76c8a76c8866c8656c8456c8246c8046c7e46c7c46c,
        0x7a46c7846c7646c7446c7246c7046c6e56c6c56c6a66c6876c6676c6486c6296,
        0xc60a6c5eb6c5cd6c5ae6c58f6c5716c5526c5346c5156c4f76c4d96c4bb6c49d,
        0x6c47f6c4616c4436c4256c4086c3ea6c3cd6c3af6c3926c3756c3586c33b6c31,
        0xe6c3016c2e46c2c76c2aa6c28e6c2716c2556c2386c21c6c2006c1e46c1c86c1,
        0xac6c1906c1746c1586c13c6c1216c1056c0ea6c0ce6c0b36c0986c07c6c0616c,
        0x0466c02b6c0106bff56bfdb6bfc06bfa56bf8b6bf706bf566bf3b6bf216bf076,
        0xbeed6bed36beb96be9f6be856be6b6be526be386be1e6be056bdeb6bdd26bdb9,
        0x6bd9f6bd866bd6d6bd546bd3b6bd226bd096bcf16bcd86bcbf6bca76bc8e6bc7,
        0x66bc5e6bc456bc2d6bc156bbfd6bbe56bbcd6bbb56bb9d6bb856bb6e6bb566bb,
        0x3e6bb276bb0f6baf86bae16bac96bab26ba9b6ba846ba6d6ba566ba3f6ba296b,
        0xa126b9fb6b9e56b9ce6b9b76b9a16b98b6b9746b95e6b9486b9326b91c6b9066,
        0xb8f06b8da6b8c46b8af6b8996b8836b86e6b8586b8436b82d6b8186b8036b7ee,
        0x6b7d96b7c36b7ae6b79a6b7856b7706b75b6b7466b7326b71d6b7096b6f46b6e,
        0x06b6cb6b6b76b6a36b68f6b67b6b6676b6536b63f6b62b6b6176b6036b5f06b5,
        0xdc6b5c86b5b56b5a16b58e6b57b6b5676b5546b5416b52e6b51b6b5086b4f56b,
        0x4e26b4cf6b4bc6b4aa6b4976b4846b4726b45f6b44d6b43b6b4286b4166b4046,
        0xb3f26b3e06b3cd6b3bc6b3aa6b3986b3866b3746b3636b3516b33f6b32e6b31c,
        0x6b30b6b2fa6b2e86b2d76b2c66b2b56b2a46b2936b2826b2716b2606b24f6b23,
        0xe6b22e6b21d6b20c6b1fc6b1eb6b1db6b1cb6b1ba6b1aa6b19a6b18a6b17a6b1,
        0x6a6b15a6b14a6b13a6b12a6b11a6b10a6b0fb6b0eb6b0dc6b0cc6b0bd6b0ad6b,
        0x09e6b08f6b07f6b0706b0616b0526b0436b0346b0256b0166b0086aff96afea6,
        0xafdc6afcd6afbe6afb06afa26af936af856af776af686af5a6af4c6af3e6af30,
        0x6af226af146af066aef96aeeb6aedd6aed06aec26aeb46aea76ae9a6ae8c6ae7,
        0xf6ae726ae646ae576ae4a6ae3d6ae306ae236ae166ae096adfd6adf06ade36ad,
        0xd76adca6adbd6adb16ada56ad986ad8c6ad806ad736ad676ad5b6ad4f6ad436a,
        0xd376ad2b6ad1f6ad146ad086acfc6acf06ace56acd96acce6acc26acb76acac6,
        0xaca06ac956ac8a6ac7f6ac746ac696ac5e6ac536ac486ac3d6ac336ac286ac1d,
        0x6ac136ac086abfe6abf36abe96abde6abd46abca6abc06abb66abab6aba16ab9,
        0x76ab8e6ab846ab7a6ab706ab666ab5d6ab536ab4a6ab406ab376ab2d6ab246ab,
        0x1b6ab116ab086aaff6aaf66aaed6aae46aadb6aad26aac96aac06aab86aaaf6a,
        0xaa66aa9e6aa956aa8d6aa846aa7c6aa746aa6c6aa636aa5b6aa536aa4b6aa436,
        0xaa3b6aa336aa2b6aa246aa1c6aa146aa0d6aa056a9fe6a9f66a9ef6a9e76a9e0,
        0x6a9d96a9d26a9ca6a9c36a9bc6a9b56a9ae6a9a86a9a16a99a6a9936a98d6a98,
        0x66a97f6a9796a9726a96c6a9666a95f6a9596a9536a94d6a9476a9416a93b6a9,
        0x356a92f6a9296a9236a91e6a9186a9126a90d6a9076a9026a8fd6a8f76a8f26a,
        0x8ed6a8e86a8e36a8de6a8d96a8d46a8cf6a8ca6a8c56a8c06a8bc6a8b76a8b36,
        0xa8ae6a8aa6a8a56a8a16a89d6a8996a8946a8906a88c6a8886a8846a8806a87d,
        0x6a8796a8756a8716a86e6a86a6a8676a8636a8606a85d6a8596a8566a8536a85,
        0x06a84d6a84a6a8476a8446a8416a83f6a83c6a8396a8376a8346a8326a82f6a8,
        0x2d6a82b6a8296a8266a8246a8226a8206a81e6a81c6a81b6a8196a8176a8156a,
        0x8146a8126a8116a8106a80e6a80d6a80c6a80b6a8096a8086a8076a8066a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 177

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
        checkHeight grid (reachTick 138 177) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 177 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 138 177 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 138 177 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 177 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P177
