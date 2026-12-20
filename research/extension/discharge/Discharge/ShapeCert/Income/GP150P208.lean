import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfed7bfb37bf547bed17be2c7bd697bc857bb8a7ba757b94b7b80e7b6c,
        0x27b5697b4037b2947b11f7afa37ae257aca37ab207a99c7a81a7a6987a5187a3,
        0x9a7a2207a0a879f3579dc479c5879af17998e7982e796d57957e7942d792e079,
        0x1987905478f1578dd978ca378b7178a4378919787f3786d1785b37849a783837,
        0x8271781627805777f5077e4c77d4b77c4d77b5377a5c77968778787778a7769f,
        0x775b6774d1773ee7730e77231771567707e76fa876ed576e0476d3576c6976b9,
        0xf76ad676a117694d7688b767cb7670e7665276598764e07642a76375762c3762,
        0x1276163760b57600975f5f75eb675e0f75d6975cc575c2375b8175ae175a4375,
        0x9a67590a75870757d775740756a97561475580754ed7545c753cb7533c752ae7,
        0x5221751957510b7508174ff974f7174eea74e6574de074d5d74cda74c5974bd8,
        0x74b5874ad974a5b749de74962748e77486c747f37477a747027468b746157459,
        0xf7452a744b674443743d17435f742ee7427e7420e7419f74131740c47405773f,
        0xeb73f7f73f1573eab73e4173dd873d7073d0873ca273c3b73bd573b7073b0c73,
        0xaa873a44739e17397f7391d738bc7385c737fb7379c7373d736de73680736237,
        0x35c6735697350d734b273457733fc733a273349732f0732977323f731e773190,
        0x73139730e37308d7303772fe272f8e72f3972ee672e9272e3f72ded72d9a72d4,
        0x972cf772ca672c5672c0572bb672b6672b1772ac872a7a72a2c729de72991729,
        0x44728f8728ab7286072814727c97277e72734726ea726a0726567260d725c472,
        0x57c72533724ec724a47245d72416723cf7238972343722fd722b7722727222d7,
        0x21e9721a5721617211d720d972096720537201171fce71f8c71f4b71f0971ec8,
        0x71e8771e4671e0671dc571d8571d4671d0671cc771c8871c4971c0b71bcd71b8,
        0xf71b5171b1371ad671a9971a5c71a20719e3719a77196b71930718f4718b9718,
        0x7e7184371809717cf717957175b71721716e8716ae716757163c71604715cb71,
        0x5937155b71523714ec714b47147d714467140f713d9713a27136c71336713007,
        0x12cb71295712607122b711f6711c17118d7115871124710f0710bc7108971055,
        0x7102270fef70fbc70f8970f5770f2470ef270ec070e8e70e5c70e2b70df970dc,
        0x870d9770d6670d3570d0570cd470ca470c7470c4470c1470be570bb570b8670b,
        0x5770b2870af970aca70a9b70a6d70a3f70a11709e3709b5709877095a7092c70,
        0x8ff708d2708a5708787084b7081f707f3707c67079a7076e7074270717706eb7,
        0x06c070694706697063e70613705e9705be70593705697053f70515704eb704c1,
        0x704977046e704447041b703f2703c9703a0703777034e70325702fd702d5702a,
        0xc702847025c702347020d701e5701be701967016f7014870121700fa700d3700,
        0xac700867005f70039700136ffed6ffc76ffa16ff7b6ff556ff306ff0a6fee56f,
        0xec06fe9a6fe756fe506fe2c6fe076fde26fdbe6fd996fd756fd516fd2d6fd096,
        0xfce56fcc16fc9e6fc7a6fc576fc336fc106fbed6fbca6fba76fb846fb616fb3f,
        0x6fb1c6fafa6fad76fab56fa936fa716fa4f6fa2d6fa0b6f9e96f9c86f9a66f98,
        0x56f9646f9426f9216f9006f8df6f8be6f89e6f87d6f85c6f83c6f81c6f7fb6f7,
        0xdb6f7bb6f79b6f77b6f75b6f73b6f71c6f6fc6f6dd6f6bd6f69e6f67f6f6606f,
        0x6416f6226f6036f5e46f5c56f5a76f5886f56a6f54b6f52d6f50f6f4f16f4d36,
        0xf4b56f4976f4796f45b6f43e6f4206f4036f3e56f3c86f3ab6f38e6f3716f354,
        0x6f3376f31a6f2fd6f2e16f2c46f2a76f28b6f26f6f2526f2366f21a6f1fe6f1e,
        0x26f1c66f1ab6f18f6f1736f1586f13c6f1216f1056f0ea6f0cf6f0b46f0996f0,
        0x7e6f0636f0486f02d6f0136eff86efdd6efc36efa96ef8e6ef746ef5a6ef406e,
        0xf266ef0c6eef26eed86eebe6eea56ee8b6ee726ee586ee3f6ee266ee0c6edf36,
        0xedda6edc16eda86ed8f6ed766ed5e6ed456ed2c6ed146ecfb6ece36ecca6ecb2,
        0x6ec9a6ec826ec6a6ec526ec3a6ec226ec0a6ebf26ebdb6ebc36ebac6eb946eb7,
        0xd6eb656eb4e6eb376eb206eb096eaf26eadb6eac46eaad6ea966ea7f6ea696ea,
        0x526ea3c6ea256ea0f6e9f96e9e26e9cc6e9b66e9a06e98a6e9746e95e6e9486e,
        0x9336e91d6e9076e8f26e8dc6e8c76e8b16e89c6e8876e8726e85c6e8476e8326,
        0xe81d6e8096e7f46e7df6e7ca6e7b66e7a16e78c6e7786e7646e74f6e73b6e727,
        0x6e7126e6fe6e6ea6e6d66e6c26e6ae6e69b6e6876e6736e65f6e64c6e6386e62,
        0x56e6116e5fe6e5eb6e5d86e5c46e5b16e59e6e58b6e5786e5656e5526e5406e5,
        0x2d6e51a6e5086e4f56e4e36e4d06e4be6e4ab6e4996e4876e4756e4636e4516e,
        0x43f6e42d6e41b6e4096e3f76e3e56e3d46e3c26e3b16e39f6e38e6e37c6e36b6,
        0xe35a6e3486e3376e3266e3156e3046e2f36e2e26e2d16e2c16e2b06e29f6e28e,
        0x6e27e6e26d6e25d6e24c6e23c6e22c6e21c6e20b6e1fb6e1eb6e1db6e1cb6e1b,
        0xb6e1ab6e19b6e18c6e17c6e16c6e15d6e14d6e13e6e12e6e11f6e10f6e1006e0,
        0xf16e0e26e0d26e0c36e0b46e0a56e0966e0876e0796e06a6e05b6e04c6e03e6e,
        0x02f6e0216e0126e0046dff56dfe76dfd96dfcb6dfbc6dfae6dfa06df926df846,
        0xdf766df696df5b6df4d6df3f6df326df246df166df096defb6deee6dee16ded3,
        0x6dec66deb96deac6de9f6de926de856de786de6b6de5e6de516de446de386de2,
        0xb6de1f6de126de066ddf96dded6dde06ddd46ddc86ddbc6ddaf6dda36dd976dd,
        0x8b6dd7f6dd746dd686dd5c6dd506dd446dd396dd2d6dd226dd166dd0b6dcff6d,
        0xcf46dce96dcdd6dcd26dcc76dcbc6dcb16dca66dc9b6dc906dc856dc7b6dc706,
        0xdc656dc5a6dc506dc456dc3b6dc306dc266dc1c6dc116dc076dbfd6dbf36dbe9,
        0x6dbde6dbd46dbcb6dbc16dbb76dbad6dba36db996db906db866db7d6db736db6,
        0xa6db606db576db4e6db446db3b6db326db296db206db176db0e6db056dafc6da,
        0xf36daea6dae26dad96dad06dac86dabf6dab76daae6daa66da9e6da956da8d6d,
        0xa856da7d6da756da6d6da656da5d6da556da4d6da456da3e6da366da2e6da276,
        0xda1f6da186da106da096da026d9fa6d9f36d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b46d9ae6d9a76d9a06d99a6d9936d98d6d9866d9806d97a6d97,
        0x36d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9376d9326d92c6d9,
        0x266d9216d91b6d9166d9116d90b6d9066d9016d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d46d8cf6d8ca6d8c66d8c16d8bc6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bff67bfd07bf847bf127be7e7bdca7bcf67bc077bafe7b9df7b8ab7b7667b61,
        0x47b4b47b3497b1d77b05f7aee27ad627abdf7aa5c7a8d97a7577a5d67a4577a2,
        0xdb7a16279fec79e7a79d0c79ba279a3d798dc7978079628794d4793857923a79,
        0x0f478fb378e7678d3d78c0878ad8789ac788857876178641785257840d782f97,
        0x81e9780dc77fd377ecd77dca77ccb77bcf77ad7779e1778ef77800777137762a,
        0x775437745f7737e7729f771c3770e97701376f3e76e6c76d9c76cce76c0376b3,
        0xa76a73769ae768eb7682b7676c766af765f47653b76484763cf7631b7626a761,
        0xba7610b7605f75fb375f0a75e6275dbc75d1775c7375bd275b3175a92759f475,
        0x958758bd758237578b756f47565e755ca75536754a47541375384752f5752677,
        0x51db75150750c67503d74fb474f2d74ea774e2274d9e74d1b74c9974c1874b98,
        0x74b1874a9a74a1d749a074924748a97482f747b67473e746c674650745da7456,
        0x5744f07447d7440a7439874326742b674246741d774168740fa7408d7402173f,
        0xb573f4a73edf73e7673e0d73da473d3c73cd573c6e73c0873ba373b3e73ada73,
        0xa7673a13739b07394e738ed7388c7382b737cc7376c7370e736af73652735f47,
        0x35987353b734e0734847342a733cf733767331c732c37326b73213731bc73164,
        0x7310e730b8730627300d72fb872f6372f0f72ebc72e6972e1672dc372d7172d2,
        0x072ccf72c7e72c2d72bdd72b8e72b3f72af072aa172a5372a05729b87296b729,
        0x1e728d2728857283a727ee727a3727597270f726c57267b72632725e9725a072,
        0x5577250f724c87248072439723f2723ac7236672320722da72295722507220b7,
        0x21c7721837213f720fb720b8720757203271ff071fad71f6b71f2a71ee871ea7,
        0x71e6671e2671de571da571d6571d2671ce771ca771c6971c2a71bec71bae71b7,
        0x071b3271af571ab871a7b71a3e71a02719c5719897194e71912718d77189c718,
        0x6171826717ec717b2717787173e71704716cb716927165971620715e8715af71,
        0x5777153f71508714d071499714627142b713f4713be71387713517131b712e57,
        0x12b07127b7124571210711dc711a7711737113e7110a710d6710a37106f7103c,
        0x7100870fd570fa370f7070f3d70f0b70ed970ea770e7570e4370e1270de170db,
        0x070d7f70d4e70d1d70cec70cbc70c8c70c5c70c2c70bfc70bcd70b9d70b6e70b,
        0x3f70b1070ae170ab370a8470a5670a28709fa709cc7099e70970709437091670,
        0x8e8708bb7088f708627083570809707dc707b070784707587072d70701706d57,
        0x06aa7067f7065470629705fe705d3705a97057e705547052a70500704d6704ac,
        0x70482704597043070406703dd703b47038b703627033a70311702e9702c17029,
        0x8702707024870221701f9701d1701aa701837015b701347010d700e6700c0700,
        0x99700727004c70026700006ffda6ffb46ff8e6ff686ff426ff1d6fef76fed26f,
        0xead6fe886fe636fe3e6fe196fdf56fdd06fdac6fd876fd636fd3f6fd1b6fcf76,
        0xfcd36fcaf6fc8c6fc686fc456fc226fbfe6fbdb6fbb86fb956fb736fb506fb2d,
        0x6fb0b6fae86fac66faa46fa826fa606fa3e6fa1c6f9fa6f9d96f9b76f9966f97,
        0x46f9536f9326f9116f8f06f8cf6f8ae6f88d6f86d6f84c6f82c6f80b6f7eb6f7,
        0xcb6f7ab6f78b6f76b6f74b6f72c6f70c6f6ec6f6cd6f6ae6f68e6f66f6f6506f,
        0x6316f6126f5f36f5d56f5b66f5976f5796f55a6f53c6f51e6f5006f4e26f4c46,
        0xf4a66f4886f46a6f44d6f42f6f4116f3f46f3d76f3b96f39c6f37f6f3626f345,
        0x6f3286f30c6f2ef6f2d26f2b66f2996f27d6f2616f2446f2286f20c6f1f06f1d,
        0x46f1b86f19d6f1816f1656f14a6f12e6f1136f0f86f0dc6f0c16f0a66f08b6f0,
        0x706f0556f03b6f0206f0056efeb6efd06efb66ef9b6ef816ef676ef4d6ef336e,
        0xf196eeff6eee56eecb6eeb26ee986ee7e6ee656ee4c6ee326ee196ee006ede76,
        0xedce6edb56ed9c6ed836ed6a6ed516ed396ed206ed076ecef6ecd76ecbe6eca6,
        0x6ec8e6ec766ec5e6ec466ec2e6ec166ebfe6ebe76ebcf6ebb76eba06eb886eb7,
        0x16eb5a6eb426eb2b6eb146eafd6eae66eacf6eab86eaa26ea8b6ea746ea5e6ea,
        0x476ea316ea1a6ea046e9ed6e9d76e9c16e9ab6e9956e97f6e9696e9536e93d6e,
        0x9286e9126e8fc6e8e76e8d16e8bc6e8a76e8916e87c6e8676e8526e83d6e8286,
        0xe8136e7fe6e7e96e7d56e7c06e7ab6e7976e7826e76e6e7596e7456e7316e71d,
        0x6e7086e6f46e6e06e6cc6e6b86e6a56e6916e67d6e6696e6566e6426e62f6e61,
        0xb6e6086e5f46e5e16e5ce6e5bb6e5a86e5956e5826e56f6e55c6e5496e5366e5,
        0x246e5116e4fe6e4ec6e4d96e4c76e4b56e4a26e4906e47e6e46c6e45a6e4486e,
        0x4366e4246e4126e4006e3ee6e3dd6e3cb6e3b96e3a86e3966e3856e3746e3626,
        0xe3516e3406e32f6e31e6e30d6e2fc6e2eb6e2da6e2c96e2b86e2a76e2976e286,
        0x6e2766e2656e2556e2446e2346e2246e2136e2036e1f36e1e36e1d36e1c36e1b,
        0x36e1a36e1946e1846e1746e1646e1556e1456e1366e1266e1176e1086e0f86e0,
        0xe96e0da6e0cb6e0bc6e0ad6e09e6e08f6e0806e0716e0626e0546e0456e0366e,
        0x0286e0196e00b6dffd6dfee6dfe06dfd26dfc46dfb56dfa76df996df8b6df7d6,
        0xdf6f6df626df546df466df386df2b6df1d6df106df026def56dee76deda6decd,
        0x6dec06deb26dea56de986de8b6de7e6de716de646de586de4b6de3e6de316de2,
        0x56de186de0c6ddff6ddf36dde76ddda6ddce6ddc26ddb66dda96dd9d6dd916dd,
        0x856dd796dd6e6dd626dd566dd4a6dd3f6dd336dd276dd1c6dd106dd056dcfa6d,
        0xcee6dce36dcd86dccd6dcc26dcb76dcab6dca16dc966dc8b6dc806dc756dc6a6,
        0xdc606dc556dc4b6dc406dc366dc2b6dc216dc166dc0c6dc026dbf86dbee6dbe4,
        0x6dbd96dbcf6dbc66dbbc6dbb26dba86db9e6db956db8b6db816db786db6e6db6,
        0x56db5c6db526db496db406db376db2d6db246db1b6db126db096db006daf86da,
        0xef6dae66dadd6dad56dacc6dac46dabb6dab36daaa6daa26da9a6da916da896d,
        0xa816da796da716da696da616da596da516da496da426da3a6da326da2b6da236,
        0xda1c6da146da0d6da056d9fe6d9f76d9f06d9e86d9e16d9da6d9d36d9cc6d9c5,
        0x6d9bf6d9b86d9b16d9aa6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93a6d9356d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 208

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
        checkHeight grid (reachTick 150 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 208 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 208 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 208 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 208 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P208
