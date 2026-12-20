import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787f5787d6787a278759786fd7868f7860d7857b784d878426783657829,
        0x7781be780d877fe877ef077df077ce977bdb77ac7779b0778957777677654775,
        0x307740b772e5771be7709776f7076e4976d2476bff76adc769b9768987677976,
        0x65c765417642876311761fc760ea75fda75ecc75dc075cb775bb175aad759ab7,
        0x58ab757af756b5755bd754c7753d4752e3751f5751097502074f3874e5374d71,
        0x74c9074bb274ad5749fb749237484e7477a746a8745d97450b7443f74375742a,
        0xd741e7741237406073fa073ee173e2373d6873cae73bf673b3f73a8a739d7739,
        0x2573875737c6737197366d735c37351a73472733cc7332773284731e27314173,
        0x0a17300372f6672eca72e3072d9672cfe72c6772bd172b3d72aa972a16729857,
        0x28f572865727d77274a726be72632725a87251f724977240f72389723037227f,
        0x721fb72178720f67207671ff571f7671ef871e7a71dfd71d8171d0671c8b71c1,
        0x271b9971b2171aa971a33719bd71948718d37185f717ed7177a7170871698716,
        0x27715b871549714da7146d713ff7139371327712bc71251711e77117e7111571,
        0x0ad7104570fde70f7870f1270ead70e4870de370d8070d1c70cba70c5870bf67,
        0x0b9570b3470ad470a7470a15709b670958708fb7089d70841707e4707897072d,
        0x706d2706787061e705c47056b70512704ba704627040b703b47035d70307702b,
        0x17025c70207701b27015e7010a700b770064700116ffbf6ff6d6ff1b6feca6fe,
        0x796fe296fdd96fd896fd3a6fcea6fc9c6fc4d6fbff6fbb26fb646fb176facb6f,
        0xa7f6fa336f9e76f99b6f9506f9066f8bb6f8716f8276f7de6f7956f74c6f7036,
        0xf6bb6f6736f62b6f5e46f59d6f5566f5106f4c96f4836f43e6f3f86f3b36f36e,
        0x6f32a6f2e56f2a16f25e6f21a6f1d76f1946f1516f10f6f0cd6f08b6f0496f00,
        0x76efc66ef856ef446ef046eec46ee846ee446ee056edc56ed866ed476ed096ec,
        0xcb6ec8c6ec4f6ec116ebd36eb966eb596eb1c6eae06eaa46ea676ea2c6e9f06e,
        0x9b46e9796e93e6e9036e8c96e88e6e8546e81a6e7e06e7a76e76d6e7346e6fb6,
        0xe6c26e6896e6516e6196e5e16e5a96e5716e53a6e5036e4cb6e4956e45e6e427,
        0x6e3f16e3bb6e3856e34f6e3196e2e46e2af6e27a6e2456e2106e1db6e1a76e17,
        0x36e13f6e10b6e0d76e0a46e0706e03d6e00a6dfd76dfa46df726df3f6df0d6de,
        0xdb6dea96de776de466de146dde36ddb26dd816dd506dd206dcef6dcbf6dc8f6d,
        0xc5e6dc2f6dbff6dbcf6dba06db706db416db126dae36dab56da866da586da296,
        0xd9fb6d9cd6d99f6d9726d9446d9176d8e96d8bc6d88f6d8626d8356d8096d7dc,
        0x6d7b06d7846d7586d72c6d7006d6d46d6a96d67d6d6526d6276d5fc6d5d16d5a,
        0x66d57b6d5516d5266d4fc6d4d26d4a86d47e6d4546d42a6d4016d3d76d3ae6d3,
        0x856d35c6d3336d30a6d2e16d2b96d2906d2686d2406d2186d1f06d1c86d1a06d,
        0x1786d1516d1296d1026d0db6d0b46d08d6d0666d03f6d0186cff26cfcb6cfa56,
        0xcf7f6cf596cf336cf0d6cee76cec16ce9c6ce766ce516ce2c6ce076cde16cdbd,
        0x6cd986cd736cd4e6cd2a6cd056cce16ccbd6cc996cc756cc516cc2d6cc096cbe,
        0x66cbc26cb9f6cb7b6cb586cb356cb126caef6cacc6caa96ca876ca646ca426ca,
        0x1f6c9fd6c9db6c9b96c9976c9756c9536c9326c9106c8ef6c8cd6c8ac6c88b6c,
        0x8696c8486c8276c8076c7e66c7c56c7a46c7846c7646c7436c7236c7036c6e36,
        0xc6c36c6a36c6836c6636c6446c6246c6056c5e56c5c66c5a76c5886c5696c54a,
        0x6c52b6c50c6c4ed6c4cf6c4b06c4926c4736c4556c4376c4196c3fb6c3dd6c3b,
        0xf6c3a16c3846c3666c3486c32b6c30d6c2f06c2d36c2b66c2996c27c6c25f6c2,
        0x426c2256c2096c1ec6c1d06c1b36c1976c17a6c15e6c1426c1266c10a6c0ee6c,
        0x0d26c0b76c09b6c07f6c0646c0486c02d6c0126bff76bfdb6bfc06bfa56bf8a6,
        0xbf706bf556bf3a6bf1f6bf056beea6bed06beb66be9b6be816be676be4d6be33,
        0x6be196bdff6bde66bdcc6bdb26bd996bd7f6bd666bd4d6bd336bd1a6bd016bce,
        0x86bccf6bcb66bc9d6bc846bc6c6bc536bc3a6bc226bc0a6bbf16bbd96bbc16bb,
        0xa86bb906bb786bb606bb486bb316bb196bb016baea6bad26babb6baa36ba8c6b,
        0xa746ba5d6ba466ba2f6ba186ba016b9ea6b9d36b9bc6b9a66b98f6b9796b9626,
        0xb94c6b9356b91f6b9096b8f26b8dc6b8c66b8b06b89a6b8846b86f6b8596b843,
        0x6b82e6b8186b8036b7ed6b7d86b7c26b7ad6b7986b7836b76e6b7596b7446b72,
        0xf6b71a6b7066b6f16b6dc6b6c86b6b36b69f6b68a6b6766b6626b64e6b6396b6,
        0x256b6116b5fd6b5e96b5d66b5c26b5ae6b59b6b5876b5736b5606b54c6b5396b,
        0x5266b5136b4ff6b4ec6b4d96b4c66b4b36b4a06b48e6b47b6b4686b4556b4436,
        0xb4306b41e6b40b6b3f96b3e76b3d56b3c26b3b06b39e6b38c6b37a6b3686b356,
        0x6b3456b3336b3216b3106b2fe6b2ed6b2db6b2ca6b2b86b2a76b2966b2856b27,
        0x46b2636b2526b2416b2306b21f6b20e6b1fe6b1ed6b1dc6b1cc6b1bb6b1ab6b1,
        0x9b6b18a6b17a6b16a6b15a6b14a6b13a6b12a6b11a6b10a6b0fa6b0ea6b0db6b,
        0x0cb6b0bb6b0ac6b09c6b08d6b07d6b06e6b05f6b0506b0416b0316b0226b0136,
        0xb0056aff66afe76afd86afc96afbb6afac6af9e6af8f6af816af726af646af56,
        0x6af476af396af2b6af1d6af0f6af016aef36aee56aed86aeca6aebc6aeae6aea,
        0x16ae936ae866ae796ae6b6ae5e6ae516ae436ae366ae296ae1c6ae0f6ae026ad,
        0xf56ade86addc6adcf6adc26adb66ada96ad9d6ad906ad846ad776ad6b6ad5f6a,
        0xd536ad476ad3b6ad2f6ad236ad176ad0b6acff6acf36ace86acdc6acd06acc56,
        0xacb96acae6aca26ac976ac8c6ac816ac756ac6a6ac5f6ac546ac496ac3e6ac33,
        0x6ac296ac1e6ac136ac096abfe6abf36abe96abdf6abd46abca6abc06abb56aba,
        0xb6aba16ab976ab8d6ab836ab796ab6f6ab656ab5c6ab526ab486ab3f6ab356ab,
        0x2c6ab226ab196ab106ab066aafd6aaf46aaeb6aae26aad96aad06aac76aabe6a,
        0xab56aaad6aaa46aa9b6aa936aa8a6aa826aa796aa716aa696aa616aa586aa506,
        0xaa486aa406aa386aa306aa286aa206aa196aa116aa096aa026a9fa6a9f36a9eb,
        0x6a9e46a9dc6a9d56a9ce6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9966a98,
        0xf6a9896a9826a97b6a9756a96e6a9686a9626a95b6a9556a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a91f6a91a6a9146a90e6a9096a9036a8fe6a8f86a,
        0x8f36a8ee6a8e96a8e46a8de6a8d96a8d46a8d06a8cb6a8c66a8c16a8bc6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a16a89d6a8996a8956a8906a88c6a8886a8846a880,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85c6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fb787e6787bc7877d7872b786c67864e785c3785297847e783c5782fd7822,
        0xa7814a7806077f6c77e6f77d6b77c6177b5077a3a7792177804776e4775c1774,
        0x9c7737777250771297700276edb76db576c9076b6c76a497692776808766ea76,
        0x5cd764b37639b76285761727606175f5275e4575d3b75c3375b2e75a2b7592a7,
        0x582c7573175638755417544d7535b7526b7517e7509474fab74ec574de174d00,
        0x74c2074b4374a687498f748b8747e3747117464074571744a4743da743117424,
        0xa74184740c173fff73f4073e8273dc573d0a73c5173b9a73ae473a307397e738,
        0xcd7381d7376f736c3736177356e734c67341f73379732d57323273191730f173,
        0x05272fb472f1872e7d72de372d4a72cb272c1c72b8772af272a5f729cd7293d7,
        0x28ad7281e727907270372678725ed72563724da72453723cc72346722c17223d,
        0x721ba72137720b67203571fb571f3771eb971e3b71dbf71d4371cc871c4e71bd,
        0x571b5d71ae571a6e719f8719827190d7189971826717b371741716d07165f715,
        0xef7158071511714a371436713c97135d712f2712877121c711b37114a710e171,
        0x0797101270fab70f4570edf70e7a70e1570db170d4e70ceb70c8970c2770bc57,
        0x0b6470b0470aa470a45709e67098770929708cc7086f70812707b67075b70700,
        0x706a57064b705f1705977053f704e67048e70436703df7038870332702dc7028,
        0x670231701dc7018870134700e07008d7003a6ffe86ff966ff446fef26fea16fe,
        0x516fe016fdb16fd616fd126fcc36fc756fc266fbd96fb8b6fb3e6faf16faa56f,
        0xa586fa0d6f9c16f9766f92b6f8e06f8966f84c6f8036f7b96f7706f7286f6df6,
        0xf6976f64f6f6086f5c06f5796f5336f4ec6f4a66f4616f41b6f3d66f3916f34c,
        0x6f3086f2c36f2806f23c6f1f86f1b56f1736f1306f0ee6f0ab6f06a6f0286efe,
        0x76efa66ef656ef246eee46eea46ee646ee246ede56eda66ed676ed286ecea6ec,
        0xab6ec6d6ec306ebf26ebb56eb786eb3b6eafe6eac26ea856ea496ea0e6e9d26e,
        0x9976e95c6e9216e8e66e8ab6e8716e8376e7fd6e7c36e78a6e7516e7176e6de6,
        0xe6a66e66d6e6356e5fd6e5c56e58d6e5566e51e6e4e76e4b06e4796e4436e40c,
        0x6e3d66e3a06e36a6e3346e2ff6e2c96e2946e25f6e22a6e1f66e1c16e18d6e15,
        0x96e1256e0f16e0bd6e08a6e0576e0236dff06dfbe6df8b6df596df266def46de,
        0xc26de906de5f6de2d6ddfc6ddcb6dd996dd696dd386dd076dcd76dca76dc766d,
        0xc466dc176dbe76dbb76db886db596db2a6dafb6dacc6da9d6da6f6da416da126,
        0xd9e46d9b66d9896d95b6d92d6d9006d8d36d8a66d8796d84c6d81f6d7f36d7c6,
        0x6d79a6d76e6d7426d7166d6ea6d6be6d6936d6686d63c6d6116d5e66d5bb6d59,
        0x16d5666d53b6d5116d4e76d4bd6d4936d4696d43f6d4166d3ec6d3c36d39a6d3,
        0x706d3476d31e6d2f66d2cd6d2a56d27c6d2546d22c6d2046d1dc6d1b46d18c6d,
        0x1646d13d6d1166d0ee6d0c76d0a06d0796d0526d02c6d0056cfdf6cfb86cf926,
        0xcf6c6cf466cf206cefa6ced46ceaf6ce896ce646ce3e6ce196cdf46cdcf6cdaa,
        0x6cd856cd616cd3c6cd186ccf36cccf6ccab6cc876cc636cc3f6cc1b6cbf76cbd,
        0x46cbb06cb8d6cb6a6cb476cb236cb006cade6cabb6ca986ca766ca536ca316ca,
        0x0e6c9ec6c9ca6c9a86c9866c9646c9426c9216c8ff6c8de6c8bc6c89b6c87a6c,
        0x8596c8386c8176c7f66c7d56c7b56c7946c7746c7536c7336c7136c6f36c6d36,
        0xc6b36c6936c6736c6536c6346c6146c5f56c5d66c5b66c5976c5786c5596c53a,
        0x6c51b6c4fd6c4de6c4bf6c4a16c4836c4646c4466c4286c40a6c3ec6c3ce6c3b,
        0x06c3926c3756c3576c33a6c31c6c2ff6c2e26c2c46c2a76c28a6c26d6c2506c2,
        0x346c2176c1fa6c1de6c1c16c1a56c1896c16c6c1506c1346c1186c0fc6c0e06c,
        0x0c46c0a96c08d6c0726c0566c03b6c01f6c0046bfe96bfce6bfb36bf986bf7d6,
        0xbf626bf476bf2d6bf126bef86bedd6bec36bea96be8e6be746be5a6be406be26,
        0x6be0c6bdf26bdd96bdbf6bda66bd8c6bd736bd596bd406bd276bd0e6bcf46bcd,
        0xb6bcc26bcaa6bc916bc786bc5f6bc476bc2e6bc166bbfd6bbe56bbcd6bbb56bb,
        0x9c6bb846bb6c6bb546bb3d6bb256bb0d6baf56bade6bac66baaf6ba976ba806b,
        0xa696ba526ba3b6ba236ba0c6b9f66b9df6b9c86b9b16b99a6b9846b96d6b9576,
        0xb9406b92a6b9146b8fe6b8e76b8d16b8bb6b8a56b88f6b87a6b8646b84e6b838,
        0x6b8236b80d6b7f86b7e26b7cd6b7b86b7a36b78d6b7786b7636b74e6b73a6b72,
        0x56b7106b6fb6b6e76b6d26b6bd6b6a96b6956b6806b66c6b6586b6436b62f6b6,
        0x1b6b6076b5f36b5e06b5cc6b5b86b5a46b5916b57d6b56a6b5566b5436b52f6b,
        0x51c6b5096b4f66b4e36b4d06b4bd6b4aa6b4976b4846b4716b45f6b44c6b43a6,
        0xb4276b4156b4026b3f06b3de6b3cb6b3b96b3a76b3956b3836b3716b35f6b34e,
        0x6b33c6b32a6b3186b3076b2f56b2e46b2d26b2c16b2b06b29f6b28d6b27c6b26,
        0xb6b25a6b2496b2386b2276b2176b2066b1f56b1e56b1d46b1c46b1b36b1a36b1,
        0x926b1826b1726b1626b1526b1426b1326b1226b1126b1026b0f26b0e26b0d36b,
        0x0c36b0b46b0a46b0956b0856b0766b0676b0576b0486b0396b02a6b01b6b00c6,
        0xaffd6afee6afdf6afd16afc26afb36afa56af966af886af796af6b6af5d6af4e,
        0x6af406af326af246af166af086aefa6aeec6aede6aed16aec36aeb56aea86ae9,
        0xa6ae8d6ae7f6ae726ae646ae576ae4a6ae3d6ae306ae236ae166ae096adfc6ad,
        0xef6ade26add56adc96adbc6adaf6ada36ad966ad8a6ad7e6ad716ad656ad596a,
        0xd4d6ad416ad356ad296ad1d6ad116ad056acf96aced6ace26acd66acca6acbf6,
        0xacb46aca86ac9d6ac916ac866ac7b6ac706ac656ac5a6ac4f6ac446ac396ac2e,
        0x6ac236ac196ac0e6ac036abf96abee6abe46abd96abcf6abc56abba6abb06aba,
        0x66ab9c6ab926ab886ab7e6ab746ab6a6ab616ab576ab4d6ab446ab3a6ab316ab,
        0x276ab1e6ab146ab0b6ab026aaf96aaf06aae66aadd6aad46aacc6aac36aaba6a,
        0xab16aaa86aaa06aa976aa8f6aa866aa7e6aa756aa6d6aa656aa5c6aa546aa4c6,
        0xaa446aa3c6aa346aa2c6aa246aa1d6aa156aa0d6aa066a9fe6a9f66a9ef6a9e8,
        0x6a9e06a9d96a9d26a9ca6a9c36a9bc6a9b56a9ae6a9a76a9a06a9996a9936a98,
        0xc6a9856a97f6a9786a9726a96b6a9656a95e6a9586a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9226a91c6a9176a9116a90c6a9066a9016a8fb6a8f66a,
        0x8f16a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c36a8bf6a8ba6a8b56,
        0xa8b16a8ac6a8a86a8a36a89f6a89b6a8976a8926a88e6a88a6a8866a8826a87e,
        0x6a87b6a8776a8736a8706a86c6a8686a8656a8616a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 194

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
        checkHeight grid (reachTick 138 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 194 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 194 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 194 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 194 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 194 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 194 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P194
