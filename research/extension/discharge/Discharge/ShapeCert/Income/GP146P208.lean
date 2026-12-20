import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfe37bf8e7bf027be437bd537bc3b7baf87b9977b8197b6827b4d67b31,
        0xe7b1597af8a7adb57abde7aa047a82c7a6557a4807a2b07a0e579f1f79d5d79b,
        0xa2799ee7984079699794f77935d791ca7903e78eb878d3978bbf78a4d788e178,
        0x77a7861a784bf7836a7821b780d177f8d77e4d77d1277bdd77aac77980778587,
        0x773577616774fc773e5772d3771c4770b976fb276eae76dae76cb176bb876ac2,
        0x769cf768df767f276709766227653e7645c7637e762a2761c9760f27601d75f4,
        0xb75e7c75dae75ce375c1b75b5475a8f759cd7590c7584e75792756d77561f755,
        0x68754b3754007534e7529e751f0751447509974ff074f4874ea274dfe74d5b74,
        0xcb974c1974b7a74adc74a40749a67490c74874747dd74748746b3746207458e7,
        0x44fd7446e743df74352742c57423a741b0741277409f7401873f9273f0d73e89,
        0x73e0673d8473d0273c8273c0373b8473b0773a8a73a0e7399373919738a07382,
        0x7737b073739736c37364d735d973565734f2734807340e7339e7332d732be732,
        0x4f731e173174731077309b7303072fc572f5b72ef272e8972e2172db972d5272,
        0xcec72c8672c2172bbc72b5872af572a9272a30729ce7296d7290c728ac7284c7,
        0x27ed7278e72730726d37267672619725bd7256172506724ac72451723f87239e,
        0x72346722ed722957223e721e7721907213a720e47208f7203a71fe671f9271f3,
        0xe71eeb71e9871e4671df471da271d5171d0071caf71c5f71c0f71bc071b7171b,
        0x2271ad471a8671a39719ec7199f7195271906718ba7186f71824717d97178e71,
        0x744716fa716b1716687161f715d67158e71546714fe714b77147071429713e37,
        0x139d7135771312712cc7128771243711fe711ba7117671133710f0710ad7106a,
        0x7102770fe570fa370f6270f2070edf70e9e70e5e70e1d70ddd70d9d70d5e70d1,
        0xe70cdf70ca070c6270c2370be570ba770b6a70b2c70aef70ab270a7570a39709,
        0xfd709c170985709497090e708d3708987085d70822707e8707ae707747073a70,
        0x701706c87068f706567061d705e5705ad705757053d70505704ce704977045f7,
        0x0429703f2703bc703857034f70319702e4702ae70279702447020f701da701a5,
        0x701717013d70108700d5700a17006d7003a700076ffd46ffa16ff6e6ff3c6ff0,
        0x96fed76fea56fe736fe426fe106fddf6fdae6fd7d6fd4c6fd1b6fceb6fcba6fc,
        0x8a6fc5a6fc2a6fbfa6fbcb6fb9b6fb6c6fb3d6fb0e6fadf6fab06fa826fa536f,
        0xa256f9f76f9c96f99b6f96d6f9406f9126f8e56f8b86f88b6f85e6f8326f8056,
        0xf7d96f7ac6f7806f7546f7286f6fd6f6d16f6a66f67a6f64f6f6246f5f96f5ce,
        0x6f5a46f5796f54f6f5256f4fa6f4d06f4a76f47d6f4536f42a6f4006f3d76f3a,
        0xe6f3856f35c6f3336f30b6f2e26f2ba6f2916f2696f2416f2196f1f16f1ca6f1,
        0xa26f17b6f1536f12c6f1056f0de6f0b76f0906f06a6f0436f01d6eff66efd06e,
        0xfaa6ef846ef5e6ef396ef136eeed6eec86eea36ee7d6ee586ee336ee0e6edea6,
        0xedc56eda06ed7c6ed576ed336ed0f6eceb6ecc76eca36ec7f6ec5c6ec386ec15,
        0x6ebf16ebce6ebab6eb886eb656eb426eb1f6eafd6eada6eab86ea956ea736ea5,
        0x16ea2f6ea0d6e9eb6e9c96e9a86e9866e9646e9436e9226e9006e8df6e8be6e8,
        0x9d6e87d6e85c6e83b6e81b6e7fa6e7da6e7b96e7996e7796e7596e7396e7196e,
        0x6f96e6da6e6ba6e69b6e67b6e65c6e63d6e61d6e5fe6e5df6e5c06e5a26e5836,
        0xe5646e5466e5276e5096e4eb6e4cc6e4ae6e4906e4726e4546e4366e4196e3fb,
        0x6e3de6e3c06e3a36e3856e3686e34b6e32e6e3116e2f46e2d76e2ba6e29e6e28,
        0x16e2646e2486e22c6e20f6e1f36e1d76e1bb6e19f6e1836e1676e14c6e1306e1,
        0x146e0f96e0dd6e0c26e0a76e08b6e0706e0556e03a6e01f6e0046dfea6dfcf6d,
        0xfb46df9a6df7f6df656df4a6df306df166defc6dee26dec86deae6de946de7a6,
        0xde616de476de2e6de146ddfb6dde16ddc86ddaf6dd966dd7d6dd646dd4b6dd32,
        0x6dd196dd006dce86dccf6dcb76dc9e6dc866dc6e6dc556dc3d6dc256dc0d6dbf,
        0x56dbdd6dbc56dbae6db966db7e6db676db4f6db386db206db096daf26dadb6da,
        0xc46daad6da966da7f6da686da516da3a6da246da0d6d9f76d9e06d9ca6d9b36d,
        0x99d6d9876d9716d95b6d9456d92f6d9196d9036d8ed6d8d86d8c26d8ac6d8976,
        0xd8816d86c6d8576d8416d82c6d8176d8026d7ed6d7d86d7c36d7ae6d7996d785,
        0x6d7706d75b6d7476d7326d71e6d70a6d6f56d6e16d6cd6d6b96d6a56d6916d67,
        0xd6d6696d6556d6416d62e6d61a6d6066d5f36d5df6d5cc6d5b96d5a56d5926d5,
        0x7f6d56c6d5596d5466d5336d5206d50d6d4fa6d4e86d4d56d4c26d4b06d49d6d,
        0x48b6d4796d4666d4546d4426d4306d41e6d40b6d3f96d3e86d3d66d3c46d3b26,
        0xd3a06d38f6d37d6d36c6d35a6d3496d3376d3266d3156d3046d2f36d2e16d2d0,
        0x6d2bf6d2ae6d29e6d28d6d27c6d26b6d25b6d24a6d23a6d2296d2196d2086d1f,
        0x86d1e86d1d76d1c76d1b76d1a76d1976d1876d1776d1676d1586d1486d1386d1,
        0x296d1196d10a6d0fa6d0eb6d0db6d0cc6d0bd6d0ae6d09e6d08f6d0806d0716d,
        0x0626d0546d0456d0366d0276d0196d00a6cffb6cfed6cfde6cfd06cfc26cfb36,
        0xcfa56cf976cf896cf7b6cf6d6cf5f6cf516cf436cf356cf276cf1a6cf0c6cefe,
        0x6cef16cee36ced66cec86cebb6ceae6cea06ce936ce866ce796ce6c6ce5f6ce5,
        0x26ce456ce386ce2b6ce1f6ce126ce056cdf96cdec6cde06cdd36cdc76cdba6cd,
        0xae6cda26cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd426cd366cd2a6cd1f6c,
        0xd136cd086ccfc6ccf16cce56ccda6ccce6ccc36ccb86ccad6cca26cc976cc8c6,
        0xcc816cc766cc6b6cc606cc556cc4b6cc406cc356cc2b6cc206cc166cc0b6cc01,
        0x6cbf76cbed6cbe26cbd86cbce6cbc46cbba6cbb06cba66cb9c6cb936cb896cb7,
        0xf6cb766cb6c6cb626cb596cb4f6cb466cb3d6cb336cb2a6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae26cad96cad16cac86cabf6cab76caae6caa66ca9d6c,
        0xa956ca8d6ca846ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca346,
        0xca2d6ca256ca1d6ca166ca0e6ca076c9ff6c9f86c9f16c9ea6c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9ab6c9a46c99d6c9976c9906c9896c9836c97,
        0xd6c9766c9706c96a6c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bd6c8b86c8b36c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c8706c86c6c8696c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8136c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bff27bfb97bf487bea27bdca7bcc67bb987ba467b8d67b74b7b5a97b3f77b23,
        0x87b06e7ae9c7acc67aaed7a9157a73d7a5677a3957a1c779fff79e3b79c7d79a,
        0xc5799147976a795c679428792917910278f7978df678c7a78b04789957882c78,
        0x6c87856b78413782c1781757802e77eeb77dae77c7677b4377a15778eb777c67,
        0x76a5775887746f7735b7724a7713d7703476f2f76e2d76d2f76c3476b3c76a48,
        0x76956768687677d76694765af764cc763ec7630f762357615c7608775fb475ee,
        0x375e1475d4875c7e75bb775af175a2e7596c758ad757ef757347567a755c3755,
        0x0d75459753a7752f6752477519a750ee7504474f9c74ef574e5074dac74d0974,
        0xc6874bc974b2b74a8e749f374959748c07482874792746fd74669745d7745457,
        0x44b574426743987430b7427f741f57416b740e37405b73fd573f4f73eca73e47,
        0x73dc473d4373cc273c4273bc373b4573ac873a4c739d173956738dc73863737e,
        0xb73774736fe73688736137359f7352c734b973447733d673365732f673287732,
        0x18731aa7313d730d17306572ffa72f9072f2672ebd72e5572ded72d8672d1f72,
        0xcb972c5372bef72b8a72b2772ac372a61729ff7299d7293c728dc7287c7281d7,
        0x27be7275f72701726a472647725eb7258f72534724d97247e72424723cb72372,
        0x72319722c17226972212721bb721657210f720ba720657201071fbc71f6871f1,
        0x471ec171e6f71e1c71dcb71d7971d2871cd771c8771c3771be871b9871b4a71a,
        0xfb71aad71a5f71a12719c5719787192c718e07189471849717fe717b37176971,
        0x71f716d57168c71643715fa715b27156a71522714db714947144d71406713c07,
        0x137a71334712ef712aa7126571220711dc711987115571111710ce7108b71049,
        0x7100670fc470f8370f4170f0070ebf70e7e70e3e70dfd70dbd70d7e70d3e70cf,
        0xf70cc070c8170c4370c0470bc670b8970b4b70b0e70ad170a9470a5770a1b709,
        0xdf709a3709677092b708f0708b57087a7084070805707cb70791707577071e70,
        0x6e4706ab706727063a70601705c9705917055970521704e9704b27047b704447,
        0x040d703d7703a07036a70334702fe702c9702937025e70229701f4701bf7018b,
        0x7015770122700ef700bb7008770054700206ffed6ffba6ff886ff556ff236fef,
        0x06febe6fe8c6fe5b6fe296fdf76fdc66fd956fd646fd336fd036fcd26fca26fc,
        0x726fc426fc126fbe26fbb36fb836fb546fb256faf66fac76fa996fa6a6fa3c6f,
        0xa0e6f9e06f9b26f9846f9576f9296f8fc6f8cf6f8a26f8756f8486f81b6f7ef6,
        0xf7c36f7966f76a6f73e6f7136f6e76f6bb6f6906f6656f63a6f60f6f5e46f5b9,
        0x6f58e6f5646f53a6f50f6f4e56f4bb6f4926f4686f43e6f4156f3ec6f3c26f39,
        0x96f3706f3486f31f6f2f66f2ce6f2a56f27d6f2556f22d6f2056f1de6f1b66f1,
        0x8e6f1676f1406f1196f0f16f0cb6f0a46f07d6f0566f0306f00a6efe36efbd6e,
        0xf976ef716ef4b6ef266ef006eedb6eeb56ee906ee6b6ee466ee216edfc6edd76,
        0xedb36ed8e6ed6a6ed456ed216ecfd6ecd96ecb56ec916ec6e6ec4a6ec266ec03,
        0x6ebe06ebbd6eb996eb766eb546eb316eb0e6eaeb6eac96eaa76ea846ea626ea4,
        0x06ea1e6e9fc6e9da6e9b86e9976e9756e9546e9326e9116e8f06e8cf6e8ae6e8,
        0x8d6e86c6e84b6e82b6e80a6e7ea6e7c96e7a96e7896e7696e7496e7296e7096e,
        0x6ea6e6ca6e6aa6e68b6e66c6e64c6e62d6e60e6e5ef6e5d06e5b16e5926e5746,
        0xe5556e5366e5186e4fa6e4db6e4bd6e49f6e4816e4636e4456e4286e40a6e3ec,
        0x6e3cf6e3b16e3946e3776e3596e33c6e31f6e3026e2e56e2c96e2ac6e28f6e27,
        0x36e2566e23a6e21e6e2016e1e56e1c96e1ad6e1916e1756e1596e13e6e1226e1,
        0x066e0eb6e0d06e0b46e0996e07e6e0636e0486e02d6e0126dff76dfdc6dfc26d,
        0xfa76df8c6df726df586df3d6df236df096deef6ded56debb6dea16de876de6e6,
        0xde546de3a6de216de076ddee6ddd56ddbb6dda26dd896dd706dd576dd3e6dd26,
        0x6dd0d6dcf46dcdc6dcc36dcab6dc926dc7a6dc626dc496dc316dc196dc016dbe,
        0x96dbd16dbba6dba26db8a6db736db5b6db446db2c6db156dafe6dae66dacf6da,
        0xb86daa16da8a6da736da5c6da466da2f6da186da026d9eb6d9d56d9bf6d9a86d,
        0x9926d97c6d9666d9506d93a6d9246d90e6d8f86d8e26d8cd6d8b76d8a26d88c6,
        0xd8776d8616d84c6d8376d8226d80c6d7f76d7e26d7ce6d7b96d7a46d78f6d77a,
        0x6d7666d7516d73d6d7286d7146d7006d6eb6d6d76d6c36d6af6d69b6d6876d67,
        0x36d65f6d64b6d6386d6246d6106d5fd6d5e96d5d66d5c26d5af6d59c6d5896d5,
        0x756d5626d54f6d53c6d5296d5176d5046d4f16d4de6d4cc6d4b96d4a76d4946d,
        0x4826d46f6d45d6d44b6d4396d4276d4146d4026d3f16d3df6d3cd6d3bb6d3a96,
        0xd3986d3866d3746d3636d3516d3406d32f6d31d6d30c6d2fb6d2ea6d2d96d2c8,
        0x6d2b76d2a66d2956d2846d2746d2636d2526d2426d2316d2216d2106d2006d1f,
        0x06d1e06d1cf6d1bf6d1af6d19f6d18f6d17f6d16f6d1606d1506d1406d1306d1,
        0x216d1116d1026d0f26d0e36d0d46d0c46d0b56d0a66d0976d0886d0796d06a6d,
        0x05b6d04c6d03d6d02f6d0206d0116d0036cff46cfe66cfd76cfc96cfbb6cfac6,
        0xcf9e6cf906cf826cf746cf666cf586cf4a6cf3c6cf2e6cf206cf136cf056cef7,
        0x6ceea6cedc6cecf6cec26ceb46cea76ce9a6ce8d6ce7f6ce726ce656ce586ce4,
        0xb6ce3f6ce326ce256ce186ce0c6cdff6cdf26cde66cdd96cdcd6cdc16cdb46cd,
        0xa86cd9c6cd906cd846cd786cd6c6cd606cd546cd486cd3c6cd306cd256cd196c,
        0xd0d6cd026ccf66cceb6ccdf6ccd46ccc96ccbe6ccb26cca76cc9c6cc916cc866,
        0xcc7b6cc706cc666cc5b6cc506cc456cc3b6cc306cc266cc1b6cc116cc066cbfc,
        0x6cbf26cbe76cbdd6cbd36cbc96cbbf6cbb56cbab6cba16cb986cb8e6cb846cb7,
        0xa6cb716cb676cb5e6cb546cb4b6cb416cb386cb2f6cb266cb1c6cb136cb0a6cb,
        0x016caf86caef6cae76cade6cad56cacc6cac46cabb6cab26caaa6caa26ca996c,
        0xa916ca886ca806ca786ca706ca686ca606ca586ca506ca486ca406ca386ca316,
        0xca296ca216ca1a6ca126ca0b6ca036c9fc6c9f46c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a76c9a16c99a6c9936c98d6c9866c9806c97,
        0x96c9736c96d6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9316c9,
        0x2b6c9256c9206c91a6c9146c90f6c90a6c9046c8ff6c8fa6c8f56c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d26c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a96c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8576c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 208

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
        checkHeight grid (reachTick 146 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 208 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 208 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 208 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 208 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 208 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 208 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 208 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P208
