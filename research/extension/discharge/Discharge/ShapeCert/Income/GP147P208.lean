import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfe67bf997bf1a7be6b7bd907bc907bb687ba237b8c17b7477b5b97b41,
        0xd7b2747b0c17af067ad477ab867a9c47a8027a6417a4847a2cb7a11579f6379d,
        0xb779c1179a6f798d57973f795af79427792a47912778fb178e3f78cd578b7078,
        0xa10788b77876278613784c978385782467810b77fd577ea577d7877c5077b2c7,
        0x7a0d778f2777db776c8775b9774ad773a5772a1771a0770a376fa976eb276dbf,
        0x76cce76be176af776a0f7692a76848767697668d765b3764db76406763347626,
        0x476196760ca7600175f3a75e7575db275cf175c3275b7575aba75a017594a758,
        0x95757e17572f7567f755d07552475479753cf7532775281751dc751387509674,
        0xff674f5674eb974e1c74d8174ce874c4f74bb874b2274a8d749fa74968748d77,
        0x4847747b87472b7469e7461374588744ff74477743f074369742e474260741dd,
        0x7415b740d97405973fd973f5b73edd73e6073de473d6973cef73c7673bfd73b8,
        0x573b0e73a9873a23739ae7393a738c773855737e373772737027369373624735,
        0xb673549734dc73470734047339a73330732c67325d731f57318e73127730c073,
        0x05a72ff572f9172f2d72ec972e6672e0472da272d4172ce072c8072c2072bc17,
        0x2b6372b0572aa772a4a729ed7299172936728db7288072826727cc727737271a,
        0x726c27266a72612725bc725657250f724b9724647240f723bb7236772313722c,
        0x07226d7221b721c97217772126720d5720857203571fe571f9671f4771ef871e,
        0xaa71e5c71e0f71dc271d7571d2871cdc71c9171c4571bfa71baf71b6571b1b71,
        0xad171a8871a3f719f6719ad719657191d718d67188f7184871801717bb717757,
        0x172f716ea716a4716607161b715d7715937154f7150c714c8714867144371401,
        0x713be7137d7133b712fa712b97127871237711f7711b77117771138710f9710b,
        0xa7107b7103c70ffe70fc070f8270f4570f0770eca70e8d70e5170e1470dd870d,
        0x9c70d6070d2570cea70caf70c7470c3970bff70bc470b8b70b5170b1770ade70,
        0xaa570a6c70a33709fb709c27098a709527091a708e3708ac708747083e708077,
        0x07d07079a707647072e706f8706c27068d7065870623705ee705b97058570550,
        0x7051c704e8704b5704817044d7041a703e7703b4703817034f7031d702ea702b,
        0x8702867025570223701f2701c07018f7015e7012e700fd700cd7009c7006c700,
        0x3c7000c6ffdd6ffad6ff7e6ff4f6ff206fef16fec26fe936fe656fe376fe096f,
        0xddb6fdad6fd7f6fd516fd246fcf76fcca6fc9d6fc706fc436fc176fbea6fbbe6,
        0xfb926fb666fb3a6fb0e6fae26fab76fa8c6fa606fa356fa0a6f9e06f9b56f98a,
        0x6f9606f9366f90b6f8e16f8b76f88e6f8646f83b6f8116f7e86f7bf6f7966f76,
        0xd6f7446f71b6f6f36f6ca6f6a26f67a6f6526f62a6f6026f5da6f5b36f58b6f5,
        0x646f53d6f5166f4ef6f4c86f4a16f47a6f4546f42d6f4076f3e16f3bb6f3956f,
        0x36f6f3496f3236f2fe6f2d86f2b36f28e6f2696f2446f21f6f1fa6f1d56f1b16,
        0xf18c6f1686f1446f11f6f0fb6f0d76f0b46f0906f06c6f0496f0256f0026efdf,
        0x6efbb6ef986ef756ef536ef306ef0d6eeeb6eec86eea66ee836ee616ee3f6ee1,
        0xd6edfb6edda6edb86ed966ed756ed536ed326ed116ecf06eccf6ecae6ec8d6ec,
        0x6c6ec4c6ec2b6ec0a6ebea6ebca6ebaa6eb896eb696eb496eb2a6eb0a6eaea6e,
        0xacb6eaab6ea8c6ea6c6ea4d6ea2e6ea0f6e9f06e9d16e9b26e9936e9756e9566,
        0xe9386e9196e8fb6e8dd6e8bf6e8a16e8836e8656e8476e8296e80c6e7ee6e7d1,
        0x6e7b36e7966e7796e75c6e73f6e7226e7056e6e86e6cb6e6ae6e6926e6756e65,
        0x96e63c6e6206e6046e5e86e5cc6e5b06e5946e5786e55c6e5416e5256e50a6e4,
        0xee6e4d36e4b76e49c6e4816e4666e44b6e4306e4156e3fb6e3e06e3c56e3ab6e,
        0x3906e3766e35b6e3416e3276e30d6e2f36e2d96e2bf6e2a56e28b6e2726e2586,
        0xe23f6e2256e20c6e1f26e1d96e1c06e1a76e18e6e1756e15c6e1436e12a6e112,
        0x6e0f96e0e06e0c86e0af6e0976e07f6e0676e04e6e0366e01e6e0066dfee6dfd,
        0x76dfbf6dfa76df906df786df606df496df326df1a6df036deec6ded56debe6de,
        0xa76de906de796de626de4c6de356de1e6de086ddf16dddb6ddc56ddae6dd986d,
        0xd826dd6c6dd566dd406dd2a6dd146dcff6dce96dcd36dcbe6dca86dc936dc7d6,
        0xdc686dc536dc3e6dc286dc136dbfe6dbe96dbd46dbc06dbab6db966db816db6d,
        0x6db586db446db2f6db1b6db076daf36dade6daca6dab66daa26da8e6da7a6da6,
        0x76da536da3f6da2b6da186da046d9f16d9dd6d9ca6d9b76d9a46d9906d97d6d9,
        0x6a6d9576d9446d9316d91f6d90c6d8f96d8e66d8d46d8c16d8af6d89c6d88a6d,
        0x8786d8656d8536d8416d82f6d81d6d80b6d7f96d7e76d7d56d7c36d7b26d7a06,
        0xd78e6d77d6d76b6d75a6d7496d7376d7266d7156d7046d6f36d6e26d6d16d6c0,
        0x6d6af6d69e6d68d6d67d6d66c6d65b6d64b6d63a6d62a6d6196d6096d5f96d5e,
        0x96d5d86d5c86d5b86d5a86d5986d5886d5786d5696d5596d5496d53a6d52a6d5,
        0x1a6d50b6d4fc6d4ec6d4dd6d4ce6d4be6d4af6d4a06d4916d4826d4736d4646d,
        0x4556d4476d4386d4296d41b6d40c6d3fe6d3ef6d3e16d3d26d3c46d3b66d3a76,
        0xd3996d38b6d37d6d36f6d3616d3536d3456d3386d32a6d31c6d30f6d3016d2f3,
        0x6d2e66d2d86d2cb6d2be6d2b06d2a36d2966d2896d27c6d26f6d2626d2556d24,
        0x86d23b6d22e6d2226d2156d2086d1fc6d1ef6d1e36d1d66d1ca6d1be6d1b26d1,
        0xa56d1996d18d6d1816d1756d1696d15d6d1516d1466d13a6d12e6d1226d1176d,
        0x10b6d1006d0f46d0e96d0de6d0d26d0c76d0bc6d0b16d0a66d09b6d0906d0856,
        0xd07a6d06f6d0646d0596d04f6d0446d0396d02f6d0246d01a6d0106d0056cffb,
        0x6cff16cfe66cfdc6cfd26cfc86cfbe6cfb46cfaa6cfa16cf976cf8d6cf836cf7,
        0xa6cf706cf676cf5d6cf546cf4a6cf416cf386cf2e6cf256cf1c6cf136cf0a6cf,
        0x016cef86ceef6cee66cede6ced56cecc6cec46cebb6ceb36ceaa6cea26ce996c,
        0xe916ce896ce806ce786ce706ce686ce606ce586ce506ce486ce406ce396ce316,
        0xce296ce226ce1a6ce136ce0b6ce046cdfc6cdf56cdee6cde76cddf6cdd86cdd1,
        0x6cdca6cdc36cdbc6cdb66cdaf6cda86cda16cd9b6cd946cd8e6cd876cd816cd7,
        0xa6cd746cd6e6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd326cd,
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd056cd006ccfb6ccf66ccf06cceb6c,
        0xce66cce16ccdc6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bff37bfbf7bf597bec27bdfd7bd0f7bbfb7bac47b9707b8027b67e7b4e97b34,
        0x67b1987afe07ae237ac637aaa27a8e07a71f7a5607a3a47a1ed7a03979e8a79c,
        0xe179b3d7999f7980779675794e979363791e37906a78ef678d8878c2078abe78,
        0x9627880b786b97856d78426782e4781a77806f77f3c77e0d77ce377bbd77a9c7,
        0x797e77865777507763f77532774287732277220771217702576f2d76e3876d46,
        0x76c5776b6b76a827699c768b9767d8766fa7661f76546764707639d762cb761f,
        0xc7612f7606575f9d75ed775e1375d5175c9175bd375b1775a5d759a5758ef758,
        0x3a75788756d7756277557a754ce754237537b752d37522e75189750e77504674,
        0xfa674f0774e6a74dce74d3474c9b74c0374b6d74ad874a44749b17491f7488f7,
        0x47ff74771746e474658745cd74543744bb74433743ac74327742a27421e7419b,
        0x7411a740997401973f9a73f1c73e9e73e2273da773d2c73cb273c3973bc173b4,
        0xa73ad373a5d739e873974739017388e7381c737ab7373a736ca7365b735ed735,
        0x7f73512734a67343a733cf73365732fb7329273229731c17315a730f37308d73,
        0x02872fc372f5f72efb72e9872e3572dd372d7172d1072cb072c5072bf172b927,
        0x2b3472ad672a7872a1c729bf7296372908728ad72853727f97279f72746726ee,
        0x726967263e725e7725907253a724e47248e72439723e5723917233d722e97229,
        0x672244721f2721a07214f720fe720ad7205d7200d71fbd71f6e71f2071ed171e,
        0x8371e3571de871d9b71d4f71d0271cb671c6b71c2071bd571b8a71b4071af671,
        0xaac71a6371a1a719d27198971941718fa718b27186b71824717de71798717527,
        0x170c716c7716827163d715f9715b5715717152d714ea714a77146471422713df,
        0x7139d7135c7131a712d9712987125871217711d7711977115871118710d97109,
        0xa7105c7101d70fdf70fa170f6370f2670ee970eac70e6f70e3270df670dba70d,
        0x7e70d4370d0770ccc70c9170c5670c1c70be270ba770b6e70b3470afa70ac170,
        0xa8870a4f70a17709de709a67096e70936708ff708c7708907085970822707ec7,
        0x07b57077f7074970713706dd706a8706727063d70608705d47059f7056b70536,
        0x70502704ce7049b704677043470401703ce7039b703687033670303702d17029,
        0xf7026d7023c7020a701d9701a8701777014670115700e5700b47008470054700,
        0x246fff56ffc56ff966ff666ff376ff086fed96feab6fe7c6fe4e6fe206fdf26f,
        0xdc46fd966fd686fd3b6fd0d6fce06fcb36fc866fc596fc2d6fc006fbd46fba86,
        0xfb7c6fb506fb246faf86facd6faa16fa766fa4b6fa206f9f56f9ca6f9a06f975,
        0x6f94b6f9206f8f66f8cc6f8a36f8796f84f6f8266f7fc6f7d36f7aa6f7816f75,
        0x86f7306f7076f6df6f6b66f68e6f6666f63e6f6166f5ee6f5c76f59f6f5786f5,
        0x506f5296f5026f4db6f4b46f48e6f4676f4406f41a6f3f46f3ce6f3a86f3826f,
        0x35c6f3366f3116f2eb6f2c66f2a06f27b6f2566f2316f20c6f1e86f1c36f19e6,
        0xf17a6f1566f1316f10d6f0e96f0c56f0a26f07e6f05a6f0376f0136eff06efcd,
        0x6efaa6ef876ef646ef416ef1e6eefc6eed96eeb76ee956ee726ee506ee2e6ee0,
        0xc6edea6edc96eda76ed866ed646ed436ed216ed006ecdf6ecbe6ec9d6ec7d6ec,
        0x5c6ec3b6ec1b6ebfa6ebda6ebba6eb9a6eb796eb596eb3a6eb1a6eafa6eada6e,
        0xabb6ea9b6ea7c6ea5d6ea3e6ea1e6e9ff6e9e06e9c26e9a36e9846e9666e9476,
        0xe9296e90a6e8ec6e8ce6e8b06e8926e8746e8566e8386e81b6e7fd6e7df6e7c2,
        0x6e7a56e7876e76a6e74d6e7306e7136e6f66e6d96e6bd6e6a06e6836e6676e64,
        0xb6e62e6e6126e5f66e5da6e5be6e5a26e5866e56a6e54e6e5336e5176e4fc6e4,
        0xe06e4c56e4aa6e48f6e4746e4596e43e6e4236e4086e3ed6e3d36e3b86e39d6e,
        0x3836e3696e34e6e3346e31a6e3006e2e66e2cc6e2b26e2986e27f6e2656e24b6,
        0xe2326e2186e1ff6e1e66e1cd6e1b36e19a6e1816e1686e14f6e1376e11e6e105,
        0x6e0ed6e0d46e0bc6e0a36e08b6e0736e05a6e0426e02a6e0126dffa6dfe36dfc,
        0xb6dfb36df9b6df846df6c6df556df3d6df266df0f6def86dee06dec96deb26de,
        0x9b6de856de6e6de576de406de2a6de136ddfd6dde66ddd06ddba6dda36dd8d6d,
        0xd776dd616dd4b6dd356dd1f6dd0a6dcf46dcde6dcc96dcb36dc9d6dc886dc736,
        0xdc5d6dc486dc336dc1e6dc096dbf46dbdf6dbca6dbb56dba06db8c6db776db63,
        0x6db4e6db3a6db256db116dafd6dae86dad46dac06daac6da986da846da706da5,
        0xd6da496da356da226da0e6d9fb6d9e76d9d46d9c06d9ad6d99a6d9876d9746d9,
        0x616d94e6d93b6d9286d9156d9026d8f06d8dd6d8ca6d8b86d8a56d8936d8816d,
        0x86e6d85c6d84a6d8386d8266d8146d8026d7f06d7de6d7cc6d7bb6d7a96d7976,
        0xd7866d7746d7636d7516d7406d72f6d71d6d70c6d6fb6d6ea6d6d96d6c86d6b7,
        0x6d6a66d6966d6856d6746d6646d6536d6426d6326d6226d6116d6016d5f16d5e,
        0x06d5d06d5c06d5b06d5a06d5906d5806d5716d5616d5516d5416d5326d5226d5,
        0x136d5036d4f46d4e56d4d56d4c66d4b76d4a86d4996d48a6d47b6d46c6d45d6d,
        0x44e6d43f6d4316d4226d4136d4056d3f66d3e86d3d96d3cb6d3bd6d3af6d3a06,
        0xd3926d3846d3766d3686d35a6d34c6d33f6d3316d3236d3156d3086d2fa6d2ed,
        0x6d2df6d2d26d2c46d2b76d2aa6d29d6d28f6d2826d2756d2686d25b6d24e6d24,
        0x26d2356d2286d21b6d20f6d2026d1f66d1e96d1dd6d1d06d1c46d1b86d1ab6d1,
        0x9f6d1936d1876d17b6d16f6d1636d1576d14b6d1406d1346d1286d11d6d1116d,
        0x1056d0fa6d0ef6d0e36d0d86d0cd6d0c16d0b66d0ab6d0a06d0956d08a6d07f6,
        0xd0746d0696d05f6d0546d0496d03f6d0346d02a6d01f6d0156d00a6d0006cff6,
        0x6cfec6cfe16cfd76cfcd6cfc36cfb96cfaf6cfa56cf9c6cf926cf886cf7f6cf7,
        0x56cf6b6cf626cf586cf4f6cf466cf3c6cf336cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ced96ced16cec86cebf6ceb76ceae6cea66ce9d6ce956c,
        0xe8d6ce856ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3d6ce356ce2d6,
        0xce256ce1e6ce166ce0f6ce076ce006cdf96cdf16cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdab6cda56cd9e6cd976cd916cd8a6cd846cd7d6cd7,
        0x76cd716cd6a6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd346cd2f6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 208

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
        checkHeight grid (reachTick 147 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 208 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 208 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 208 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 208 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 208 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 208 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 208 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P208
