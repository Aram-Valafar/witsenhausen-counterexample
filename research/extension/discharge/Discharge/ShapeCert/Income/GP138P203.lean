import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abe07ab807aae37aa0c7a9007a7c97a6637a4dc7a3367a17779fa379dc,
        0x379bd6799e0797e5795ea793ed791f378ffc78e0778c1978a327885078674784,
        0xa0782d37810e77f5077d9977bea77a43778a37770a77579773ee7726a770ed76,
        0xf7776e0776c9d76b39769db7688476731765e57649d7635b7621d760e575fb17,
        0x5e8375d5875c3375b11759f4758da757c5756b3755a67549c753957529275193,
        0x7509774f9e74ea874db574cc574bd974aef74a0874924748427476374687745a,
        0xd744d6744017432e7425e74190740c473ffa73f3373e6d73daa73ce873c2973b,
        0x6b73aaf739f67393e73887737d3737207366f735bf7351173465733ba7331173,
        0x269731c37311e7307b72fd972f3972e9972dfc72d5f72cc472c2a72b9172afa7,
        0x2a63729ce7293a728a87281672786726f672668725db7254f724c47243a723b0,
        0x72329722a17221b72196721127208f7200c71f8b71f0a71e8b71e0c71d8e71d1,
        0x171c9571c1971b9f71b2571aac71a34719bc71946718d07185b717e671773717,
        0x007168d7161c715ab7153b714cb7145c713ee7138171314712a87123c711d171,
        0x167710fd710947102b70fc370f5c70ef570e8f70e2970dc470d6070cfc70c987,
        0x0c3670bd370b7170b1070aaf70a4f709ef7099070931708d37087570818707bb,
        0x7075f70703706a87064d705f2705987053f704e57048d70434703dd703857032,
        0xe702d8702817022c701d6701817012d700d970085700326ffdf6ff8c6ff3a6fe,
        0xe86fe976fe466fdf56fda56fd556fd056fcb66fc676fc186fbca6fb7c6fb2f6f,
        0xae16fa956fa486f9fc6f9b06f9656f9196f8ce6f8846f83a6f7f06f7a66f75d6,
        0xf7146f6cb6f6836f63b6f5f36f5ab6f5646f51d6f4d76f4906f44a6f4046f3bf,
        0x6f37a6f3356f2f06f2ac6f2686f2246f1e06f19d6f15a6f1176f0d46f0926f05,
        0x06f00e6efcd6ef8c6ef4b6ef0a6eec96ee896ee496ee096edca6ed8b6ed4b6ed,
        0x0d6ecce6ec906ec526ec146ebd66eb986eb5b6eb1e6eae16eaa56ea696ea2c6e,
        0x9f16e9b56e9796e93e6e9036e8c86e88e6e8536e8196e7df6e7a56e76c6e7326,
        0xe6f96e6c06e6876e64f6e6166e5de6e5a66e56e6e5376e4ff6e4c86e4916e45a,
        0x6e4236e3ed6e3b66e3806e34a6e3156e2df6e2aa6e2746e23f6e20a6e1d66e1a,
        0x16e16d6e1396e1056e0d16e09d6e06a6e0366e0036dfd06df9d6df6b6df386df,
        0x066ded46dea26de706de3e6de0c6dddb6ddaa6dd796dd486dd176dce66dcb66d,
        0xc866dc566dc266dbf66dbc66db976db676db386db096dada6daab6da7c6da4e6,
        0xda1f6d9f16d9c36d9956d9676d93a6d90c6d8df6d8b26d8856d8586d82b6d7fe,
        0x6d7d16d7a56d7796d74d6d7216d6f56d6c96d69d6d6726d6466d61b6d5f06d5c,
        0x56d59a6d56f6d5456d51a6d4f06d4c66d49c6d4726d4486d41e6d3f56d3cb6d3,
        0xa26d3786d34f6d3266d2fd6d2d56d2ac6d2846d25b6d2336d20b6d1e36d1bb6d,
        0x1936d16b6d1446d11c6d0f56d0cd6d0a66d07f6d0586d0326d00b6cfe46cfbe6,
        0xcf986cf716cf4b6cf256ceff6ced96ceb46ce8e6ce696ce436ce1e6cdf96cdd4,
        0x6cdaf6cd8a6cd656cd406cd1c6ccf76ccd36ccaf6cc8b6cc676cc436cc1f6cbf,
        0xb6cbd76cbb46cb906cb6d6cb4a6cb276cb046cae16cabe6ca9b6ca786ca566ca,
        0x336ca116c9ef6c9cd6c9aa6c9886c9676c9456c9236c9016c8e06c8be6c89d6c,
        0x87c6c85b6c83a6c8196c7f86c7d76c7b66c7966c7756c7556c7346c7146c6f46,
        0xc6d46c6b46c6946c6746c6546c6356c6156c5f66c5d66c5b76c5986c5796c55a,
        0x6c53b6c51c6c4fd6c4de6c4c06c4a16c4836c4646c4466c4286c40a6c3ec6c3c,
        0xe6c3b06c3926c3756c3576c3396c31c6c2ff6c2e16c2c46c2a76c28a6c26d6c2,
        0x506c2336c2166c1fa6c1dd6c1c16c1a46c1886c16b6c14f6c1336c1176c0fb6c,
        0x0df6c0c36c0a86c08c6c0706c0556c0396c01e6c0036bfe86bfcc6bfb16bf966,
        0xbf7b6bf616bf466bf2b6bf116bef66bedc6bec16bea76be8d6be726be586be3e,
        0x6be246be0a6bdf16bdd76bdbd6bda46bd8a6bd716bd576bd3e6bd256bd0b6bcf,
        0x26bcd96bcc06bca76bc8e6bc766bc5d6bc446bc2c6bc136bbfb6bbe36bbca6bb,
        0xb26bb9a6bb826bb6a6bb526bb3a6bb226bb0a6baf36badb6bac46baac6ba956b,
        0xa7d6ba666ba4f6ba386ba216ba0a6b9f36b9dc6b9c56b9ae6b9976b9816b96a6,
        0xb9546b93d6b9276b9116b8fa6b8e46b8ce6b8b86b8a26b88c6b8766b8616b84b,
        0x6b8356b8206b80a6b7f56b7df6b7ca6b7b56b79f6b78a6b7756b7606b74b6b73,
        0x66b7216b70c6b6f86b6e36b6ce6b6ba6b6a56b6916b67d6b6686b6546b6406b6,
        0x2c6b6186b6046b5f06b5dc6b5c86b5b46b5a16b58d6b5796b5666b5526b53f6b,
        0x52c6b5186b5056b4f26b4df6b4cc6b4b96b4a66b4936b4806b46e6b45b6b4486,
        0xb4366b4236b4116b3fe6b3ec6b3da6b3c86b3b56b3a36b3916b37f6b36d6b35b,
        0x6b34a6b3386b3266b3156b3036b2f16b2e06b2cf6b2bd6b2ac6b29b6b2896b27,
        0x86b2676b2566b2456b2346b2236b2136b2026b1f16b1e16b1d06b1c06b1af6b1,
        0x9f6b18e6b17e6b16e6b15e6b14e6b13e6b12e6b11e6b10e6b0fe6b0ee6b0de6b,
        0x0cf6b0bf6b0af6b0a06b0906b0816b0726b0626b0536b0446b0356b0266b0176,
        0xb0086aff96afea6afdb6afcd6afbe6afaf6afa16af926af846af756af676af59,
        0x6af4a6af3c6af2e6af206af126af046aef66aee86aeda6aecd6aebf6aeb16aea,
        0x46ae966ae896ae7b6ae6e6ae606ae536ae466ae396ae2c6ae1f6ae126ae056ad,
        0xf86adeb6adde6add16adc56adb86adac6ad9f6ad936ad866ad7a6ad6d6ad616a,
        0xd556ad496ad3d6ad316ad256ad196ad0d6ad016acf56acea6acde6acd26acc76,
        0xacbb6acb06aca46ac996ac8e6ac826ac776ac6c6ac616ac566ac4b6ac406ac35,
        0x6ac2a6ac206ac156ac0a6ac006abf56abeb6abe06abd66abcb6abc16abb76aba,
        0xd6aba36ab986ab8e6ab846ab7b6ab716ab676ab5d6ab536ab4a6ab406ab376ab,
        0x2d6ab246ab1a6ab116ab086aafe6aaf56aaec6aae36aada6aad16aac86aabf6a,
        0xab76aaae6aaa56aa9c6aa946aa8b6aa836aa7a6aa726aa6a6aa616aa596aa516,
        0xaa496aa416aa396aa316aa296aa216aa1a6aa126aa0a6aa036a9fb6a9f36a9ec,
        0x6a9e56a9dd6a9d66a9cf6a9c76a9c06a9b96a9b26a9ab6a9a46a99e6a9976a99,
        0x06a9896a9836a97c6a9756a96f6a9696a9626a95c6a9566a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a9206a91a6a9146a90f6a9096a9046a8fe6a8f96a,
        0x8f46a8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bd6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a26a89d6a8996a8956a8916a88d6a8896a8856a881,
        0x6a87d6a8796a8756a8726a86e6a86a6a8676a8636a8606a85d6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf07abb07ab317aa777a9857a8637a7147a59d7a4067a2537a08a79eaf79cc,
        0x879ad7798df796e3794e7792ec790f478efe78d0d78b227893d7875f78586783,
        0xb6781ed7802c77e7277cbf77b1477970777d47763f774b17732a771aa7703076,
        0xebd76d5076be976a897692e767d9766897653f763fa762bb761807604a75f197,
        0x5dec75cc475ba175a81759667584e7573b7562b7552075418753137521275114,
        0x7501974f2274e2e74d3d74c4e74b6374a7b74995748b2747d2746f5746197454,
        0x17446b74397742c5741f6741297405f73f9673ecf73e0b73d4873c8873bc973b,
        0x0d73a5273999738e27382c73779736c77361673568734bb7340f73365732bd73,
        0x21673170730cc7302a72f8872ee972e4a72dad72d1172c7672bdd72b4572aae7,
        0x2a1972984728f17285f727ce7273e726af7262172595725097247e723f57236c,
        0x722e57225e721d972154720d07204d71fcc71f4b71eca71e4b71dcd71d4f71cd,
        0x371c5771bdc71b6271ae871a70719f8719817190b7189571820717ac71739716,
        0xc671654715e371573715037149471425713b77134a712de71272712067119c71,
        0x132710c87105f70ff770f9070f2870ec270e5c70df770d9270d2e70cca70c677,
        0x0c0470ba270b4170ae070a7f70a1f709c07096170902708a470847707e97078d,
        0x70731706d57067a7061f705c57056b70512704b97046070408703b17035a7030,
        0x3702ac7025670201701ac7015770103700af7005b700086ffb56ff636ff116fe,
        0xbf6fe6e6fe1d6fdcd6fd7c6fd2d6fcdd6fc8e6fc3f6fbf16fba36fb556fb086f,
        0xabb6fa6e6fa226f9d66f98a6f93f6f8f46f8a96f85f6f8156f7cb6f7816f7386,
        0xf6ef6f6a76f65f6f6176f5cf6f5886f5416f4fa6f4b36f46d6f4276f3e26f39c,
        0x6f3576f3126f2ce6f28a6f2466f2026f1be6f17b6f1386f0f66f0b36f0716f02,
        0xf6efee6efac6ef6b6ef2a6eeea6eea96ee696ee296edea6edaa6ed6b6ed2c6ec,
        0xed6ecaf6ec716ec336ebf56ebb76eb7a6eb3d6eb006eac36ea876ea4a6ea0e6e,
        0x9d36e9976e95c6e9216e8e66e8ab6e8706e8366e7fc6e7c26e7886e74f6e7166,
        0xe6dc6e6a46e66b6e6326e5fa6e5c26e58a6e5526e51b6e4e36e4ac6e4756e43f,
        0x6e4086e3d26e39b6e3656e32f6e2fa6e2c46e28f6e25a6e2256e1f06e1bb6e18,
        0x76e1536e11f6e0eb6e0b76e0836e0506e01d6dfea6dfb76df846df516df1f6de,
        0xed6deba6de896de576de256ddf46ddc26dd916dd606dd2f6dcff6dcce6dc9e6d,
        0xc6e6dc3e6dc0e6dbde6dbae6db7f6db4f6db206daf16dac26da946da656da376,
        0xda086d9da6d9ac6d97e6d9516d9236d8f66d8c86d89b6d86e6d8416d8146d7e8,
        0x6d7bb6d78f6d7636d7376d70b6d6df6d6b36d6876d65c6d6316d6066d5db6d5b,
        0x06d5856d55a6d5306d5056d4db6d4b16d4876d45d6d4336d4096d3e06d3b66d3,
        0x8d6d3646d33b6d3126d2e96d2c06d2986d26f6d2476d21f6d1f76d1cf6d1a76d,
        0x17f6d1576d1306d1086d0e16d0ba6d0936d06c6d0456d01e6cff86cfd16cfab6,
        0xcf846cf5e6cf386cf126ceec6cec66cea16ce7b6ce566ce306ce0b6cde66cdc1,
        0x6cd9c6cd776cd536cd2e6cd0a6cce56ccc16cc9d6cc796cc556cc316cc0d6cbe,
        0x96cbc66cba26cb7f6cb5b6cb386cb156caf26cacf6caac6ca8a6ca676ca456ca,
        0x226ca006c9de6c9bb6c9996c9776c9566c9346c9126c8f16c8cf6c8ae6c88c6c,
        0x86b6c84a6c8296c8086c7e76c7c76c7a66c7856c7656c7456c7246c7046c6e46,
        0xc6c46c6a46c6846c6646c6456c6256c6066c5e66c5c76c5a86c5886c5696c54a,
        0x6c52b6c50d6c4ee6c4cf6c4b16c4926c4746c4556c4376c4196c3fb6c3dd6c3b,
        0xf6c3a16c3836c3666c3486c32b6c30d6c2f06c2d36c2b56c2986c27b6c25e6c2,
        0x416c2256c2086c1eb6c1cf6c1b26c1966c17a6c15d6c1416c1256c1096c0ed6c,
        0x0d16c0b66c09a6c07e6c0636c0476c02c6c0106bff56bfda6bfbf6bfa46bf896,
        0xbf6e6bf536bf396bf1e6bf036bee96bece6beb46be9a6be7f6be656be4b6be31,
        0x6be176bdfd6bde46bdca6bdb06bd976bd7d6bd646bd4a6bd316bd186bcff6bce,
        0x66bccd6bcb46bc9b6bc826bc696bc516bc386bc206bc076bbef6bbd66bbbe6bb,
        0xa66bb8e6bb766bb5e6bb466bb2e6bb166baff6bae76bacf6bab86baa06ba896b,
        0xa726ba5a6ba436ba2c6ba156b9fe6b9e76b9d06b9ba6b9a36b98c6b9766b95f6,
        0xb9496b9326b91c6b9066b8ef6b8d96b8c36b8ad6b8976b8816b86b6b8566b840,
        0x6b82a6b8156b7ff6b7ea6b7d46b7bf6b7aa6b7956b7806b76a6b7556b7416b72,
        0xc6b7176b7026b6ed6b6d96b6c46b6b06b69b6b6876b6726b65e6b64a6b6366b6,
        0x226b60e6b5fa6b5e66b5d26b5be6b5aa6b5976b5836b5706b55c6b5496b5356b,
        0x5226b50f6b4fc6b4e96b4d56b4c26b4af6b49d6b48a6b4776b4646b4526b43f6,
        0xb42c6b41a6b4086b3f56b3e36b3d16b3be6b3ac6b39a6b3886b3766b3646b353,
        0x6b3416b32f6b31d6b30c6b2fa6b2e96b2d76b2c66b2b46b2a36b2926b2816b27,
        0x06b25f6b24e6b23d6b22c6b21b6b20a6b1fa6b1e96b1d86b1c86b1b76b1a76b1,
        0x976b1866b1766b1666b1566b1466b1366b1266b1166b1066b0f66b0e66b0d66b,
        0x0c76b0b76b0a86b0986b0896b0796b06a6b05b6b04c6b03d6b02d6b01e6b00f6,
        0xb0006aff26afe36afd46afc56afb76afa86af996af8b6af7d6af6e6af606af52,
        0x6af436af356af276af196af0b6aefd6aeef6aee16aed46aec66aeb86aeaa6ae9,
        0xd6ae8f6ae826ae756ae676ae5a6ae4d6ae3f6ae326ae256ae186ae0b6adfe6ad,
        0xf16ade56add86adcb6adbe6adb26ada56ad996ad8c6ad806ad746ad676ad5b6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad076acfb6acef6ace46acd86accc6acc16,
        0xacb56acaa6ac9f6ac936ac886ac7d6ac726ac676ac5b6ac506ac456ac3b6ac30,
        0x6ac256ac1a6ac106ac056abfa6abf06abe56abdb6abd16abc66abbc6abb26aba,
        0x86ab9d6ab936ab896ab7f6ab766ab6c6ab626ab586ab4f6ab456ab3b6ab326ab,
        0x286ab1f6ab166ab0c6ab036aafa6aaf16aae86aadf6aad66aacd6aac46aabb6a,
        0xab26aaa96aaa16aa986aa906aa876aa7f6aa766aa6e6aa666aa5d6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1d6aa166aa0e6aa066a9ff6a9f76a9f06a9e8,
        0x6a9e16a9da6a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xd6a9866a97f6a9796a9726a96c6a9656a95f6a9596a9536a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9236a91d6a9176a9126a90c6a9066a9016a8fc6a8f66a,
        0x8f16a8ec6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c96a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88b6a8876a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8186a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 203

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
        checkHeight grid (reachTick 138 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 203 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 203 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 203 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 203 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 203 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 203 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P203
