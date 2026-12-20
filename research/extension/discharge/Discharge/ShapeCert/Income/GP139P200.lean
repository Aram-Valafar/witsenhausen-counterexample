import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fec79fb079f4d79ec479e1879d4d79c6079b5a79a3a79904797b97966,
        0x0794f879384792057908178ef678d6878bd678a42788ae7871c7858b783fa782,
        0x6c780e377f5b77dd877c5877add77966777f4776867751e773b877259770fe76,
        0xfa776e5676d0976bc076a7c7693d76802766cb765987646a7633f76219760f77,
        0x5fd875ebe75da775c9475b8475a787596f7586a75768756697556d754757537f,
        0x7528c7519d750b074fc674ede74df974d1774c3874b5b74a80749a8748d2747f,
        0xe7472d7465e74591744c6743fe7433774273741b0740ef7403073f7373eb873d,
        0xff73d4873c9273bde73b2b73a7a739cb7391e73872737c77371e73677735d173,
        0x52c73489733e773347732a87320a7316e730d37303972fa072f0972e7272ddd7,
        0x2d4a72cb772c2572b9572b0572a77729ea7295e728d372848727bf72737726b0,
        0x7262a725a5725207249d7241b7239972319722997221a7219c7211f720a27202,
        0x771fac71f3271eb971e4171dc971d5371cdd71c6771bf371b7f71b0c71a9971a,
        0x28719b771947718d771868717fa7178c7171f716b371647715dc715727150871,
        0x49e71436713ce71366712ff7129971233711ce7116a71106710a27103f70fdd7,
        0x0f7b70f1970eb970e5870df870d9970d3a70cdc70c7e70c2170bc470b6770b0b,
        0x70ab070a55709fa709a070946708ed708947083c707e47078d70736706df7068,
        0x970633705de7058970534704e07048c70439703e67039370341702ef7029d702,
        0x4c701fb701ab7015b7010b700bc7006d7001e6ffd06ff826ff356fee86fe9b6f,
        0xe4e6fe026fdb66fd6a6fd1f6fcd46fc8a6fc3f6fbf56fbac6fb626fb196fad16,
        0xfa886fa406f9f86f9b16f96a6f9236f8dc6f8966f8506f80a6f7c46f77f6f73a,
        0x6f6f56f6b16f66d6f6296f5e56f5a26f55f6f51c6f4da6f4976f4556f4136f3d,
        0x26f3916f3506f30f6f2ce6f28e6f24e6f20e6f1cf6f18f6f1506f1126f0d36f0,
        0x956f0566f0196efdb6ef9d6ef606ef236eee66eeaa6ee6e6ee316edf66edba6e,
        0xd7e6ed436ed086eccd6ec936ec586ec1e6ebe46ebaa6eb716eb376eafe6eac56,
        0xea8c6ea546ea1b6e9e36e9ab6e9736e93c6e9046e8cd6e8966e85f6e8296e7f2,
        0x6e7bc6e7866e7506e71a6e6e46e6af6e67a6e6456e6106e5db6e5a76e5726e53,
        0xe6e50a6e4d66e4a36e46f6e43c6e4096e3d66e3a36e3706e33e6e30c6e2d96e2,
        0xa76e2766e2446e2126e1e16e1b06e17f6e14e6e11d6e0ed6e0bc6e08c6e05c6e,
        0x02c6dffc6dfcc6df9d6df6d6df3e6df0f6dee06deb16de836de546de266ddf86,
        0xddca6dd9c6dd6e6dd406dd136dce66dcb86dc8b6dc5e6dc326dc056dbd86dbac,
        0x6db806db546db286dafc6dad06daa46da796da4e6da226d9f76d9cc6d9a26d97,
        0x76d94c6d9226d8f86d8cd6d8a36d8796d8506d8266d7fc6d7d36d7aa6d7806d7,
        0x576d72e6d7056d6dd6d6b46d68c6d6636d63b6d6136d5eb6d5c36d59b6d5746d,
        0x54c6d5256d4fd6d4d66d4af6d4886d4616d43a6d4146d3ed6d3c76d3a06d37a6,
        0xd3546d32e6d3086d2e26d2bd6d2976d2726d24c6d2276d2026d1dd6d1b86d193,
        0x6d16e6d14a6d1256d1016d0dd6d0b86d0946d0706d04c6d0296d0056cfe16cfb,
        0xe6cf9a6cf776cf546cf316cf0e6ceeb6cec86cea56ce836ce606ce3e6ce1b6cd,
        0xf96cdd76cdb56cd936cd716cd4f6cd2e6cd0c6cceb6ccc96cca86cc876cc666c,
        0xc456cc246cc036cbe26cbc16cba16cb806cb606cb406cb1f6caff6cadf6cabf6,
        0xca9f6ca806ca606ca406ca216ca016c9e26c9c36c9a46c9846c9656c9476c928,
        0x6c9096c8ea6c8cc6c8ad6c88f6c8706c8526c8346c8166c7f86c7da6c7bc6c79,
        0xe6c7816c7636c7466c7286c70b6c6ee6c6d06c6b36c6966c6796c65d6c6406c6,
        0x236c6066c5ea6c5cd6c5b16c5956c5786c55c6c5406c5246c5086c4ec6c4d16c,
        0x4b56c4996c47e6c4626c4476c42b6c4106c3f56c3da6c3bf6c3a46c3896c36e6,
        0xc3536c3396c31e6c3046c2e96c2cf6c2b56c29a6c2806c2666c24c6c2326c218,
        0x6c1fe6c1e56c1cb6c1b26c1986c17f6c1656c14c6c1336c11a6c1006c0e76c0c,
        0xe6c0b66c09d6c0846c06b6c0536c03a6c0226c0096bff16bfd96bfc16bfa86bf,
        0x906bf786bf606bf496bf316bf196bf016beea6bed26bebb6bea36be8c6be756b,
        0xe5e6be476be306be196be026bdeb6bdd46bdbd6bda76bd906bd796bd636bd4c6,
        0xbd366bd206bd0a6bcf36bcdd6bcc76bcb16bc9c6bc866bc706bc5a6bc456bc2f,
        0x6bc196bc046bbef6bbd96bbc46bbaf6bb9a6bb856bb706bb5b6bb466bb316bb1,
        0xc6bb076baf36bade6baca6bab56baa16ba8c6ba786ba646ba506ba3c6ba276ba,
        0x146ba006b9ec6b9d86b9c46b9b06b99d6b9896b9766b9626b94f6b93c6b9286b,
        0x9156b9026b8ef6b8dc6b8c96b8b66b8a36b8906b87e6b86b6b8586b8466b8336,
        0xb8216b80e6b7fc6b7ea6b7d86b7c56b7b36b7a16b78f6b77d6b76c6b75a6b748,
        0x6b7366b7256b7136b7016b6f06b6df6b6cd6b6bc6b6ab6b69a6b6886b6776b66,
        0x66b6556b6446b6346b6236b6126b6016b5f16b5e06b5d06b5bf6b5af6b59f6b5,
        0x8e6b57e6b56e6b55e6b54e6b53e6b52e6b51e6b50e6b4fe6b4ee6b4df6b4cf6b,
        0x4c06b4b06b4a16b4916b4826b4726b4636b4546b4456b4366b4276b4186b4096,
        0xb3fa6b3eb6b3dd6b3ce6b3bf6b3b16b3a26b3946b3856b3776b3696b35a6b34c,
        0x6b33e6b3306b3226b3146b3066b2f86b2ea6b2dc6b2cf6b2c16b2b36b2a66b29,
        0x86b28b6b27d6b2706b2636b2566b2486b23b6b22e6b2216b2146b2076b1fa6b1,
        0xee6b1e16b1d46b1c76b1bb6b1ae6b1a26b1956b1896b17d6b1706b1646b1586b,
        0x14c6b1406b1346b1286b11c6b1106b1046b0f86b0ed6b0e16b0d56b0ca6b0be6,
        0xb0b36b0a86b09c6b0916b0866b07b6b0706b0646b0596b04e6b0446b0396b02e,
        0x6b0236b0186b00e6b0036aff96afee6afe46afd96afcf6afc56afbb6afb06afa,
        0x66af9c6af926af886af7e6af756af6b6af616af576af4e6af446af3b6af316af,
        0x286af1e6af156af0c6af026aef96aef06aee76aede6aed56aecc6aec36aebb6a,
        0xeb26aea96aea16ae986ae8f6ae876ae7f6ae766ae6e6ae666ae5d6ae556ae4d6,
        0xae456ae3d6ae356ae2d6ae256ae1e6ae166ae0e6ae076adff6adf86adf06ade9,
        0x6ade16adda6add36adcc6adc46adbd6adb66adaf6ada86ada26ad9b6ad946ad8,
        0xd6ad876ad806ad796ad736ad6d6ad666ad606ad5a6ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad246ad1e6ad186ad126ad0d6ad076ad026acfd6acf76a,
        0xcf26aced6ace76ace26acdd6acd86acd36acce6acca6acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca06ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff679fce79f7e79f0879e6e79db279cd679bdc79ac97999e7985d7970b795a,
        0xa7943c792c27914178fb978e2c78c9c78b0978976787e378651784c078331781,
        0xa57801d77e9777d1677b9877a1f778ab7773b775d07746977307771aa7705176,
        0xefd76dae76c6376b1c769db7689e767657663076500763d4762ab76187760677,
        0x5f4a75e3175d1c75c0b75afd759f3758ec757e8756e8755ea754f0753f975305,
        0x75214751267503a74f5174e6b74d8874ca774bc974aed74a137493c748687479,
        0x5746c5745f77452b744617439a742d4742117414f7408f73fd173f1573e5b73d,
        0xa373cec73c3773b8473ad273a2273974738c77381c73773736ca736247357e73,
        0x4da7343873397732f773259731bc731207308572fec72f5472ebd72e2872d937,
        0x2d0072c6e72bdd72b4d72abe72a30729a4729187288d728047277b726f37266d,
        0x725e772562724df7245c723da72359722d972259721db7215d720e07206571fe,
        0x971f6f71ef671e7d71e0571d8e71d1771ca271c2d71bb971b4571ad371a61719,
        0xef7197f7190f7189f71831717c371755716e97167d71611715a77153c714d371,
        0x46a714027139a71333712cc71266712017119c71138710d4710717100e70fac7,
        0x0f4a70ee970e8870e2870dc970d6970d0b70cad70c4f70bf270b9570b3970add,
        0x70a8270a27709cd709737091a708c17086870810707b8707617070a706b47065,
        0xe70608705b37055e7050a704b6704627040f703bc7036a70318702c670275702,
        0x24701d37018370133700e470094700466fff76ffa96ff5b6ff0e6fec16fe746f,
        0xe286fddc6fd906fd456fcfa6fcaf6fc646fc1a6fbd16fb876fb3e6faf56faac6,
        0xfa646fa1c6f9d46f98d6f9466f8ff6f8b96f8726f82d6f7e76f7a26f75c6f718,
        0x6f6d36f68f6f64b6f6076f5c46f5806f53d6f4fb6f4b86f4766f4346f3f36f3b,
        0x16f3706f32f6f2ef6f2ae6f26e6f22e6f1ef6f1af6f1706f1316f0f26f0b46f0,
        0x766f0376effa6efbc6ef7f6ef426ef056eec86ee8c6ee4f6ee136edd86ed9c6e,
        0xd616ed266eceb6ecb06ec756ec3b6ec016ebc76eb8d6eb546eb1b6eae26eaa96,
        0xea706ea386e9ff6e9c76e98f6e9586e9206e8e96e8b26e87b6e8446e80d6e7d7,
        0x6e7a16e76b6e7356e6ff6e6ca6e6946e65f6e62a6e5f56e5c16e58c6e5586e52,
        0x46e4f06e4bc6e4896e4566e4226e3ef6e3bc6e38a6e3576e3256e2f26e2c06e2,
        0x8e6e25d6e22b6e1fa6e1c86e1976e1666e1356e1056e0d46e0a46e0746e0446e,
        0x0146dfe46dfb56df856df566df276def86dec96de9a6de6c6de3d6de0f6dde16,
        0xddb36dd856dd576dd2a6dcfc6dccf6dca26dc756dc486dc1b6dbef6dbc26db96,
        0x6db6a6db3e6db126dae66daba6da8f6da636da386da0d6d9e26d9b76d98c6d96,
        0x26d9376d90d6d8e36d8b86d88e6d8656d83b6d8116d7e86d7be6d7956d76c6d7,
        0x436d71a6d6f16d6c86d6a06d6776d64f6d6276d5ff6d5d76d5af6d5876d5606d,
        0x5386d5116d4ea6d4c26d49b6d4746d44e6d4276d4006d3da6d3b46d38d6d3676,
        0xd3416d31b6d2f56d2d06d2aa6d2846d25f6d23a6d2156d1ef6d1ca6d1a66d181,
        0x6d15c6d1386d1136d0ef6d0ca6d0a66d0826d05e6d03a6d0176cff36cfcf6cfa,
        0xc6cf896cf656cf426cf1f6cefc6ced96ceb76ce946ce716ce4f6ce2c6ce0a6cd,
        0xe86cdc66cda46cd826cd606cd3e6cd1d6ccfb6ccda6ccb96cc976cc766cc556c,
        0xc346cc136cbf26cbd26cbb16cb906cb706cb506cb2f6cb0f6caef6cacf6caaf6,
        0xca8f6ca706ca506ca316ca116c9f26c9d26c9b36c9946c9756c9566c9376c918,
        0x6c8fa6c8db6c8bc6c89e6c8806c8616c8436c8256c8076c7e96c7cb6c7ad6c79,
        0x06c7726c7546c7376c71a6c6fc6c6df6c6c26c6a56c6886c66b6c64e6c6316c6,
        0x156c5f86c5dc6c5bf6c5a36c5866c56a6c54e6c5326c5166c4fa6c4de6c4c36c,
        0x4a76c48b6c4706c4546c4396c41e6c4036c3e76c3cc6c3b16c3966c37c6c3616,
        0xc3466c32b6c3116c2f66c2dc6c2c26c2a76c28d6c2736c2596c23f6c2256c20b,
        0x6c1f26c1d86c1be6c1a56c18b6c1726c1596c13f6c1266c10d6c0f46c0db6c0c,
        0x26c0a96c0906c0786c05f6c0466c02e6c0166bffd6bfe56bfcd6bfb46bf9c6bf,
        0x846bf6c6bf556bf3d6bf256bf0d6bef66bede6bec76beaf6be986be816be696b,
        0xe526be3b6be246be0d6bdf66bddf6bdc96bdb26bd9b6bd856bd6e6bd586bd416,
        0xbd2b6bd156bcff6bce86bcd26bcbc6bca66bc916bc7b6bc656bc4f6bc3a6bc24,
        0x6bc0f6bbf96bbe46bbcf6bbb96bba46bb8f6bb7a6bb656bb506bb3b6bb266bb1,
        0x26bafd6bae86bad46babf6baab6ba966ba826ba6e6ba5a6ba466ba326ba1e6ba,
        0x0a6b9f66b9e26b9ce6b9ba6b9a76b9936b9806b96c6b9596b9456b9326b91f6b,
        0x90c6b8f86b8e56b8d26b8bf6b8ad6b89a6b8876b8746b8626b84f6b83c6b82a6,
        0xb8186b8056b7f36b7e16b7cf6b7bc6b7aa6b7986b7866b7746b7636b7516b73f,
        0x6b72d6b71c6b70a6b6f96b6e76b6d66b6c56b6b36b6a26b6916b6806b66f6b65,
        0xe6b64d6b63c6b62b6b61a6b60a6b5f96b5e86b5d86b5c76b5b76b5a76b5966b5,
        0x866b5766b5666b5566b5466b5366b5266b5166b5066b4f66b4e76b4d76b4c76b,
        0x4b86b4a86b4996b4896b47a6b46b6b45c6b44c6b43d6b42e6b41f6b4106b4026,
        0xb3f36b3e46b3d56b3c76b3b86b3a96b39b6b38c6b37e6b3706b3616b3536b345,
        0x6b3376b3296b31b6b30d6b2ff6b2f16b2e36b2d56b2c86b2ba6b2ad6b29f6b29,
        0x26b2846b2776b2696b25c6b24f6b2426b2356b2286b21b6b20e6b2016b1f46b1,
        0xe76b1da6b1ce6b1c16b1b56b1a86b19c6b18f6b1836b1766b16a6b15e6b1526b,
        0x1466b13a6b12e6b1226b1166b10a6b0fe6b0f36b0e76b0db6b0d06b0c46b0b96,
        0xb0ad6b0a26b0976b08b6b0806b0756b06a6b05f6b0546b0496b03e6b0336b029,
        0x6b01e6b0136b0096affe6aff36afe96afdf6afd46afca6afc06afb66afab6afa,
        0x16af976af8d6af836af796af706af666af5c6af526af496af3f6af366af2c6af,
        0x236af1a6af106af076aefe6aef56aeec6aee36aeda6aed16aec86aebf6aeb66a,
        0xeae6aea56ae9c6ae946ae8b6ae836ae7a6ae726ae6a6ae616ae596ae516ae496,
        0xae416ae396ae316ae296ae226ae1a6ae126ae0a6ae036adfb6adf46adec6ade5,
        0x6adde6add66adcf6adc86adc16adba6adb36adac6ada56ad9e6ad976ad916ad8,
        0xa6ad836ad7d6ad766ad706ad696ad636ad5d6ad566ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbe6acb96acb46,
        0xacb06acab6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 200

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
        checkHeight grid (reachTick 139 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 200 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 200 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 200 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 200 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 200 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 200 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P200
