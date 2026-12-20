import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fa773e9773cc773a47737177333772ea772987723b771d477164770e,
        0xc7706a76fe176f4f76eb776e1876d7376cc776c1676b6076aa6769e776923768,
        0x5c76793766c6765f676524764507637b762a4761cb760f27601775f3d75e6175,
        0xd8575caa75bce75af275a167593b7586175786756ad755d4754fc754257534f7,
        0x527a751a5750d37500074f3074e6074d9174cc474bf874b2e74a657499d748d6,
        0x748107474d7468a745c8745087444a7438c742d0742167415d740a573fee73f3,
        0x973e8573dd273d2173c7173bc273b1473a68739bd739137386b737c37371d736,
        0x78735d57353273491733f073351732b3732177317b730e07304772fae72f1772,
        0xe8172deb72d5772cc472c3272ba172b1172a81729f372966728d97284e727c37,
        0x273a726b172629725a37251d7249772413723907230d7228b7220a7218a7210b,
        0x7208d7200f71f9271f1671e9a71e2071da671d2d71cb471c3c71bc571b4f71ad,
        0x971a65719f07197d7190a7189871826717b571745716d671667715f87158a715,
        0x1d714b171445713da7136f713057129b71232711ca71162710fb710947102e70,
        0xfc870f6370eff70e9b70e3770dd470d7170d0f70cae70c4d70bec70b8c70b2d7,
        0x0ace70a6f70a11709b370956708fa7089d70842707e67078b70731706d77067d,
        0x70624705cb705737051b704c37046c70415703bf7036970314702bf7026a7021,
        0x6701c27016e7011b700c870076700246ffd26ff816ff306fedf6fe8f6fe3f6fd,
        0xef6fda06fd516fd036fcb46fc666fc196fbcc6fb7f6fb326fae66fa9a6fa4f6f,
        0xa036f9b86f96e6f9236f8d96f8906f8466f7fd6f7b46f76c6f7236f6db6f6946,
        0xf64c6f6056f5bf6f5786f5326f4ec6f4a66f4616f41c6f3d76f3926f34e6f30a,
        0x6f2c66f2836f23f6f1fc6f1b96f1776f1356f0f36f0b16f06f6f02e6efed6efa,
        0xc6ef6c6ef2c6eeec6eeac6ee6c6ee2d6edee6edaf6ed706ed326ecf46ecb66ec,
        0x786ec3a6ebfd6ebc06eb836eb476eb0a6eace6ea926ea566ea1b6e9df6e9a46e,
        0x9696e92e6e8f46e8ba6e87f6e8466e80c6e7d26e7996e7606e7276e6ee6e6b66,
        0xe67d6e6456e60d6e5d66e59e6e5676e52f6e4f86e4c16e48b6e4546e41e6e3e8,
        0x6e3b26e37c6e3476e3116e2dc6e2a76e2726e23d6e2096e1d56e1a06e16c6e13,
        0x96e1056e0d16e09e6e06b6e0386e0056dfd26dfa06df6d6df3b6df096ded76de,
        0xa66de746de436de116dde06ddaf6dd7f6dd4e6dd1d6dced6dcbd6dc8d6dc5d6d,
        0xc2d6dbfe6dbce6db9f6db706db416db126dae36dab56da866da586da2a6d9fc6,
        0xd9ce6d9a06d9736d9456d9186d8eb6d8be6d8916d8646d8376d80b6d7de6d7b2,
        0x6d7866d75a6d72e6d7036d6d76d6ab6d6806d6556d62a6d5ff6d5d46d5a96d57,
        0xf6d5546d52a6d5006d4d66d4ac6d4826d4586d42f6d4056d3dc6d3b36d38a6d3,
        0x616d3386d30f6d2e76d2be6d2966d26d6d2456d21d6d1f56d1cd6d1a66d17e6d,
        0x1576d12f6d1086d0e16d0ba6d0936d06c6d0466d01f6cff96cfd26cfac6cf866,
        0xcf606cf3a6cf146ceee6cec96cea36ce7e6ce586ce336ce0e6cde96cdc46cda0,
        0x6cd7b6cd566cd326cd0d6cce96ccc56cca16cc7d6cc596cc356cc126cbee6cbc,
        0xb6cba76cb846cb616cb3e6cb1b6caf86cad56cab26ca906ca6d6ca4b6ca296ca,
        0x066c9e46c9c26c9a06c97f6c95d6c93b6c91a6c8f86c8d76c8b56c8946c8736c,
        0x8526c8316c8106c7f06c7cf6c7ae6c78e6c76e6c74d6c72d6c70d6c6ed6c6cd6,
        0xc6ad6c68d6c66e6c64e6c62f6c60f6c5f06c5d16c5b16c5926c5736c5546c536,
        0x6c5176c4f86c4da6c4bb6c49d6c47e6c4606c4426c4246c4066c3e86c3ca6c3a,
        0xc6c38f6c3716c3536c3366c3196c2fb6c2de6c2c16c2a46c2876c26a6c24d6c2,
        0x316c2146c1f76c1db6c1bf6c1a26c1866c16a6c14e6c1326c1166c0fa6c0de6c,
        0x0c26c0a76c08b6c06f6c0546c0396c01d6c0026bfe76bfcc6bfb16bf966bf7b6,
        0xbf616bf466bf2b6bf116bef66bedc6bec26bea76be8d6be736be596be3f6be25,
        0x6be0b6bdf26bdd86bdbe6bda56bd8b6bd726bd596bd3f6bd266bd0d6bcf46bcd,
        0xb6bcc26bca96bc906bc786bc5f6bc476bc2e6bc166bbfd6bbe56bbcd6bbb56bb,
        0x9c6bb846bb6c6bb556bb3d6bb256bb0d6baf66bade6bac76baaf6ba986ba816b,
        0xa696ba526ba3b6ba246ba0d6b9f66b9df6b9c96b9b26b99b6b9856b96e6b9586,
        0xb9416b92b6b9156b8ff6b8e86b8d26b8bc6b8a66b8916b87b6b8656b84f6b83a,
        0x6b8246b80f6b7f96b7e46b7cf6b7b96b7a46b78f6b77a6b7656b7506b73b6b72,
        0x66b7126b6fd6b6e86b6d46b6bf6b6ab6b6966b6826b66e6b65a6b6456b6316b6,
        0x1d6b6096b5f56b5e26b5ce6b5ba6b5a66b5936b57f6b56c6b5586b5456b5326b,
        0x51e6b50b6b4f86b4e56b4d26b4bf6b4ac6b4996b4876b4746b4616b44f6b43c6,
        0xb4296b4176b4056b3f26b3e06b3ce6b3bc6b3aa6b3986b3866b3746b3626b350,
        0x6b33e6b32d6b31b6b30a6b2f86b2e76b2d56b2c46b2b36b2a16b2906b27f6b26,
        0xe6b25d6b24c6b23b6b22a6b21a6b2096b1f86b1e86b1d76b1c76b1b66b1a66b1,
        0x956b1856b1756b1656b1556b1456b1356b1256b1156b1056b0f56b0e56b0d66b,
        0x0c66b0b76b0a76b0986b0886b0796b06a6b05a6b04b6b03c6b02d6b01e6b00f6,
        0xb0006aff16afe36afd46afc56afb76afa86af996af8b6af7d6af6e6af606af52,
        0x6af446af356af276af196af0b6aefd6aef06aee26aed46aec66aeb96aeab6ae9,
        0xd6ae906ae836ae756ae686ae5b6ae4d6ae406ae336ae266ae196ae0c6adff6ad,
        0xf26ade56add96adcc6adbf6adb36ada66ad9a6ad8d6ad816ad756ad686ad5c6a,
        0xd506ad446ad386ad2c6ad206ad146ad086acfc6acf16ace56acd96acce6acc26,
        0xacb76acab6aca06ac956ac896ac7e6ac736ac686ac5d6ac526ac476ac3c6ac31,
        0x6ac276ac1c6ac116ac076abfc6abf16abe76abdd6abd26abc86abbe6abb36aba,
        0x96ab9f6ab956ab8b6ab816ab776ab6e6ab646ab5a6ab506ab476ab3d6ab346ab,
        0x2a6ab216ab176ab0e6ab056aafc6aaf36aae96aae06aad76aacf6aac66aabd6a,
        0xab46aaab6aaa36aa9a6aa926aa896aa816aa786aa706aa686aa5f6aa576aa4f6,
        0xaa476aa3f6aa376aa2f6aa276aa1f6aa186aa106aa086aa016a9f96a9f26a9ea,
        0x6a9e36a9dc6a9d46a9cd6a9c66a9bf6a9b86a9b16a9aa6a9a36a99c6a9956a98,
        0xf6a9886a9816a97b6a9746a96e6a9676a9616a95b6a9546a94e6a9486a9426a9,
        0x3c6a9366a9306a92a6a9246a91f6a9196a9136a90e6a9086a9036a8fd6a8f86a,
        0x8f36a8ed6a8e86a8e36a8de6a8d96a8d46a8cf6a8ca6a8c56a8c16a8bc6a8b76,
        0xa8b36a8ae6a8aa6a8a56a8a16a89d6a8986a8946a8906a88c6a8886a8846a880,
        0x6a87c6a8796a8756a8716a86d6a86a6a8666a8636a8606a85c6a8596a8566a85,
        0x36a84f6a84c6a8496a8476a8446a8416a83e6a83b6a8396a8366a8346a8316a8,
        0x2f6a82c6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fd773f2773db773b87738a773527730f772c177269772077719c77128770a,
        0xb7702576f9876f0376e6776dc576d1d76c6e76bbb76b0276a4676984768bf767,
        0xf77672c7665d7658d764ba763e57630f762377615e7608475fa975ece75df375,
        0xd1775c3b75b5f75a83759a8758cd757f375719756407556775490753b9752e37,
        0x520f7513b7506974f9774ec774df874d2a74c5e74b9374ac974a007493974873,
        0x747ae746eb7462974568744a9743eb7432e74273741b9741007404973f9373ed,
        0xe73e2b73d7973cc873c1973b6b73abe73a1273968738bf7381773770736ca736,
        0x2673583734e173440733a17330273265731c87312d7309372ffa72f6272ecc72,
        0xe3672da172d0d72c7b72be972b5872ac972a3a729ac7291f72893728087277e7,
        0x26f57266d725e67255f724da72455723d17234e722cc7224b721ca7214a720cc,
        0x7204d71fd071f5471ed871e5d71de271d6971cf071c7871c0171b8a71b1471a9,
        0xf71a2a719b671943718d17185f717ee7177d7170d7169e7162f715c171554714,
        0xe77147b7140f713a47133a712d071267711fe711967112e710c77106170ffb70,
        0xf9670f3170ecc70e6970e0570da370d4070cdf70c7d70c1d70bbc70b5d70afd7,
        0x0a9e70a40709e27098570928708cb7086f70814707b97075e70704706aa70650,
        0x705f77059f70547704ef7049870441703ea703947033e702e97029470240701e,
        0xc7019870144700f17009f7004d6fffb6ffa96ff586ff076feb76fe676fe176fd,
        0xc76fd786fd2a6fcdb6fc8d6fc406fbf26fba56fb586fb0c6fac06fa746fa296f,
        0x9de6f9936f9486f8fe6f8b46f86b6f8226f7d96f7906f7476f6ff6f6b86f6706,
        0xf6296f5e26f59b6f5556f50f6f4c96f4836f43e6f3f96f3b46f3706f32c6f2e8,
        0x6f2a46f2616f21e6f1db6f1986f1566f1146f0d26f0906f04f6f00e6efcd6ef8,
        0xc6ef4c6ef0c6eecc6ee8c6ee4c6ee0d6edce6ed8f6ed516ed136ecd56ec976ec,
        0x596ec1c6ebdf6eba26eb656eb286eaec6eab06ea746ea386e9fd6e9c26e9876e,
        0x94c6e9116e8d76e89d6e8626e8296e7ef6e7b66e77c6e7436e70b6e6d26e69a6,
        0xe6616e6296e5f16e5ba6e5826e54b6e5146e4dd6e4a66e4706e4396e4036e3cd,
        0x6e3976e3616e32c6e2f76e2c26e28d6e2586e2236e1ef6e1ba6e1866e1526e11,
        0xf6e0eb6e0b86e0846e0516e01e6dfec6dfb96df876df546df226def06debe6de,
        0x8d6de5b6de2a6ddf96ddc86dd976dd666dd366dd056dcd56dca56dc756dc456d,
        0xc156dbe66dbb76db876db586db296dafb6dacc6da9d6da6f6da416da136d9e56,
        0xd9b76d9896d95c6d92e6d9016d8d46d8a76d87a6d84e6d8216d7f56d7c86d79c,
        0x6d7706d7446d7186d6ed6d6c16d6966d66b6d63f6d6146d5ea6d5bf6d5946d56,
        0xa6d53f6d5156d4eb6d4c16d4976d46d6d4446d41a6d3f16d3c76d39e6d3756d3,
        0x4c6d3246d2fb6d2d26d2aa6d2826d2596d2316d2096d1e16d1ba6d1926d16a6d,
        0x1436d11c6d0f56d0cd6d0a66d0806d0596d0326d00c6cfe56cfbf6cf996cf736,
        0xcf4d6cf276cf016cedb6ceb66ce906ce6b6ce466ce216cdfc6cdd76cdb26cd8d,
        0x6cd696cd446cd206ccfb6ccd76ccb36cc8f6cc6b6cc476cc246cc006cbdc6cbb,
        0x96cb966cb726cb4f6cb2c6cb096cae76cac46caa16ca7f6ca5c6ca3a6ca186c9,
        0xf56c9d36c9b16c98f6c96e6c94c6c92a6c9096c8e76c8c66c8a56c8846c8636c,
        0x8426c8216c8006c7df6c7bf6c79e6c77e6c75d6c73d6c71d6c6fd6c6dd6c6bd6,
        0xc69d6c67e6c65e6c63e6c61f6c5ff6c5e06c5c16c5a26c5836c5646c5456c526,
        0x6c5076c4e96c4ca6c4ac6c48d6c46f6c4516c4336c4156c3f76c3d96c3bb6c39,
        0xd6c3806c3626c3456c3276c30a6c2ed6c2d06c2b36c2966c2796c25c6c23f6c2,
        0x226c2066c1e96c1cd6c1b06c1946c1786c15c6c1406c1246c1086c0ec6c0d06c,
        0x0b46c0996c07d6c0626c0466c02b6c0106bff56bfda6bfbf6bfa46bf896bf6e6,
        0xbf536bf396bf1e6bf046bee96becf6beb46be9a6be806be666be4c6be326be18,
        0x6bdfe6bde56bdcb6bdb16bd986bd7f6bd656bd4c6bd336bd1a6bd006bce76bcc,
        0xe6bcb66bc9d6bc846bc6b6bc536bc3a6bc226bc096bbf16bbd96bbc16bba96bb,
        0x906bb786bb616bb496bb316bb196bb026baea6bad26babb6baa46ba8c6ba756b,
        0xa5e6ba476ba306ba196ba026b9eb6b9d46b9bd6b9a76b9906b9796b9636b94d6,
        0xb9366b9206b90a6b8f46b8dd6b8c76b8b16b89c6b8866b8706b85a6b8456b82f,
        0x6b8196b8046b7ef6b7d96b7c46b7af6b79a6b7846b76f6b75a6b7466b7316b71,
        0xc6b7076b6f36b6de6b6c96b6b56b6a06b68c6b6786b6646b64f6b63b6b6276b6,
        0x136b5ff6b5eb6b5d86b5c46b5b06b59d6b5896b5756b5626b54f6b53b6b5286b,
        0x5156b5026b4ef6b4db6b4c86b4b66b4a36b4906b47d6b46a6b4586b4456b4336,
        0xb4206b40e6b3fc6b3e96b3d76b3c56b3b36b3a16b38f6b37d6b36b6b3596b347,
        0x6b3366b3246b3126b3016b2ef6b2de6b2cd6b2bb6b2aa6b2996b2886b2776b26,
        0x56b2556b2446b2336b2226b2116b2016b1f06b1df6b1cf6b1be6b1ae6b19e6b1,
        0x8d6b17d6b16d6b15d6b14d6b13d6b12d6b11d6b10d6b0fd6b0ed6b0de6b0ce6b,
        0x0be6b0af6b09f6b0906b0816b0716b0626b0536b0446b0356b0266b0176b0086,
        0xaff96afea6afdb6afcd6afbe6afaf6afa16af926af846af756af676af596af4b,
        0x6af3c6af2e6af206af126af046aef66aee96aedb6aecd6aebf6aeb26aea46ae9,
        0x76ae896ae7c6ae6e6ae616ae546ae476ae3a6ae2c6ae1f6ae126ae066adf96ad,
        0xec6addf6add26adc66adb96adac6ada06ad946ad876ad7b6ad6f6ad626ad566a,
        0xd4a6ad3e6ad326ad266ad1a6ad0e6ad026acf76aceb6acdf6acd46acc86acbd6,
        0xacb16aca66ac9a6ac8f6ac846ac796ac6e6ac626ac576ac4c6ac426ac376ac2c,
        0x6ac216ac166ac0c6ac016abf76abec6abe26abd76abcd6abc36abb96abae6aba,
        0x46ab9a6ab906ab866ab7c6ab726ab696ab5f6ab556ab4c6ab426ab386ab2f6ab,
        0x266ab1c6ab136ab0a6ab006aaf76aaee6aae56aadc6aad36aaca6aac16aab86a,
        0xab06aaa76aa9e6aa966aa8d6aa856aa7c6aa746aa6c6aa636aa5b6aa536aa4b6,
        0xaa436aa3b6aa336aa2b6aa236aa1c6aa146aa0c6aa056a9fd6a9f56a9ee6a9e7,
        0x6a9df6a9d86a9d16a9c96a9c26a9bb6a9b46a9ad6a9a66a99f6a9996a9926a98,
        0xb6a9856a97e6a9776a9716a96b6a9646a95e6a9586a9516a94b6a9456a93f6a9,
        0x396a9336a92d6a9276a9226a91c6a9166a9116a90b6a9066a9006a8fb6a8f56a,
        0x8f06a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c36a8be6a8ba6a8b56,
        0xa8b16a8ac6a8a86a8a36a89f6a89b6a8966a8926a88e6a88a6a8866a8826a87e,
        0x6a87a6a8776a8736a86f6a86c6a8686a8656a8616a85e6a85b6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a83f6a83d6a83a6a8376a8356a8326a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8086a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 189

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
        checkHeight grid (reachTick 138 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 189 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 189 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 189 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 189 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 189 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 189 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P189
