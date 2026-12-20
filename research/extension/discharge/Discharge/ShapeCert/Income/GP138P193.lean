import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783f7783db783ac7836c7831a782b878244781c2781307809077fe377f2,
        0xa77e6577d9677cbc77bda77af0779ff779087780a7770877602774f8773ea772,
        0xdb771c9770b576fa176e8b76d7576c5f76b4976a337691f7680a766f7765e676,
        0x4d5763c6762b9761ad760a375f9b75e9575d9075c8e75b8e75a90759947589a7,
        0x57a2756ad755ba754c9753da752ed752027511a7503474f5074e6d74d8d74cb0,
        0x74bd474afa74a227494c74878747a7746d7746097453c74472743aa742e37421,
        0xe7415b7409a73fda73f1c73e6073da673ced73c3573b7f73acb73a1873967738,
        0xb8738097375d736b1736077355f734b8734127336e732cb7322973188730e973,
        0x04b72fae72f1272e7872ddf72d4772cb072c1a72b8672af272a60729ce7293e7,
        0x28af7282072793727077267c725f172568724e072458723d27234c722c872244,
        0x721c17213f720be7203e71fbf71f4071ec271e4571dc971d4e71cd371c5a71be,
        0x171b6871af171a7a71a047198f7191a718a671833717c17174f716de7166d715,
        0xfe7158e71520714b271445713d87136c71301712967122c711c271159710f171,
        0x0897102270fbb70f5570ef070e8b70e2670dc270d5f70cfc70c9a70c3870bd67,
        0x0b7670b1570ab570a56709f7709997093b708de7088170824707c87076d70712,
        0x706b77065d70603705aa70551704f8704a070449703f17039b70344702ee7029,
        0x970244701ef7019a70146700f3700a07004d6fffa6ffa86ff576ff056feb46fe,
        0x646fe136fdc36fd746fd256fcd66fc876fc396fbeb6fb9e6fb516fb046fab76f,
        0xa6b6fa1f6f9d46f9896f93e6f8f36f8a96f85f6f8156f7cc6f7836f73a6f6f26,
        0xf6aa6f6626f61a6f5d36f58c6f5466f4ff6f4b96f4736f42e6f3e86f3a36f35f,
        0x6f31a6f2d66f2926f24e6f20b6f1c86f1856f1426f1006f0be6f07c6f03b6eff,
        0x96efb86ef776ef376eef66eeb66ee766ee376edf76edb86ed796ed3a6ecfc6ec,
        0xbe6ec806ec426ec046ebc76eb8a6eb4d6eb106ead46ea986ea5c6ea206e9e46e,
        0x9a96e96e6e9336e8f86e8bd6e8836e8496e80f6e7d56e79c6e7626e7296e6f06,
        0xe6b76e67f6e6476e60e6e5d66e59f6e5676e5306e4f86e4c16e48b6e4546e41d,
        0x6e3e76e3b16e37b6e3456e3106e2da6e2a56e2706e23b6e2076e1d26e19e6e16,
        0xa6e1366e1026e0ce6e09b6e0676e0346e0016dfce6df9c6df696df376df056de,
        0xd36dea16de6f6de3e6de0c6dddb6ddaa6dd796dd486dd186dce76dcb76dc876d,
        0xc576dc276dbf76dbc86db986db696db3a6db0b6dadc6daad6da7f6da516da226,
        0xd9f46d9c66d9986d96b6d93d6d9106d8e36d8b56d8886d85c6d82f6d8026d7d6,
        0x6d7a96d77d6d7516d7256d6fa6d6ce6d6a26d6776d64c6d6216d5f66d5cb6d5a,
        0x06d5756d54b6d5206d4f66d4cc6d4a26d4786d44e6d4256d3fb6d3d26d3a86d3,
        0x7f6d3566d32d6d3056d2dc6d2b36d28b6d2636d23a6d2126d1ea6d1c26d19b6d,
        0x1736d14b6d1246d0fd6d0d66d0af6d0886d0616d03a6d0136cfed6cfc66cfa06,
        0xcf7a6cf546cf2e6cf086cee26cebd6ce976ce726ce4c6ce276ce026cddd6cdb8,
        0x6cd936cd6f6cd4a6cd256cd016ccdd6ccb96cc946cc706cc4d6cc296cc056cbe,
        0x16cbbe6cb9b6cb776cb546cb316cb0e6caeb6cac86caa56ca836ca606ca3e6ca,
        0x1c6c9f96c9d76c9b56c9936c9716c9506c92e6c90c6c8eb6c8c96c8a86c8876c,
        0x8666c8456c8246c8036c7e26c7c26c7a16c7806c7606c7406c7206c6ff6c6df6,
        0xc6bf6c6a06c6806c6606c6406c6216c6016c5e26c5c36c5a46c5856c5666c547,
        0x6c5286c5096c4ea6c4cc6c4ad6c48f6c4706c4526c4346c4166c3f86c3da6c3b,
        0xc6c39e6c3816c3636c3456c3286c30b6c2ed6c2d06c2b36c2966c2796c25c6c2,
        0x3f6c2236c2066c1e96c1cd6c1b06c1946c1786c15c6c1406c1246c1086c0ec6c,
        0x0d06c0b46c0986c07d6c0616c0466c02b6c00f6bff46bfd96bfbe6bfa36bf886,
        0xbf6d6bf526bf386bf1d6bf036bee86bece6beb36be996be7f6be656be4b6be31,
        0x6be176bdfd6bde36bdca6bdb06bd976bd7d6bd646bd4a6bd316bd186bcff6bce,
        0x66bccd6bcb46bc9b6bc826bc6a6bc516bc396bc206bc086bbef6bbd76bbbf6bb,
        0xa76bb8f6bb776bb5f6bb476bb2f6bb176baff6bae86bad06bab96baa16ba8a6b,
        0xa736ba5c6ba446ba2d6ba166b9ff6b9e86b9d26b9bb6b9a46b98e6b9776b9606,
        0xb94a6b9346b91d6b9076b8f16b8db6b8c56b8af6b8996b8836b86d6b8576b842,
        0x6b82c6b8176b8016b7ec6b7d66b7c16b7ac6b7976b7826b76c6b7586b7436b72,
        0xe6b7196b7046b6f06b6db6b6c66b6b26b69d6b6896b6756b6606b64c6b6386b6,
        0x246b6106b5fc6b5e86b5d46b5c16b5ad6b5996b5866b5726b55f6b54b6b5386b,
        0x5256b5116b4fe6b4eb6b4d86b4c56b4b26b49f6b48c6b47a6b4676b4546b4426,
        0xb42f6b41d6b40a6b3f86b3e66b3d36b3c16b3af6b39d6b38b6b3796b3676b355,
        0x6b3446b3326b3206b30f6b2fd6b2ec6b2da6b2c96b2b86b2a66b2956b2846b27,
        0x36b2626b2516b2406b22f6b21e6b20d6b1fd6b1ec6b1dc6b1cb6b1bb6b1aa6b1,
        0x9a6b1896b1796b1696b1596b1496b1396b1296b1196b1096b0f96b0e96b0da6b,
        0x0ca6b0bb6b0ab6b09c6b08c6b07d6b06d6b05e6b04f6b0406b0316b0226b0136,
        0xb0046aff56afe66afd76afc96afba6afab6af9d6af8e6af806af726af636af55,
        0x6af476af396af2b6af1c6af0e6af006aef36aee56aed76aec96aebc6aeae6aea,
        0x06ae936ae856ae786ae6b6ae5d6ae506ae436ae366ae296ae1c6ae0f6ae026ad,
        0xf56ade86addb6adcf6adc26adb56ada96ad9c6ad906ad836ad776ad6b6ad5f6a,
        0xd526ad466ad3a6ad2e6ad226ad166ad0a6acff6acf36ace76acdb6acd06acc46,
        0xacb96acad6aca26ac976ac8b6ac806ac756ac6a6ac5f6ac546ac496ac3e6ac33,
        0x6ac286ac1e6ac136ac086abfe6abf36abe96abde6abd46abca6abbf6abb56aba,
        0xb6aba16ab976ab8d6ab836ab796ab6f6ab656ab5b6ab526ab486ab3f6ab356ab,
        0x2c6ab226ab196ab0f6ab066aafd6aaf46aaeb6aae26aad96aad06aac76aabe6a,
        0xab56aaad6aaa46aa9b6aa936aa8a6aa826aa796aa716aa696aa606aa586aa506,
        0xaa486aa406aa386aa306aa286aa206aa196aa116aa096aa026a9fa6a9f36a9eb,
        0x6a9e46a9dc6a9d56a9ce6a9c76a9c06a9b86a9b16a9aa6a9a46a99d6a9966a98,
        0xf6a9896a9826a97b6a9756a96e6a9686a9626a95b6a9556a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a91f6a9196a9146a90e6a9096a9036a8fe6a8f86a,
        0x8f36a8ee6a8e96a8e36a8de6a8d96a8d46a8cf6a8cb6a8c66a8c16a8bc6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a16a89d6a8996a8956a8906a88c6a8886a8846a880,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85c6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83b6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fb783e9783c47838c78343782e97827e7820378179780e07803977f8677ec,
        0x777dfd77d2877c4a77b6477a77779837788877788776847757c7747077361772,
        0x517713e7702a76f1576dff76ce976bd376abd769a876894767807666e7655c76,
        0x44d7633e76232761277601e75f1775e1275d0e75c0d75b0e75a11759167581d7,
        0x572775633755417545075363752777518d750a674fc174ede74dfd74d1e74c41,
        0x74b6674a8d749b7748e27480f7473e7466f745a2744d77440e7434674280741b,
        0xc740fa7403a73f7b73ebe73e0273d4973c9073bda73b2573a71739bf7390f738,
        0x60737b3737077365c735b37350b73465733bf7331c73279731d8731387309a72,
        0xffc72f6072ec572e2b72d9372cfb72c6572bd072b3b72aa872a1772986728f67,
        0x2867727d97274d726c172636725ad725247249c724157238f7230a7228672203,
        0x72180720ff7207e71ffe71f7f71f0171e8471e0771d8b71d1071c9671c1d71ba,
        0x471b2c71ab571a3f719c971954718e07186d717fa7178871716716a571635715,
        0xc671557714e97147b7140e713a271336712cb71261711f77118e71125710bd71,
        0x05570fef70f8870f2270ebd70e5870df470d9070d2d70ccb70c6970c0770ba67,
        0x0b4570ae570a8670a27709c87096a7090c708af70852707f67079a7073f706e4,
        0x7068a70630705d67057d70524704cc704747041d703c67036f70319702c37026,
        0xe70219701c5701707011d700c970076700246ffd16ff7f6ff2e6fedd6fe8c6fe,
        0x3b6fdeb6fd9c6fd4c6fcfd6fcaf6fc606fc126fbc56fb776fb2a6fade6fa916f,
        0xa456f9fa6f9ae6f9636f9196f8ce6f8846f83a6f7f16f7a86f75f6f7166f6ce6,
        0xf6866f63e6f5f76f5b06f5696f5226f4dc6f4966f4506f40b6f3c66f3816f33c,
        0x6f2f86f2b46f2706f22d6f1e96f1a66f1646f1216f0df6f09d6f05b6f01a6efd,
        0x96ef986ef576ef166eed66ee966ee566ee176edd86ed996ed5a6ed1b6ecdd6ec,
        0x9f6ec616ec236ebe66eba86eb6b6eb2f6eaf26eab66ea796ea3e6ea026e9c66e,
        0x98b6e9506e9156e8da6e8a06e8666e82c6e7f26e7b86e77f6e7466e70d6e6d46,
        0xe69b6e6636e62a6e5f26e5ba6e5836e54b6e5146e4dd6e4a66e46f6e4396e402,
        0x6e3cc6e3966e3606e32b6e2f56e2c06e28b6e2566e2216e1ec6e1b86e1846e15,
        0x06e11c6e0e86e0b46e0816e04e6e01b6dfe86dfb56df826df506df1e6deec6de,
        0xba6de886de566de256ddf46ddc26dd916dd616dd306dcff6dccf6dc9f6dc6f6d,
        0xc3f6dc0f6dbdf6dbb06db816db516db226daf46dac56da966da686da396da0b6,
        0xd9dd6d9af6d9826d9546d9266d8f96d8cc6d89f6d8726d8456d8196d7ec6d7c0,
        0x6d7936d7676d73b6d70f6d6e46d6b86d68d6d6616d6366d60b6d5e06d5b56d58,
        0xb6d5606d5366d50b6d4e16d4b76d48d6d4636d4396d4106d3e66d3bd6d3946d3,
        0x6b6d3426d3196d2f06d2c86d29f6d2776d24e6d2266d1fe6d1d66d1af6d1876d,
        0x15f6d1386d1106d0e96d0c26d09b6d0746d04d6d0276d0006cfda6cfb36cf8d6,
        0xcf676cf416cf1b6cef56cecf6ceaa6ce846ce5f6ce3a6ce156cdef6cdca6cda6,
        0x6cd816cd5c6cd386cd136ccef6cccb6cca66cc826cc5e6cc3b6cc176cbf36cbd,
        0x06cbac6cb896cb666cb426cb1f6cafc6cada6cab76ca946ca726ca4f6ca2d6ca,
        0x0a6c9e86c9c66c9a46c9826c9606c93f6c91d6c8fc6c8da6c8b96c8986c8766c,
        0x8556c8346c8136c7f36c7d26c7b16c7916c7706c7506c7306c70f6c6ef6c6cf6,
        0xc6af6c6906c6706c6506c6316c6116c5f26c5d26c5b36c5946c5756c5566c537,
        0x6c5186c4fa6c4db6c4bc6c49e6c4806c4616c4436c4256c4076c3e96c3cb6c3a,
        0xd6c38f6c3726c3546c3376c3196c2fc6c2df6c2c26c2a56c2886c26b6c24e6c2,
        0x316c2146c1f86c1db6c1bf6c1a26c1866c16a6c14e6c1326c1166c0fa6c0de6c,
        0x0c26c0a66c08b6c06f6c0546c0386c01d6c0026bfe76bfcb6bfb06bf966bf7b6,
        0xbf606bf456bf2a6bf106bef56bedb6bec16bea66be8c6be726be586be3e6be24,
        0x6be0a6bdf06bdd76bdbd6bda36bd8a6bd716bd576bd3e6bd256bd0b6bcf26bcd,
        0x96bcc06bca86bc8f6bc766bc5d6bc456bc2c6bc146bbfb6bbe36bbcb6bbb36bb,
        0x9b6bb836bb6b6bb536bb3b6bb236bb0b6baf46badc6bac56baad6ba966ba7e6b,
        0xa676ba506ba396ba226ba0b6b9f46b9dd6b9c66b9af6b9996b9826b96c6b9556,
        0xb93f6b9286b9126b8fc6b8e66b8d06b8ba6b8a46b88e6b8786b8626b84d6b837,
        0x6b8216b80c6b7f66b7e16b7cc6b7b66b7a16b78c6b7776b7626b74d6b7386b72,
        0x36b70f6b6fa6b6e56b6d16b6bc6b6a86b6936b67f6b66b6b6566b6426b62e6b6,
        0x1a6b6066b5f26b5de6b5cb6b5b76b5a36b5906b57c6b5686b5556b5426b52e6b,
        0x51b6b5086b4f56b4e26b4cf6b4bc6b4a96b4966b4836b4706b45e6b44b6b4396,
        0xb4266b4146b4016b3ef6b3dd6b3ca6b3b86b3a66b3946b3826b3706b35e6b34d,
        0x6b33b6b3296b3186b3066b2f46b2e36b2d26b2c06b2af6b29e6b28c6b27b6b26,
        0xa6b2596b2486b2376b2276b2166b2056b1f46b1e46b1d36b1c36b1b26b1a26b1,
        0x926b1816b1716b1616b1516b1416b1316b1216b1116b1016b0f16b0e26b0d26b,
        0x0c26b0b36b0a36b0946b0846b0756b0666b0576b0476b0386b0296b01a6b00b6,
        0xaffc6afee6afdf6afd06afc16afb36afa46af966af876af796af6a6af5c6af4e,
        0x6af406af326af236af156af076aefa6aeec6aede6aed06aec26aeb56aea76ae9,
        0xa6ae8c6ae7f6ae716ae646ae576ae496ae3c6ae2f6ae226ae156ae086adfb6ad,
        0xee6ade26add56adc86adbc6adaf6ada26ad966ad8a6ad7d6ad716ad656ad586a,
        0xd4c6ad406ad346ad286ad1c6ad106ad046acf96aced6ace16acd66acca6acbf6,
        0xacb36aca86ac9c6ac916ac866ac7b6ac6f6ac646ac596ac4e6ac436ac396ac2e,
        0x6ac236ac186ac0e6ac036abf86abee6abe36abd96abcf6abc46abba6abb06aba,
        0x66ab9c6ab926ab886ab7e6ab746ab6a6ab606ab576ab4d6ab436ab3a6ab306ab,
        0x276ab1d6ab146ab0b6ab026aaf86aaef6aae66aadd6aad46aacb6aac26aaba6a,
        0xab16aaa86aaa06aa976aa8e6aa866aa7d6aa756aa6d6aa646aa5c6aa546aa4c6,
        0xaa446aa3c6aa346aa2c6aa246aa1c6aa156aa0d6aa056a9fe6a9f66a9ef6a9e7,
        0x6a9e06a9d96a9d16a9ca6a9c36a9bc6a9b56a9ae6a9a76a9a06a9996a9936a98,
        0xc6a9856a97f6a9786a9726a96b6a9656a95e6a9586a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9226a91c6a9176a9116a90b6a9066a9016a8fb6a8f66a,
        0x8f06a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c36a8bf6a8ba6a8b56,
        0xa8b16a8ac6a8a86a8a36a89f6a89b6a8976a8926a88e6a88a6a8866a8826a87e,
        0x6a87b6a8776a8736a86f6a86c6a8686a8656a8616a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 193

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
        checkHeight grid (reachTick 138 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 193 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 193 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 193 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 193 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 193 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 193 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P193
