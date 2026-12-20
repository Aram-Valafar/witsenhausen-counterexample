import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P177

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000743fd743f5743e7743d4743bc7439e7437b7435374326742f3742bc7428,
        0x07423f741fa741af741617410e740b87405d73ffe73f9c73f3773ecd73e6073d,
        0xf173d7e73d0873c9073c1473b9673b1673a9473a0f739897390073876737eb73,
        0x75d736ce7363e735ad7351a73487733f27335c732c67322f73197730ff730667,
        0x2fcd72f3372e9972dff72d6472cca72c2f72b9472afa72a5f729c47292a7288f,
        0x727f57275b726c1726287258f724f67245e723c57232e722977220072169720d,
        0x37203e71fa971f1571e8171ded71d5b71cc871c3771ba671b1571a85719f6719,
        0x67718d97184c717bf71733716a77161c71592715087147f713f77136f712e871,
        0x261711db71156710d27104e70fca70f4870ec670e4470dc370d4370cc470c457,
        0x0bc770b4970acc70a4f709d470958708de70864707ea70772706f9706827060b,
        0x705947051f704a970435703c17034d702da70268701f67018570114700a47003,
        0x46ffc56ff566fee86fe7b6fe0e6fda16fd366fcca6fc5f6fbf56fb8b6fb226fa,
        0xb96fa506f9e96f9816f91a6f8b46f84e6f7e86f7836f71f6f6bb6f6576f5f46f,
        0x5916f52f6f4cd6f46c6f40b6f3ab6f34b6f2eb6f28c6f22d6f1cf6f1716f1146,
        0xf0b76f05a6effe6efa26ef476eeec6ee916ee376eddd6ed846ed2b6ecd26ec7a,
        0x6ec226ebca6eb736eb1c6eac66ea706ea1a6e9c56e9706e91b6e8c76e8736e82,
        0x06e7cc6e77a6e7276e6d56e6836e6326e5e06e5906e53f6e4ef6e49f6e4506e4,
        0x006e3b16e3636e3156e2c76e2796e22c6e1df6e1926e1456e0f96e0ad6e0626e,
        0x0176dfcc6df816df376deec6dea36de596de106ddc76dd7e6dd366dcee6dca66,
        0xdc5e6dc176dbd06db896db426dafc6dab66da706da2b6d9e66d9a16d95c6d917,
        0x6d8d36d88f6d84b6d8086d7c56d7826d73f6d6fc6d6ba6d6786d6366d5f56d5b,
        0x36d5726d5316d4f16d4b06d4706d4306d3f06d3b16d3716d3326d2f36d2b56d2,
        0x766d2386d1fa6d1bc6d17e6d1416d1046d0c76d08a6d04e6d0116cfd56cf996c,
        0xf5d6cf226cee66ceab6ce706ce366cdfb6cdc16cd866cd4c6cd136ccd96cca06,
        0xcc666cc2d6cbf46cbbc6cb836cb4b6cb136cadb6caa36ca6b6ca346c9fd6c9c6,
        0x6c98f6c9586c9226c8eb6c8b56c87f6c8496c8146c7de6c7a96c7746c73f6c70,
        0xa6c6d56c6a16c66c6c6386c6046c5d06c59c6c5696c5356c5026c4cf6c49c6c4,
        0x6a6c4376c4046c3d26c3a06c36e6c33c6c30b6c2d96c2a86c2766c2456c2146c,
        0x1e46c1b36c1826c1526c1226c0f26c0c26c0926c0626c0336c0046bfd46bfa56,
        0xbf766bf486bf196beea6bebc6be8e6be606be326be046bdd66bda96bd7b6bd4e,
        0x6bd216bcf46bcc76bc9a6bc6d6bc416bc146bbe86bbbc6bb906bb646bb386bb0,
        0xc6bae16bab66ba8a6ba5f6ba346ba096b9de6b9b46b9896b95f6b9356b90a6b8,
        0xe06b8b66b88c6b8636b8396b8106b7e66b7bd6b7946b76b6b7426b7196b6f16b,
        0x6c86b6a06b6776b64f6b6276b5ff6b5d76b5af6b5886b5606b5396b5116b4ea6,
        0xb4c36b49c6b4756b44e6b4286b4016b3db6b3b46b38e6b3686b3426b31c6b2f6,
        0x6b2d06b2ab6b2856b2606b23a6b2156b1f06b1cb6b1a66b1816b15d6b1386b11,
        0x36b0ef6b0cb6b0a76b0826b05e6b03a6b0176aff36afcf6afac6af886af656af,
        0x426af1f6aefb6aed86aeb66ae936ae706ae4e6ae2b6ae096ade66adc46ada26a,
        0xd806ad5e6ad3c6ad1a6acf96acd76acb66ac946ac736ac526ac316ac0f6abef6,
        0xabce6abad6ab8c6ab6c6ab4b6ab2b6ab0a6aaea6aaca6aaaa6aa8a6aa6a6aa4a,
        0x6aa2a6aa0b6a9eb6a9cc6a9ac6a98d6a96e6a94e6a92f6a9106a8f26a8d36a8b,
        0x46a8956a8776a8586a83a6a81b6a7fd6a7df6a7c16a7a36a7856a7676a7496a7,
        0x2c6a70e6a6f16a6d36a6b66a6996a67b6a65e6a6416a6246a6076a5ea6a5ce6a,
        0x5b16a5946a5786a55c6a53f6a5236a5076a4eb6a4ce6a4b36a4976a47b6a45f6,
        0xa4436a4286a40c6a3f16a3d56a3ba6a39f6a3846a3696a34e6a3336a3186a2fd,
        0x6a2e26a2c86a2ad6a2936a2786a25e6a2436a2296a20f6a1f56a1db6a1c16a1a,
        0x76a18d6a1746a15a6a1416a1276a10e6a0f46a0db6a0c26a0a96a08f6a0766a0,
        0x5e6a0456a02c6a01369ffa69fe269fc969fb169f9869f8069f6869f5069f3869,
        0xf1f69f0769ef069ed869ec069ea869e9169e7969e6169e4a69e3369e1b69e046,
        0x9ded69dd669dbf69da869d9169d7a69d6369d4c69d3669d1f69d0869cf269cdc,
        0x69cc569caf69c9969c8369c6c69c5669c4069c2b69c1569bff69be969bd469bb,
        0xe69ba869b9369b7e69b6869b5369b3e69b2969b1469aff69aea69ad569ac069a,
        0xab69a9669a8269a6d69a5969a4469a3069a1b69a07699f3699df699cb699b769,
        0x9a36998f6997b6996769953699406992c6991969905698f2698de698cb698b86,
        0x98a5698916987e6986b698586984669833698206980d697fb697e8697d5697c3,
        0x697b16979e6978c6977a697686975569743697316971f6970e696fc696ea696d,
        0x8696c7696b5696a369692696816966f6965e6964d6963b6962a6961969608695,
        0xf7695e6695d5695c5695b4695a36959369582695726956169551695406953069,
        0x5206951069500694f0694e0694d0694c0694b0694a0694916948169471694626,
        0x94526944369434694246941569406693f7693e8693d9693ca693bb693ac6939d,
        0x6938e693806937169362693546934569337693296931a6930c692fe692f0692e,
        0x2692d4692c6692b8692aa6929c6928e692816927369265692586924a6923d692,
        0x30692226921569208691fb691ee691e1691d4691c7691ba691ad691a06919469,
        0x1876917a6916e6916169155691496913c6913069124691186910c69100690f46,
        0x90e8690dc690d0690c4690b9690ad690a1690966908a6907f69073690686905d,
        0x69052690476903b69030690256901a690106900568ffa68fef68fe568fda68fc,
        0xf68fc568fba68fb068fa668f9b68f9168f8768f7d68f7368f6968f5f68f5568f,
        0x4b68f4168f3868f2e68f2468f1b68f1168f0868eff68ef568eec68ee368ed968,
        0xed068ec768ebe68eb568eac68ea468e9b68e9268e8968e8168e7868e7068e676,
        0x8e5f68e5668e4e68e4668e3e68e3668e2e68e2668e1e68e1668e0e68e0668dfe,
        0x68df768def68de768de068dd868dd168dca68dc268dbb68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7d68d7668d6f68d6968d6268d5c68d5668d4f68d,
        0x4968d4368d3d68d3768d3068d2a68d2568d1f68d1968d1368d0d68d0868d0268,
        0xcfd68cf768cf268cec68ce768ce268cdd68cd868cd368cce68cc968cc468cbf6,
        0x8cba68cb568cb168cac68ca868ca368c9f68c9a68c9668c9268c8e68c8a68c85,
        0x68c8168c7d68c7a68c7668c7268c6e68c6b68c6768c6468c6068c5d68c5968c5,
        0x668c5368c5068c4c68c4968c4668c4468c4168c3e68c3b68c3868c3668c3368c,
        0x3168c2e68c2c68c2a68c2768c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0568c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x743ff743f9743ee743de743c8743ad7438c743677433c7430c742d77429e7425,
        0xf7421c741d47418874138740e37408a7402e73fcd73f6973f0273e9773e2873d,
        0xb773d4373ccc73c5273bd573b5673ad573a51739cc73945738bb73830737a473,
        0x71673686735f573563734d07343c733a7733117327a731e37314b730b2730197,
        0x2f7f72ee672e4c72db172d1772c7c72be172b4772aac72a1172977728dc72842,
        0x727a87270e72674725db72542724a97241172379722e27224b721b47211e7208,
        0x871ff371f5f71eca71e3771da471d1171c7f71bee71b5d71acd71a3d719ae719,
        0x20718927180571779716ed71661715d77154d714c37143b713b37132b712a471,
        0x21e71199711147108f7100c70f8970f0670e8570e0470d8370d0370c8470c057,
        0x0b8770b0a70a8d70a11709967091b708a170827707ae70735706bd70646705cf,
        0x70559704e47046f703fb7038770313702a17022f701bd7014c700dc7006c6fff,
        0xc6ff8e6ff1f6feb16fe446fdd86fd6b6fd006fc956fc2a6fbc06fb566faed6fa,
        0x856fa1c6f9b56f94e6f8e76f8816f81b6f7b66f7516f6ed6f6896f6266f5c36f,
        0x5606f4fe6f49d6f43c6f3db6f37b6f31b6f2bc6f25d6f1fe6f1a06f1426f0e56,
        0xf0886f02c6efd06ef746ef196eebe6ee646ee0a6edb06ed576ecfe6eca66ec4e,
        0x6ebf66eb9f6eb486eaf16ea9b6ea456e9ef6e99a6e9466e8f16e89d6e8496e7f,
        0x66e7a36e7506e6fe6e6ac6e65a6e6096e5b86e5676e5176e4c76e4776e4286e3,
        0xd96e38a6e33c6e2ed6e2a06e2526e2056e1b86e16c6e11f6e0d36e0886e03c6d,
        0xff16dfa66df5c6df116dec76de7e6de346ddeb6dda26dd5a6dd126dcca6dc826,
        0xdc3a6dbf36dbac6db666db1f6dad96da936da4e6da086d9c36d97e6d93a6d8f5,
        0x6d8b16d86d6d82a6d7e66d7a36d7606d71e6d6db6d6996d6576d6156d5d46d59,
        0x36d5526d5116d4d06d4906d4506d4106d3d06d3916d3526d3136d2d46d2956d2,
        0x576d2196d1db6d19d6d1606d1226d0e56d0a86d06c6d02f6cff36cfb76cf7b6c,
        0xf3f6cf046cec96ce8e6ce536ce186cdde6cda36cd696cd2f6ccf66ccbc6cc836,
        0xcc4a6cc116cbd86cb9f6cb676cb2f6caf76cabf6ca876ca506ca186c9e16c9aa,
        0x6c9736c93d6c9066c8d06c89a6c8646c82e6c7f96c7c36c78e6c7596c7246c6e,
        0xf6c6bb6c6866c6526c61e6c5ea6c5b66c5836c54f6c51c6c4e96c4b66c4836c4,
        0x506c41e6c3eb6c3b96c3876c3556c3236c2f26c2c06c28f6c25e6c22d6c1fc6c,
        0x1cb6c19b6c16a6c13a6c10a6c0da6c0aa6c07a6c04b6c01b6bfec6bfbd6bf8e6,
        0xbf5f6bf306bf026bed36bea56be776be496be1b6bded6bdbf6bd926bd646bd37,
        0x6bd0a6bcdd6bcb06bc836bc576bc2a6bbfe6bbd26bba66bb7a6bb4e6bb226baf,
        0x76bacb6baa06ba756ba4a6ba1f6b9f46b9c96b99e6b9746b94a6b91f6b8f56b8,
        0xcb6b8a16b8786b84e6b8246b7fb6b7d26b7a96b7806b7576b72e6b7056b6dc6b,
        0x6b46b68c6b6636b63b6b6136b5eb6b5c36b59c6b5746b54c6b5256b4fe6b4d76,
        0xb4b06b4896b4626b43b6b4146b3ee6b3c86b3a16b37b6b3556b32f6b3096b2e3,
        0x6b2be6b2986b2726b24d6b2286b2036b1de6b1b96b1946b16f6b14a6b1266b10,
        0x16b0dd6b0b96b0946b0706b04c6b0296b0056afe16afbd6af9a6af776af536af,
        0x306af0d6aeea6aec76aea46ae816ae5f6ae3c6ae1a6adf76add56adb36ad916a,
        0xd6f6ad4d6ad2b6ad0a6ace86acc66aca56ac846ac626ac416ac206abff6abde6,
        0xabbd6ab9d6ab7c6ab5b6ab3b6ab1a6aafa6aada6aaba6aa9a6aa7a6aa5a6aa3a,
        0x6aa1a6a9fb6a9db6a9bc6a99c6a97d6a95e6a93f6a9206a9016a8e26a8c36a8a,
        0x56a8866a8676a8496a82b6a80c6a7ee6a7d06a7b26a7946a7766a7586a73b6a7,
        0x1d6a6ff6a6e26a6c46a6a76a68a6a66d6a6506a6336a6166a5f96a5dc6a5bf6a,
        0x5a36a5866a56a6a54d6a5316a5156a4f96a4dc6a4c06a4a56a4896a46d6a4516,
        0xa4366a41a6a3fe6a3e36a3c86a3ac6a3916a3766a35b6a3406a3256a30a6a2f0,
        0x6a2d56a2ba6a2a06a2856a26b6a2516a2366a21c6a2026a1e86a1ce6a1b46a19,
        0xa6a1816a1676a14d6a1346a11a6a1016a0e86a0ce6a0b56a09c6a0836a06a6a0,
        0x516a0386a01f6a00769fee69fd669fbd69fa569f8c69f7469f5c69f4469f2b69,
        0xf1369efb69ee469ecc69eb469e9c69e8569e6d69e5669e3e69e2769e1069df86,
        0x9de169dca69db369d9c69d8569d6e69d5869d4169d2a69d1469cfd69ce769cd0,
        0x69cba69ca469c8e69c7769c6169c4b69c3569c2069c0a69bf469bde69bc969bb,
        0x369b9e69b8869b7369b5e69b4869b3369b1e69b0969af469adf69aca69ab569a,
        0xa169a8c69a7769a6369a4e69a3a69a2669a11699fd699e9699d5699c1699ad69,
        0x99969985699716995d6994a69936699226990f698fb698e8698d5698c1698ae6,
        0x989b6988869875698626984f6983c698296981769804697f1697df697cc697ba,
        0x697a76979569783697716975e6974c6973a697286971669705696f3696e1696c,
        0xf696be696ac6969b696896967869667696556964469633696226961169600695,
        0xef695de695cd695bc695ac6959b6958a6957a695696955969549695386952869,
        0x51869508694f8694e8694d8694c8694b8694a86949869489694796946a6945a6,
        0x944b6943b6942c6941d6940d693fe693ef693e0693d1693c2693b3693a469396,
        0x69387693786936a6935b6934d6933e69330693216931369305692f7692e9692d,
        0xb692cd692bf692b1692a369295692886927a6926c6925f692516924469236692,
        0x296921c6920f69201691f4691e7691da691cd691c0691b4691a76919a6918d69,
        0x18169174691686915b6914f69143691366912a6911e6911269106690fa690ee6,
        0x90e2690d6690ca690be690b3690a76909c6909069085690796906e6906369057,
        0x6904c69041690366902b69020690156900a68fff68ff568fea68fdf68fd568fc,
        0xa68fc068fb568fab68fa168f9668f8c68f8268f7868f6e68f6468f5a68f5068f,
        0x4668f3d68f3368f2968f2068f1668f0d68f0368efa68ef168ee768ede68ed568,
        0xecc68ec368eba68eb168ea868e9f68e9668e8e68e8568e7c68e7468e6b68e636,
        0x8e5b68e5268e4a68e4268e3a68e3268e2a68e2268e1a68e1268e0a68e0268dfa,
        0x68df368deb68de468ddc68dd568dcd68dc668dbf68db868db168da968da268d9,
        0xb68d9468d8e68d8768d8068d7968d7368d6c68d6668d5f68d5968d5268d4c68d,
        0x4668d4068d3a68d3368d2d68d2868d2268d1c68d1668d1068d0b68d0568cff68,
        0xcfa68cf568cef68cea68ce568cdf68cda68cd568cd068ccb68cc668cc168cbd6,
        0x8cb868cb368cae68caa68ca568ca168c9d68c9868c9468c9068c8c68c8768c83,
        0x68c7f68c7c68c7868c7468c7068c6c68c6968c6568c6268c5e68c5b68c5868c5,
        0x468c5168c4e68c4b68c4868c4568c4268c3f68c3c68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2868c2668c2468c2268c2068c1e68c1c68c1a68c1868c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 177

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
        checkHeight grid (reachTick 131 177) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 177 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 177 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 177 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 177 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 177 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 177 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 177 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 177 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 177 :=
    (Slice.join 134591
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 177 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P177
