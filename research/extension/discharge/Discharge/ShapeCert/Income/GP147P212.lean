import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfd47cf527ce7e7cd5f7cbfd7ca677c89a7c6ac7c49e7c2797c0437be0,
        0x77bbc37b97d7b7387b4f87b2be7b08c7ae627ac3f7aa287a81c7a6197a41f7a2,
        0x307a04d79e7279ca279ada7991d79769795bf7941c79283790f178f6878de678,
        0xc6c78af97898d78827786c8785717841e782d27818b7804b77f0f77dd977ca87,
        0x7b7c77a547793277813776fa775e4774d2773c5772bc771b6770b476fb676ebb,
        0x76dc376ccf76bde76af176a067691e7683a76758766797659d764c3763ec7631,
        0x77624576176760a875fdd75f1575e4e75d8a75cc875c0875b4a75a8d759d3759,
        0x1b75865757b0756fd7564c7559d754f0754447539a752f17524a751a57510175,
        0x05e74fbd74f1e74e7f74de374d4774cad74c1474b7d74ae774a52749be7492c7,
        0x489b7480a7477b746ee74661745d57454b744c274439743b27432c742a674222,
        0x7419f7411d7409b7401b73f9b73f1d73e9f73e2273da673d2b73cb173c3873bb,
        0xf73b4773ad073a5a739e573970738fd7388a73817737a673735736c573655735,
        0xe7735797350b7349f73433733c87335d732f37328a73221731b973151730ea73,
        0x0847301f72fb972f5572ef172e8e72e2b72dc972d6772d0672ca572c4572be67,
        0x2b8772b2872aca72a6d72a10729b472958728fc728a172847727ed727937273a,
        0x726e17268972631725da725837252d724d7724817242c723d8723837232f722d,
        0xc7228972236721e47219272141720f07209f7204f71fff71faf71f6071f1171e,
        0xc371e7571e2771dda71d8d71d4071cf471ca871c5c71c1171bc671b7b71b3171,
        0xae771a9e71a5471a0b719c37197a71932718eb718a37185c71815717cf717897,
        0x1743716fd716b8716737162e715ea715a6715627151e714db714987145571412,
        0x713d07138e7134d7130b712ca712897124871208711c8711887114871109710c,
        0xa7108b7104c7100e70fd070f9270f5470f1770ed970e9c70e6070e2370de770d,
        0xab70d6f70d3370cf870cbd70c8270c4770c0d70bd270b9870b5e70b2570aeb70,
        0xab270a7970a4070a08709cf709977095f70927708f0708b8708817084a708137,
        0x07dc707a6707707073a70704706ce70699706637062e705f9705c5705907055c,
        0x70527704f3704c07048c7045870425703f2703bf7038c7035970327702f5702c,
        0x3702917025f7022d701fc701ca70199701687013770107700d6700a670076700,
        0x46700166ffe66ffb76ff876ff586ff296fefa6fecb6fe9c6fe6e6fe406fe116f,
        0xde36fdb56fd886fd5a6fd2d6fcff6fcd26fca56fc786fc4b6fc1f6fbf26fbc66,
        0xfb9a6fb6e6fb426fb166faea6fabf6fa936fa686fa3d6fa126f9e76f9bc6f992,
        0x6f9676f93d6f9136f8e96f8bf6f8956f86b6f8426f8186f7ef6f7c66f79d6f77,
        0x46f74b6f7226f6fa6f6d16f6a96f6816f6586f6306f6096f5e16f5b96f5926f5,
        0x6a6f5436f51c6f4f56f4ce6f4a76f4806f45a6f4336f40d6f3e76f3c16f39b6f,
        0x3756f34f6f3296f3046f2de6f2b96f2936f26e6f2496f2246f2006f1db6f1b66,
        0xf1926f16d6f1496f1256f1016f0dd6f0b96f0956f0716f04e6f02a6f0076efe4,
        0x6efc06ef9d6ef7a6ef576ef356ef126eeef6eecd6eeab6ee886ee666ee446ee2,
        0x26ee006edde6edbd6ed9b6ed796ed586ed376ed156ecf46ecd36ecb26ec916ec,
        0x716ec506ec2f6ec0f6ebee6ebce6ebae6eb8e6eb6e6eb4e6eb2e6eb0e6eaee6e,
        0xacf6eaaf6ea906ea706ea516ea326ea136e9f46e9d56e9b66e9976e9796e95a6,
        0xe93c6e91d6e8ff6e8e16e8c26e8a46e8866e8696e84b6e82d6e80f6e7f26e7d4,
        0x6e7b76e7996e77c6e75f6e7426e7256e7086e6eb6e6ce6e6b26e6956e6796e65,
        0xc6e6406e6236e6076e5eb6e5cf6e5b36e5976e57b6e55f6e5446e5286e50d6e4,
        0xf16e4d66e4ba6e49f6e4846e4696e44e6e4336e4186e3fd6e3e36e3c86e3ae6e,
        0x3936e3796e35e6e3446e32a6e3106e2f66e2dc6e2c26e2a86e28e6e2746e25b6,
        0xe2416e2286e20e6e1f56e1dc6e1c36e1a96e1906e1776e15e6e1466e12d6e114,
        0x6e0fb6e0e36e0ca6e0b26e0996e0816e0696e0516e0396e0216e0096dff16dfd,
        0x96dfc16dfa96df926df7a6df636df4b6df346df1d6df056deee6ded76dec06de,
        0xa96de926de7b6de646de4e6de376de206de0a6ddf36dddd6ddc76ddb06dd9a6d,
        0xd846dd6e6dd586dd426dd2c6dd166dd016dceb6dcd56dcc06dcaa6dc956dc7f6,
        0xdc6a6dc556dc3f6dc2a6dc156dc006dbeb6dbd66dbc16dbad6db986db836db6f,
        0x6db5a6db466db316db1d6db086daf46dae06dacc6dab86daa46da906da7c6da6,
        0x86da546da416da2d6da196da066d9f26d9df6d9cc6d9b86d9a56d9926d97f6d9,
        0x6c6d9596d9466d9336d9206d90d6d8fa6d8e86d8d56d8c36d8b06d89e6d88b6d,
        0x8796d8676d8546d8426d8306d81e6d80c6d7fa6d7e86d7d66d7c56d7b36d7a16,
        0xd7906d77e6d76d6d75b6d74a6d7396d7276d7166d7056d6f46d6e36d6d26d6c1,
        0x6d6b06d69f6d68e6d67e6d66d6d65c6d64c6d63b6d62b6d61a6d60a6d5fa6d5e,
        0xa6d5d96d5c96d5b96d5a96d5996d5896d5796d56a6d55a6d54a6d53b6d52b6d5,
        0x1b6d50c6d4fc6d4ed6d4de6d4cf6d4bf6d4b06d4a16d4926d4836d4746d4656d,
        0x4566d4476d4396d42a6d41b6d40d6d3fe6d3f06d3e16d3d36d3c56d3b66d3a86,
        0xd39a6d38c6d37e6d3706d3626d3546d3466d3386d32b6d31d6d30f6d3026d2f4,
        0x6d2e76d2d96d2cc6d2be6d2b16d2a46d2976d28a6d27c6d26f6d2626d2566d24,
        0x96d23c6d22f6d2226d2166d2096d1fc6d1f06d1e36d1d76d1cb6d1be6d1b26d1,
        0xa66d19a6d18e6d1826d1766d16a6d15e6d1526d1466d13a6d12f6d1236d1176d,
        0x10c6d1006d0f56d0e96d0de6d0d36d0c76d0bc6d0b16d0a66d09b6d0906d0856,
        0xd07a6d06f6d0646d05a6d04f6d0446d03a6d02f6d0256d01a6d0106d0066cffb,
        0x6cff16cfe76cfdd6cfd36cfc96cfbf6cfb56cfab6cfa16cf976cf8d6cf846cf7,
        0xa6cf706cf676cf5d6cf546cf4b6cf416cf386cf2f6cf266cf1c6cf136cf0a6cf,
        0x016cef86cef06cee76cede6ced56cecc6cec46cebb6ceb36ceaa6cea26ce996c,
        0xe916ce896ce816ce786ce706ce686ce606ce586ce506ce486ce416ce396ce316,
        0xce296ce226ce1a6ce136ce0b6ce046cdfd6cdf56cdee6cde76cde06cdd96cdd1,
        0x6cdca6cdc36cdbd6cdb66cdaf6cda86cda16cd9b6cd946cd8e6cd876cd816cd7,
        0xa6cd746cd6e6cd686cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd326cd,
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd056cd006ccfb6ccf66ccf16cceb6c,
        0xce66cce16ccdc6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cfea7cf937cee87cdee7ccac7cb2f7c97d7c79f7c5a17c3877c1597bf207bce,
        0x07ba9b7b8557b6137b3d67b1a07af727ad4c7ab2f7a91e7a7167a5187a3247a1,
        0x3b79f5c79d8779bbb799f97984079691794eb7934d791b87902a78ea578d2778,
        0xbb078a41788d8787767861b784c6783767822d780ea77fab77e7377d3f77c107,
        0x7ae7779c2778a1777857766e7755a7744b7733f77238771347703476f3776e3e,
        0x76d4976c5676b6776a7b76991768ab767c8766e87660a7652f7645776381762a,
        0xe761dd7610e7604275f7875eb175dec75d2875c6775ba875aeb75a3075977758,
        0xbf7580a75756756a5755f47554675499753ee753457529d751f775152750af75,
        0x00d74f6d74ece74e3174d9574cfa74c6074bc874b3274a9c74a0874975748e37,
        0x4852747c374734746a77461b74590745067447d743f57436f742e974264741e0,
        0x7415e740dc7405b73fdb73f5c73ede73e6073de473d6873cee73c7473bfb73b8,
        0x373b0c73a9573a1f739aa73936738c373850737de7376d736fd7368d7361e735,
        0xb073542734d573469733fd7339273328732be73255731ed731857311e730b773,
        0x05172fec72f8772f2372ebf72e5c72dfa72d9872d3672cd672c7572c1572bb67,
        0x2b5772af972a9c72a3e729e2729857292a728cf728747281a727c0727667270e,
        0x726b57265d72606725af7255872502724ac7245772402723ad7235972306722b,
        0x2722607220d721bb7216972118720c7720777202771fd771f8871f3971eea71e,
        0x9c71e4e71e0071db371d6671d1a71cce71c8271c3771beb71ba171b5671b0c71,
        0xac271a7971a30719e77199f719567190e718c77188071839717f2717ac717667,
        0x1720716db71695716507160c715c87158471540714fc714b97147671434713f1,
        0x713af7136d7132c712eb712a97126971228711e8711a87116871129710e9710a,
        0xa7106c7102d70fef70fb170f7370f3570ef870ebb70e7e70e4170e0570dc970d,
        0x8d70d5170d1670cda70c9f70c6470c2a70bef70bb570b7b70b4270b0870acf70,
        0xa9670a5d70a24709eb709b37097b709437090b708d47089d708657082e707f87,
        0x07c17078b707557071f706e9706b37067e7064970614705df705aa7057670541,
        0x7050d704d9704a6704727043f7040b703d8703a570373703407030e702dc702a,
        0xa702787024670214701e3701b270181701507011f700ee700be7008e7005e700,
        0x2e6fffe6ffce6ff9f6ff706ff406ff116fee26feb46fe856fe576fe286fdfa6f,
        0xdcc6fd9e6fd716fd436fd166fce96fcbb6fc8f6fc626fc356fc086fbdc6fbb06,
        0xfb846fb586fb2c6fb006fad46faa96fa7e6fa526fa276f9fc6f9d26f9a76f97c,
        0x6f9526f9286f8fe6f8d46f8aa6f8806f8566f82d6f8036f7da6f7b16f7886f75,
        0xf6f7366f70e6f6e56f6bd6f6956f66c6f6446f61c6f5f56f5cd6f5a56f57e6f5,
        0x576f52f6f5086f4e16f4ba6f4946f46d6f4476f4206f3fa6f3d46f3ae6f3886f,
        0x3626f33c6f3166f2f16f2cb6f2a66f2816f25c6f2376f2126f1ed6f1c86f1a46,
        0xf17f6f15b6f1376f1136f0ef6f0cb6f0a76f0836f0606f03c6f0196eff56efd2,
        0x6efaf6ef8c6ef696ef466ef236ef016eede6eebc6ee996ee776ee556ee336ee1,
        0x16edef6edcd6edac6ed8a6ed696ed476ed266ed056ece46ecc36eca26ec816ec,
        0x606ec406ec1f6ebff6ebde6ebbe6eb9e6eb7e6eb5e6eb3e6eb1e6eafe6eade6e,
        0xabf6ea9f6ea806ea616ea426ea226ea036e9e46e9c56e9a76e9886e9696e94b6,
        0xe92c6e90e6e8f06e8d26e8b36e8956e8776e85a6e83c6e81e6e8006e7e36e7c5,
        0x6e7a86e78b6e76e6e7506e7336e7166e6fa6e6dd6e6c06e6a36e6876e66a6e64,
        0xe6e6326e6156e5f96e5dd6e5c16e5a56e5896e56d6e5526e5366e51a6e4ff6e4,
        0xe36e4c86e4ad6e4926e4776e45b6e4416e4266e40b6e3f06e3d56e3bb6e3a06e,
        0x3866e36b6e3516e3376e31d6e3036e2e96e2cf6e2b56e29b6e2816e2686e24e6,
        0xe2346e21b6e2026e1e86e1cf6e1b66e19d6e1846e16b6e1526e1396e1206e108,
        0x6e0ef6e0d76e0be6e0a66e08d6e0756e05d6e0456e02d6e0156dffd6dfe56dfc,
        0xd6dfb56df9e6df866df6e6df576df406df286df116defa6dee36decc6deb46de,
        0x9e6de876de706de596de426de2c6de156ddff6dde86ddd26ddbc6dda56dd8f6d,
        0xd796dd636dd4d6dd376dd216dd0b6dcf66dce06dcca6dcb56dc9f6dc8a6dc756,
        0xdc5f6dc4a6dc356dc206dc0b6dbf66dbe16dbcc6dbb76dba26db8d6db796db64,
        0x6db506db3b6db276db136dafe6daea6dad66dac26daae6da9a6da866da726da5,
        0xe6da4a6da376da236da106d9fc6d9e96d9d56d9c26d9af6d99b6d9886d9756d9,
        0x626d94f6d93c6d9296d9166d9046d8f16d8de6d8cc6d8b96d8a76d8946d8826d,
        0x8706d85d6d84b6d8396d8276d8156d8036d7f16d7df6d7ce6d7bc6d7aa6d7986,
        0xd7876d7756d7646d7536d7416d7306d71f6d70d6d6fc6d6eb6d6da6d6c96d6b8,
        0x6d6a76d6976d6866d6756d6656d6546d6436d6336d6236d6126d6026d5f26d5e,
        0x16d5d16d5c16d5b16d5a16d5916d5816d5726d5626d5526d5426d5336d5236d5,
        0x146d5046d4f56d4e56d4d66d4c76d4b86d4a96d49a6d48a6d47b6d46d6d45e6d,
        0x44f6d4406d4316d4236d4146d4066d3f76d3e96d3da6d3cc6d3be6d3af6d3a16,
        0xd3936d3856d3776d3696d35b6d34d6d33f6d3316d3246d3166d3086d2fb6d2ed,
        0x6d2e06d2d26d2c56d2b86d2aa6d29d6d2906d2836d2766d2696d25c6d24f6d24,
        0x26d2356d2296d21c6d20f6d2036d1f66d1ea6d1dd6d1d16d1c56d1b86d1ac6d1,
        0xa06d1946d1886d17c6d1706d1646d1586d14c6d1406d1346d1296d11d6d1126d,
        0x1066d0fa6d0ef6d0e46d0d86d0cd6d0c26d0b76d0ac6d0a06d0956d08a6d0806,
        0xd0756d06a6d05f6d0546d04a6d03f6d0356d02a6d0206d0156d00b6d0006cff6,
        0x6cfec6cfe26cfd86cfce6cfc46cfba6cfb06cfa66cf9c6cf926cf896cf7f6cf7,
        0x56cf6c6cf626cf596cf4f6cf466cf3d6cf336cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ceda6ced16cec86cec06ceb76ceaf6cea66ce9e6ce956c,
        0xe8d6ce856ce7d6ce746ce6c6ce646ce5c6ce546ce4c6ce456ce3d6ce356ce2d6,
        0xce266ce1e6ce176ce0f6ce086ce006cdf96cdf26cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdac6cda56cd9e6cd986cd916cd8a6cd846cd7e6cd7,
        0x76cd716cd6b6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd246cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7c6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 212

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
        checkHeight grid (reachTick 147 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 212 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 212 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 212 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 212 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 212 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 212 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 212 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 212 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 212 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 212 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P212
