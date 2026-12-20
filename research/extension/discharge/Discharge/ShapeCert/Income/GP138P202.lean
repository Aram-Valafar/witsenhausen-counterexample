import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7e47a78f7a7057a6467a5587a4427a3007a1a07a02279e8b79cdf79b2,
        0x57995e7978c795b3793d8791fa7901d78e4078c6578a8e788bd786ef78526783,
        0x63781a877ff177e4277c9877af57795a777c577636774af7732c771b17703c76,
        0xecd76d6476c0176aa37694b767f9766ac7656476421762e4761aa7607675f467,
        0x5e1b75cf475bd275ab375998758827576f75660755557544e75349752497514b,
        0x7505174f5a74e6674d7574c8774b9c74ab4749ce748eb7480b7472e746537457,
        0xa744a4743d0742fe7422f741627409773fcf73f0873e4373d8173cc073c0173b,
        0x4573a8a739d17391973864737b0736fe7364d7359e734f1734457339b732f373,
        0x24b731a6731027305f72fbd72f1d72e7f72de172d4572caa72c1172b7872ae17,
        0x2a4b729b772923728917280072770726e172653725c67253a724af724257239d,
        0x723157228e7220872183721007207d71ffa71f7971ef971e7a71dfb71d7d71d0,
        0x171c8471c0971b8f71b1571a9d71a25719ad71937718c17184c717d871764716,
        0xf27167f7160e7159d7152d714be7144f713e171374713077129b71230711c571,
        0x15b710f1710887102070fb870f5170eea70e8470e1e70db970d5570cf170c8e7,
        0x0c2b70bc970b6770b0670aa570a45709e67098670928708ca7086c7080f707b2,
        0x70756706fa7069f70644705e97058f70536704dd704847042c703d47037d7032,
        0x6702d07027a70224701cf7017a70125700d17007e7002a6ffd76ff856ff336fe,
        0xe16fe906fe3f6fdee6fd9e6fd4e6fcfe6fcaf6fc606fc126fbc46fb766fb286f,
        0xadb6fa8e6fa426f9f66f9aa6f95e6f9136f8c86f87e6f8346f7ea6f7a06f7576,
        0xf70e6f6c56f67d6f6356f5ed6f5a66f55f6f5186f4d16f48b6f4456f3ff6f3ba,
        0x6f3756f3306f2eb6f2a76f2636f21f6f1db6f1986f1556f1126f0d06f08d6f04,
        0xc6f00a6efc86ef876ef466ef056eec56ee856ee456ee056edc56ed866ed476ed,
        0x086ecca6ec8b6ec4d6ec0f6ebd26eb946eb576eb1a6eade6eaa16ea656ea296e,
        0x9ed6e9b16e9766e93a6e8ff6e8c56e88a6e8506e8156e7db6e7a26e7686e72f6,
        0xe6f56e6bd6e6846e64b6e6136e5db6e5a36e56b6e5336e4fc6e4c56e48e6e457,
        0x6e4206e3ea6e3b36e37d6e3476e3116e2dc6e2a66e2716e23c6e2076e1d36e19,
        0xe6e16a6e1366e1026e0ce6e09a6e0676e0336e0006dfcd6df9a6df686df356df,
        0x036ded16de9f6de6d6de3b6de0a6ddd86dda76dd766dd456dd146dce46dcb36d,
        0xc836dc536dc236dbf36dbc46db946db656db356db066dad76daa96da7a6da4c6,
        0xda1d6d9ef6d9c16d9936d9656d9386d90a6d8dd6d8af6d8826d8556d8296d7fc,
        0x6d7cf6d7a36d7776d74a6d71e6d6f36d6c76d69b6d6706d6446d6196d5ee6d5c,
        0x36d5986d56d6d5436d5186d4ee6d4c46d49a6d4706d4466d41c6d3f36d3c96d3,
        0xa06d3776d34e6d3256d2fc6d2d36d2aa6d2826d2596d2316d2096d1e16d1b96d,
        0x1916d1696d1426d11a6d0f36d0cc6d0a56d07e6d0576d0306d0096cfe36cfbc6,
        0xcf966cf706cf4a6cf246cefe6ced86ceb26ce8d6ce676ce426ce1c6cdf76cdd2,
        0x6cdad6cd886cd646cd3f6cd1a6ccf66ccd26ccad6cc896cc656cc416cc1d6cbf,
        0xa6cbd66cbb26cb8f6cb6c6cb486cb256cb026cadf6cabd6ca9a6ca776ca556ca,
        0x326ca106c9ed6c9cb6c9a96c9876c9656c9446c9226c9006c8df6c8bd6c89c6c,
        0x87b6c85a6c8386c8186c7f76c7d66c7b56c7956c7746c7546c7336c7136c6f36,
        0xc6d36c6b36c6936c6736c6536c6346c6146c5f56c5d56c5b66c5976c5786c559,
        0x6c53a6c51b6c4fc6c4dd6c4bf6c4a06c4826c4636c4456c4276c4096c3eb6c3c,
        0xd6c3af6c3916c3746c3566c3386c31b6c2fe6c2e06c2c36c2a66c2896c26c6c2,
        0x4f6c2326c2156c1f96c1dc6c1c06c1a36c1876c16b6c14e6c1326c1166c0fa6c,
        0x0de6c0c36c0a76c08b6c0706c0546c0396c01d6c0026bfe76bfcc6bfb16bf966,
        0xbf7b6bf606bf456bf2a6bf106bef56bedb6bec06bea66be8c6be726be586be3e,
        0x6be246be0a6bdf06bdd66bdbc6bda36bd896bd706bd566bd3d6bd246bd0b6bcf,
        0x26bcd96bcc06bca76bc8e6bc756bc5c6bc446bc2b6bc136bbfa6bbe26bbca6bb,
        0xb16bb996bb816bb696bb516bb396bb226bb0a6baf26badb6bac36baab6ba946b,
        0xa7d6ba656ba4e6ba376ba206ba096b9f26b9db6b9c46b9ae6b9976b9806b96a6,
        0xb9536b93d6b9266b9106b8fa6b8e46b8ce6b8b86b8a26b88c6b8766b8606b84a,
        0x6b8356b81f6b80a6b7f46b7df6b7c96b7b46b79f6b78a6b7756b7606b74b6b73,
        0x66b7216b70c6b6f76b6e36b6ce6b6b96b6a56b6916b67c6b6686b6546b63f6b6,
        0x2b6b6176b6036b5ef6b5dc6b5c86b5b46b5a06b58d6b5796b5666b5526b53f6b,
        0x52b6b5186b5056b4f26b4df6b4cc6b4b96b4a66b4936b4806b46d6b45b6b4486,
        0xb4356b4236b4106b3fe6b3ec6b3d96b3c76b3b56b3a36b3916b37f6b36d6b35b,
        0x6b3496b3386b3266b3146b3036b2f16b2e06b2ce6b2bd6b2ac6b29a6b2896b27,
        0x86b2676b2566b2456b2346b2236b2126b2026b1f16b1e06b1d06b1bf6b1af6b1,
        0x9e6b18e6b17e6b16e6b15d6b14d6b13d6b12d6b11d6b10d6b0fe6b0ee6b0de6b,
        0x0ce6b0bf6b0af6b0a06b0906b0816b0726b0626b0536b0446b0356b0266b0176,
        0xb0086aff96afea6afdb6afcc6afbe6afaf6afa16af926af846af756af676af58,
        0x6af4a6af3c6af2e6af206af126af046aef66aee86aeda6aecc6aebf6aeb16aea,
        0x36ae966ae886ae7b6ae6e6ae606ae536ae466ae396ae2c6ae1e6ae116ae056ad,
        0xf86adeb6adde6add16adc56adb86adab6ad9f6ad926ad866ad7a6ad6d6ad616a,
        0xd556ad496ad3d6ad316ad256ad196ad0d6ad016acf56ace96acde6acd26acc76,
        0xacbb6acb06aca46ac996ac8e6ac826ac776ac6c6ac616ac566ac4b6ac406ac35,
        0x6ac2a6ac1f6ac156ac0a6abff6abf56abea6abe06abd66abcb6abc16abb76aba,
        0xd6aba26ab986ab8e6ab846ab7a6ab716ab676ab5d6ab536ab4a6ab406ab366ab,
        0x2d6ab246ab1a6ab116ab086aafe6aaf56aaec6aae36aada6aad16aac86aabf6a,
        0xab66aaae6aaa56aa9c6aa946aa8b6aa836aa7a6aa726aa6a6aa616aa596aa516,
        0xaa496aa416aa396aa316aa296aa216aa196aa126aa0a6aa026a9fb6a9f36a9ec,
        0x6a9e56a9dd6a9d66a9cf6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9976a99,
        0x06a9896a9836a97c6a9756a96f6a9696a9626a95c6a9566a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a9206a91a6a9146a90f6a9096a9046a8fe6a8f96a,
        0x8f46a8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bd6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a26a89d6a8996a8956a8916a88d6a8886a8856a881,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85d6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f27a7b97a74a7a6a57a5ce7a4cc7a39f7a24e7a0df79f5479db279bff79a3,
        0xe798727969d794c2792e67910878f2b78d4f78b76789a2787d37860778442782,
        0x83780ca77f1777d6a77bc477a257788d776fb77570773ec7726d770f576f8376,
        0xe1776cb176b50769f6768a17675176607764c176381762467610f75fdd75eaf7,
        0x5d8675c6275b4175a257590c757f7756e7755da754d0753cb752c8751c9750cd,
        0x74fd574edf74ded74cfd74c1174b2774a407495c7487b7479c746bf745e67450,
        0xe744397436774296741c8740fc7403273f6b73ea573de273d2073c6073ba373a,
        0xe773a2d73975738be7380973756736a5735f5735477349b733f0733477329f73,
        0x1f873153730b07300e72f6d72ece72e3072d9372cf772c5d72bc472b2d72a967,
        0x2a017296d728da72848727b772728726997260c72580724f47246a723e172359,
        0x722d17224b721c672141720be7203b71fba71f3971eb971e3a71dbc71d3f71cc,
        0x271c4771bcc71b5271ad971a60719e971972718fc71886718127179e7172b716,
        0xb871647715d671565714f57148671418713aa7133d712d171265711fa7119071,
        0x126710bc7105470fec70f8470f1d70eb770e5170dec70d8770d2370cbf70c5c7,
        0x0bfa70b9870b3770ad670a7570a15709b670957708f97089b7083d707e070784,
        0x70728706cc7067170617705bc7056370509704b17045870400703a970351702f,
        0xb702a47024f701f9701a47014f700fb700a770054700016ffae6ff5c6ff0a6fe,
        0xb86fe676fe166fdc66fd766fd266fcd76fc876fc396fbeb6fb9d6fb4f6fb026f,
        0xab56fa686fa1c6f9d06f9846f9396f8ee6f8a36f8596f80f6f7c56f77c6f7336,
        0xf6ea6f6a16f6596f6116f5ca6f5826f53b6f4f46f4ae6f4686f4226f3dc6f397,
        0x6f3526f30d6f2c96f2856f2416f1fd6f1ba6f1766f1346f0f16f0af6f06c6f02,
        0xb6efe96efa86ef676ef266eee56eea56ee656ee256ede56eda66ed676ed286ec,
        0xe96ecab6ec6c6ec2e6ebf16ebb36eb766eb396eafc6eabf6ea836ea476ea0b6e,
        0x9cf6e9936e9586e91d6e8e26e8a76e86d6e8326e7f86e7be6e7856e74b6e7126,
        0xe6d96e6a06e6676e62f6e5f76e5bf6e5876e54f6e5176e4e06e4a96e4726e43b,
        0x6e4056e3ce6e3986e3626e32c6e2f76e2c16e28c6e2576e2226e1ed6e1b86e18,
        0x46e1506e11c6e0e86e0b46e0806e04d6e01a6dfe76dfb46df816df4e6df1c6de,
        0xea6deb86de866de546de226ddf16ddc06dd8f6dd5e6dd2d6dcfc6dccc6dc9b6d,
        0xc6b6dc3b6dc0b6dbdb6dbac6db7c6db4d6db1e6daef6dac06da916da636da346,
        0xda066d9d86d9aa6d97c6d94e6d9216d8f36d8c66d8996d86c6d83f6d8126d7e6,
        0x6d7b96d78d6d7616d7346d7086d6dd6d6b16d6856d65a6d62f6d6046d5d96d5a,
        0xe6d5836d5586d52e6d5036d4d96d4af6d4856d45b6d4316d4076d3de6d3b56d3,
        0x8b6d3626d3396d3106d2e76d2bf6d2966d26e6d2456d21d6d1f56d1cd6d1a56d,
        0x17d6d1566d12e6d1076d0df6d0b86d0916d06a6d0436d01d6cff66cfcf6cfa96,
        0xcf836cf5d6cf376cf116ceeb6cec56ce9f6ce7a6ce546ce2f6ce0a6cde56cdc0,
        0x6cd9b6cd766cd516cd2d6cd086cce46ccbf6cc9b6cc776cc536cc2f6cc0c6cbe,
        0x86cbc46cba16cb7d6cb5a6cb376cb146caf16cace6caab6ca886ca666ca436ca,
        0x216c9ff6c9dc6c9ba6c9986c9766c9546c9336c9116c8ef6c8ce6c8ad6c88b6c,
        0x86a6c8496c8286c8076c7e66c7c56c7a56c7846c7646c7436c7236c7036c6e36,
        0xc6c36c6a36c6836c6636c6446c6246c6046c5e56c5c66c5a66c5876c5686c549,
        0x6c52a6c50c6c4ed6c4ce6c4b06c4916c4736c4546c4366c4186c3fa6c3dc6c3b,
        0xe6c3a06c3826c3656c3476c32a6c30c6c2ef6c2d26c2b46c2976c27a6c25d6c2,
        0x416c2246c2076c1ea6c1ce6c1b16c1956c1796c15d6c1406c1246c1086c0ec6c,
        0x0d06c0b56c0996c07d6c0626c0466c02b6c0106bff46bfd96bfbe6bfa36bf886,
        0xbf6d6bf536bf386bf1d6bf036bee86bece6beb36be996be7f6be656be4b6be31,
        0x6be176bdfd6bde36bdc96bdb06bd966bd7d6bd636bd4a6bd306bd176bcfe6bce,
        0x56bccc6bcb36bc9a6bc816bc696bc506bc376bc1f6bc066bbee6bbd66bbbe6bb,
        0xa56bb8d6bb756bb5d6bb456bb2d6bb166bafe6bae66bacf6bab76baa06ba886b,
        0xa716ba5a6ba436ba2c6ba156b9fe6b9e76b9d06b9b96b9a26b98c6b9756b95e6,
        0xb9486b9326b91b6b9056b8ef6b8d96b8c36b8ad6b8976b8816b86b6b8556b840,
        0x6b82a6b8146b7ff6b7e96b7d46b7bf6b7a96b7946b77f6b76a6b7556b7406b72,
        0xb6b7166b7026b6ed6b6d86b6c46b6af6b69b6b6866b6726b65e6b64a6b6356b6,
        0x216b60d6b5f96b5e56b5d26b5be6b5aa6b5966b5836b56f6b55c6b5486b5356b,
        0x5226b50e6b4fb6b4e86b4d56b4c26b4af6b49c6b4896b4776b4646b4516b43f6,
        0xb42c6b41a6b4076b3f56b3e36b3d06b3be6b3ac6b39a6b3886b3766b3646b352,
        0x6b3406b32f6b31d6b30b6b2fa6b2e86b2d76b2c66b2b46b2a36b2926b2816b26,
        0xf6b25e6b24d6b23c6b22c6b21b6b20a6b1f96b1e96b1d86b1c86b1b76b1a76b1,
        0x966b1866b1766b1666b1556b1456b1356b1256b1156b1056b0f66b0e66b0d66b,
        0x0c76b0b76b0a76b0986b0896b0796b06a6b05b6b04b6b03c6b02d6b01e6b00f6,
        0xb0006aff16afe36afd46afc56afb66afa86af996af8b6af7c6af6e6af606af51,
        0x6af436af356af276af196af0b6aefd6aeef6aee16aed36aec66aeb86aeaa6ae9,
        0xd6ae8f6ae826ae746ae676ae5a6ae4c6ae3f6ae326ae256ae186ae0b6adfe6ad,
        0xf16ade46add86adcb6adbe6adb26ada56ad996ad8c6ad806ad736ad676ad5b6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad076acfb6acef6ace46acd86accc6acc16,
        0xacb56acaa6ac9e6ac936ac886ac7d6ac726ac666ac5b6ac506ac456ac3a6ac30,
        0x6ac256ac1a6ac0f6ac056abfa6abf06abe56abdb6abd06abc66abbc6abb26aba,
        0x76ab9d6ab936ab896ab7f6ab756ab6c6ab626ab586ab4e6ab456ab3b6ab326ab,
        0x286ab1f6ab166ab0c6ab036aafa6aaf16aae86aade6aad66aacd6aac46aabb6a,
        0xab26aaa96aaa16aa986aa906aa876aa7f6aa766aa6e6aa666aa5d6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1d6aa166aa0e6aa066a9ff6a9f76a9f06a9e8,
        0x6a9e16a9da6a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xd6a9866a97f6a9796a9726a96c6a9656a95f6a9596a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9236a91d6a9176a9126a90c6a9066a9016a8fc6a8f66a,
        0x8f16a8ec6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c96a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88b6a8876a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8186a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 202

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
        checkHeight grid (reachTick 138 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 202 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 202 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 202 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 202 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 202 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 202 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P202
