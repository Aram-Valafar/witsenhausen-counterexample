import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3ee7b3ba7b3637b2eb7b2537b1a07b0ce7afe67aee67add07aca87ab7,
        0x27aa2e7a8dd7a7827a6207a4b87a34b7a1db7a06779ef379d7f79c0a79a96799,
        0x24797b579647794dd7937579211790b178f5578dfc78ca878b5678a0a788c278,
        0x77d7863d78501783c978295781657803977f1177ded77ccd77bb077a98779827,
        0x78717776377659775517744d7734d7724f771557705e76f6a76e7976d8b76c9f,
        0x76bb676ad1769ed7690d7682f767537667a765a3764cf763fd7632e762607619,
        0x5760cc7600575f4075e7d75dbc75cfd75c4075b8575acc75a157595f758ab757,
        0xf9757487569a755ec7554175497753ee75347752a2751fe7515b750ba7501b74,
        0xf7c74edf74e4474da974d1074c7874be274b4d74ab874a267499474903748747,
        0x47e674758746cc74641745b77452e744a6744207439a74315742917420e7418c,
        0x7410b7408b7400b73f8d73f0f73e9373e1773d9c73d2273ca973c3073bb973b4,
        0x273acc73a57739e27396e738fb7388973817737a773736736c773658735ea735,
        0x7d73510734a473439733ce73364732fb732927322a731c27315b730f57308f73,
        0x02a72fc572f6172efd72e9a72e3872dd672d7572d1472cb472c5472bf572b977,
        0x2b3872adb72a7e72a21729c5729697290e728b372859727ff727a67274d726f5,
        0x7269d72645725ee7259872541724ec7249672441723ed7239972345722f27229,
        0xf7224d721fb721a97215872107720b6720667201671fc771f7871f2971edb71e,
        0x8d71e3f71df271da571d5971d0d71cc171c7571c2a71bdf71b9571b4b71b0171,
        0xab771a6e71a25719dd719947194c71905718bd7187671830717e9717a37175d7,
        0x1718716d37168e7164971605715c07157d71539714f6714b3714707142e713eb,
        0x713aa7136871326712e5712a47126471223711e3711a47116471125710e5710a,
        0x7710687102a70feb70fae70f7070f3270ef570eb870e7c70e3f70e0370dc770d,
        0x8b70d4f70d1470cd970c9e70c6370c2970bee70bb470b7a70b4170b0770ace70,
        0xa9570a5c70a24709eb709b37097b709437090b708d47089d708667082f707f87,
        0x07c27078c7075670720706ea706b57067f7064a70615705e0705ac7057770543,
        0x7050f704db704a870474704417040e703db703a8703757034370310702de702a,
        0xc7027a7024970217701e6701b5701847015370122700f2700c17009170061700,
        0x31700016ffd26ffa26ff736ff446ff156fee66feb86fe896fe5b6fe2c6fdfe6f,
        0xdd06fda36fd756fd476fd1a6fced6fcc06fc936fc666fc396fc0d6fbe16fbb46,
        0xfb886fb5c6fb306fb056fad96faae6fa826fa576fa2c6fa016f9d76f9ac6f982,
        0x6f9576f92d6f9036f8d96f8af6f8856f85c6f8326f8096f7e06f7b66f78e6f76,
        0x56f73c6f7136f6eb6f6c26f69a6f6726f64a6f6226f5fa6f5d36f5ab6f5846f5,
        0x5c6f5356f50e6f4e76f4c06f49a6f4736f44d6f4266f4006f3da6f3b46f38e6f,
        0x3686f3426f31c6f2f76f2d26f2ac6f2876f2626f23d6f2186f1f36f1cf6f1aa6,
        0xf1866f1616f13d6f1196f0f56f0d16f0ad6f08a6f0666f0426f01f6effc6efd9,
        0x6efb56ef926ef6f6ef4d6ef2a6ef076eee56eec26eea06ee7e6ee5c6ee3a6ee1,
        0x86edf66edd46edb26ed916ed6f6ed4e6ed2d6ed0c6ecea6ecc96eca96ec886ec,
        0x676ec466ec266ec056ebe56ebc56eba56eb846eb646eb456eb256eb056eae56e,
        0xac66eaa66ea876ea686ea486ea296ea0a6e9eb6e9cc6e9ae6e98f6e9706e9526,
        0xe9336e9156e8f76e8d96e8ba6e89c6e87e6e8616e8436e8256e8086e7ea6e7cd,
        0x6e7af6e7926e7756e7586e73a6e71d6e7016e6e46e6c76e6aa6e68e6e6716e65,
        0x56e6396e61c6e6006e5e46e5c86e5ac6e5906e5746e5596e53d6e5216e5066e4,
        0xeb6e4cf6e4b46e4996e47e6e4636e4486e42d6e4126e3f76e3dc6e3c26e3a76e,
        0x38d6e3726e3586e33e6e3246e30a6e2f06e2d66e2bc6e2a26e2886e26f6e2556,
        0xe23c6e2226e2096e1ef6e1d66e1bd6e1a46e18b6e1726e1596e1406e1276e10f,
        0x6e0f66e0de6e0c56e0ad6e0946e07c6e0646e04c6e0346e01c6e0046dfec6dfd,
        0x46dfbc6dfa56df8d6df756df5e6df466df2f6df186df016dee96ded26debb6de,
        0xa46de8e6de776de606de496de336de1c6de066ddef6ddd96ddc26ddac6dd966d,
        0xd806dd6a6dd546dd3e6dd286dd126dcfc6dce76dcd16dcbc6dca66dc916dc7b6,
        0xdc666dc516dc3b6dc266dc116dbfc6dbe76dbd26dbbe6dba96db946db7f6db6b,
        0x6db566db426db2e6db196db056daf16dadc6dac86dab46daa06da8c6da796da6,
        0x56da516da3d6da2a6da166da036d9ef6d9dc6d9c86d9b56d9a26d98f6d97c6d9,
        0x696d9566d9436d9306d91d6d90a6d8f76d8e56d8d26d8c06d8ad6d89b6d8886d,
        0x8766d8646d8526d83f6d82d6d81b6d8096d7f76d7e66d7d46d7c26d7b06d79f6,
        0xd78d6d77c6d76a6d7596d7476d7366d7256d7146d7026d6f16d6e06d6cf6d6be,
        0x6d6ae6d69d6d68c6d67b6d66b6d65a6d6496d6396d6296d6186d6086d5f86d5e,
        0x76d5d76d5c76d5b76d5a76d5976d5876d5776d5686d5586d5486d5396d5296d5,
        0x196d50a6d4fb6d4eb6d4dc6d4cd6d4bd6d4ae6d49f6d4906d4816d4726d4636d,
        0x4546d4466d4376d4286d41a6d40b6d3fd6d3ee6d3e06d3d16d3c36d3b56d3a76,
        0xd3986d38a6d37c6d36e6d3606d3526d3456d3376d3296d31b6d30e6d3006d2f3,
        0x6d2e56d2d86d2ca6d2bd6d2b06d2a26d2956d2886d27b6d26e6d2616d2546d24,
        0x76d23b6d22e6d2216d2146d2086d1fb6d1ef6d1e26d1d66d1c96d1bd6d1b16d1,
        0xa56d1996d18c6d1806d1746d1686d15d6d1516d1456d1396d12d6d1226d1166d,
        0x10b6d0ff6d0f46d0e86d0dd6d0d26d0c66d0bb6d0b06d0a56d09a6d08f6d0846,
        0xd0796d06e6d0646d0596d04e6d0446d0396d02e6d0246d0196d00f6d0056cffa,
        0x6cff06cfe66cfdc6cfd26cfc86cfbe6cfb46cfaa6cfa06cf966cf8d6cf836cf7,
        0x96cf706cf666cf5d6cf536cf4a6cf416cf376cf2e6cf256cf1c6cf136cf0a6cf,
        0x016cef86ceef6cee66cedd6ced56cecc6cec36cebb6ceb26ceaa6cea16ce996c,
        0xe916ce886ce806ce786ce706ce686ce606ce586ce506ce486ce406ce386ce316,
        0xce296ce216ce1a6ce126ce0b6ce046cdfc6cdf56cdee6cde66cddf6cdd86cdd1,
        0x6cdca6cdc36cdbc6cdb56cdaf6cda86cda16cd9b6cd946cd8d6cd876cd806cd7,
        0xa6cd746cd6d6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd316cd,
        0x2c6cd266cd206cd1b6cd156cd106cd0b6cd056cd006ccfb6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd36ccce6ccc96ccc46ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5b6cc576cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f77b3d47b38e7b3277b29f7b1f97b1377b0597af657ae5a7ad3b7ac0c7aac,
        0xe7a9847a82e7a6cf7a56a7a3ff7a2917a11f79fab79e3779cc279b4e799db798,
        0x6b796fc7959079427792c17915f7900178ea678d5078bfd78aae789647881e78,
        0x6db7859e784637832d781fc780ce77fa477e7e77d5c77c3e77b2377a0c778f97,
        0x77e9776dd775d4774ce773cc772cd771d1770d976fe376ef176e0176d1476c2a,
        0x76b4376a5e7697c7689d767c0766e67660e765397646676395762c6761fa7613,
        0x07606875fa275ede75e1c75d5c75c9e75be275b2875a70759b97590475852757,
        0xa0756f17564375596754eb754427539a752f475250751ac7510a7506a74fcb74,
        0xf2d74e9174df674d5c74cc474c2d74b9774b0274a6f749dc7494b748bb7482c7,
        0x479f7471274686745fc74573744ea74463743dc74357742d37424f741cd7414b,
        0x740ca7404b73fcc73f4e73ed173e5573dd973d5f73ce573c6c73bf473b7d73b0,
        0x773a9173a1c739a873935738c273850737df7376e736ff7369073621735b3735,
        0x46734da7346e73403733997332f732c67325e731f67318e73128730c27305c72,
        0xff772f9372f2f72ecc72e6972e0772da672d4472ce472c8472c2572bc672b677,
        0x2b0972aac72a4f729f3729977293b728e1728867282c727d37277972721726c9,
        0x726717261a725c37256c72516724c17246c72417723c37236f7231c722c87227,
        0x672224721d2721807212f720de7208e7203e71fef71f9f71f5071f0271eb471e,
        0x6671e1971dcc71d7f71d3371ce771c9b71c5071c0571bba71b7071b2671adc71,
        0xa9371a4a71a01719b87197071929718e17189a718537180c717c6717807173b7,
        0x16f5716b07166b71627715e27159e7155b71517714d4714917144f7140c713ca,
        0x713897134771306712c5712847124471203711c3711847114471105710c67108,
        0x7710497100a70fcc70f8f70f5170f1470ed770e9a70e5d70e2170de570da970d,
        0x6d70d3270cf670cbb70c8070c4670c0b70bd170b9770b5d70b2470aeb70ab170,
        0xa7970a4070a07709cf709977095f70927708f0708b8708817084a70814707dd7,
        0x07a7707717073b70705706cf7069a7066570630705fb705c6705927055d70529,
        0x704f5704c17048e7045a70427703f4703c17038e7035c70329702f7702c57029,
        0x37026170230701fe701cd7019c7016b7013a7010a700d9700a97007970049700,
        0x196ffea6ffba6ff8b6ff5c6ff2c6fefe6fecf6fea06fe726fe436fe156fde76f,
        0xdb96fd8c6fd5e6fd316fd036fcd66fca96fc7c6fc506fc236fbf76fbca6fb9e6,
        0xfb726fb466fb1b6faef6fac36fa986fa6d6fa426fa176f9ec6f9c16f9976f96c,
        0x6f9426f9186f8ee6f8c46f89a6f8706f8476f81d6f7f46f7cb6f7a26f7796f75,
        0x06f7286f6ff6f6d76f6ae6f6866f65e6f6366f60e6f5e76f5bf6f5976f5706f5,
        0x496f5226f4fb6f4d46f4ad6f4866f4606f4396f4136f3ed6f3c76f3a16f37b6f,
        0x3556f32f6f30a6f2e46f2bf6f29a6f2756f24f6f22b6f2066f1e16f1bc6f1986,
        0xf1746f14f6f12b6f1076f0e36f0bf6f09b6f0786f0546f0316f00d6efea6efc7,
        0x6efa46ef816ef5e6ef3b6ef196eef66eed46eeb16ee8f6ee6d6ee4b6ee296ee0,
        0x76ede56edc36eda26ed806ed5f6ed3d6ed1c6ecfb6ecda6ecb96ec986ec776ec,
        0x576ec366ec166ebf56ebd56ebb56eb956eb746eb556eb356eb156eaf56ead66e,
        0xab66ea976ea776ea586ea396ea1a6e9fb6e9dc6e9bd6e99e6e9806e9616e9436,
        0xe9246e9066e8e86e8c96e8ab6e88d6e8706e8526e8346e8166e7f96e7db6e7be,
        0x6e7a06e7836e7666e7496e72c6e70f6e6f26e6d56e6b96e69c6e6806e6636e64,
        0x76e62a6e60e6e5f26e5d66e5ba6e59e6e5826e5666e54b6e52f6e5146e4f86e4,
        0xdd6e4c26e4a66e48b6e4706e4556e43a6e41f6e4046e3ea6e3cf6e3b56e39a6e,
        0x3806e3656e34b6e3316e3176e2fd6e2e36e2c96e2af6e2956e27b6e2626e2486,
        0xe22f6e2156e1fc6e1e36e1ca6e1b06e1976e17e6e1656e14d6e1346e11b6e102,
        0x6e0ea6e0d16e0b96e0a06e0886e0706e0586e0406e0286e0106dff86dfe06dfc,
        0x86dfb06df996df816df6a6df526df3b6df236df0c6def56dede6dec76deb06de,
        0x996de826de6b6de556de3e6de276de116ddfa6dde46ddce6ddb76dda16dd8b6d,
        0xd756dd5f6dd496dd336dd1d6dd076dcf26dcdc6dcc66dcb16dc9b6dc866dc716,
        0xdc5b6dc466dc316dc1c6dc076dbf26dbdd6dbc86dbb36db9e6db8a6db756db61,
        0x6db4c6db386db236db0f6dafb6dae76dad26dabe6daaa6da966da826da6f6da5,
        0xb6da476da336da206da0c6d9f96d9e56d9d26d9bf6d9ab6d9986d9856d9726d9,
        0x5f6d94c6d9396d9266d9136d9016d8ee6d8db6d8c96d8b66d8a46d8926d87f6d,
        0x86d6d85b6d8486d8366d8246d8126d8006d7ee6d7dd6d7cb6d7b96d7a76d7966,
        0xd7846d7736d7616d7506d73f6d72d6d71c6d70b6d6fa6d6e96d6d86d6c76d6b6,
        0x6d6a56d6946d6846d6736d6626d6526d6416d6316d6206d6106d6006d5ef6d5d,
        0xf6d5cf6d5bf6d5af6d59f6d58f6d57f6d56f6d5606d5506d5406d5316d5216d5,
        0x126d5026d4f36d4e46d4d46d4c56d4b66d4a76d4986d4896d47a6d46b6d45c6d,
        0x44d6d43e6d4306d4216d4126d4046d3f56d3e76d3d96d3ca6d3bc6d3ae6d39f6,
        0xd3916d3836d3756d3676d3596d34b6d33e6d3306d3226d3156d3076d2f96d2ec,
        0x6d2de6d2d16d2c46d2b66d2a96d29c6d28f6d2826d2756d2686d25b6d24e6d24,
        0x16d2346d2276d21b6d20e6d2016d1f56d1e86d1dc6d1d06d1c36d1b76d1ab6d1,
        0x9f6d1936d1866d17a6d16e6d1636d1576d14b6d13f6d1336d1286d11c6d1106d,
        0x1056d0f96d0ee6d0e36d0d76d0cc6d0c16d0b66d0ab6d0a06d0956d08a6d07f6,
        0xd0746d0696d05e6d0536d0496d03e6d0346d0296d01f6d0146d00a6d0006cff5,
        0x6cfeb6cfe16cfd76cfcd6cfc36cfb96cfaf6cfa56cf9b6cf926cf886cf7e6cf7,
        0x56cf6b6cf616cf586cf4f6cf456cf3c6cf336cf2a6cf206cf176cf0e6cf056ce,
        0xfc6cef36ceeb6cee26ced96ced06cec86cebf6ceb66ceae6cea66ce9d6ce956c,
        0xe8c6ce846ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3c6ce356ce2d6,
        0xce256ce1e6ce166ce0f6ce076ce006cdf96cdf16cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdab6cda56cd9e6cd976cd916cd8a6cd846cd7d6cd7,
        0x76cd716cd6a6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd346cd2f6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccb6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 205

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
        checkHeight grid (reachTick 147 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 205 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 205 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 205 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 205 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 205 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 205 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P205
