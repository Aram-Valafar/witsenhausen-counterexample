import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078fe778f9b78f1f78e7478d9d78ca178b7d78a3b788dd78765785d87843,
        0xc78291780db77f1c77d5877b90779c7777fc7763177469772a5770e376f2476d,
        0x6b76bb776a077685d766b87651976381761ef7606175edb75d5975bde75a6975,
        0x8f97578f7562a754ca753707521c750cc74f8174e3b74cfa74bbd74a86749527,
        0x4823746f8745d1744ae74390742757415e7404a73f3a73e2e73d2673c2073b1e,
        0x73a1f739237382b737357364273552734657337b73293731ae730cc72fec72f0,
        0xe72e3372d5b72c8472bb072ade72a0f7294172876727ad726e5726207255d724,
        0x9b723db7231e72262721a7720ef7203871f8371ed071e1e71d6d71cbf71c1271,
        0xb6671abc71a137196c718c6718227177f716dd7163c7159d714ff71463713c77,
        0x132d71294711fd71166710d17103c70fa970f1770e8670df670d6770cda70c4d,
        0x70bc170b3670aad70a247099c709157088f7080a707867070270680705ff7057,
        0xe704fe7047f7040170384703077028b70210701967011d700a47002c6ffb56ff,
        0x3f6fec96fe546fde06fd6c6fcf96fc876fc166fba56fb356fac56fa566f9e86f,
        0x97a6f90d6f8a16f8356f7ca6f75f6f6f56f68c6f6236f5bb6f5536f4ec6f4856,
        0xf41f6f3ba6f3556f2f16f28d6f2296f1c76f1646f1026f0a16f0406efe06ef80,
        0x6ef216eec26ee646ee066eda86ed4b6ecef6ec936ec376ebdc6eb816eb276eac,
        0xd6ea736ea1a6e9c26e96a6e9126e8ba6e8636e80d6e7b76e7616e70c6e6b76e6,
        0x626e60e6e5ba6e5676e5146e4c16e46e6e41d6e3cb6e37a6e3296e2d86e2886e,
        0x2386e1e96e19a6e14b6e0fc6e0ae6e0606e0136dfc66df796df2c6dee06de946,
        0xde496ddfd6ddb36dd686dd1e6dcd46dc8a6dc406dbf76dbae6db666db1e6dad6,
        0x6da8e6da476da006d9b96d9726d92c6d8e66d8a06d85b6d8166d7d16d78c6d74,
        0x86d7036d6c06d67c6d6396d5f56d5b36d5706d52e6d4ec6d4aa6d4686d4276d3,
        0xe66d3a56d3646d3246d2e46d2a46d2646d2246d1e56d1a66d1676d1296d0eb6d,
        0x0ac6d06f6d0316cff36cfb66cf796cf3c6cf006cec36ce876ce4b6ce106cdd46,
        0xcd996cd5e6cd236cce86ccad6cc736cc396cbff6cbc56cb8c6cb536cb196cae0,
        0x6caa86ca6f6ca376c9ff6c9c76c98f6c9576c9206c8e96c8b16c87b6c8446c80,
        0xd6c7d76c7a16c76b6c7356c6ff6c6ca6c6956c65f6c62b6c5f66c5c16c58d6c5,
        0x586c5246c4f06c4bd6c4896c4566c4226c3ef6c3bc6c3896c3576c3246c2f26c,
        0x2c06c28e6c25c6c22a6c1f96c1c76c1966c1656c1346c1036c0d36c0a26c0726,
        0xc0426c0126bfe26bfb26bf826bf536bf246bef46bec56be976be686be396be0b,
        0x6bddc6bdae6bd806bd526bd256bcf76bcc96bc9c6bc6f6bc426bc156bbe86bbb,
        0xb6bb8f6bb626bb366bb0a6bade6bab26ba866ba5b6ba2f6ba046b9d86b9ad6b9,
        0x826b9576b92d6b9026b8d76b8ad6b8836b8596b82f6b8056b7db6b7b16b7886b,
        0x75e6b7356b70c6b6e36b6ba6b6916b6686b6406b6176b5ef6b5c76b59e6b5766,
        0xb54e6b5276b4ff6b4d76b4b06b4896b4616b43a6b4136b3ec6b3c56b39f6b378,
        0x6b3526b32b6b3056b2df6b2b96b2936b26d6b2476b2226b1fc6b1d76b1b26b18,
        0xc6b1676b1426b11d6b0f96b0d46b0af6b08b6b0666b0426b01e6affa6afd66af,
        0xb26af8e6af6a6af476af236af006aedd6aeb96ae966ae736ae506ae2e6ae0b6a,
        0xde86adc66ada36ad816ad5f6ad3d6ad1a6acf86acd76acb56ac936ac726ac506,
        0xac2f6ac0d6abec6abcb6abaa6ab896ab686ab476ab276ab066aae56aac56aaa5,
        0x6aa846aa646aa446aa246aa046a9e46a9c56a9a56a9866a9666a9476a9276a90,
        0x86a8e96a8ca6a8ab6a88c6a86d6a84f6a8306a8116a7f36a7d56a7b66a7986a7,
        0x7a6a75c6a73e6a7206a7026a6e56a6c76a6a96a68c6a66f6a6516a6346a6176a,
        0x5fa6a5dd6a5c06a5a36a5866a5696a54d6a5306a5146a4f86a4db6a4bf6a4a36,
        0xa4876a46b6a44f6a4336a4176a3fc6a3e06a3c46a3a96a38e6a3726a3576a33c,
        0x6a3216a3066a2eb6a2d06a2b56a29b6a2806a2656a24b6a2306a2166a1fc6a1e,
        0x26a1c86a1ad6a1946a17a6a1606a1466a12c6a1136a0f96a0e06a0c66a0ad6a0,
        0x946a07a6a0616a0486a02f6a01669ffd69fe569fcc69fb369f9b69f8269f6a69,
        0xf5269f3969f2169f0969ef169ed969ec169ea969e9169e7969e6269e4a69e336,
        0x9e1b69e0469dec69dd569dbe69da769d9069d7969d6269d4b69d3469d1d69d07,
        0x69cf069cd969cc369cac69c9669c8069c6a69c5369c3d69c2769c1169bfb69be,
        0x669bd069bba69ba569b8f69b7969b6469b4f69b3969b2469b0f69afa69ae569a,
        0xd069abb69aa669a9169a7c69a6869a5369a3e69a2a69a1569a01699ed699d869,
        0x9c4699b06999c6998869974699606994c699396992569911698fe698ea698d76,
        0x98c3698b06989d6988a6987669863698506983d6982a6981869805697f2697df,
        0x697cd697ba697a86979569783697716975e6974c6973a697286971669704696f,
        0x2696e0696ce696bd696ab6969969688696766966569654696426963169620696,
        0x0f695fe695ed695dc695cb695ba695a969598695886957769567695566954669,
        0x535695256951569505694f4694e4694d4694c4694b4694a56949569485694756,
        0x9466694566944769437694286941869409693fa693eb693dc693cd693be693af,
        0x693a0693916938269373693656935669348693396932b6931c6930e69300692f,
        0x1692e3692d5692c7692b9692ab6929d6928f692826927469266692596924b692,
        0x3e69230692236921669208691fb691ee691e1691d4691c7691ba691ad691a069,
        0x194691876917a6916e6916169155691486913c6912f69123691176910b690ff6,
        0x90f3690e7690db690cf690c3690b7690ac690a069094690896907d6907269067,
        0x6905b69050690456903a6902f69024690196900e6900368ff868fed68fe368fd,
        0x868fcd68fc368fb868fae68fa368f9968f8f68f8568f7b68f7068f6668f5c68f,
        0x5268f4968f3f68f3568f2b68f2268f1868f0f68f0568efc68ef268ee968ee068,
        0xed768ecd68ec468ebb68eb268ea968ea068e9868e8f68e8668e7e68e7568e6c6,
        0x8e6468e5c68e5368e4b68e4368e3a68e3268e2a68e2268e1a68e1268e0a68e03,
        0x68dfb68df368dec68de468ddc68dd568dce68dc668dbf68db868db168da968da,
        0x268d9b68d9468d8e68d8768d8068d7968d7368d6c68d6568d5f68d5868d5268d,
        0x4c68d4568d3f68d3968d3368d2d68d2768d2168d1b68d1568d1068d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cdf68cd968cd468ccf68cca68cc568cc06,
        0x8cbc68cb768cb268cae68ca968ca568ca068c9c68c9768c9368c8f68c8b68c87,
        0x68c8368c7f68c7b68c7768c7368c6f68c6c68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ff378fc178f5d78ec978e0878d1e78c0e78adb7898a7881f7869c785087836,
        0x4781b477ff977e3777c7177aa8778de777147754a77384771c17700176e4576c,
        0x8e76adc7692f76788765e67644b762b57612675f9c75e1875c9a75b22759af75,
        0x842756db755787541c752c4751727502574edc74d9974c5a74b20749ea748b97,
        0x478c746637453f7441e74301741e8740d373fc173eb373da973ca273b9e73a9e,
        0x739a0738a6737af736bb735c9734db733ef73306732207313c7305b72f7c72ea,
        0x072dc672cef72c1a72b4772a76729a8728db728117274872682725be724fb724,
        0x3b7237c722bf722047214b7209371fdd71f2971e7671dc571d1671c6871bbb71,
        0xb1171a67719bf7191971873717d07172d7168c715ec7154e714b1714157137a7,
        0x12e171248711b17111b7108670ff370f6070ece70e3e70daf70d2070c9370c07,
        0x70b7c70af170a68709e070958708d27084c707c870744706c17063f705be7053,
        0xe704be70440703c270345702c97024e701d370159700e0700686fff16ff7a6ff,
        0x046fe8e6fe1a6fda66fd336fcc06fc4e6fbdd6fb6d6fafd6fa8d6fa1f6f9b16f,
        0x9446f8d76f86b6f7ff6f7946f72a6f6c06f6576f5ef6f5876f51f6f4b96f4526,
        0xf3ed6f3876f3236f2bf6f25b6f1f86f1956f1336f0d26f0716f0106efb06ef50,
        0x6eef16ee936ee356edd76ed7a6ed1d6ecc16ec656ec096ebae6eb546eafa6eaa,
        0x06ea476e9ee6e9966e93e6e8e66e88f6e8386e7e26e78c6e7366e6e16e68c6e6,
        0x386e5e46e5906e53d6e4ea6e4986e4456e3f46e3a26e3516e3006e2b06e2606e,
        0x2106e1c16e1726e1236e0d56e0876e0396dfec6df9f6df536df066deba6de6e6,
        0xde236ddd86dd8d6dd436dcf86dcaf6dc656dc1c6dbd36db8a6db426dafa6dab2,
        0x6da6a6da236d9dc6d9956d94f6d9096d8c36d87d6d8386d7f36d7ae6d76a6d72,
        0x56d6e16d69e6d65a6d6176d5d46d5916d54f6d50d6d4cb6d4896d4476d4066d3,
        0xc56d3846d3446d3046d2c46d2846d2446d2056d1c66d1876d1486d10a6d0cb6d,
        0x08d6d0506d0126cfd56cf986cf5b6cf1e6cee26cea56ce696ce2d6cdf26cdb66,
        0xcd7b6cd406cd056cccb6cc906cc566cc1c6cbe26cba96cb6f6cb366cafd6cac4,
        0x6ca8b6ca536ca1b6c9e36c9ab6c9736c93b6c9046c8cd6c8966c85f6c8296c7f,
        0x26c7bc6c7866c7506c71a6c6e56c6af6c67a6c6456c6106c5db6c5a76c5736c5,
        0x3e6c50a6c4d66c4a36c46f6c43c6c4096c3d66c3a36c3706c33d6c30b6c2d96c,
        0x2a76c2756c2436c2116c1e06c1af6c17d6c14c6c11c6c0eb6c0ba6c08a6c05a6,
        0xc02a6bffa6bfca6bf9a6bf6b6bf3b6bf0c6bedd6beae6be7f6be506be226bdf4,
        0x6bdc56bd976bd696bd3b6bd0e6bce06bcb36bc856bc586bc2b6bbfe6bbd26bba,
        0x56bb796bb4c6bb206baf46bac86ba9c6ba706ba456ba196b9ee6b9c36b9986b9,
        0x6d6b9426b9176b8ed6b8c26b8986b86e6b8446b81a6b7f06b7c66b79c6b7736b,
        0x74a6b7206b6f76b6ce6b6a56b67d6b6546b62b6b6036b5db6b5b26b58a6b5626,
        0xb53b6b5136b4eb6b4c46b49c6b4756b44e6b4276b4006b3d96b3b26b38b6b365,
        0x6b33f6b3186b2f26b2cc6b2a66b2806b25a6b2356b20f6b1ea6b1c46b19f6b17,
        0xa6b1556b1306b10b6b0e66b0c26b09d6b0796b0546b0306b00c6afe86afc46af,
        0xa06af7c6af596af356af126aeee6aecb6aea86ae856ae626ae3f6ae1c6adfa6a,
        0xdd76adb46ad926ad706ad4e6ad2b6ad096ace86acc66aca46ac826ac616ac3f6,
        0xac1e6abfd6abdb6abba6ab996ab786ab586ab376ab166aaf66aad56aab56aa95,
        0x6aa746aa546aa346aa146a9f46a9d56a9b56a9956a9766a9566a9376a9186a8f,
        0x96a8da6a8ba6a89c6a87d6a85e6a83f6a8216a8026a7e46a7c56a7a76a7896a7,
        0x6b6a74d6a72f6a7116a6f36a6d66a6b86a69b6a67d6a6606a6436a6256a6086a,
        0x5eb6a5ce6a5b16a5956a5786a55b6a53f6a5226a5066a4e96a4cd6a4b16a4956,
        0xa4796a45d6a4416a4256a4096a3ee6a3d26a3b76a39b6a3806a3656a34a6a32e,
        0x6a3136a2f86a2de6a2c36a2a86a28d6a2736a2586a23e6a2236a2096a1ef6a1d,
        0x56a1bb6a1a06a1876a16d6a1536a1396a11f6a1066a0ec6a0d36a0ba6a0a06a0,
        0x876a06e6a0556a03c6a0236a00a69ff169fd869fc069fa769f8f69f7669f5e69,
        0xf4569f2d69f1569efd69ee569ecd69eb569e9d69e8569e6d69e5669e3e69e276,
        0x9e0f69df869de169dc969db269d9b69d8469d6d69d5669d3f69d2969d1269cfb,
        0x69ce569cce69cb869ca169c8b69c7569c5f69c4869c3269c1c69c0669bf169bd,
        0xb69bc569baf69b9a69b8469b6f69b5969b4469b2f69b1969b0469aef69ada69a,
        0xc569ab069a9b69a8769a7269a5d69a4969a3469a2069a0b699f7699e3699ce69,
        0x9ba699a6699926997e6996a69956699426992f6991b69907698f4698e0698cd6,
        0x98ba698a669893698806986d6985a6984769834698216980e697fb697e9697d6,
        0x697c3697b16979e6978c6977a697676975569743697316971f6970d696fb696e,
        0x9696d7696c6696b4696a2696916967f6966e6965c6964b6963a6962869617696,
        0x06695f5695e4695d3695c2695b2695a169590695806956f6955e6954e6953e69,
        0x52d6951d6950d694fc694ec694dc694cc694bc694ac6949d6948d6947d6946d6,
        0x945e6944e6943f6942f694206941169401693f2693e3693d4693c5693b6693a7,
        0x69398693896937b6936c6935d6934f6934069332693236931569307692f8692e,
        0xa692dc692ce692c0692b2692a469296692896927b6926d692606925269244692,
        0x376922a6921c6920f69202691f5691e7691da691cd691c0691b4691a76919a69,
        0x18d6918069174691676915b6914e6914269136691296911d6911169105690f96,
        0x90ed690e1690d5690c9690bd690b2690a66909a6908f69083690786906c69061,
        0x690566904a6903f69034690296901e690136900868ffd68ff368fe868fdd68fd,
        0x368fc868fbd68fb368fa968f9e68f9468f8a68f8068f7568f6b68f6168f5768f,
        0x4e68f4468f3a68f3068f2768f1d68f1368f0a68f0068ef768eee68ee468edb68,
        0xed268ec968ec068eb768eae68ea568e9c68e9368e8b68e8268e7968e7168e686,
        0x8e6068e5768e4f68e4768e3f68e3668e2e68e2668e1e68e1668e0e68e0768dff,
        0x68df768def68de868de068dd968dd168dca68dc368dbb68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7d68d7668d6f68d6968d6268d5c68d5568d4f68d,
        0x4968d4268d3c68d3668d3068d2a68d2468d1e68d1868d1368d0d68d0768d0268,
        0xcfc68cf768cf168cec68ce668ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb568cb068cab68ca768ca268c9e68c9968c9568c9168c8d68c8968c85,
        0x68c8168c7d68c7968c7568c7168c6d68c6a68c6668c6368c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4968c4668c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1168c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 196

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
        checkHeight grid (reachTick 131 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 196 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 196 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 196 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 196 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 196 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 196 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P196
