import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787f9787e6787c5787987875d78718786c578668785ff7858b7850d7848,
        0x6783f57835c782ba7821078160780a977fec77f2977e6177d9577cc477bef77b,
        0x1777a3d7795f7787f7779d776ba775d5774f077409773227723a771527706b76,
        0xf8376e9c76db576cce76be876b0476a207693c7685a7677976699765bb764dd7,
        0x6401763277624d761757609f75fca75ef775e2575d5475c8575bb875aec75a22,
        0x7595975892757cc757087564575584754c475406753497528e751d57511c7506,
        0x674fb074efc74e4a74d9974ce974c3b74b8e74ae274a387498f748e774841747,
        0x9c746f874656745b47451474475743d77433b742a0742057416c740d47403e73,
        0xfa873f1373e8073ded73d5c73ccb73c3c73bae73b2073a9473a097397e738f57,
        0x386c737e47375e736d873653735cf7354c734ca73449733c873348732ca7324c,
        0x731ce73152730d67305c72fe272f6872ef072e7872e0172d8b72d1572ca072c2,
        0xc72bb972b4672ad472a63729f27298272913728a472836727c97275c726f0726,
        0x8472619725af72545724dc724737240c723a47233d722d7722717220c721a872,
        0x144720e07207d7201b71fb971f5771ef771e9671e3671dd771d7871d1a71cbc7,
        0x1c5e71c0171ba571b4971aed71a9271a38719dd719847192a718d17187971821,
        0x717c9717727171c716c57166f7161a715c5715707151c714c87147471421713c,
        0xf7137c7132a712d97128771237711e67119671146710f7710a8710597100b70f,
        0xbd70f6f70f2270ed570e8870e3c70df070da470d5970d0e70cc370c7970c2f70,
        0xbe570b9c70b5270b0a70ac170a7970a31709e9709a27095b70914708ce708887,
        0x0842707fc707b7707727072d706e9706a5706617061d705da705977055470511,
        0x704cf7048d7044b70409703c8703877034670306702c5702857024670206701c,
        0x770188701497010a700cc7008e70050700126ffd46ff976ff5a6ff1d6fee16fe,
        0xa56fe686fe2d6fdf16fdb56fd7a6fd3f6fd046fcca6fc8f6fc556fc1b6fbe16f,
        0xba86fb6e6fb356fafc6fac36fa8b6fa526fa1a6f9e26f9aa6f9736f93b6f9046,
        0xf8cd6f8966f8606f8296f7f36f7bd6f7876f7516f71c6f6e66f6b16f67c6f647,
        0x6f6136f5de6f5aa6f5766f5426f50e6f4db6f4a76f4746f4416f40e6f3db6f3a,
        0x96f3766f3446f3126f2e06f2ae6f27c6f24b6f21a6f1e86f1b86f1876f1566f1,
        0x266f0f56f0c56f0956f0656f0356f0066efd66efa76ef786ef496ef1a6eeeb6e,
        0xebd6ee8e6ee606ee326ee046edd66eda86ed7b6ed4d6ed206ecf36ecc66ec996,
        0xec6c6ec406ec136ebe76ebbb6eb8f6eb636eb376eb0c6eae06eab56ea896ea5e,
        0x6ea336ea086e9de6e9b36e9896e95e6e9346e90a6e8e06e8b66e88c6e8636e83,
        0x96e8106e7e76e7be6e7956e76c6e7436e71a6e6f26e6ca6e6a16e6796e6516e6,
        0x296e6016e5da6e5b26e58b6e5636e53c6e5156e4ee6e4c76e4a06e47a6e4536e,
        0x42d6e4066e3e06e3ba6e3946e36e6e3486e3236e2fd6e2d86e2b26e28d6e2686,
        0xe2436e21e6e1f96e1d46e1b06e18b6e1676e1426e11e6e0fa6e0d66e0b26e08e,
        0x6e06b6e0476e0246e0006dfdd6dfba6df976df746df516df2e6df0b6dee86dec,
        0x66dea36de816de5f6de3d6de1b6ddf96ddd76ddb56dd946dd726dd506dd2f6dd,
        0x0e6dced6dccb6dcaa6dc8a6dc696dc486dc276dc076dbe66dbc66dba66db856d,
        0xb656db456db256db056dae66dac66daa66da876da676da486da296da0a6d9eb6,
        0xd9cc6d9ad6d98e6d96f6d9506d9326d9136d8f56d8d76d8b86d89a6d87c6d85e,
        0x6d8406d8226d8056d7e76d7c96d7ac6d78f6d7716d7546d7376d71a6d6fd6d6e,
        0x06d6c36d6a66d6896d66d6d6506d6346d6176d5fb6d5df6d5c36d5a66d58a6d5,
        0x6e6d5536d5376d51b6d5006d4e46d4c86d4ad6d4926d4776d45b6d4406d4256d,
        0x40a6d3ef6d3d56d3ba6d39f6d3856d36a6d3506d3356d31b6d3016d2e76d2cc6,
        0xd2b26d2986d27f6d2656d24b6d2316d2186d1fe6d1e56d1cc6d1b26d1996d180,
        0x6d1676d14e6d1356d11c6d1036d0ea6d0d26d0b96d0a06d0886d0706d0576d03,
        0xf6d0276d00f6cff66cfde6cfc76cfaf6cf976cf7f6cf676cf506cf386cf216cf,
        0x096cef26cedb6cec46ceac6ce956ce7e6ce676ce506ce3a6ce236ce0c6cdf66c,
        0xddf6cdc86cdb26cd9c6cd856cd6f6cd596cd436cd2d6cd176cd016cceb6ccd56,
        0xccbf6ccaa6cc946cc7f6cc696cc546cc3e6cc296cc146cbff6cbe96cbd46cbbf,
        0x6cbaa6cb966cb816cb6c6cb576cb436cb2e6cb196cb056caf16cadc6cac86cab,
        0x46caa06ca8c6ca786ca646ca506ca3c6ca286ca146ca016c9ed6c9d96c9c66c9,
        0xb26c99f6c98c6c9786c9656c9526c93f6c92c6c9196c9066c8f36c8e06c8ce6c,
        0x8bb6c8a86c8966c8836c8716c85e6c84c6c83a6c8276c8156c8036c7f16c7df6,
        0xc7cd6c7bb6c7a96c7986c7866c7746c7636c7516c7406c72e6c71d6c70b6c6fa,
        0x6c6e96c6d86c6c76c6b66c6a56c6946c6836c6726c6616c6506c6406c62f6c61,
        0xf6c60e6c5fe6c5ed6c5dd6c5cd6c5bc6c5ac6c59c6c58c6c57c6c56c6c55c6c5,
        0x4c6c53c6c52d6c51d6c50d6c4fe6c4ee6c4df6c4cf6c4c06c4b16c4a16c4926c,
        0x4836c4746c4656c4566c4476c4386c4296c41b6c40c6c3fd6c3ef6c3e06c3d16,
        0xc3c36c3b56c3a66c3986c38a6c37c6c36d6c35f6c3516c3436c3356c3276c31a,
        0x6c30c6c2fe6c2f16c2e36c2d56c2c86c2ba6c2ad6c2a06c2926c2856c2786c26,
        0xb6c25e6c2516c2446c2376c22a6c21d6c2106c2036c1f76c1ea6c1de6c1d16c1,
        0xc56c1b86c1ac6c19f6c1936c1876c17b6c16f6c1636c1576c14b6c13f6c1336c,
        0x1276c11b6c1106c1046c0f96c0ed6c0e26c0d66c0cb6c0bf6c0b46c0a96c09e6,
        0xc0936c0876c07c6c0716c0676c05c6c0516c0466c03b6c0316c0266c01c6c011,
        0x6c0076bffc6bff26bfe86bfdd6bfd36bfc96bfbf6bfb56bfab6bfa16bf976bf8,
        0xd6bf836bf7a6bf706bf666bf5d6bf536bf4a6bf406bf376bf2d6bf246bf1b6bf,
        0x126bf096bf006bef76beee6bee56bedc6bed36beca6bec26beb96beb06bea86b,
        0xe9f6be976be8e6be866be7e6be756be6d6be656be5d6be556be4d6be456be3d6,
        0xbe356be2e6be266be1e6be176be0f6be076be006bdf96bdf16bdea6bde36bddb,
        0x6bdd46bdcd6bdc66bdbf6bdb86bdb16bdaa6bda46bd9d6bd966bd906bd896bd8,
        0x36bd7c6bd766bd6f6bd696bd636bd5c6bd566bd506bd4a6bd446bd3e6bd386bd,
        0x326bd2d6bd276bd216bd1c6bd166bd116bd0b6bd066bd006bcfb6bcf66bcf16b,
        0xceb6bce66bce16bcdc6bcd76bcd26bcce6bcc96bcc46bcbf6bcbb6bcb66bcb26,
        0xbcad6bca96bca56bca06bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7c,
        0x6bc796bc756bc716bc6e6bc6a6bc676bc636bc606bc5d6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fd787f0787d5787ae7877a7873a786ee7869678633785c57854c784c97843,
        0xd783a87830a78265781b8781047804a77f8a77ec477dfa77d2c77c5977b8377a,
        0xa9779cd778ee7780e7772b77647775627747c77395772ad771c6770de76ff676,
        0xf0f76e2776d4176c5a76b7576a91769ad768ca767e976709766297654b7646f7,
        0x6393762b9761e17610a7603475f6075e8d75dbc75cec75c1e75b5175a86759bd,
        0x758f57582e75769756a6755e47552475465753a7752eb7523175178750c17500,
        0xb74f5674ea374df174d4174c9274be474b3874a8d749e37493b74894747ee747,
        0x4a746a67460574564744c47442674389742ed74252741b9741207408973ff273,
        0xf5d73ec973e3673da473d1373c8373bf573b6773ada73a4e739c373939738b07,
        0x3828737a17371b73695736117358e7350b734897340873388733097328a7320d,
        0x7319073114730997301e72fa572f2c72eb472e3c72dc672d5072cdb72c6672bf,
        0x272b7f72b0d72a9b72a2a729ba7294a728db7286d727ff7279272726726ba726,
        0x4f725e47257a72510724a87243f723d8723717230a722a47223f721da7217672,
        0x112720af7204c71fea71f8871f2771ec671e6671e0771da771d4971ceb71c8d7,
        0x1c3071bd371b7771b1b71ac071a6571a0a719b071957718fe718a57184d717f5,
        0x7179e71747716f07169a71644715ef7159a71546714f27149e7144b713f8713a,
        0x57135371301712b07125f7120e711be7116e7111e710cf710807103270fe470f,
        0x9670f4870efb70eae70e6270e1670dca70d7e70d3370ce870c9e70c5470c0a70,
        0xbc070b7770b2e70ae570a9d70a5570a0d709c67097f70938708f1708ab708657,
        0x081f707da70795707507070b706c7706837063f705fb705b87057570532704f0,
        0x704ae7046c7042a703e9703a87036770326702e6702a57026570226701e6701a,
        0x77016870129700eb700ad7006f700316fff36ffb66ff796ff3c6feff6fec36fe,
        0x866fe4a6fe0f6fdd36fd986fd5d6fd226fce76fcac6fc726fc386fbfe6fbc46f,
        0xb8b6fb526fb196fae06faa76fa6f6fa366f9fe6f9c66f98f6f9576f9206f8e96,
        0xf8b26f87b6f8446f80e6f7d86f7a26f76c6f7376f7016f6cc6f6976f6626f62d,
        0x6f5f96f5c46f5906f55c6f5286f4f46f4c16f48d6f45a6f4276f3f46f3c26f38,
        0xf6f35d6f32b6f2f96f2c76f2956f2646f2326f2016f1d06f19f6f16e6f13e6f1,
        0x0d6f0dd6f0ad6f07d6f04d6f01d6efee6efbf6ef8f6ef606ef316ef036eed46e,
        0xea56ee776ee496ee1b6eded6edbf6ed926ed646ed376ed0a6ecdc6ecb06ec836,
        0xec566ec2a6ebfd6ebd16eba56eb796eb4d6eb216eaf66eaca6ea9f6ea746ea49,
        0x6ea1e6e9f36e9c86e99e6e9736e9496e91f6e8f56e8cb6e8a16e8786e84e6e82,
        0x56e7fb6e7d26e7a96e7806e7576e72f6e7066e6de6e6b56e68d6e6656e63d6e6,
        0x156e5ed6e5c66e59e6e5776e5506e5286e5016e4da6e4b46e48d6e4666e4406e,
        0x4196e3f36e3cd6e3a76e3816e35b6e3356e3106e2ea6e2c56e2a06e27a6e2556,
        0xe2306e20b6e1e76e1c26e19d6e1796e1556e1306e10c6e0e86e0c46e0a06e07c,
        0x6e0596e0356e0126dfee6dfcb6dfa86df856df626df3f6df1c6defa6ded76deb,
        0x56de926de706de4e6de2c6de0a6dde86ddc66dda46dd836dd616dd406dd1e6dc,
        0xfd6dcdc6dcbb6dc9a6dc796dc586dc386dc176dbf66dbd66dbb66db956db756d,
        0xb556db356db156daf56dad66dab66da976da776da586da386da196d9fa6d9db6,
        0xd9bc6d99d6d97e6d9606d9416d9236d9046d8e66d8c86d8a96d88b6d86d6d84f,
        0x6d8316d8146d7f66d7d86d7bb6d79d6d7806d7636d7456d7286d70b6d6ee6d6d,
        0x16d6b46d6986d67b6d65e6d6426d6256d6096d5ed6d5d16d5b46d5986d57c6d5,
        0x616d5456d5296d50d6d4f26d4d66d4bb6d49f6d4846d4696d44e6d4336d4186d,
        0x3fd6d3e26d3c76d3ac6d3926d3776d35d6d3426d3286d30e6d2f46d2d96d2bf6,
        0xd2a56d28c6d2726d2586d23e6d2256d20b6d1f26d1d86d1bf6d1a66d18c6d173,
        0x6d15a6d1416d1286d10f6d0f76d0de6d0c56d0ad6d0946d07c6d0636d04b6d03,
        0x36d01b6d0036cfea6cfd26cfbb6cfa36cf8b6cf736cf5c6cf446cf2d6cf156ce,
        0xfe6cee66cecf6ceb86cea16ce8a6ce736ce5c6ce456ce2e6ce186ce016cdea6c,
        0xdd46cdbd6cda76cd916cd7a6cd646cd4e6cd386cd226cd0c6ccf66cce06ccca6,
        0xccb56cc9f6cc896cc746cc5e6cc496cc346cc1e6cc096cbf46cbdf6cbca6cbb5,
        0x6cba06cb8b6cb766cb626cb4d6cb386cb246cb0f6cafb6cae66cad26cabe6caa,
        0xa6ca966ca826ca6e6ca5a6ca466ca326ca1e6ca0a6c9f76c9e36c9d06c9bc6c9,
        0xa96c9956c9826c96f6c95c6c9486c9356c9226c90f6c8fd6c8ea6c8d76c8c46c,
        0x8b26c89f6c88c6c87a6c8686c8556c8436c8316c81e6c80c6c7fa6c7e86c7d66,
        0xc7c46c7b26c7a06c78f6c77d6c76b6c75a6c7486c7376c7256c7146c7036c6f1,
        0x6c6e06c6cf6c6be6c6ad6c69c6c68b6c67a6c6696c6596c6486c6376c6276c61,
        0x66c6066c5f56c5e56c5d56c5c46c5b46c5a46c5946c5846c5746c5646c5546c5,
        0x446c5356c5256c5156c5066c4f66c4e76c4d76c4c86c4b86c4a96c49a6c48b6c,
        0x47c6c46d6c45d6c44f6c4406c4316c4226c4136c4056c3f66c3e76c3d96c3ca6,
        0xc3bc6c3ad6c39f6c3916c3836c3746c3666c3586c34a6c33c6c32e6c3216c313,
        0x6c3056c2f76c2ea6c2dc6c2cf6c2c16c2b46c2a66c2996c28c6c27e6c2716c26,
        0x46c2576c24a6c23d6c2306c2236c2176c20a6c1fd6c1f06c1e46c1d76c1cb6c1,
        0xbe6c1b26c1a66c1996c18d6c1816c1756c1696c15d6c1516c1456c1396c12d6c,
        0x1216c1166c10a6c0fe6c0f36c0e76c0dc6c0d06c0c56c0ba6c0ae6c0a36c0986,
        0xc08d6c0826c0776c06c6c0616c0566c04b6c0416c0366c02b6c0216c0166c00c,
        0x6c0016bff76bfed6bfe26bfd86bfce6bfc46bfba6bfb06bfa66bf9c6bf926bf8,
        0x86bf7e6bf756bf6b6bf616bf586bf4e6bf456bf3b6bf326bf296bf206bf166bf,
        0x0d6bf046befb6bef26bee96bee06bed76becf6bec66bebd6beb56beac6bea36b,
        0xe9b6be936be8a6be826be7a6be716be696be616be596be516be496be416be396,
        0xbe316be2a6be226be1a6be136be0b6be046bdfc6bdf56bdee6bde66bddf6bdd8,
        0x6bdd16bdca6bdc36bdbc6bdb56bdae6bda76bda06bd9a6bd936bd8c6bd866bd7,
        0xf6bd796bd726bd6c6bd666bd606bd596bd536bd4d6bd476bd416bd3b6bd356bd,
        0x306bd2a6bd246bd1e6bd196bd136bd0e6bd086bd036bcfe6bcf86bcf36bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccb6bcc66bcc26bcbd6bcb96bcb46bcb06,
        0xbcab6bca76bca26bc9e6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7a,
        0x6bc776bc736bc6f6bc6c6bc686bc656bc626bc5e6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 194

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
        checkHeight grid (reachTick 143 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 194 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 194 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 194 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 194 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 194 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 194 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P194
