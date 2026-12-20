import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P146

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006c7fa6c7ea6c7cf6c7a86c7776c73c6c6f66c6a76c64d6c5ea6c57d6c50,
        0x76c4896c4026c3736c2dc6c23e6c1996c0ed6c03b6bf836bec56be026bd3a6bc,
        0x6d6bb9c6bac76b9ee6b9126b8326b7506b66b6b5846b49b6b3af6b2c26b1d36b,
        0x0e36aff36af006ae0d6ad1a6ac266ab326aa3d6a9486a8546a75f6a66b6a5766,
        0xa4836a38f6a29d6a1aa6a0b969fc869ed769de869cfa69c0c69b1f69a3469949,
        0x6985f697766968f695a8694c3693df692fc6921a691396905968f7b68e9e68dc,
        0x268ce768c0d68b3568a5e68988688b3687df6870d6863c6856c6849d683d0683,
        0x04682386816f680a667fde67f1867e5267d8e67ccb67c0a67b4967a89679cb67,
        0x90e6785167796676dc676236756b674b4673ff6734a67296671e367132670816,
        0x6fd166f2366e7566dc866d1d66c7266bc866b1f66a77669d06692a66885667e0,
        0x6673d6669a665f966558664b8664196637a662dd66240661a56610a6607065fd,
        0x665f3e65ea665e0f65d7965ce365c4f65bbb65b2765a9565a0365972658e2658,
        0x52657c465735656a86561b6558f6550465479653ef65365652dd65254651cd65,
        0x146650c06503a64fb564f3164ead64e2a64da864d2664ca464c2464ba364b246,
        0x4aa564a26649a86492b648ae64832647b66473b646c064646645cd64554644db,
        0x64463643ec64375642fe64288642136419e64129640b56404163fce63f5c63ee,
        0xa63e7863e0763d9663d2663cb663c4663bd763b6963afb63a8d63a20639b3639,
        0x47638db6386f638046379a6372f636c56365c635f36358a63522634ba6345363,
        0x3eb633856331f632b963253631ee6318963125630c16305d62ff962f9762f346,
        0x2ed262e7062e0e62dad62d4c62cec62c8b62c2c62bcc62b6d62b0e62ab062a52,
        0x629f46299662939628dc6288062823627c86276c62711626b66265b62601625a,
        0x76254d624f46249a62442623e96239162339622e16228a62233621dc62185621,
        0x2f620d9620846202e61fd961f8461f3061edb61e8761e3461de061d8d61d3a61,
        0xce761c9561c4361bf161b9f61b4e61afd61aac61a5b61a0b619ba6196b6191b6,
        0x18cc6187c6182e617df6179061742616f4616a7616596160c615bf6157261526,
        0x614d96148d61441613f6613aa6135f61314612c96127f61235611ea611a16115,
        0x76110e610c46107b6103360fea60fa260f5960f1160eca60e8260e3b60df460d,
        0xad60d6660d2060cd960c9360c4d60c0860bc260b7d60b3860af360aae60a6a60,
        0xa25609e16099d6095960916608d26088f6084c60809607c76078460742607006,
        0x06be6067c6063b605f9605b86057760536604f6604b56047560435603f5603b5,
        0x6037560336602f7602b8602796023a601fb601bd6017f6014160103600c56008,
        0x76004a6000d5ffd05ff935ff565ff195fedd5fea15fe655fe295fded5fdb15fd,
        0x765fd3a5fcff5fcc45fc895fc4f5fc145fbda5fb9f5fb655fb2b5faf25fab85f,
        0xa7e5fa455fa0c5f9d35f99a5f9615f9295f8f05f8b85f8805f8485f8105f7d85,
        0xf7a15f7695f7325f6fb5f6c45f68d5f6565f61f5f5e95f5b35f57c5f5465f511,
        0x5f4db5f4a55f4705f43a5f4055f3d05f39b5f3665f3325f2fd5f2c95f2945f26,
        0x05f22c5f1f85f1c55f1915f15e5f12a5f0f75f0c45f0915f05e5f02b5eff95ef,
        0xc65ef945ef625ef305eefe5eecc5ee9a5ee695ee375ee065edd55eda45ed735e,
        0xd425ed115ece15ecb05ec805ec505ec205ebf05ebc05eb905eb615eb315eb025,
        0xead25eaa35ea745ea455ea175e9e85e9b95e98b5e95d5e92f5e9005e8d35e8a5,
        0x5e8775e8495e81c5e7ee5e7c15e7945e7675e73a5e70d5e6e15e6b45e6875e65,
        0xb5e62f5e6035e5d75e5ab5e57f5e5535e5285e4fc5e4d15e4a55e47a5e44f5e4,
        0x245e3f95e3cf5e3a45e37a5e34f5e3255e2fb5e2d15e2a75e27d5e2535e2295e,
        0x2005e1d65e1ad5e1845e15b5e1325e1095e0e05e0b75e08f5e0665e03e5e0155,
        0xdfed5dfc55df9d5df755df4d5df265defe5ded65deaf5de885de615de3a5de13,
        0x5ddec5ddc55dd9e5dd785dd515dd2b5dd045dcde5dcb85dc925dc6c5dc465dc2,
        0x15dbfb5dbd65dbb05db8b5db665db415db1b5daf75dad25daad5da885da645da,
        0x3f5da1b5d9f75d9d35d9af5d98b5d9675d9435d91f5d8fc5d8d85d8b55d8915d,
        0x86e5d84b5d8285d8055d7e25d7bf5d79d5d77a5d7585d7355d7135d6f15d6cf5,
        0xd6ad5d68b5d6695d6475d6265d6045d5e35d5c15d5a05d57f5d55e5d53d5d51c,
        0x5d4fb5d4da5d4ba5d4995d4785d4585d4385d4185d3f75d3d75d3b85d3985d37,
        0x85d3585d3395d3195d2fa5d2da5d2bb5d29c5d27d5d25e5d23f5d2205d2025d1,
        0xe35d1c55d1a65d1885d16a5d14b5d12d5d10f5d0f15d0d45d0b65d0985d07b5d,
        0x05d5d0405d0225d0055cfe85cfcb5cfae5cf915cf745cf585cf3b5cf1e5cf025,
        0xcee65cec95cead5ce915ce755ce595ce3d5ce215ce065cdea5cdcf5cdb35cd98,
        0x5cd7c5cd615cd465cd2b5cd105ccf55ccdb5ccc05cca55cc8b5cc705cc565cc3,
        0xc5cc225cc075cbed5cbd45cbba5cba05cb865cb6d5cb535cb3a5cb205cb075ca,
        0xee5cad55cabc5caa35ca8a5ca715ca585ca405ca275ca0f5c9f75c9de5c9c65c,
        0x9ae5c9965c97e5c9665c94e5c9375c91f5c9075c8f05c8d95c8c15c8aa5c8935,
        0xc87c5c8655c84e5c8375c8215c80a5c7f35c7dd5c7c65c7b05c79a5c7845c76e,
        0x5c7585c7425c72c5c7165c7005c6eb5c6d55c6c05c6ab5c6955c6805c66b5c65,
        0x65c6415c62c5c6175c6035c5ee5c5da5c5c55c5b15c59d5c5885c5745c5605c5,
        0x4c5c5385c5245c5115c4fd5c4ea5c4d65c4c35c4af5c49c5c4895c4765c4635c,
        0x4505c43d5c42a5c4185c4055c3f35c3e05c3ce5c3bc5c3a95c3975c3855c3735,
        0xc3615c3505c33e5c32c5c31b5c3095c2f85c2e75c2d55c2c45c2b35c2a25c291,
        0x5c2815c2705c25f5c24f5c23e5c22e5c21d5c20d5c1fd5c1ed5c1dd5c1cd5c1b,
        0xd5c1ad5c19e5c18e5c17f5c16f5c1605c1505c1415c1325c1235c1145c1055c0,
        0xf75c0e85c0d95c0cb5c0bc5c0ae5c0a05c0915c0835c0755c0675c0595c04c5c,
        0x03e5c0305c0235c0155c0085bffb5bfed5bfe05bfd35bfc65bfb95bfac5bfa05,
        0xbf935bf865bf7a5bf6e5bf615bf555bf495bf3d5bf315bf255bf195bf0d5bf02,
        0x5bef65beeb5bedf5bed45bec95bebe5beb35bea85be9d5be925be875be7d5be7,
        0x25be685be5d5be535be495be3f5be355be2b5be215be175be0d5be045bdfa5bd,
        0xf15bde75bdde5bdd55bdcc5bdc35bdba5bdb15bda85bd9f5bd975bd8e5bd865b,
        0xd7e5bd755bd6d5bd655bd5d5bd555bd4d5bd465bd3e5bd365bd2f5bd285bd205,
        0xbd195bd125bd0b5bd045bcfd5bcf65bcf05bce95bce35bcdc5bcd65bcd05bcca,
        0x5bcc45bcbe5bcb85bcb25bcac5bca75bca15bc9c5bc965bc915bc8c5bc875bc8,
        0x25bc7d5bc785bc745bc6f5bc6a5bc665bc625bc5d5bc595bc555bc515bc4d5bc,
        0x4a5bc465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc245b,
        0xc215bc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6c7fd6c7f26c7dc6c7bb6c7906c75a6c7196c6ce6c67a6c61b6c5b36c5426c4c,
        0x86c4456c3ba6c3276c28d6c1eb6c1436c0946bfde6bf236be636bd9d6bcd36bc,
        0x046bb316ba5a6b97f6b8a16b7c06b6dd6b5f76b50f6b4246b3386b24a6b15b6b,
        0x06a6af796ae866ad936ac9f6abab6aab76a9c26a8ce6a7d96a6e46a5f06a4fc6,
        0xa4086a3156a2236a1316a04069f4f69e5f69d7069c8269b9569aa9699be698d3,
        0x697ea697026961b69535694506936d6928a691a9690c968fea68f0c68e2f68d5,
        0x468c7968ba168ac9689f26891d6884968776686a4685d4685046843668369682,
        0x9e681d36810a6804267f7b67eb567df067d2d67c6a67ba967ae967a2a6796c67,
        0x8af677f3677396767f675c76751067459673a4672f06723c6718a670d9670296,
        0x6f7a66ecc66e1e66d7266cc766c1d66b7366acb66a236697d668d7668326678e,
        0x666eb66649665a86650866468663c96632b6628e661f266157660bc6602365f8,
        0xa65ef265e5a65dc465d2e65c9965c0465b7165ade65a4c659bb6592a6589a658,
        0x0b6577c656ee65661655d565549654be65434653aa6532165298652116518965,
        0x1036507d64ff864f7364eef64e6c64de964d6664ce564c6464be364b6364ae46,
        0x4a65649e76496a648ec64870647f464779646fe646836460964590645176449f,
        0x64427643b064339642c36424d641d864163640ef6407b6400863f9563f2363eb,
        0x163e3f63dce63d5e63cee63c7e63c0f63ba063b3263ac463a56639e96397d639,
        0x11638a56383a637cf63764636fa6369163627635be63556634ee634866341f63,
        0x3b863352632eb6328663220631bb63157630f26308f6302b62fc862f6562f036,
        0x2ea162e3f62dde62d7c62d1c62cbb62c5b62bfc62b9d62b3e62adf62a8162a23,
        0x629c5629686290b628ae62851627f56279a6273e626e3626886262e625d46257,
        0xa62520624c76246e62415623bd623656230d622b56225e62207621b16215a621,
        0x04620ae620596200461faf61f5a61f0561eb161e5d61e0a61db661d6361d1161,
        0xcbe61c6c61c1a61bc861b7661b2561ad461a8361a33619e36199261943618f36,
        0x18a46185561806617b8617696171b616cd6168061632615e5615986154c614ff,
        0x614b3614676141b613d06138561339612ef612a46125a6120f611c56117c6113,
        0x2610e9610a0610576100e60fc660f7d60f3560eee60ea660e5f60e1760dd060d,
        0x8960d4360cfc60cb660c7060c2a60be560b9f60b5a60b1560ad060a8c60a4760,
        0xa03609bf6097b60938608f4608b16086e6082b607e8607a56076360721606df6,
        0x069d6065b6061a605d9605986055760516604d5604956045560415603d560395,
        0x6035660316602d760298602596021b601dc6019e6016060122600e4600a66006,
        0x96002b5ffee5ffb15ff745ff385fefb5febf5fe835fe475fe0b5fdcf5fd935fd,
        0x585fd1d5fce25fca75fc6c5fc315fbf75fbbd5fb825fb485fb0e5fad55fa9b5f,
        0xa625fa295f9ef5f9b65f97e5f9455f90c5f8d45f89c5f8645f82c5f7f45f7bc5,
        0xf7855f74d5f7165f6df5f6a85f6715f63b5f6045f5ce5f5985f5615f52b5f4f6,
        0x5f4c05f48a5f4555f4205f3eb5f3b65f3815f34c5f3175f2e35f2af5f27a5f24,
        0x65f2125f1df5f1ab5f1775f1445f1115f0dd5f0aa5f0785f0455f0125efe05ef,
        0xad5ef7b5ef495ef175eee55eeb35ee825ee505ee1f5eded5edbc5ed8b5ed5a5e,
        0xd2a5ecf95ecc95ec985ec685ec385ec085ebd85eba85eb785eb495eb195eaea5,
        0xeabb5ea8c5ea5d5ea2e5e9ff5e9d15e9a25e9745e9465e9185e8e95e8bc5e88e,
        0x5e8605e8335e8055e7d85e7ab5e77d5e7505e7245e6f75e6ca5e69e5e6715e64,
        0x55e6195e5ed5e5c15e5955e5695e53d5e5125e4e65e4bb5e4905e4655e43a5e4,
        0x0f5e3e45e3b95e38f5e3645e33a5e3105e2e65e2bc5e2925e2685e23e5e2155e,
        0x1eb5e1c25e1985e16f5e1465e11d5e0f45e0cb5e0a35e07a5e0525e0295e0015,
        0xdfd95dfb15df895df615df395df125deea5dec35de9b5de745de4d5de265ddff,
        0x5ddd85ddb15dd8b5dd645dd3e5dd185dcf15dccb5dca55dc7f5dc595dc345dc0,
        0xe5dbe85dbc35db9e5db785db535db2e5db095dae45dabf5da9b5da765da525da,
        0x2d5da095d9e55d9c15d99d5d9795d9555d9315d90d5d8ea5d8c65d8a35d8805d,
        0x85d5d83a5d8175d7f45d7d15d7ae5d78c5d7695d7475d7245d7025d6e05d6be5,
        0xd69c5d67a5d6585d6365d6155d5f35d5d25d5b15d58f5d56e5d54d5d52c5d50b,
        0x5d4eb5d4ca5d4a95d4895d4685d4485d4285d4085d3e75d3c75d3a85d3885d36,
        0x85d3485d3295d3095d2ea5d2cb5d2ac5d28d5d26e5d24f5d2305d2115d1f25d1,
        0xd45d1b55d1975d1795d15a5d13c5d11e5d1005d0e25d0c55d0a75d0895d06c5d,
        0x04e5d0315d0145cff75cfd95cfbc5cf9f5cf835cf665cf495cf2d5cf105cef45,
        0xced75cebb5ce9f5ce835ce675ce4b5ce2f5ce135cdf85cddc5cdc15cda55cd8a,
        0x5cd6f5cd545cd395cd1e5cd035cce85cccd5ccb35cc985cc7e5cc635cc495cc2,
        0xf5cc145cbfa5cbe05cbc75cbad5cb935cb795cb605cb465cb2d5cb145cafa5ca,
        0xe15cac85caaf5ca965ca7e5ca655ca4c5ca345ca1b5ca035c9ea5c9d25c9ba5c,
        0x9a25c98a5c9725c95a5c9425c92b5c9135c8fc5c8e45c8cd5c8b65c89f5c8875,
        0xc8705c8595c8435c82c5c8155c7ff5c7e85c7d25c7bb5c7a55c78f5c7795c763,
        0x5c74d5c7375c7215c70b5c6f65c6e05c6cb5c6b55c6a05c68b5c6765c6615c64,
        0xc5c6375c6225c60d5c5f85c5e45c5cf5c5bb5c5a75c5925c57e5c56a5c5565c5,
        0x425c52e5c51b5c5075c4f35c4e05c4cc5c4b95c4a65c4935c47f5c46c5c4595c,
        0x4475c4345c4215c40e5c3fc5c3e95c3d75c3c55c3b25c3a05c38e5c37c5c36a5,
        0xc3595c3475c3355c3245c3125c3015c2ef5c2de5c2cd5c2bc5c2ab5c29a5c289,
        0x5c2785c2675c2575c2465c2365c2255c2155c2055c1f55c1e55c1d55c1c55c1b,
        0x55c1a55c1965c1865c1775c1675c1585c1495c13a5c12b5c11c5c10d5c0fe5c0,
        0xef5c0e15c0d25c0c35c0b55c0a75c0985c08a5c07c5c06e5c0605c0525c0455c,
        0x0375c0295c01c5c00f5c0015bff45bfe75bfda5bfcd5bfc05bfb35bfa65bf995,
        0xbf8d5bf805bf745bf675bf5b5bf4f5bf435bf375bf2b5bf1f5bf135bf085befc,
        0x5bef15bee55beda5bece5bec35beb85bead5bea25be975be8d5be825be775be6,
        0xd5be625be585be4e5be445be3a5be305be265be1c5be125be085bdff5bdf55bd,
        0xec5bde35bdd95bdd05bdc75bdbe5bdb55bdac5bda45bd9b5bd935bd8a5bd825b,
        0xd795bd715bd695bd615bd595bd515bd495bd425bd3a5bd335bd2b5bd245bd1d5,
        0xbd165bd0e5bd075bd015bcfa5bcf35bcec5bce65bcdf5bcd95bcd35bccd5bcc7,
        0x5bcc15bcbb5bcb55bcaf5bca95bca45bc9e5bc995bc945bc8f5bc895bc845bc7,
        0xf5bc7b5bc765bc715bc6d5bc685bc645bc605bc5b5bc575bc535bc4f5bc4c5bc,
        0x485bc445bc415bc3d5bc3a5bc375bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 146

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
        checkHeight grid (reachTick 79 146) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 146 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 146 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 146 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 146 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 146 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P146
