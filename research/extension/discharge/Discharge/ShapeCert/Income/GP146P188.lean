import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffe76ff676feb76fda76fc476fab76f8c76f6976f4276f1676ee676eb,
        0x176e7976e3c76dfb76db776d6f76d2376cd476c8176c2a76bd176b7576b1576a,
        0xb376a4e769e67697c7690f768a07682f767bb76746766cf76656765db7655f76,
        0x4e176463763e276360762de7625a761d576150760c97604275fba75f3275ea97,
        0x5e1f75d9575d0b75c8075bf575b6a75adf75a53759c87593c758b07582575799,
        0x7570e75682755f77556c754e175457753cc75342752b97522f751a67511d7509,
        0x57500d74f8674eff74e7874df274d6c74ce674c6274bdd74b5974ad674a53749,
        0xd17494f748ce7484d747cd7474d746ce7464f745d174554744d77445a743de74,
        0x363742e87426e741f57417c741037408b7401473f9d73f2773eb173e3c73dc87,
        0x3d5473ce073c6d73bfb73b8973b1873aa773a37739c773958738ea7387c7380e,
        0x737a173735736c97365e735f3735887351f734b57344c733e47337c73315732a,
        0xe73248731e27317d73118730b37305072fec72f8972f2772ec572e6372e0272d,
        0xa172d4172ce172c8272c2372bc572b6772b0972aac72a4f729f3729977293c72,
        0x8e1728867282c727d37277972720726c87266f72618725c07256972513724bd7,
        0x246772411723bc7236872313722bf7226c72219721c67217372121720cf7207e,
        0x7202d71fdc71f8c71f3c71eec71e9d71e4e71dff71db171d6371d1571cc871c7,
        0xb71c2e71be171b9571b4971afe71ab371a6871a1d719d37198971940718f6718,
        0xad718647181c717d47178c71744716fd716b67166f71629715e27159c7155771,
        0x511714cc7148771443713fe713ba7137771333712f0712ad7126a71227711e57,
        0x11a37116171120710df7109e7105d7101c70fdc70f9c70f5c70f1d70edd70e9e,
        0x70e5f70e2170de270da470d6670d2870ceb70cad70c7070c3370bf770bba70b7,
        0xe70b4270b0670acb70a8f70a5470a19709de709a47096a7092f708f6708bc708,
        0x827084970810707d77079e707667072d706f5706bd706857064e70616705df70,
        0x5a8705717053b70504704ce70498704627042c703f7703c17038c70357703227,
        0x02ee702b970285702517021d701e9701b5701827014e7011b700e8700b570083,
        0x700507001e6ffec6ffba6ff886ff566ff256fef36fec26fe916fe606fe2f6fdf,
        0xf6fdce6fd9e6fd6e6fd3e6fd0e6fcde6fcaf6fc7f6fc506fc216fbf26fbc36fb,
        0x956fb666fb386fb0a6fadb6faae6fa806fa526fa256f9f76f9ca6f99d6f9706f,
        0x9436f9166f8ea6f8bd6f8916f8656f8396f80d6f7e16f7b56f78a6f75f6f7336,
        0xf7086f6dd6f6b26f6886f65d6f6336f6086f5de6f5b46f58a6f5606f5366f50d,
        0x6f4e36f4ba6f4916f4676f43e6f4166f3ed6f3c46f39c6f3736f34b6f3236f2f,
        0xb6f2d36f2ab6f2836f25c6f2346f20d6f1e56f1be6f1976f1706f14a6f1236f0,
        0xfc6f0d66f0af6f0896f0636f03d6f0176eff16efcb6efa66ef806ef5b6ef366e,
        0xf106eeeb6eec66eea16ee7d6ee586ee336ee0f6edeb6edc66eda26ed7e6ed5a6,
        0xed366ed126ecef6eccb6eca86ec846ec616ec3e6ec1b6ebf86ebd56ebb26eb90,
        0x6eb6d6eb4b6eb286eb066eae46eac26eaa06ea7e6ea5c6ea3a6ea186e9f76e9d,
        0x56e9b46e9936e9726e9506e92f6e90f6e8ee6e8cd6e8ac6e88c6e86b6e84b6e8,
        0x2b6e80a6e7ea6e7ca6e7aa6e78b6e76b6e74b6e72b6e70c6e6ed6e6cd6e6ae6e,
        0x68f6e6706e6516e6326e6136e5f46e5d66e5b76e5996e57a6e55c6e53e6e51f6,
        0xe5016e4e36e4c56e4a86e48a6e46c6e44e6e4316e4146e3f66e3d96e3bc6e39f,
        0x6e3826e3656e3486e32b6e30e6e2f16e2d56e2b86e29c6e2806e2636e2476e22,
        0xb6e20f6e1f36e1d76e1bb6e1a06e1846e1686e14d6e1316e1166e0fb6e0e06e0,
        0xc46e0a96e08e6e0736e0596e03e6e0236e0086dfee6dfd36dfb96df9f6df846d,
        0xf6a6df506df366df1c6df026dee86dece6deb56de9b6de826de686de4f6de356,
        0xde1c6de036ddea6ddd06ddb76dd9f6dd866dd6d6dd546dd3b6dd236dd0a6dcf2,
        0x6dcd96dcc16dca96dc916dc786dc606dc486dc306dc186dc016dbe96dbd16dbb,
        0xa6dba26db8b6db736db5c6db456db2d6db166daff6dae86dad16daba6daa36da,
        0x8d6da766da5f6da496da326da1c6da056d9ef6d9d96d9c26d9ac6d9966d9806d,
        0x96a6d9546d93e6d9296d9136d8fd6d8e86d8d26d8bd6d8a76d8926d87d6d8676,
        0xd8526d83d6d8286d8136d7fe6d7e96d7d56d7c06d7ab6d7966d7826d76d6d759,
        0x6d7456d7306d71c6d7086d6f46d6e06d6cc6d6b86d6a46d6906d67c6d6686d65,
        0x56d6416d62d6d61a6d6066d5f36d5e06d5cc6d5b96d5a66d5936d5806d56d6d5,
        0x5a6d5476d5346d5216d50f6d4fc6d4e96d4d76d4c46d4b26d4a06d48d6d47b6d,
        0x4696d4576d4456d4336d4216d40f6d3fd6d3eb6d3d96d3c76d3b66d3a46d3936,
        0xd3816d3706d35e6d34d6d33c6d32b6d3196d3086d2f76d2e66d2d56d2c46d2b4,
        0x6d2a36d2926d2816d2716d2606d2506d23f6d22f6d21f6d20e6d1fe6d1ee6d1d,
        0xe6d1ce6d1be6d1ae6d19e6d18e6d17e6d16e6d15f6d14f6d13f6d1306d1206d1,
        0x116d1016d0f26d0e36d0d46d0c46d0b56d0a66d0976d0886d0796d06a6d05c6d,
        0x04d6d03e6d02f6d0216d0126d0046cff56cfe76cfd96cfca6cfbc6cfae6cfa06,
        0xcf926cf846cf766cf686cf5a6cf4c6cf3e6cf306cf236cf156cf076cefa6ceec,
        0x6cedf6ced26cec46ceb76ceaa6ce9d6ce906ce826ce756ce696ce5c6ce4f6ce4,
        0x26ce356ce286ce1c6ce0f6ce036cdf66cdea6cddd6cdd16cdc56cdb86cdac6cd,
        0xa06cd946cd886cd7c6cd706cd646cd586cd4c6cd416cd356cd296cd1e6cd126c,
        0xd076ccfb6ccf06cce46ccd96ccce6ccc36ccb76ccac6cca16cc966cc8b6cc806,
        0xcc766cc6b6cc606cc556cc4b6cc406cc366cc2b6cc216cc166cc0c6cc026cbf7,
        0x6cbed6cbe36cbd96cbcf6cbc56cbbb6cbb16cba76cb9d6cb946cb8a6cb806cb7,
        0x76cb6d6cb646cb5a6cb516cb476cb3e6cb356cb2c6cb236cb196cb106cb076ca,
        0xfe6caf66caed6cae46cadb6cad26caca6cac16cab96cab06caa86ca9f6ca976c,
        0xa8f6ca866ca7e6ca766ca6e6ca666ca5e6ca566ca4e6ca466ca3f6ca376ca2f6,
        0xca276ca206ca186ca116ca096ca026c9fb6c9f36c9ec6c9e56c9de6c9d76c9d0,
        0x6c9c96c9c26c9bb6c9b46c9ad6c9a76c9a06c9996c9936c98c6c9866c97f6c97,
        0x96c9736c96c6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9316c9,
        0x2b6c9256c9206c91a6c9156c90f6c90a6c9046c8ff6c8fa6c8f56c8f06c8eb6c,
        0x8e66c8e16c8dc6c8d76c8d26c8cd6c8c96c8c46c8bf6c8bb6c8b66c8b26c8ad6,
        0xc8a96c8a56c8a16c89c6c8986c8946c8906c88c6c8886c8846c8816c87d6c879,
        0x6c8766c8726c86e6c86b6c8686c8646c8616c85e6c85a6c8576c8546c8516c84,
        0xe6c84b6c8486c8456c8436c8406c83d6c83b6c8386c8366c8336c8316c82f6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76fff76ffa76ff076fe276fcf76fb876f9b76f7b76f5676f2c76efe76ecb76e9,
        0x576e5a76e1c76dd976d9376d4976cfb76caa76c5576bfe76ba376b4576ae476a,
        0x8076a1a769b176945768d776867767f5767807670a76692766187659d7652076,
        0x4a276422763a17631f7629c76218761927610c7608575ffe75f7675eed75e647,
        0x5dda75d5075cc575c3a75baf75b2475a9975a0d75981758f67586a757df75753,
        0x756c87563c755b1755267549c7541175387752fd75274751ea75162750d97505,
        0x174fc974f4274ebb74e3474dae74d2974ca474c1f74b9b74b1774a9474a12749,
        0x907490e7488d7480c7478c7470d7468e746107459274515744987441c743a174,
        0x325742ab74231741b87413f740c77404f73fd873f6273eec73e7673e0273d8d7,
        0x3d1a73ca673c3473bc273b5073adf73a6f739ff7399073921738b373845737d8,
        0x7376b736ff7369373628735bd73553734ea7348173418733b073349732e27327,
        0xb73215731af7314a730e6730817301e72fba72f5872ef672e9472e3272dd272d,
        0x7172d1172cb272c5372bf472b9672b3872adb72a7e72a21729c57296a7290e72,
        0x8b472859727ff727a67274d726f47269b72644725ec725957253e724e8724927,
        0x243c723e7723927233d722e97229672242721ef7219d7214a720f8720a772055,
        0x7200571fb471f6471f1471ec471e7571e2671dd871d8a71d3c71cee71ca171c5,
        0x471c0771bbb71b6f71b2471ad871a8d71a43719f8719ae719647191b718d2718,
        0x8971840717f8717b07176871720716d9716927164c71605715bf715797153471,
        0x4ef714aa7146571421713dc713987135571311712ce7128b7124971206711c47,
        0x118271141710ff710be7107d7103d70ffc70fbc70f7c70f3c70efd70ebe70e7f,
        0x70e4070e0170dc370d8570d4770d0970ccc70c8f70c5270c1570bd870b9c70b6,
        0x070b2470ae870aad70a7270a37709fc709c1709877094c70912708d97089f708,
        0x667082c707f3707ba707827074970711706d9706a17066a70632705fb705c470,
        0x58d705567051f704e9704b37047d7044770411703dc703a7703727033d703087,
        0x02d37029f7026b7023770203701cf7019b701687013570102700cf7009c70069,
        0x70037700056ffd36ffa16ff6f6ff3d6ff0c6fedb6fea96fe786fe486fe176fde,
        0x66fdb66fd866fd566fd266fcf66fcc76fc976fc686fc396fc0a6fbdb6fbac6fb,
        0x7d6fb4f6fb216faf26fac46fa976fa696fa3b6fa0e6f9e06f9b36f9866f9596f,
        0x92d6f9006f8d36f8a76f87b6f84f6f8236f7f76f7cb6f7a06f7746f7496f71e6,
        0xf6f36f6c86f69d6f6726f6486f61d6f5f36f5c96f59f6f5756f54b6f5216f4f8,
        0x6f4ce6f4a56f47c6f4536f42a6f4016f3d86f3b06f3876f35f6f3376f30f6f2e,
        0x76f2bf6f2976f26f6f2486f2206f1f96f1d26f1ab6f1846f15d6f1366f10f6f0,
        0xe96f0c36f09c6f0766f0506f02a6f0046efde6efb96ef936ef6e6ef486ef236e,
        0xefe6eed96eeb46ee8f6ee6a6ee466ee216edfd6edd86edb46ed906ed6c6ed486,
        0xed246ed016ecdd6ecba6ec966ec736ec506ec2c6ec096ebe76ebc46eba16eb7e,
        0x6eb5c6eb396eb176eaf56ead36eab16ea8f6ea6d6ea4b6ea296ea086e9e66e9c,
        0x56e9a36e9826e9616e9406e91f6e8fe6e8dd6e8bd6e89c6e87c6e85b6e83b6e8,
        0x1b6e7fa6e7da6e7ba6e79a6e77b6e75b6e73b6e71c6e6fc6e6dd6e6be6e69e6e,
        0x67f6e6606e6416e6226e6046e5e56e5c66e5a86e5896e56b6e54d6e52e6e5106,
        0xe4f26e4d46e4b66e4996e47b6e45d6e4406e4226e4056e3e86e3ca6e3ad6e390,
        0x6e3736e3566e3396e31c6e3006e2e36e2c76e2aa6e28e6e2716e2556e2396e21,
        0xd6e2016e1e56e1c96e1ad6e1926e1766e15b6e13f6e1246e1086e0ed6e0d26e0,
        0xb76e09c6e0816e0666e04b6e0306e0166dffb6dfe16dfc66dfac6df916df776d,
        0xf5d6df436df296df0f6def56dedb6dec26dea86de8e6de756de5b6de426de296,
        0xde0f6ddf66dddd6ddc46ddab6dd926dd796dd606dd486dd2f6dd176dcfe6dce6,
        0x6dccd6dcb56dc9d6dc846dc6c6dc546dc3c6dc246dc0d6dbf56dbdd6dbc56dba,
        0xe6db966db7f6db686db506db396db226db0b6daf46dadd6dac66daaf6da986da,
        0x816da6b6da546da3d6da276da106d9fa6d9e46d9cd6d9b76d9a16d98b6d9756d,
        0x95f6d9496d9346d91e6d9086d8f26d8dd6d8c76d8b26d89d6d8876d8726d85d6,
        0xd8486d8336d81e6d8096d7f46d7df6d7ca6d7b56d7a16d78c6d7786d7636d74f,
        0x6d73a6d7266d7126d6fe6d6ea6d6d66d6c26d6ae6d69a6d6866d6726d65e6d64,
        0xb6d6376d6246d6106d5fd6d5e96d5d66d5c36d5b06d59c6d5896d5766d5636d5,
        0x506d53e6d52b6d5186d5056d4f36d4e06d4ce6d4bb6d4a96d4966d4846d4726d,
        0x4606d44e6d43c6d42a6d4186d4066d3f46d3e26d3d06d3bf6d3ad6d39b6d38a6,
        0xd3786d3676d3566d3446d3336d3226d3116d3006d2ef6d2de6d2cd6d2bc6d2ab,
        0x6d29a6d28a6d2796d2696d2586d2486d2376d2276d2166d2066d1f66d1e66d1d,
        0x66d1c66d1b66d1a66d1966d1866d1766d1666d1576d1476d1376d1286d1186d1,
        0x096d0fa6d0ea6d0db6d0cc6d0bd6d0ae6d09f6d0906d0816d0726d0636d0546d,
        0x0456d0376d0286d01a6d00b6cffc6cfee6cfe06cfd16cfc36cfb56cfa76cf996,
        0xcf8b6cf7d6cf6f6cf616cf536cf456cf376cf2a6cf1c6cf0e6cf016cef36cee6,
        0x6ced86cecb6cebe6ceb06cea36ce966ce896ce7c6ce6f6ce626ce556ce486ce3,
        0xc6ce2f6ce226ce156ce096cdfc6cdf06cde36cdd76cdcb6cdbe6cdb26cda66cd,
        0x9a6cd8e6cd826cd766cd6a6cd5e6cd526cd466cd3b6cd2f6cd236cd186cd0c6c,
        0xd016ccf56ccea6ccdf6ccd36ccc86ccbd6ccb26cca76cc9c6cc916cc866cc7b6,
        0xcc706cc656cc5b6cc506cc456cc3b6cc306cc266cc1b6cc116cc076cbfc6cbf2,
        0x6cbe86cbde6cbd46cbca6cbc06cbb66cbac6cba26cb986cb8f6cb856cb7b6cb7,
        0x26cb686cb5f6cb556cb4c6cb436cb396cb306cb276cb1e6cb156cb0c6cb036ca,
        0xfa6caf16cae86cae06cad76cace6cac66cabd6cab46caac6caa46ca9b6ca936c,
        0xa8b6ca826ca7a6ca726ca6a6ca626ca5a6ca526ca4a6ca426ca3b6ca336ca2b6,
        0xca246ca1c6ca156ca0d6ca066c9fe6c9f76c9f06c9e96c9e16c9da6c9d36c9cc,
        0x6c9c56c9be6c9b86c9b16c9aa6c9a36c99d6c9966c9906c9896c9836c97c6c97,
        0x66c9706c9696c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c92e6c9,
        0x286c9226c91d6c9176c9126c90d6c9076c9026c8fd6c8f76c8f26c8ed6c8e86c,
        0x8e36c8de6c8d96c8d46c8d06c8cb6c8c66c8c26c8bd6c8b96c8b46c8b06c8ab6,
        0xc8a76c8a36c89f6c89a6c8966c8926c88e6c88a6c8866c8836c87f6c87b6c877,
        0x6c8746c8706c86d6c8696c8666c8636c85f6c85c6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8446c8416c83f6c83c6c8396c8376c8346c8326c8306c82d6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c8196c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 188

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
        checkHeight grid (reachTick 146 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 188 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 188 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 188 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 188 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 188 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 188 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P188
