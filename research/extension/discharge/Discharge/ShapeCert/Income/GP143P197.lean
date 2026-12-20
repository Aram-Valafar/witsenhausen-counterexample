import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793f7793da793ab7936a79316792b37923d791b9791257908378fd378f1,
        0x878e5178d7f78ca378bbf78ad3789e0788e7787e8786e4785dd784d2783c4782,
        0xb3781a27808e77f7977e6377d4e77c3877b2377a0e778fb777e7776d5775c577,
        0x4b6773a97729d771937708b76f8576e8176d7f76c7f76b8276a867698d768957,
        0x67a0766ad765bd764ce763e2762f8762107612b7604875f6775e8875daa75cd0,
        0x75bf775b2075a4b75979758a8757d97570c7564175578754b1753ec753287526,
        0x7751a6750e87502c74f7174eb874e0074d4b74c9674be474b3274a83749d5749,
        0x287487d747d37472b74684745df7453a74498743f674356742b77421a7417d74,
        0x0e27404873fb073f1873e8273ded73d5973cc673c3473ba373b1473a85739f87,
        0x396b738e073855737cc73744736bc73636735b07352b734a873425733a373322,
        0x732a273222731a473126730a97302d72fb272f3872ebe72e4672dce72d5772ce,
        0x072c6a72bf572b8172b0e72a9b72a29729b772946728d672867727f87278a727,
        0x1d726b072644725d97256e725047249a72431723c972361722f9722937222d72,
        0x1c772162720fe7209a7203771fd471f7271f1071eaf71e4e71dee71d8e71d2f7,
        0x1cd171c7271c1571bb871b5b71aff71aa371a48719ed7199271939718df71886,
        0x7182d717d57177e71726716d07167971623715ce7157871524714cf7147b7142,
        0x8713d4713827132f712dd7128c7123a711e97119971149710f9710aa7105a710,
        0x0c70fbd70f6f70f2270ed470e8770e3b70def70da370d5770d0c70cc170c7670,
        0xc2c70be270b9870b4e70b0570abd70a7470a2c709e47099d709557090e708c87,
        0x08817083b707f5707b07076b70726706e17069d7065970615705d17058e7054b,
        0x70508704c57048370441703ff703be7037d7033c702fb702bb7027a7023a701f,
        0xb701bb7017c7013d700fe700c07008170043700056ffc86ff8b6ff4d6ff106fe,
        0xd46fe976fe5b6fe1f6fde36fda86fd6c6fd316fcf66fcbc6fc816fc476fc0d6f,
        0xbd36fb996fb606fb266faed6fab46fa7c6fa436fa0b6f9d36f99b6f9636f92c6,
        0xf8f56f8bd6f8876f8506f8196f7e36f7ad6f7776f7416f70b6f6d66f6a16f66c,
        0x6f6376f6026f5ce6f5996f5656f5316f4fd6f4c96f4966f4636f4306f3fd6f3c,
        0xa6f3976f3656f3326f3006f2ce6f29c6f26b6f2396f2086f1d76f1a66f1756f1,
        0x446f1146f0e36f0b36f0836f0536f0236eff36efc46ef956ef656ef366ef086e,
        0xed96eeaa6ee7c6ee4e6ee1f6edf16edc36ed966ed686ed3b6ed0d6ece06ecb36,
        0xec866ec5a6ec2d6ec016ebd46eba86eb7c6eb506eb246eaf96eacd6eaa26ea76,
        0x6ea4b6ea206e9f56e9cb6e9a06e9766e94b6e9216e8f76e8cd6e8a36e8796e85,
        0x06e8266e7fd6e7d46e7aa6e7816e7596e7306e7076e6df6e6b66e68e6e6666e6,
        0x3e6e6166e5ee6e5c66e59f6e5776e5506e5296e5026e4db6e4b46e48d6e4666e,
        0x4406e4196e3f36e3cd6e3a76e3816e35b6e3356e30f6e2ea6e2c46e29f6e27a6,
        0xe2546e22f6e20a6e1e66e1c16e19c6e1786e1536e12f6e10b6e0e76e0c36e09f,
        0x6e07b6e0576e0346e0106dfed6dfca6dfa66df836df606df3d6df1b6def86ded,
        0x56deb36de906de6e6de4c6de2a6de086dde66ddc46dda26dd806dd5f6dd3d6dd,
        0x1c6dcfb6dcda6dcb86dc976dc776dc566dc356dc146dbf46dbd36dbb36db936d,
        0xb726db526db326db126daf36dad36dab36da946da746da556da356da166d9f76,
        0xd9d86d9b96d99a6d97b6d95c6d93e6d91f6d9016d8e26d8c46d8a66d8886d86a,
        0x6d84c6d82e6d8106d7f26d7d56d7b76d79a6d77c6d75f6d7426d7246d7076d6e,
        0xa6d6cd6d6b16d6946d6776d65a6d63e6d6226d6056d5e96d5cd6d5b06d5946d5,
        0x786d55d6d5416d5256d5096d4ee6d4d26d4b76d49b6d4806d4656d44a6d42e6d,
        0x4136d3f96d3de6d3c36d3a86d38d6d3736d3586d33e6d3246d3096d2ef6d2d56,
        0xd2bb6d2a16d2876d26d6d2536d23a6d2206d2076d1ed6d1d46d1ba6d1a16d188,
        0x6d16f6d1566d13d6d1246d10b6d0f26d0d96d0c16d0a86d08f6d0776d05f6d04,
        0x66d02e6d0166cffe6cfe66cfce6cfb66cf9e6cf866cf6e6cf576cf3f6cf286cf,
        0x106cef96cee26ceca6ceb36ce9c6ce856ce6e6ce576ce406ce296ce136cdfc6c,
        0xde56cdcf6cdb86cda26cd8c6cd756cd5f6cd496cd336cd1d6cd076ccf16ccdb6,
        0xccc56ccb06cc9a6cc846cc6f6cc596cc446cc2f6cc196cc046cbef6cbda6cbc5,
        0x6cbb06cb9b6cb866cb716cb5c6cb486cb336cb1f6cb0a6caf66cae16cacd6cab,
        0x96caa56ca916ca7c6ca686ca546ca416ca2d6ca196ca056c9f26c9de6c9ca6c9,
        0xb76c9a46c9906c97d6c96a6c9576c9436c9306c91d6c90a6c8f76c8e56c8d26c,
        0x8bf6c8ac6c89a6c8876c8756c8626c8506c83e6c82b6c8196c8076c7f56c7e36,
        0xc7d16c7bf6c7ad6c79b6c78a6c7786c7666c7556c7436c7326c7206c70f6c6fe,
        0x6c6ec6c6db6c6ca6c6b96c6a86c6976c6866c6756c6646c6546c6436c6326c62,
        0x26c6116c6016c5f06c5e06c5d06c5bf6c5af6c59f6c58f6c57f6c56f6c55f6c5,
        0x4f6c53f6c5306c5206c5106c5016c4f16c4e26c4d26c4c36c4b36c4a46c4956c,
        0x4866c4776c4686c4596c44a6c43b6c42c6c41d6c40e6c4006c3f16c3e26c3d46,
        0xc3c56c3b76c3a96c39a6c38c6c37e6c3706c3626c3546c3466c3386c32a6c31c,
        0x6c30e6c3006c2f36c2e56c2d76c2ca6c2bc6c2af6c2a26c2946c2876c27a6c26,
        0xd6c2606c2536c2466c2396c22c6c21f6c2126c2056c1f96c1ec6c1df6c1d36c1,
        0xc66c1ba6c1ae6c1a16c1956c1896c17d6c1706c1646c1586c14c6c1406c1356c,
        0x1296c11d6c1116c1066c0fa6c0ee6c0e36c0d86c0cc6c0c16c0b56c0aa6c09f6,
        0xc0946c0896c07e6c0736c0686c05d6c0526c0476c03d6c0326c0276c01d6c012,
        0x6c0086bffd6bff36bfe96bfde6bfd46bfca6bfc06bfb66bfac6bfa26bf986bf8,
        0xe6bf846bf7b6bf716bf676bf5e6bf546bf4b6bf416bf386bf2e6bf256bf1c6bf,
        0x136bf0a6bf016bef76beee6bee66bedd6bed46becb6bec26beba6beb16bea96b,
        0xea06be986be8f6be876be7e6be766be6e6be666be5e6be566be4e6be466be3e6,
        0xbe366be2e6be276be1f6be176be106be086be016bdf96bdf26bdea6bde36bddc,
        0x6bdd56bdce6bdc76bdc06bdb96bdb26bdab6bda46bd9d6bd976bd906bd896bd8,
        0x36bd7c6bd766bd706bd696bd636bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2d6bd276bd226bd1c6bd166bd116bd0b6bd066bd016bcfb6bcf66bcf16b,
        0xcec6bce76bce16bcdd6bcd86bcd36bcce6bcc96bcc46bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7c,
        0x6bc796bc756bc716bc6e6bc6a6bc676bc636bc606bc5d6bc5a6bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fb793e8793c37938a79340792e479278791fb7916f790d47902b78f7578eb,
        0x478de778d1078c3078b4878a5978963788677876578660785577844a7833b782,
        0x29781167800277eed77dd777cc277bac77a9777983778707775d7764c7753d77,
        0x42e77322772177710e7700776f0276dff76cfe76bff76b0376a08769107681a7,
        0x67267663476545764587636d762847619d760b975fd675ef675e1875d3c75c63,
        0x75b8b75ab5759e1759107584075772756a6755dc755147544e75389752c77520,
        0x6751477508a74fce74f1474e5c74da574cf074c3c74b8b74ada74a2b7497e748,
        0xd2748287477f746d7746317458c744e974447743a67430674268741cb7413074,
        0x09573ffc73f6473ecd73e3773da373d0f73c7d73bec73b5b73acc73a3e739b17,
        0x39257389a73810737887370073679735f37356d734e973466733e473362732e1,
        0x73262731e373165730e87306b72ff072f7572efb72e8272e0a72d9272d1b72ca,
        0x572c3072bbb72b4772ad472a62729f07297f7290e7289f72830727c172754726,
        0xe67267a7260e725a372539724cf72465723fd723947232d722c672260721fa72,
        0x19572130720cc720687200571fa371f4171edf71e7e71e1e71dbe71d5f71d007,
        0x1ca171c4371be671b8971b2d71ad171a7571a1a719c0719657190c718b27185a,
        0x71801717a971752716fb716a47164e715f8715a37154e714f9714a571451713f,
        0xe713ab7135871306712b47126371212711c17117171121710d1710827103370f,
        0xe570f9670f4870efb70eae70e6170e1570dc870d7d70d3170ce670c9b70c5170,
        0xc0770bbd70b7370b2a70ae170a9870a5070a08709c07097970932708eb708a47,
        0x085e70818707d37078d7074870703706bf7067b70637705f3705af7056c70529,
        0x704e7704a47046270420703df7039d7035c7031b702db7029a7025a7021b701d,
        0xb7019c7015c7011e700df700a070062700246ffe76ffa96ff6c6ff2f6fef26fe,
        0xb66fe796fe3d6fe016fdc56fd8a6fd4f6fd146fcd96fc9e6fc646fc2a6fbf06f,
        0xbb66fb7c6fb436fb0a6fad16fa986fa5f6fa276f9ef6f9b76f97f6f9486f9106,
        0xf8d96f8a26f86b6f8356f7fe6f7c86f7926f75c6f7266f6f16f6bb6f6866f651,
        0x6f61c6f5e86f5b36f57f6f54b6f5176f4e36f4b06f47c6f4496f4166f3e36f3b,
        0x06f37e6f34b6f3196f2e76f2b56f2836f2526f2206f1ef6f1be6f18d6f15c6f1,
        0x2c6f0fb6f0cb6f09b6f06b6f03b6f00b6efdc6efac6ef7d6ef4e6ef1f6eef06e,
        0xec26ee936ee656ee366ee086edda6edad6ed7f6ed516ed246ecf76ecca6ec9d6,
        0xec706ec436ec176ebea6ebbe6eb926eb666eb3a6eb0e6eae36eab76ea8c6ea61,
        0x6ea366ea0b6e9e06e9b56e98b6e9606e9366e90c6e8e26e8b86e88e6e8646e83,
        0xb6e8116e7e86e7bf6e7966e76d6e7446e71b6e6f36e6ca6e6a26e67a6e6526e6,
        0x2a6e6026e5da6e5b36e58b6e5646e53c6e5156e4ee6e4c76e4a06e47a6e4536e,
        0x42c6e4066e3e06e3ba6e3946e36e6e3486e3226e2fc6e2d76e2b26e28c6e2676,
        0xe2426e21d6e1f86e1d36e1af6e18a6e1666e1416e11d6e0f96e0d56e0b16e08d,
        0x6e0696e0466e0226dfff6dfdb6dfb86df956df726df4f6df2c6df096dee76dec,
        0x46dea26de7f6de5d6de3b6de196ddf76ddd56ddb36dd916dd706dd4e6dd2d6dd,
        0x0b6dcea6dcc96dca86dc876dc666dc456dc256dc046dbe46dbc36dba36db836d,
        0xb626db426db226db026dae36dac36daa36da846da646da456da266da066d9e76,
        0xd9c86d9a96d98b6d96c6d94d6d92f6d9106d8f26d8d36d8b56d8976d8796d85b,
        0x6d83d6d81f6d8016d7e36d7c66d7a86d78b6d76d6d7506d7336d7166d6f96d6d,
        0xc6d6bf6d6a26d6856d6696d64c6d6306d6136d5f76d5db6d5bf6d5a26d5866d5,
        0x6a6d54f6d5336d5176d4fb6d4e06d4c46d4a96d48e6d4726d4576d43c6d4216d,
        0x4066d3eb6d3d06d3b56d39b6d3806d3666d34b6d3316d3176d2fc6d2e26d2c86,
        0xd2ae6d2946d27a6d2606d2476d22d6d2136d1fa6d1e06d1c76d1ae6d1946d17b,
        0x6d1626d1496d1306d1176d0fe6d0e66d0cd6d0b46d09c6d0836d06b6d0526d03,
        0xa6d0226d00a6cff26cfda6cfc26cfaa6cf926cf7a6cf636cf4b6cf336cf1c6cf,
        0x056ceed6ced66cebf6cea86ce906ce796ce626ce4c6ce356ce1e6ce076cdf16c,
        0xdda6cdc46cdad6cd976cd806cd6a6cd546cd3e6cd286cd126ccfc6cce66ccd06,
        0xccba6cca56cc8f6cc7a6cc646cc4f6cc396cc246cc0f6cbf96cbe46cbcf6cbba,
        0x6cba56cb906cb7c6cb676cb526cb3e6cb296cb146cb006caec6cad76cac36caa,
        0xf6ca9b6ca866ca726ca5e6ca4b6ca376ca236ca0f6c9fb6c9e86c9d46c9c16c9,
        0xad6c99a6c9876c9736c9606c94d6c93a6c9276c9146c9016c8ee6c8db6c8c86c,
        0x8b66c8a36c8916c87e6c86c6c8596c8476c8356c8226c8106c7fe6c7ec6c7da6,
        0xc7c86c7b66c7a46c7936c7816c76f6c75e6c74c6c73a6c7296c7186c7066c6f5,
        0x6c6e46c6d36c6c26c6b16c6a06c68f6c67e6c66d6c65c6c64b6c63b6c62a6c61,
        0xa6c6096c5f96c5e86c5d86c5c86c5b76c5a76c5976c5876c5776c5676c5576c5,
        0x476c5386c5286c5186c5086c4f96c4e96c4da6c4cb6c4bb6c4ac6c49d6c48d6c,
        0x47e6c46f6c4606c4516c4426c4336c4256c4166c4076c3f86c3ea6c3db6c3cd6,
        0xc3be6c3b06c3a26c3936c3856c3776c3696c35b6c34d6c33f6c3316c3236c315,
        0x6c3076c2f96c2ec6c2de6c2d16c2c36c2b66c2a86c29b6c28e6c2806c2736c26,
        0x66c2596c24c6c23f6c2326c2256c2186c20c6c1ff6c1f26c1e66c1d96c1cd6c1,
        0xc06c1b46c1a76c19b6c18f6c1836c1766c16a6c15e6c1526c1466c13b6c12f6c,
        0x1236c1176c10b6c1006c0f46c0e96c0dd6c0d26c0c66c0bb6c0b06c0a56c0996,
        0xc08e6c0836c0786c06d6c0626c0586c04d6c0426c0376c02d6c0226c0186c00d,
        0x6c0036bff86bfee6bfe46bfd96bfcf6bfc56bfbb6bfb16bfa76bf9d6bf936bf8,
        0x96bf7f6bf766bf6c6bf626bf596bf4f6bf466bf3c6bf336bf2a6bf216bf176bf,
        0x0e6bf056befc6bef36beea6bee16bed86becf6bec76bebe6beb56bead6bea46b,
        0xe9c6be936be8b6be836be7a6be726be6a6be626be5a6be526be4a6be426be3a6,
        0xbe326be2a6be236be1b6be136be0c6be046bdfd6bdf56bdee6bde76bde06bdd8,
        0x6bdd16bdca6bdc36bdbc6bdb56bdae6bda86bda16bd9a6bd936bd8d6bd866bd8,
        0x06bd796bd736bd6c6bd666bd606bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2a6bd246bd1f6bd196bd146bd0e6bd096bd036bcfe6bcf96bcf36bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccb6bcc76bcc26bcbd6bcb96bcb46bcb06,
        0xbcab6bca76bca36bc9e6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5e6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 197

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
        checkHeight grid (reachTick 143 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 197 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 197 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 197 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 197 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 197 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 197 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P197
