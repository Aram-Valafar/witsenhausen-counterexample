import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3e27c38b7c2fa7c2347c13d7c01d7bed17bd677bbdf7ba3e7b8897b6c,
        0x87b4fa7b3237b1457af677ad877aba97a9cc7a7f17a61c7a44d7a2837a0bd79e,
        0xff79d4879b97799ee7984a796ae795197938b792047908478f0978d9678c2978,
        0xac17896178805786b07856078416782d1781917805777f2277df177cc577b9d7,
        0x7a7a7795b778417772a7761877509773ff772f8771f5770f576ff976f0076e0a,
        0x76d1776c2876b3c76a527696c76888767a8766c9765ee765157643f7636b7629,
        0x9761ca760fe7603375f6b75ea575de175d1f75c5f75ba175ae575a2b75973758,
        0xbd7580875756756a5755f6755487549c753f275349752a2751fd75159750b675,
        0x01574f7574ed774e3a74d9e74d0474c6b74bd474b3d74aa874a1474982748f07,
        0x4860747d174743746b67462a7459f745167448d744067437f742fa74275741f2,
        0x7416f740ed7406d73fed73f6e73ef073e7373df773d7c73d0173c8773c0f73b9,
        0x773b1f73aa973a33739bf7394b738d773865737f37378273712736a273633735,
        0xc573557734ea7347e73412733a77333d732d47326b732027319b73133730cd73,
        0x0677300272f9d72f3972ed572e7272e1072dae72d4c72cec72c8b72c2c72bcc7,
        0x2b6e72b0f72ab272a54729f87299c72940728e57288a72830727d67277d72724,
        0x726cb726737261c725c57256e72518724c27246d72418723c37236f7231c722c,
        0x87227672223721d17217f7212e720dd7208d7203d71fed71f9d71f4e71f0071e,
        0xb271e6471e1671dc971d7c71d3071ce371c9871c4c71c0171bb671b6c71b2271,
        0xad871a8e71a45719fc719b47196c71924718dc718957184e71807717c17177b7,
        0x1735716f0716aa7166571621715dc715987155571511714ce7148b7144871406,
        0x713c47138271340712ff712be7127d7123d711fc711bc7117c7113d710fe710b,
        0xf71080710417100370fc570f8770f4970f0c70ecf70e9270e5570e1970ddd70d,
        0xa170d6570d2970cee70cb370c7870c3d70c0370bc970b8f70b5570b1b70ae270,
        0xaa970a7070a37709fe709c67098e709567091e708e7708af70878708417080b7,
        0x07d47079e7076770731706fc706c6706917065b70626705f1705bd7058870554,
        0x70520704ec704b870484704517041d703ea703b7703857035270320702ed702b,
        0xb702897025870226701f5701c370192701617013170100700d07009f7006f700,
        0x3f7000f6ffe06ffb06ff816ff516ff226fef46fec56fe966fe686fe396fe0b6f,
        0xddd6fdaf6fd826fd546fd276fcf96fccc6fc9f6fc726fc466fc196fbed6fbc06,
        0xfb946fb686fb3c6fb106fae56fab96fa8e6fa636fa386fa0d6f9e26f9b76f98d,
        0x6f9626f9386f90e6f8e46f8ba6f8906f8666f83d6f8136f7ea6f7c16f7986f76,
        0xf6f7466f71d6f6f56f6cc6f6a46f67c6f6546f62c6f6046f5dc6f5b56f58d6f5,
        0x666f53f6f5176f4f06f4ca6f4a36f47c6f4566f42f6f4096f3e36f3bc6f3966f,
        0x3716f34b6f3256f3006f2da6f2b56f2906f26a6f2456f2206f1fc6f1d76f1b26,
        0xf18e6f1696f1456f1216f0fd6f0d96f0b56f0916f06e6f04a6f0276f0036efe0,
        0x6efbd6ef9a6ef776ef546ef316ef0f6eeec6eeca6eea76ee856ee636ee416ee1,
        0xf6edfd6eddb6edb96ed986ed766ed556ed336ed126ecf16ecd06ecaf6ec8e6ec,
        0x6e6ec4d6ec2c6ec0c6ebeb6ebcb6ebab6eb8b6eb6b6eb4b6eb2b6eb0b6eaeb6e,
        0xacc6eaac6ea8d6ea6e6ea4e6ea2f6ea106e9f16e9d26e9b36e9956e9766e9576,
        0xe9396e91b6e8fc6e8de6e8c06e8a26e8846e8666e8486e82a6e80d6e7ef6e7d2,
        0x6e7b46e7976e77a6e75d6e7406e7236e7066e6e96e6cc6e6af6e6936e6766e65,
        0xa6e63d6e6216e6056e5e96e5cd6e5b16e5956e5796e55d6e5426e5266e50a6e4,
        0xef6e4d46e4b86e49d6e4826e4676e44c6e4316e4166e3fb6e3e16e3c66e3ac6e,
        0x3916e3776e35c6e3426e3286e30e6e2f46e2da6e2c06e2a66e28c6e2736e2596,
        0xe23f6e2266e20d6e1f36e1da6e1c16e1a86e18f6e1766e15d6e1446e12b6e112,
        0x6e0fa6e0e16e0c96e0b06e0986e0806e0676e04f6e0376e01f6e0076dfef6dfd,
        0x76dfc06dfa86df906df796df616df4a6df326df1b6df046deed6ded66debf6de,
        0xa86de916de7a6de636de4c6de366de1f6de096ddf26dddc6ddc56ddaf6dd996d,
        0xd836dd6d6dd576dd416dd2b6dd156dcff6dcea6dcd46dcbe6dca96dc936dc7e6,
        0xdc696dc536dc3e6dc296dc146dbff6dbea6dbd56dbc06dbab6db976db826db6d,
        0x6db596db446db306db1c6db076daf36dadf6dacb6dab76daa36da8f6da7b6da6,
        0x76da536da406da2c6da186da056d9f16d9de6d9cb6d9b76d9a46d9916d97e6d9,
        0x6b6d9586d9456d9326d91f6d90c6d8f96d8e76d8d46d8c26d8af6d89d6d88a6d,
        0x8786d8666d8536d8416d82f6d81d6d80b6d7f96d7e76d7d66d7c46d7b26d7a06,
        0xd78f6d77d6d76c6d75a6d7496d7386d7266d7156d7046d6f36d6e26d6d16d6c0,
        0x6d6af6d69e6d68e6d67d6d66c6d65c6d64b6d63b6d62a6d61a6d6096d5f96d5e,
        0x96d5d96d5c96d5b86d5a86d5996d5896d5796d5696d5596d54a6d53a6d52a6d5,
        0x1b6d50b6d4fc6d4ed6d4dd6d4ce6d4bf6d4b06d4a06d4916d4826d4736d4656d,
        0x4566d4476d4386d4296d41b6d40c6d3fe6d3ef6d3e16d3d26d3c46d3b66d3a86,
        0xd39a6d38b6d37d6d36f6d3616d3536d3466d3386d32a6d31c6d30f6d3016d2f4,
        0x6d2e66d2d96d2cb6d2be6d2b16d2a36d2966d2896d27c6d26f6d2626d2556d24,
        0x86d23b6d22f6d2226d2156d2096d1fc6d1f06d1e36d1d76d1ca6d1be6d1b26d1,
        0xa66d1996d18d6d1816d1756d1696d15d6d1516d1466d13a6d12e6d1236d1176d,
        0x10b6d1006d0f46d0e96d0de6d0d26d0c76d0bc6d0b16d0a66d09b6d0906d0856,
        0xd07a6d06f6d0646d0596d04f6d0446d03a6d02f6d0246d01a6d0106d0056cffb,
        0x6cff16cfe76cfdc6cfd26cfc86cfbe6cfb46cfab6cfa16cf976cf8d6cf836cf7,
        0xa6cf706cf676cf5d6cf546cf4a6cf416cf386cf2f6cf256cf1c6cf136cf0a6cf,
        0x016cef86ceef6cee66cede6ced56cecc6cec46cebb6ceb36ceaa6cea26ce996c,
        0xe916ce896ce806ce786ce706ce686ce606ce586ce506ce486ce416ce396ce316,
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
        0x7c3f17c3b67c3427c2977c1b87c0ac7bf767be1a7bca17bb0c7b9617b7a57b5d,
        0xe7b40b7b2317b0537ae737ac947aab77a8db7a7037a5317a3657a19d79fdb79e,
        0x2179c6d79ac0799197977a795e179450792c57914278fc478e4d78cdd78b7378,
        0xa0f788b17875978606784b97837278230780f377fbb77e8877d5977c2f77b0a7,
        0x79e9778cd777b4776a077590774837737a77275771747707676f7b76e8476d90,
        0x76c9f76bb176ac6769de768f976817767387665b76581764a9763d4763027623,
        0x1761637609875fce75f0775e4275d7f75cbe75bff75b4375a88759cf75917758,
        0x62757af756fd7564d7559e754f2754477539d752f57524f751aa751077506574,
        0xfc574f2674e8874dec74d5174cb874c1f74b8874af374a5e749cb74939748a87,
        0x48187478a746fc74670745e57455a744d174449743c27433c742b774233741b0,
        0x7412e740ad7402d73fad73f2f73eb173e3573db973d3e73cc473c4b73bd273b5,
        0xb73ae473a6e739f973984739117389e7382c737ba7374a736d97366a735fc735,
        0x8e73520734b473448733dd73372733087329f73236731ce73167731007309a73,
        0x03472fcf72f6b72f0772ea472e4172ddf72d7d72d1c72cbb72c5b72bfc72b9d7,
        0x2b3e72ae072a8372a26729ca7296e72912728b77285d72803727a972750726f7,
        0x7269f72647725f07259972543724ed7249772442723ee7239972345722f27229,
        0xf7224c721fa721a87215772106720b5720657201571fc571f7671f2771ed971e,
        0x8b71e3d71def71da271d5671d0971cbd71c7271c2771bdc71b9171b4771afd71,
        0xab371a6a71a21719d8719907194871900718b8718717182b717e47179e717587,
        0x1712716cd7168871643715ff715ba7157671533714f0714ac7146a71427713e5,
        0x713a37136171320712de7129d7125d7121c711dc7119c7115d7111d710de7109,
        0xf710607102270fe470fa670f6870f2b70eed70eb070e7470e3770dfb70dbf70d,
        0x8370d4770d0c70cd070c9570c5b70c2070be670bac70b7270b3870aff70ac570,
        0xa8c70a5370a1b709e2709aa709727093a70902708cb708947085d70826707ef7,
        0x07b9707827074c70716706e1706ab70676706417060c705d7705a27056e7053a,
        0x70506704d27049e7046a7043770404703d17039e7036b7033970307702d4702a,
        0x2702717023f7020d701dc701ab7017a7014970118700e8700b77008770057700,
        0x276fff76ffc86ff986ff696ff3a6ff0b6fedc6fead6fe7f6fe516fe226fdf46f,
        0xdc66fd986fd6b6fd3d6fd106fce36fcb66fc896fc5c6fc2f6fc036fbd66fbaa6,
        0xfb7e6fb526fb266fafb6facf6faa46fa786fa4d6fa226f9f76f9cc6f9a26f977,
        0x6f94d6f9236f8f96f8cf6f8a56f87b6f8516f8286f7ff6f7d56f7ac6f7836f75,
        0xa6f7326f7096f6e16f6b86f6906f6686f6406f6186f5f06f5c86f5a16f57a6f5,
        0x526f52b6f5046f4dd6f4b66f48f6f4696f4426f41c6f3f66f3cf6f3a96f3836f,
        0x35e6f3386f3126f2ed6f2c76f2a26f27d6f2586f2336f20e6f1e96f1c56f1a06,
        0xf17c6f1576f1336f10f6f0eb6f0c76f0a36f07f6f05c6f0386f0156eff26efce,
        0x6efab6ef886ef656ef436ef206eefd6eedb6eeb86ee966ee746ee526ee306ee0,
        0xe6edec6edca6eda96ed876ed656ed446ed236ed026ece16ecc06ec9f6ec7e6ec,
        0x5d6ec3d6ec1c6ebfc6ebdb6ebbb6eb9b6eb7b6eb5b6eb3b6eb1b6eafb6eadc6e,
        0xabc6ea9d6ea7d6ea5e6ea3f6ea206ea016e9e26e9c36e9a46e9856e9676e9486,
        0xe92a6e90b6e8ed6e8cf6e8b16e8936e8756e8576e8396e81c6e7fe6e7e06e7c3,
        0x6e7a66e7886e76b6e74e6e7316e7146e6f76e6da6e6be6e6a16e6846e6686e64,
        0xc6e62f6e6136e5f76e5db6e5bf6e5a36e5876e56b6e54f6e5346e5186e4fd6e4,
        0xe16e4c66e4ab6e4906e4746e4596e43e6e4246e4096e3ee6e3d36e3b96e39e6e,
        0x3846e3696e34f6e3356e31b6e3016e2e76e2cd6e2b36e2996e27f6e2666e24c6,
        0xe2336e2196e2006e1e76e1cd6e1b46e19b6e1826e1696e1506e1376e11f6e106,
        0x6e0ed6e0d56e0bc6e0a46e08c6e0736e05b6e0436e02b6e0136dffb6dfe36dfc,
        0xb6dfb46df9c6df846df6d6df556df3e6df276df0f6def86dee16deca6deb36de,
        0x9c6de856de6e6de586de416de2a6de146ddfd6dde76ddd16ddba6dda46dd8e6d,
        0xd786dd626dd4c6dd366dd206dd0a6dcf46dcdf6dcc96dcb46dc9e6dc896dc736,
        0xdc5e6dc496dc346dc1e6dc096dbf46dbdf6dbcb6dbb66dba16db8c6db786db63,
        0x6db4f6db3a6db266db116dafd6dae96dad56dac16daad6da996da856da716da5,
        0xd6da496da366da226da0f6d9fb6d9e86d9d46d9c16d9ae6d99a6d9876d9746d9,
        0x616d94e6d93b6d9286d9166d9036d8f06d8dd6d8cb6d8b86d8a66d8936d8816d,
        0x86f6d85d6d84a6d8386d8266d8146d8026d7f06d7de6d7cd6d7bb6d7a96d7986,
        0xd7866d7756d7636d7526d7406d72f6d71e6d70d6d6fc6d6ea6d6d96d6c86d6b8,
        0x6d6a76d6966d6856d6746d6646d6536d6436d6326d6226d6126d6016d5f16d5e,
        0x16d5d16d5c16d5b06d5a06d5916d5816d5716d5616d5516d5426d5326d5236d5,
        0x136d5046d4f46d4e56d4d66d4c66d4b76d4a86d4996d48a6d47b6d46c6d45d6d,
        0x44e6d4406d4316d4226d4146d4056d3f76d3e86d3da6d3cb6d3bd6d3af6d3a16,
        0xd3926d3846d3766d3686d35a6d34d6d33f6d3316d3236d3166d3086d2fa6d2ed,
        0x6d2df6d2d26d2c56d2b76d2aa6d29d6d2906d2836d2766d2696d25c6d24f6d24,
        0x26d2356d2286d21c6d20f6d2026d1f66d1e96d1dd6d1d06d1c46d1b86d1ac6d1,
        0x9f6d1936d1876d17b6d16f6d1636d1576d14c6d1406d1346d1286d11d6d1116d,
        0x1066d0fa6d0ef6d0e36d0d86d0cd6d0c26d0b66d0ab6d0a06d0956d08a6d07f6,
        0xd0746d06a6d05f6d0546d0496d03f6d0346d02a6d01f6d0156d00a6d0006cff6,
        0x6cfec6cfe26cfd76cfcd6cfc36cfb96cfaf6cfa66cf9c6cf926cf886cf7f6cf7,
        0x56cf6b6cf626cf586cf4f6cf466cf3c6cf336cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ced96ced16cec86cebf6ceb76ceae6cea66ce9d6ce956c,
        0xe8d6ce856ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3d6ce356ce2d6,
        0xce266ce1e6ce166ce0f6ce076ce006cdf96cdf16cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdab6cda56cd9e6cd976cd916cd8a6cd846cd7d6cd7,
        0x76cd716cd6b6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 209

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
        checkHeight grid (reachTick 147 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 209 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 209 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 209 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 209 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 209 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 209 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 209 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P209
