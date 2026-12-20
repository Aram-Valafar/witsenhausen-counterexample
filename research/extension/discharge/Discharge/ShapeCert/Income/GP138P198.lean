import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797ef797bb79767796f17965d795ad794e0793fb792ff791ee790ca78f9,
        0x778e5678d0878baf78a4f788e77877b7860a7849678320781ab7803477ebd77d,
        0x4877bd577a63778f5777887761f774b977358771f97709f76f4776df576ca676,
        0xb5b76a14768d1767927665776521763ed762be761937606c75f4875e2875d0b7,
        0x5bf275add759cb758bc757b1756a9755a4754a3753a5752a9751b1750bb74fc9,
        0x74ed974dec74d0174c1a74b3574a527497274894747b9746e17460a745367446,
        0x474394742c6741fb741317406a73fa473ee173e1f73d6073ca273be673b2c73a,
        0x73739bc7390773854737a2736f27364373596734eb7344173399732f27324c73,
        0x1a8731057306472fc372f2572e8772deb72d5072cb672c1e72b8772af172a5c7,
        0x29c872936728a47281472784726f672669725dd72552724c87243f723b77232f,
        0x722a972224721a07211c7209a7201871f9871f1871e9971e1b71d9d71d2171ca,
        0x571c2b71bb171b3771abf71a47719d07195a718e571870717fc7178971716716,
        0xa471633715c371553714e471475714087139a7132e712c271257711ec7118271,
        0x119710b07104770fe070f7970f1270eac70e4770de270d7e70d1a70cb770c547,
        0x0bf270b9070b2f70acf70a6e70a0f709b070951708f37089670838707dc7077f,
        0x70724706c87066e70613705b97056070507704ae70456703fe703a770350702f,
        0xa702a47024e701f9701a47014f700fb700a870054700016ffaf6ff5d6ff0b6fe,
        0xba6fe696fe186fdc86fd786fd286fcd96fc8a6fc3b6fbed6fb9f6fb526fb056f,
        0xab86fa6b6fa1f6f9d36f9886f93d6f8f26f8a76f85d6f8136f7ca6f7806f7376,
        0xf6ef6f6a66f65e6f6166f5cf6f5886f5416f4fa6f4b46f46e6f4286f3e26f39d,
        0x6f3586f3146f2cf6f28b6f2476f2046f1c06f17d6f13a6f0f86f0b56f0736f03,
        0x26eff06efaf6ef6e6ef2d6eeed6eeac6ee6c6ee2c6eded6edad6ed6e6ed306ec,
        0xf16ecb36ec746ec366ebf96ebbb6eb7e6eb416eb046eac86ea8b6ea4f6ea136e,
        0x9d76e99c6e9616e9256e8eb6e8b06e8756e83b6e8016e7c76e78e6e7546e71b6,
        0xe6e26e6a96e6716e6386e6006e5c86e5906e5586e5216e4e96e4b26e47b6e445,
        0x6e40e6e3d86e3a26e36c6e3366e3006e2cb6e2956e2606e22b6e1f76e1c26e18,
        0xe6e1596e1256e0f16e0be6e08a6e0576e0246dff16dfbe6df8b6df586df266de,
        0xf46dec26de906de5e6de2d6ddfb6ddca6dd996dd686dd376dd066dcd66dca56d,
        0xc756dc456dc156dbe66dbb66db876db576db286daf96daca6da9c6da6d6da3f6,
        0xda106d9e26d9b46d9866d9596d92b6d8fe6d8d06d8a36d8766d8496d81d6d7f0,
        0x6d7c36d7976d76b6d73f6d7136d6e76d6bb6d6906d6646d6396d60e6d5e36d5b,
        0x86d58d6d5636d5386d50e6d4e36d4b96d48f6d4656d43c6d4126d3e86d3bf6d3,
        0x966d36c6d3436d31b6d2f26d2c96d2a06d2786d2506d2276d1ff6d1d76d1af6d,
        0x1886d1606d1396d1116d0ea6d0c36d09c6d0756d04e6d0276d0006cfda6cfb36,
        0xcf8d6cf676cf416cf1b6cef56cecf6ceaa6ce846ce5f6ce396ce146cdef6cdca,
        0x6cda56cd806cd5c6cd376cd126ccee6ccca6cca66cc816cc5d6cc3a6cc166cbf,
        0x26cbce6cbab6cb886cb646cb416cb1e6cafb6cad86cab56ca936ca706ca4d6ca,
        0x2b6ca096c9e66c9c46c9a26c9806c95f6c93d6c91b6c8fa6c8d86c8b76c8956c,
        0x8746c8536c8326c8116c7f06c7cf6c7af6c78e6c76e6c74d6c72d6c70d6c6ed6,
        0xc6cd6c6ad6c68d6c66d6c64d6c62e6c60e6c5ef6c5d06c5b06c5916c5726c553,
        0x6c5346c5156c4f76c4d86c4b96c49b6c47c6c45e6c4406c4226c4046c3e66c3c,
        0x86c3aa6c38c6c36e6c3516c3336c3166c2f96c2db6c2be6c2a16c2846c2676c2,
        0x4a6c22d6c2116c1f46c1d76c1bb6c19e6c1826c1666c14a6c12e6c1126c0f66c,
        0x0da6c0be6c0a26c0876c06b6c0506c0346c0196bffe6bfe26bfc76bfac6bf916,
        0xbf766bf5c6bf416bf266bf0c6bef16bed76bebc6bea26be886be6e6be546be3a,
        0x6be206be066bdec6bdd26bdb96bd9f6bd866bd6c6bd536bd396bd206bd076bce,
        0xe6bcd56bcbc6bca36bc8a6bc716bc596bc406bc286bc0f6bbf76bbde6bbc66bb,
        0xae6bb966bb7e6bb666bb4e6bb366bb1e6bb076baef6bad76bac06baa86ba916b,
        0xa7a6ba626ba4b6ba346ba1d6ba066b9ef6b9d86b9c16b9ab6b9946b97d6b9676,
        0xb9506b93a6b9246b90d6b8f76b8e16b8cb6b8b56b89f6b8896b8736b85d6b848,
        0x6b8326b81c6b8076b7f16b7dc6b7c76b7b16b79c6b7876b7726b75d6b7486b73,
        0x36b71e6b70a6b6f56b6e06b6cc6b6b76b6a36b68e6b67a6b6666b6516b63d6b6,
        0x296b6156b6016b5ed6b5d96b5c56b5b26b59e6b58a6b5776b5636b5506b53d6b,
        0x5296b5166b5036b4f06b4dd6b4ca6b4b76b4a46b4916b47e6b46b6b4596b4466,
        0xb4336b4216b40f6b3fc6b3ea6b3d86b3c56b3b36b3a16b38f6b37d6b36b6b359,
        0x6b3486b3366b3246b3126b3016b2ef6b2de6b2cd6b2bb6b2aa6b2996b2876b27,
        0x66b2656b2546b2436b2326b2226b2116b2006b1ef6b1df6b1ce6b1be6b1ad6b1,
        0x9d6b18d6b17c6b16c6b15c6b14c6b13c6b12c6b11c6b10c6b0fc6b0ec6b0dd6b,
        0x0cd6b0bd6b0ae6b09e6b08f6b0806b0706b0616b0526b0436b0336b0246b0156,
        0xb0066aff86afe96afda6afcb6afbd6afae6af9f6af916af826af746af666af57,
        0x6af496af3b6af2d6af1f6af116af036aef56aee76aed96aecb6aebe6aeb06aea,
        0x36ae956ae886ae7a6ae6d6ae5f6ae526ae456ae386ae2b6ae1e6ae116ae046ad,
        0xf76adea6addd6add06adc46adb76adab6ad9e6ad926ad856ad796ad6c6ad606a,
        0xd546ad486ad3c6ad306ad246ad186ad0c6ad006acf46ace96acdd6acd16acc66,
        0xacba6acaf6aca36ac986ac8d6ac826ac766ac6b6ac606ac556ac4a6ac3f6ac34,
        0x6ac2a6ac1f6ac146ac0a6abff6abf46abea6abdf6abd56abcb6abc06abb66aba,
        0xc6aba26ab986ab8e6ab846ab7a6ab706ab666ab5d6ab536ab496ab406ab366ab,
        0x2d6ab236ab1a6ab106ab076aafe6aaf56aaec6aae36aada6aad16aac86aabf6a,
        0xab66aaad6aaa56aa9c6aa936aa8b6aa826aa7a6aa726aa696aa616aa596aa516,
        0xaa496aa416aa396aa316aa296aa216aa196aa116aa0a6aa026a9fb6a9f36a9ec,
        0x6a9e46a9dd6a9d66a9ce6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9966a99,
        0x06a9896a9826a97c6a9756a96f6a9686a9626a95c6a9556a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a9206a91a6a9146a90f6a9096a9046a8fe6a8f96a,
        0x8f36a8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bd6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a16a89d6a8996a8956a8916a88c6a8886a8846a881,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85d6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797f7797d5797917972c796a779605795467946d7937c792757915b7902f78ef,
        0x578dad78c5a78afd789997882f786c17854e783d978263780ed77f7677e0077c,
        0x8c77b1a779aa7783c776d27756a77407772a77714a76ff176e9c76d4c76bff76,
        0xab67697176830766f3765ba764867635576227760fe75fd875eb675d9875c7d7,
        0x5b6675a5375943758367572c756267552375423753267522c751357504174f50,
        0x74e6274d7674c8d74ba674ac3749e174903748267474c746757459f744cc743f,
        0xb7432d7426074196740cd7400773f4273e8073dbf73d0073c4373b8873acf73a,
        0x1773961738ad737fb7374a7369a735ed7354073496733ec733457329e731fa73,
        0x156730b47301372f7472ed672e3972d9d72d0372c6a72bd272b3b72aa672a127,
        0x297f728ec7285c727cc7273d726af72623725977250d72483723fa72373722ec,
        0x72266721e27215e720db7205971fd871f5771ed871e5a71ddc71d5f71ce371c6,
        0x871bed71b7471afb71a8371a0c719957191f718aa71836717c27174f716dd716,
        0x6c715fb7158b7151b714ac7143e713d171364712f87128c71221711b77114d71,
        0x0e47107b7101370fac70f4570edf70e7970e1470db070d4c70ce870c8570c237,
        0x0bc170b6070aff70a9e70a3f709df7098070922708c4708677080a707ad70752,
        0x706f67069b70640705e67058d70533704da704827042a703d37037b70325702c,
        0xe7027970223701ce7017970125700d17007e7002b6ffd86ff866ff346fee26fe,
        0x916fe406fdf06fda06fd506fd006fcb16fc636fc146fbc66fb796fb2b6fade6f,
        0xa926fa456f9f96f9ae6f9626f9176f8cd6f8826f8386f7ee6f7a56f75c6f7136,
        0xf6ca6f6826f63a6f5f26f5ab6f5646f51d6f4d76f4916f44b6f4056f3c06f37b,
        0x6f3366f2f16f2ad6f2696f2256f1e26f19f6f15c6f1196f0d76f0946f0536f01,
        0x16efcf6ef8e6ef4d6ef0d6eecc6ee8c6ee4c6ee0d6edcd6ed8e6ed4f6ed106ec,
        0xd26ec936ec556ec186ebda6eb9d6eb5f6eb226eae66eaa96ea6d6ea316e9f56e,
        0x9ba6e97e6e9436e9086e8cd6e8936e8586e81e6e7e46e7aa6e7716e7386e6fe6,
        0xe6c66e68d6e6546e61c6e5e46e5ac6e5746e53c6e5056e4ce6e4976e4606e429,
        0x6e3f36e3bd6e3876e3516e31b6e2e56e2b06e27b6e2466e2116e1dc6e1a86e17,
        0x46e13f6e10b6e0d86e0a46e0716e03d6e00a6dfd76dfa46df726df3f6df0d6de,
        0xdb6dea96de776de456de146dde26ddb16dd806dd4f6dd1f6dcee6dcbe6dc8d6d,
        0xc5d6dc2d6dbfd6dbce6db9e6db6f6db406db116dae26dab36da846da566da276,
        0xd9f96d9cb6d99d6d96f6d9426d9146d8e76d8ba6d88d6d8606d8336d8066d7da,
        0x6d7ad6d7816d7556d7296d6fd6d6d16d6a66d67a6d64f6d6236d5f86d5cd6d5a,
        0x36d5786d54d6d5236d4f96d4ce6d4a46d47a6d4506d4276d3fd6d3d46d3aa6d3,
        0x816d3586d32f6d3066d2dd6d2b56d28c6d2646d23c6d2136d1eb6d1c36d19c6d,
        0x1746d14c6d1256d0fd6d0d66d0af6d0886d0616d03a6d0146cfed6cfc76cfa06,
        0xcf7a6cf546cf2e6cf086cee26cebc6ce976ce716ce4c6ce276ce026cddc6cdb7,
        0x6cd936cd6e6cd496cd256cd006ccdc6ccb86cc936cc6f6cc4b6cc286cc046cbe,
        0x06cbbd6cb996cb766cb536cb306cb0c6caea6cac76caa46ca816ca5f6ca3c6ca,
        0x1a6c9f86c9d56c9b36c9916c96f6c94e6c92c6c90a6c8e96c8c76c8a66c8856c,
        0x8646c8436c8226c8016c7e06c7bf6c79f6c77e6c75e6c73d6c71d6c6fd6c6dd6,
        0xc6bd6c69d6c67d6c65d6c63e6c61e6c5ff6c5df6c5c06c5a16c5826c5636c544,
        0x6c5256c5066c4e76c4c96c4aa6c48c6c46d6c44f6c4316c4136c3f56c3d76c3b,
        0x96c39b6c37d6c3606c3426c3256c3076c2ea6c2cd6c2af6c2926c2756c2596c2,
        0x3c6c21f6c2026c1e66c1c96c1ad6c1906c1746c1586c13c6c1206c1046c0e86c,
        0x0cc6c0b06c0956c0796c05d6c0426c0276c00b6bff06bfd56bfba6bf9f6bf846,
        0xbf696bf4e6bf346bf196befe6bee46beca6beaf6be956be7b6be616be476be2d,
        0x6be136bdf96bddf6bdc56bdac6bd926bd796bd5f6bd466bd2d6bd146bcfa6bce,
        0x16bcc86bcaf6bc976bc7e6bc656bc4d6bc346bc1b6bc036bbeb6bbd26bbba6bb,
        0xa26bb8a6bb726bb5a6bb426bb2a6bb126bafb6bae36bacc6bab46ba9d6ba856b,
        0xa6e6ba576ba406ba286ba116b9fa6b9e46b9cd6b9b66b99f6b9896b9726b95c6,
        0xb9456b92f6b9186b9026b8ec6b8d66b8c06b8aa6b8946b87e6b8686b8536b83d,
        0x6b8276b8126b7fc6b7e76b7d16b7bc6b7a76b7926b77d6b7686b7536b73e6b72,
        0x96b7146b6ff6b6eb6b6d66b6c16b6ad6b6986b6846b6706b65b6b6476b6336b6,
        0x1f6b60b6b5f76b5e36b5cf6b5bc6b5a86b5946b5816b56d6b55a6b5466b5336b,
        0x5206b50c6b4f96b4e66b4d36b4c06b4ad6b49a6b4876b4756b4626b44f6b43d6,
        0xb42a6b4186b4056b3f36b3e16b3ce6b3bc6b3aa6b3986b3866b3746b3626b350,
        0x6b33f6b32d6b31b6b30a6b2f86b2e76b2d56b2c46b2b36b2a16b2906b27f6b26,
        0xe6b25d6b24c6b23b6b22a6b2196b2086b1f86b1e76b1d76b1c66b1b66b1a56b1,
        0x956b1856b1746b1646b1546b1446b1346b1246b1146b1046b0f46b0e56b0d56b,
        0x0c56b0b66b0a66b0976b0876b0786b0696b0596b04a6b03b6b02c6b01d6b00e6,
        0xafff6aff06afe16afd36afc46afb56afa76af986af8a6af7b6af6d6af5f6af50,
        0x6af426af346af266af186af0a6aefc6aeee6aee06aed26aec56aeb76aea96ae9,
        0xc6ae8e6ae816ae736ae666ae596ae4c6ae3e6ae316ae246ae176ae0a6adfd6ad,
        0xf06ade46add76adca6adbd6adb16ada46ad986ad8b6ad7f6ad736ad666ad5a6a,
        0xd4e6ad426ad366ad2a6ad1e6ad126ad066acfa6acef6ace36acd76accc6acc06,
        0xacb56aca96ac9e6ac936ac876ac7c6ac716ac666ac5b6ac506ac456ac3a6ac2f,
        0x6ac246ac1a6ac0f6ac046abfa6abef6abe56abda6abd06abc66abbb6abb16aba,
        0x76ab9d6ab936ab896ab7f6ab756ab6b6ab616ab586ab4e6ab446ab3b6ab316ab,
        0x286ab1e6ab156ab0c6ab036aaf96aaf06aae76aade6aad56aacc6aac36aaba6a,
        0xab26aaa96aaa06aa986aa8f6aa876aa7e6aa766aa6e6aa656aa5d6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1d6aa156aa0e6aa066a9fe6a9f76a9ef6a9e8,
        0x6a9e16a9d96a9d26a9cb6a9c46a9bd6a9b56a9ae6a9a86a9a16a99a6a9936a98,
        0xc6a9866a97f6a9786a9726a96c6a9656a95f6a9596a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9226a91d6a9176a9116a90c6a9066a9016a8fb6a8f66a,
        0x8f16a8ec6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ac6a8a86a8a46a89f6a89b6a8976a8936a88e6a88a6a8866a8826a87f,
        0x6a87b6a8776a8736a8706a86c6a8686a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 198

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
        checkHeight grid (reachTick 138 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 198 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 198 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 198 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 198 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 198 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 198 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P198
