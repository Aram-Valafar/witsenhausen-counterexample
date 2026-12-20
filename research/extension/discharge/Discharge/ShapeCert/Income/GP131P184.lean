import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffa75fe875fc975f9f75f6975f2975edc75e8575e2375db875d4275cc,
        0x375c3c75bab75b1375a73759cc7591f7586b757b1756f375630755687549b753,
        0xcc752f9752237514a7506f74f9274eb374dd374cf174c0f74b2b74a477496374,
        0x87e74799746b4745cf744eb7440874324742417415f7407e73f9e73ebf73de07,
        0x3d0373c2773b4c73a7273999738c2737ec737177364473572734a1733d273304,
        0x732377316c730a272fda72f1372e4e72d8a72cc772c0672b4672a87729ca7290,
        0xf728547279b726e47262d72578724c57241372361722b27220372156720aa720,
        0x0071f5671eae71e0771d6171cbd71c1971b7771ad671a3671997718f97185d71,
        0x7c1717277168e715f57155e714c8714337139e7130b71279711e871158710c87,
        0x103a70fad70f2070e9570e0a70d8070cf770c6f70be870b6270adc70a58709d4,
        0x70951708cf7084e707cd7074e706cf70651705d370557704db70460703e57036,
        0xb702f27027a702037018c70116700a07002b6ffb76ff436fed16fe5e6fded6fd,
        0x7c6fd0c6fc9c6fc2d6fbbe6fb506fae36fa766fa0a6f99f6f9346f8ca6f8606f,
        0x7f66f78e6f7266f6be6f6576f5f06f58a6f5256f4c06f45b6f3f76f3946f3316,
        0xf2cf6f26d6f20b6f1aa6f14a6f0ea6f08a6f02b6efcc6ef6e6ef106eeb36ee56,
        0x6edfa6ed9e6ed426ece76ec8c6ec326ebd86eb7f6eb266eacd6ea756ea1d6e9c,
        0x66e96f6e9186e8c26e86c6e8176e7c26e76d6e7196e6c56e6716e61e6e5cb6e5,
        0x796e5276e4d56e4836e4326e3e16e3916e3416e2f16e2a26e2536e2046e1b66e,
        0x1686e11a6e0cd6e07f6e0336dfe66df9a6df4e6df036deb86de6d6de226ddd86,
        0xdd8e6dd446dcfa6dcb16dc686dc206dbd86db906db486db006dab96da726da2c,
        0x6d9e56d99f6d9596d9146d8cf6d88a6d8456d8006d7bc6d7786d7346d6f16d6a,
        0xe6d66b6d6286d5e66d5a36d5616d5206d4de6d49d6d45c6d41b6d3da6d39a6d3,
        0x5a6d31a6d2db6d29b6d25c6d21d6d1de6d1a06d1616d1236d0e56d0a86d06a6d,
        0x02d6cff06cfb36cf776cf3b6cefe6cec26ce876ce4b6ce106cdd56cd9a6cd5f6,
        0xcd246ccea6ccb06cc766cc3c6cc036cbc96cb906cb576cb1f6cae66caae6ca75,
        0x6ca3d6ca056c9ce6c9966c95f6c9286c8f16c8ba6c8846c84d6c8176c7e16c7a,
        0xb6c7756c7406c70a6c6d56c6a06c66b6c6376c6026c5ce6c59a6c5666c5326c4,
        0xfe6c4ca6c4976c4646c4316c3fe6c3cb6c3996c3666c3346c3026c2d06c29e6c,
        0x26c6c23b6c20a6c1d86c1a76c1776c1466c1156c0e56c0b46c0846c0546c0246,
        0xbff56bfc56bf966bf676bf376bf086beda6beab6be7c6be4e6be206bdf16bdc3,
        0x6bd956bd686bd3a6bd0d6bcdf6bcb26bc856bc586bc2b6bbff6bbd26bba66bb7,
        0x96bb4d6bb216baf56bac96ba9e6ba726ba476ba1c6b9f06b9c56b99a6b9706b9,
        0x456b91b6b8f06b8c66b89c6b8726b8486b81e6b7f46b7cb6b7a16b7786b74f6b,
        0x7266b6fd6b6d46b6ab6b6826b65a6b6316b6096b5e16b5b96b5916b5696b5416,
        0xb51a6b4f26b4cb6b4a46b47d6b4556b42f6b4086b3e16b3ba6b3946b36d6b347,
        0x6b3216b2fb6b2d56b2af6b2896b2646b23e6b2186b1f36b1ce6b1a96b1846b15,
        0xf6b13a6b1156b0f06b0cc6b0a86b0836b05f6b03b6b0176aff36afcf6afab6af,
        0x886af646af416af1d6aefa6aed76aeb46ae916ae6e6ae4b6ae286ae066ade36a,
        0xdc16ad9f6ad7c6ad5a6ad386ad166acf46acd36acb16ac8f6ac6e6ac4d6ac2b6,
        0xac0a6abe96abc86aba76ab866ab656ab456ab246ab046aae36aac36aaa36aa82,
        0x6aa626aa426aa236aa036a9e36a9c36a9a46a9846a9656a9466a9276a9076a8e,
        0x86a8c96a8ab6a88c6a86d6a84f6a8306a8126a7f36a7d56a7b76a7996a77a6a7,
        0x5d6a73f6a7216a7036a6e56a6c86a6aa6a68d6a6706a6536a6356a6186a5fb6a,
        0x5de6a5c16a5a56a5886a56b6a54f6a5326a5166a4fa6a4de6a4c16a4a56a4896,
        0xa46d6a4526a4366a41a6a3fe6a3e36a3c76a3ac6a3916a3766a35a6a33f6a324,
        0x6a3096a2ee6a2d46a2b96a29e6a2846a2696a24f6a2346a21a6a2006a1e66a1c,
        0xc6a1b26a1986a17e6a1646a14a6a1316a1176a0fe6a0e46a0cb6a0b26a0986a0,
        0x7f6a0666a04d6a0346a01b6a00369fea69fd169fb969fa069f8869f6f69f5769,
        0xf3f69f2669f0e69ef669ede69ec669eaf69e9769e7f69e6769e5069e3869e216,
        0x9e0a69df269ddb69dc469dad69d9669d7f69d6869d5169d3a69d2469d0d69cf6,
        0x69ce069cc969cb369c9d69c8669c7069c5a69c4469c2e69c1869c0269bec69bd,
        0x769bc169bab69b9669b8069b6b69b5669b4069b2b69b1669b0169aec69ad769a,
        0xc269aad69a9869a8369a6f69a5a69a4669a3169a1d69a08699f4699e0699cc69,
        0x9b8699a4699906997c6996869954699406992d6991969905698f2698de698cb6,
        0x98b8698a4698916987e6986b6985869845698326981f6980d697fa697e7697d5,
        0x697c2697b06979d6978b69779697666975469742697306971e6970c696fa696e,
        0x8696d7696c5696b3696a2696906967f6966d6965c6964b696396962869617696,
        0x06695f5695e4695d3695c2695b1695a1695906957f6956f6955e6954e6953e69,
        0x52d6951d6950d694fd694ed694dd694cd694bd694ad6949d6948d6947e6946e6,
        0x945e6944f6943f69430694216941169402693f3693e4693d5693c6693b7693a8,
        0x693996938a6937c6936d6935e693506934169333693246931669308692fa692e,
        0xb692dd692cf692c1692b3692a5692986928a6927c6926f692616925369246692,
        0x386922b6921e6921069203691f6691e9691dc691cf691c2691b5691a86919c69,
        0x18f6918269176691696915d6915069144691376912b6911f6911369107690fb6,
        0x90ef690e3690d7690cb690bf690b3690a86909c69091690856907a6906e69063,
        0x690586904c69041690366902b69020690156900a68fff68ff568fea68fdf68fd,
        0x568fca68fc068fb568fab68fa068f9668f8c68f8268f7868f6e68f6468f5a68f,
        0x5068f4668f3c68f3268f2968f1f68f1668f0c68f0368ef968ef068ee768edd68,
        0xed468ecb68ec268eb968eb068ea768e9e68e9668e8d68e8468e7c68e7368e6a6,
        0x8e6268e5a68e5168e4968e4168e3968e3168e2868e2068e1968e1168e0968e01,
        0x68df968df268dea68de268ddb68dd468dcc68dc568dbe68db668daf68da868da,
        0x168d9a68d9368d8c68d8568d7f68d7868d7168d6b68d6468d5e68d5768d5168d,
        0x4b68d4468d3e68d3868d3268d2c68d2668d2068d1a68d1568d0f68d0968d0468,
        0xcfe68cf868cf368cee68ce868ce368cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbb68cb668cb268cad68ca868ca468ca068c9b68c9768c9368c8e68c8a68c86,
        0x68c8268c7e68c7a68c7668c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x668c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3368c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75ffd75ff175fd975fb475f8475f4975f0275eb075e5475ded75d7c75d0275c7,
        0xf75bf375b5f75ac275a1f75975758c57580e7575275691755cb7550175433753,
        0x627528d751b6750dc74fff74f2274e4274d6174c7f74b9c74ab8749d4748ef74,
        0x80b74726746417455c7447974395742b2741d0740ee7400d73f2e73e4f73d717,
        0x3c9473bb973ade73a057392d7385673781736ad735da73509734397336a7329d,
        0x731d1731077303e72f7672eb072deb72d2872c6672ba572ae672a287296c728b,
        0x1727f77273f72688725d27251e7246b723ba723097225a721ac721007205571f,
        0xab71f0271e5a71db471d0f71c6b71bc871b2671a86719e671948718ab7180f71,
        0x774716da71641715a9715137147d713e871355712c2712307119f71110710817,
        0x0ff370f6670eda70e4f70dc570d3b70cb370c2c70ba570b1f70a9a70a1670993,
        0x709107088e7080d7078d7070e706907061270595705187049d70422703a87032,
        0xf702b67023e701c770150700db700656fff16ff7d6ff0a6fe976fe256fdb46fd,
        0x446fcd46fc646fbf56fb876fb1a6faad6fa406f9d46f9696f8ff6f8946f82b6f,
        0x7c26f75a6f6f26f68a6f6246f5bd6f5576f4f26f48e6f4296f3c66f3626f3006,
        0xf29e6f23c6f1db6f17a6f11a6f0ba6f05a6effc6ef9d6ef3f6eee26ee856ee28,
        0x6edcc6ed706ed156ecba6ec5f6ec056ebac6eb526eafa6eaa16ea496e9f26e99,
        0xa6e9446e8ed6e8976e8416e7ec6e7976e7436e6ef6e69b6e6486e5f46e5a26e5,
        0x4f6e4fe6e4ac6e45b6e40a6e3b96e3696e3196e2ca6e27a6e22b6e1dd6e18f6e,
        0x1416e0f36e0a66e0596e00c6dfc06df746df286dedd6de926de476ddfd6ddb36,
        0xdd696dd1f6dcd66dc8d6dc446dbfc6dbb36db6c6db246dadd6da966da4f6da08,
        0x6d9c26d97c6d9376d8f16d8ac6d8676d8236d7de6d79a6d7566d7136d6cf6d68,
        0xc6d6496d6076d5c46d5826d5406d4ff6d4bd6d47c6d43b6d3fb6d3ba6d37a6d3,
        0x3a6d2fa6d2bb6d27b6d23c6d1fe6d1bf6d1816d1426d1046d0c76d0896d04c6d,
        0x00f6cfd26cf956cf596cf1c6cee06cea56ce696ce2d6cdf26cdb76cd7c6cd426,
        0xcd076cccd6cc936cc596cc206cbe66cbad6cb746cb3b6cb026caca6ca916ca59,
        0x6ca216c9ea6c9b26c97b6c9436c90c6c8d56c89f6c8686c8326c7fc6c7c66c79,
        0x06c75a6c7256c6f06c6bb6c6866c6516c61c6c5e86c5b46c5806c54c6c5186c4,
        0xe46c4b16c47d6c44a6c4176c3e56c3b26c37f6c34d6c31b6c2e96c2b76c2856c,
        0x2546c2226c1f16c1c06c18f6c15e6c12d6c0fd6c0cd6c09c6c06c6c03c6c00d6,
        0xbfdd6bfad6bf7e6bf4f6bf206bef16bec26be946be656be376be086bdda6bdac,
        0x6bd7f6bd516bd236bcf66bcc96bc9b6bc6e6bc426bc156bbe86bbbc6bb8f6bb6,
        0x36bb376bb0b6badf6bab46ba886ba5d6ba316ba066b9db6b9b06b9856b95a6b9,
        0x306b9056b8db6b8b16b8876b85d6b8336b8096b7df6b7b66b78d6b7636b73a6b,
        0x7116b6e86b6bf6b6976b66e6b6466b61d6b5f56b5cd6b5a56b57d6b5556b52e6,
        0xb5066b4df6b4b76b4906b4696b4426b41b6b3f46b3ce6b3a76b3816b35a6b334,
        0x6b30e6b2e86b2c26b29c6b2766b2516b22b6b2066b1e06b1bb6b1966b1716b14,
        0xc6b1276b1036b0de6b0ba6b0956b0716b04d6b0296b0056afe16afbd6af996af,
        0x766af526af2f6af0c6aee86aec56aea26ae7f6ae5c6ae3a6ae176adf56add26a,
        0xdb06ad8d6ad6b6ad496ad276ad056ace46acc26aca06ac7f6ac5d6ac3c6ac1b6,
        0xabf96abd86abb76ab976ab766ab556ab346ab146aaf36aad36aab36aa936aa72,
        0x6aa526aa336aa136a9f36a9d36a9b46a9946a9756a9556a9366a9176a8f86a8d,
        0x96a8ba6a89b6a87c6a85e6a83f6a8216a8026a7e46a7c66a7a86a78a6a76b6a7,
        0x4e6a7306a7126a6f46a6d76a6b96a69c6a67e6a6616a6446a6276a60a6a5ed6a,
        0x5d06a5b36a5966a57a6a55d6a5416a5246a5086a4ec6a4cf6a4b36a4976a47b6,
        0xa45f6a4446a4286a40c6a3f16a3d56a3ba6a39e6a3836a3686a34d6a3326a317,
        0x6a2fc6a2e16a2c66a2ac6a2916a2766a25c6a2426a2276a20d6a1f36a1d96a1b,
        0xf6a1a56a18b6a1716a1576a13e6a1246a10a6a0f16a0d86a0be6a0a56a08c6a0,
        0x736a05a6a0416a0286a00f69ff669fde69fc569fac69f9469f7b69f6369f4b69,
        0xf3369f1a69f0269eea69ed269ebb69ea369e8b69e7369e5c69e4469e2d69e156,
        0x9dfe69de769dcf69db869da169d8a69d7369d5c69d4669d2f69d1869d0269ceb,
        0x69cd569cbe69ca869c9269c7b69c6569c4f69c3969c2369c0d69bf769be269bc,
        0xc69bb669ba169b8b69b7669b6069b4b69b3669b2069b0b69af669ae169acc69a,
        0xb769aa369a8e69a7969a6569a5069a3b69a2769a13699fe699ea699d6699c269,
        0x9ae6999a69986699726995e6994a69936699236990f698fc698e8698d5698c16,
        0x98ae6989b6988869875698626984f6983c698296981669803697f1697de697cb,
        0x697b9697a669794697826976f6975d6974b69739697276971569703696f1696d,
        0xf696ce696bc696aa69699696876967669665696536964269631696206960e695,
        0xfd695ec695dc695cb695ba695a96959869588695776956769556695466953569,
        0x5256951569505694f5694e5694d5694c5694b5694a5694956948569476694666,
        0x9457694476943869428694196940a693fb693eb693dc693cd693be693af693a1,
        0x6939269383693746936669357693496933a6932c6931d6930f69301692f3692e,
        0x4692d6692c8692ba692ac6929f692916928369275692686925a6924d6923f692,
        0x3269224692176920a691fd691f0691e2691d5691c8691bc691af691a26919569,
        0x1886917c6916f69163691566914a6913e6913169125691196910d69101690f56,
        0x90e9690dd690d1690c5690b9690ae690a2690966908b6907f69074690696905d,
        0x69052690476903c69031690266901b690106900568ffa68fef68fe568fda68fc,
        0xf68fc568fba68fb068fa668f9b68f9168f8768f7d68f7368f6968f5f68f5568f,
        0x4b68f4168f3768f2e68f2468f1a68f1168f0768efe68ef568eeb68ee268ed968,
        0xed068ec768ebe68eb568eac68ea368e9a68e9168e8868e8068e7768e6f68e666,
        0x8e5e68e5568e4d68e4568e3d68e3568e2c68e2468e1c68e1568e0d68e0568dfd,
        0x68df568dee68de668ddf68dd768dd068dc968dc168dba68db368dac68da568d9,
        0xe68d9768d9068d8968d8268d7b68d7568d6e68d6868d6168d5b68d5468d4e68d,
        0x4868d4168d3b68d3568d2f68d2968d2368d1d68d1768d1268d0c68d0668d0168,
        0xcfb68cf668cf068ceb68ce668ce068cdb68cd668cd168ccc68cc768cc268cbd6,
        0x8cb968cb468caf68cab68ca668ca268c9d68c9968c9568c9068c8c68c8868c84,
        0x68c8068c7c68c7868c7468c7168c6d68c6968c6668c6268c5f68c5b68c5868c5,
        0x568c5268c4e68c4b68c4868c4568c4268c4068c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 184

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
        checkHeight grid (reachTick 131 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 184 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 184 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 184 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P184
