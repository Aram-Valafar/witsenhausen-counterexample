import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777f9777e6777c6777997775f7771a776c87766b7760377591775137748,
        0xd773fe77365772c47721b7716b770b576ff976f3676e6f76da376cd376bfe76b,
        0x2676a4b7696e7688e767ab766c7765e2764fc764147632c762437615a7607175,
        0xf8875e9f75db775ccf75be775b0175a1a75935758517576e7568c755ab754cb7,
        0x53ed75310752357515a7508174faa74ed474dff74d2c74c5b74b8b74abc749ef,
        0x749237485a74791746ca74604745407447e743bd742fe7424074183740c87400,
        0xe73f5673e9f73dea73d3673c8373bd273b2273a74739c77391b73870737c7737,
        0x1f73678735d37352f7348c733ea7334a732aa7320c7316f730d37303872f9f72,
        0xf0672e6f72dd872d4372caf72c1c72b8a72af972a68729d97294b728be728327,
        0x27a77271d726937260b72583724fd72477723f27236e722eb72269721e772167,
        0x720e77206871fea71f6d71ef071e7471df971d7f71d0571c8d71c1571b9d71b2,
        0x771ab171a3c719c771953718e07186e717fc7178b7171b716ab7163c715cd715,
        0x5f714f27148571419713ae71343712d97126f712067119e71136710ce7106771,
        0x00170f9b70f3670ed170e6d70e0a70da770d4470ce270c8070c1f70bbf70b5f7,
        0x0aff70aa070a42709e37098670929708cc7087070814707b87075d70703706a9,
        0x7064f705f67059d70545704ed704967043e703e8703917033c702e6702917023,
        0xc701e87019470141700ed7009b700486fff66ffa46ff536ff026feb26fe616fe,
        0x126fdc26fd736fd246fcd66fc876fc3a6fbec6fb9f6fb526fb066fab96fa6e6f,
        0xa226f9d76f98c6f9416f8f76f8ad6f8636f81a6f7d16f7886f7406f6f86f6b06,
        0xf6686f6216f5da6f5936f54d6f5066f4c16f47b6f4366f3f06f3ac6f3676f323,
        0x6f2df6f29b6f2586f2156f1d26f18f6f14c6f10a6f0c86f0876f0456f0046efc,
        0x36ef826ef426ef026eec26ee826ee436ee036edc46ed856ed476ed096ecca6ec,
        0x8d6ec4f6ec116ebd46eb976eb5a6eb1e6eae26eaa56ea6a6ea2e6e9f26e9b76e,
        0x97c6e9416e9066e8cc6e8926e8586e81e6e7e46e7ab6e7726e7396e7006e6c76,
        0xe68f6e6566e61e6e5e66e5af6e5776e5406e5096e4d26e49b6e4646e42e6e3f8,
        0x6e3c26e38c6e3566e3216e2eb6e2b66e2816e24c6e2186e1e36e1af6e17b6e14,
        0x76e1136e0e06e0ac6e0796e0466e0136dfe06dfae6df7b6df496df176dee56de,
        0xb36de816de506de1e6dded6ddbc6dd8b6dd5b6dd2a6dcfa6dcc96dc996dc696d,
        0xc3a6dc0a6dbda6dbab6db7c6db4d6db1e6daef6dac06da926da636da356da076,
        0xd9d96d9ab6d97e6d9506d9236d8f66d8c86d89c6d86f6d8426d8156d7e96d7bd,
        0x6d7916d7646d7396d70d6d6e16d6b66d68a6d65f6d6346d6096d5de6d5b36d58,
        0x96d55e6d5346d50a6d4df6d4b56d48c6d4626d4386d40f6d3e56d3bc6d3936d3,
        0x6a6d3416d3186d2ef6d2c76d29e6d2766d24e6d2266d1fe6d1d66d1ae6d1876d,
        0x15f6d1386d1106d0e96d0c26d09b6d0746d04e6d0276d0006cfda6cfb46cf8e6,
        0xcf676cf426cf1c6cef66ced06ceab6ce856ce606ce3b6ce166cdf16cdcc6cda7,
        0x6cd826cd5d6cd396cd156ccf06cccc6cca86cc846cc606cc3c6cc196cbf56cbd,
        0x16cbae6cb8b6cb686cb446cb216cafe6cadc6cab96ca966ca746ca516ca2f6ca,
        0x0d6c9eb6c9c96c9a76c9856c9636c9416c9206c8fe6c8dd6c8bb6c89a6c8796c,
        0x8586c8376c8166c7f56c7d56c7b46c7946c7736c7536c7336c7126c6f26c6d26,
        0xc6b36c6936c6736c6536c6346c6146c5f56c5d66c5b76c5976c5786c5596c53b,
        0x6c51c6c4fd6c4df6c4c06c4a26c4836c4656c4476c4296c40b6c3ed6c3cf6c3b,
        0x16c3936c3766c3586c33b6c31d6c3006c2e36c2c66c2a86c28b6c26f6c2526c2,
        0x356c2186c1fc6c1df6c1c36c1a66c18a6c16e6c1526c1366c11a6c0fe6c0e26c,
        0x0c66c0ab6c08f6c0736c0586c03d6c0216c0066bfeb6bfd06bfb56bf9a6bf7f6,
        0xbf646bf4a6bf2f6bf146befa6bee06bec56beab6be916be776be5d6be436be29,
        0x6be0f6bdf56bddb6bdc26bda86bd8f6bd756bd5c6bd436bd296bd106bcf76bcd,
        0xe6bcc56bcac6bc946bc7b6bc626bc4a6bc316bc196bc006bbe86bbd06bbb86bb,
        0x9f6bb876bb6f6bb586bb406bb286bb106baf96bae16baca6bab26ba9b6ba836b,
        0xa6c6ba556ba3e6ba276ba106b9f96b9e26b9cb6b9b56b99e6b9876b9716b95a6,
        0xb9446b92e6b9176b9016b8eb6b8d56b8bf6b8a96b8936b87d6b8676b8526b83c,
        0x6b8276b8116b7fc6b7e66b7d16b7bc6b7a66b7916b77c6b7676b7526b73d6b72,
        0x96b7146b6ff6b6ea6b6d66b6c16b6ad6b6986b6846b6706b65c6b6476b6336b6,
        0x1f6b60b6b5f76b5e46b5d06b5bc6b5a86b5956b5816b56e6b55a6b5476b5346b,
        0x5206b50d6b4fa6b4e76b4d46b4c16b4ae6b49b6b4886b4766b4636b4506b43e6,
        0xb42b6b4196b4066b3f46b3e26b3d06b3bd6b3ab6b3996b3876b3756b3646b352,
        0x6b3406b32e6b31d6b30b6b2fa6b2e86b2d76b2c56b2b46b2a36b2926b2806b26,
        0xf6b25e6b24d6b23d6b22c6b21b6b20a6b1fa6b1e96b1d86b1c86b1b76b1a76b1,
        0x976b1866b1766b1666b1566b1466b1366b1266b1166b1066b0f66b0e76b0d76b,
        0x0c76b0b86b0a86b0996b0896b07a6b06b6b05c6b04c6b03d6b02e6b01f6b0106,
        0xb0016aff26afe46afd56afc66afb86afa96af9a6af8c6af7e6af6f6af616af53,
        0x6af446af366af286af1a6af0c6aefe6aef06aee36aed56aec76aeb96aeac6ae9,
        0xe6ae916ae836ae766ae696ae5b6ae4e6ae416ae346ae276ae1a6ae0d6ae006ad,
        0xf36ade66add96adcd6adc06adb46ada76ad9a6ad8e6ad826ad756ad696ad5d6a,
        0xd516ad456ad396ad2d6ad216ad156ad096acfd6acf16ace66acda6acce6acc36,
        0xacb76acac6aca16ac956ac8a6ac7f6ac746ac696ac5e6ac536ac486ac3d6ac32,
        0x6ac276ac1c6ac126ac076abfc6abf26abe76abdd6abd36abc86abbe6abb46aba,
        0xa6aba06ab966ab8c6ab826ab786ab6e6ab646ab5a6ab516ab476ab3e6ab346ab,
        0x2b6ab216ab186ab0f6ab056aafc6aaf36aaea6aae16aad86aacf6aac66aabd6a,
        0xab46aaac6aaa36aa9a6aa926aa896aa816aa796aa706aa686aa606aa576aa4f6,
        0xaa476aa3f6aa376aa2f6aa276aa206aa186aa106aa096aa016a9f96a9f26a9ea,
        0x6a9e36a9dc6a9d56a9cd6a9c66a9bf6a9b86a9b16a9aa6a9a36a99c6a9956a98,
        0xf6a9886a9816a97b6a9746a96e6a9676a9616a95b6a9556a94e6a9486a9426a9,
        0x3c6a9366a9306a92a6a9256a91f6a9196a9146a90e6a9086a9036a8fe6a8f86a,
        0x8f36a8ee6a8e86a8e36a8de6a8d96a8d46a8cf6a8ca6a8c66a8c16a8bc6a8b76,
        0xa8b36a8ae6a8aa6a8a56a8a16a89d6a8996a8946a8906a88c6a8886a8846a880,
        0x6a87c6a8796a8756a8716a86e6a86a6a8666a8636a8606a85c6a8596a8566a85,
        0x36a8506a84c6a8496a8476a8446a8416a83e6a83b6a8396a8366a8346a8316a8,
        0x2f6a82c6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fd777f0777d6777af7777c7773c776f17769a77637775ca77552774d07744,
        0x5773b1773147726f771c3771107705776f9776ed276e0876d3a76c6876b9176a,
        0xb8769dc768fd7681c76739766547656e764877639f762b7761ce760e575ffc75,
        0xf1375e2a75d4275c5a75b7375a8d759a7758c2757df756fc7561b7553b7545c7,
        0x537e752a2751c7750ed7501574f3e74e6974d9574cc374bf274b2374a5574989,
        0x748be747f57472d74667745a2744df7441d7435d7429e741e1741257406b73fb,
        0x273efa73e4473d9073cdc73c2a73b7a73acb73a1d73970738c57381b73773736,
        0xcb7362573581734dd7343b73399732fa7325b731bd731217308572feb72f5272,
        0xeba72e2372d8e72cf972c6572bd272b4172ab072a21729927290472878727ec7,
        0x2761726d87264f725c772540724ba72434723b07232c722aa72228721a772127,
        0x720a77202971fab71f2e71eb271e3671dbc71d4271cc971c5071bd971b6271ae,
        0xc71a7671a017198d7191a718a771835717c371753716e3716737160471596715,
        0x29714bc7144f713e3713787130e712a47123a711d271169711027109b7103470,
        0xfce70f6970f0470e9f70e3b70dd870d7570d1370cb170c5070bef70b8f70b2f7,
        0x0ad070a7170a12709b470957708fa7089e70842707e67078b70730706d67067c,
        0x70623705ca7057170519704c17046a70413703bd7036670311702bb702677021,
        0x2701be7016a70117700c4700717001f6ffcd6ff7c6ff2b6feda6fe896fe396fd,
        0xea6fd9a6fd4b6fcfd6fcae6fc606fc136fbc56fb786fb2c6fadf6fa936fa486f,
        0x9fc6f9b16f9666f91c6f8d26f8886f83f6f7f56f7ac6f7646f71c6f6d46f68c6,
        0xf6446f5fd6f5b66f5706f5296f4e36f49e6f4586f4136f3ce6f3896f3456f301,
        0x6f2bd6f2796f2366f1f36f1b06f16e6f12b6f0e96f0a76f0666f0256efe46efa,
        0x36ef626ef226eee26eea26ee626ee236ede46eda56ed666ed286ece96ecab6ec,
        0x6e6ec306ebf36ebb66eb796eb3c6eb006eac36ea876ea4c6ea106e9d56e9996e,
        0x95e6e9246e8e96e8af6e8756e83b6e8016e7c76e78e6e7556e71c6e6e36e6ab6,
        0xe6726e63a6e6026e5ca6e5936e55b6e5246e4ed6e4b66e4806e4496e4136e3dd,
        0x6e3a76e3716e33b6e3066e2d16e29c6e2676e2326e1fe6e1c96e1956e1616e12,
        0xd6e0f96e0c66e0936e05f6e02c6dffa6dfc76df946df626df306defe6decc6de,
        0x9a6de696de376de066ddd56dda46dd736dd426dd126dce26dcb16dc816dc516d,
        0xc226dbf26dbc36db936db646db356db066dad86daa96da7b6da4c6da1e6d9f06,
        0xd9c26d9956d9676d93a6d90c6d8df6d8b26d8856d8586d82c6d7ff6d7d36d7a7,
        0x6d77a6d74f6d7236d6f76d6cb6d6a06d6756d6496d61e6d5f36d5c96d59e6d57,
        0x36d5496d51f6d4f46d4ca6d4a06d4776d44d6d4236d3fa6d3d16d3a76d37e6d3,
        0x556d32c6d3046d2db6d2b36d28a6d2626d23a6d2126d1ea6d1c26d19a6d1736d,
        0x14b6d1246d0fd6d0d66d0af6d0886d0616d03a6d0146cfed6cfc76cfa16cf7b6,
        0xcf546cf2f6cf096cee36cebd6ce986ce736ce4d6ce286ce036cdde6cdb96cd94,
        0x6cd706cd4b6cd276cd026ccde6ccba6cc966cc726cc4e6cc2a6cc076cbe36cbc,
        0x06cb9c6cb796cb566cb336cb106caed6caca6caa86ca856ca636ca406ca1e6c9,
        0xfc6c9da6c9b86c9966c9746c9526c9306c90f6c8ed6c8cc6c8ab6c88a6c8696c,
        0x8486c8276c8066c7e56c7c46c7a46c7836c7636c7436c7236c7026c6e26c6c26,
        0xc6a36c6836c6636c6446c6246c6056c5e56c5c66c5a76c5886c5696c54a6c52b,
        0x6c50c6c4ee6c4cf6c4b16c4926c4746c4566c4386c41a6c3fc6c3de6c3c06c3a,
        0x26c3846c3676c3496c32c6c30f6c2f16c2d46c2b76c29a6c27d6c2606c2436c2,
        0x276c20a6c1ed6c1d16c1b56c1986c17c6c1606c1446c1286c10c6c0f06c0d46c,
        0x0b86c09d6c0816c0666c04a6c02f6c0146bff96bfdd6bfc26bfa76bf8d6bf726,
        0xbf576bf3c6bf226bf076beed6bed26beb86be9e6be846be6a6be506be366be1c,
        0x6be026bde86bdce6bdb56bd9b6bd826bd696bd4f6bd366bd1d6bd046bceb6bcd,
        0x26bcb96bca06bc876bc6f6bc566bc3d6bc256bc0c6bbf46bbdc6bbc46bbac6bb,
        0x936bb7b6bb636bb4c6bb346bb1c6bb046baed6bad56babe6baa66ba8f6ba786b,
        0xa616ba496ba326ba1b6ba046b9ed6b9d76b9c06b9a96b9936b97c6b9666b94f6,
        0xb9396b9226b90c6b8f66b8e06b8ca6b8b46b89e6b8886b8726b85d6b8476b831,
        0x6b81c6b8066b7f16b7dc6b7c66b7b16b79c6b7876b7726b75d6b7486b7336b71,
        0xe6b7096b6f56b6e06b6cc6b6b76b6a36b68e6b67a6b6666b6516b63d6b6296b6,
        0x156b6016b5ed6b5da6b5c66b5b26b59f6b58b6b5776b5646b5516b53d6b52a6b,
        0x5176b5036b4f06b4dd6b4ca6b4b76b4a46b4926b47f6b46c6b45a6b4476b4346,
        0xb4226b4106b3fd6b3eb6b3d96b3c66b3b46b3a26b3906b37e6b36c6b35b6b349,
        0x6b3376b3256b3146b3026b2f16b2df6b2ce6b2bd6b2ab6b29a6b2896b2786b26,
        0x76b2566b2456b2346b2236b2136b2026b1f16b1e16b1d06b1c06b1af6b19f6b1,
        0x8f6b17e6b16e6b15e6b14e6b13e6b12e6b11e6b10e6b0fe6b0ee6b0df6b0cf6b,
        0x0c06b0b06b0a16b0916b0826b0726b0636b0546b0456b0366b0276b0186b0096,
        0xaffa6afeb6afdc6afce6afbf6afb06afa26af936af856af766af686af5a6af4c,
        0x6af3d6af2f6af216af136af056aef76aeea6aedc6aece6aec06aeb36aea56ae9,
        0x86ae8a6ae7d6ae6f6ae626ae556ae486ae3a6ae2d6ae206ae136ae066adf96ad,
        0xed6ade06add36adc66adba6adad6ada16ad946ad886ad7c6ad6f6ad636ad576a,
        0xd4b6ad3f6ad336ad276ad1b6ad0f6ad036acf76aceb6ace06acd46acc96acbd6,
        0xacb26aca66ac9b6ac906ac846ac796ac6e6ac636ac586ac4d6ac426ac376ac2c,
        0x6ac226ac176ac0c6ac026abf76abed6abe26abd86abce6abc36abb96abaf6aba,
        0x56ab9b6ab916ab876ab7d6ab736ab696ab5f6ab566ab4c6ab426ab396ab2f6ab,
        0x266ab1d6ab136ab0a6ab016aaf86aaee6aae56aadc6aad36aaca6aac26aab96a,
        0xab06aaa76aa9f6aa966aa8e6aa856aa7d6aa746aa6c6aa646aa5c6aa536aa4b6,
        0xaa436aa3b6aa336aa2b6aa246aa1c6aa146aa0c6aa056a9fd6a9f66a9ee6a9e7,
        0x6a9df6a9d86a9d16a9ca6a9c36a9bb6a9b46a9ad6a9a76a9a06a9996a9926a98,
        0xb6a9856a97e6a9786a9716a96b6a9646a95e6a9586a9516a94b6a9456a93f6a9,
        0x396a9336a92d6a9286a9226a91c6a9166a9116a90b6a9066a9006a8fb6a8f56a,
        0x8f06a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c36a8be6a8ba6a8b56,
        0xa8b16a8ac6a8a86a8a36a89f6a89b6a8966a8926a88e6a88a6a8866a8826a87e,
        0x6a87a6a8776a8736a86f6a86c6a8686a8656a8616a85e6a85b6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8376a8356a8326a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 190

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
        checkHeight grid (reachTick 138 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 190 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 190 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 190 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 190 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 190 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 190 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P190
