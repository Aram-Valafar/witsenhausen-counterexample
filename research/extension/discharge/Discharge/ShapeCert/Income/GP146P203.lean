import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abf17abc47ab7a7ab137aa907a9f67a9407a8767a7977a6a47a59f7a48,
        0xd7a36c7a2407a10879fc979e8379d3779be779a927993b797e3796897952f793,
        0xd57927d7912578fd078e7c78d2a78bdc78a907894778802786bf785807844478,
        0x30c781d7780a677f7877e4d77d2777c0477ae4779c7778af7779977687775787,
        0x746c773647725f7715d7705e76f6276e6976d7376c8076b9076aa2769b7768cf,
        0x767e97670776626765487646d76394762bd761e9761177604775f7975ead75de,
        0x475d1d75c5775b9475ad375a13759567589a757e07572875672755bd7550a754,
        0x59753aa752fc7524f751a4750fb7505374fad74f0874e6574dc374d2374c8374,
        0xbe674b4974aae74a147497b748e47484e747b974725746937460174571744e27,
        0x4454743c77433b742b0742267419d741167408f7400973f8473f0073e7e73dfc,
        0x73d7b73cfb73c7b73bfd73b7f73b0373a8773a0c7399273919738a073829737b,
        0x27373c736c673652735de7356b734f97348773416733a673336732c773259731,
        0xec7317f73113730a77303d72fd272f6972f0072e9772e3072dc972d6272cfc72,
        0xc9772c3272bce72b6a72b0772aa472a42729e17298072920728c072860728027,
        0x27a372745726e87268b7262f725d3725787251d724c2724687240f723b67235d,
        0x72305722ad72256721ff721a972153720fd720a87205371fff71fab71f5871f0,
        0x571eb271e6071e0e71dbc71d6b71d1a71cca71c7a71c2a71bdb71b8c71b3e71a,
        0xf071aa271a5471a07719bb7196e71922718d67188b71840717f5717ab7176171,
        0x717716cd716847163b715f3715ab715637151b714d47148d7144771400713ba7,
        0x13747132f712ea712a5712607121c711d871194711507110d710ca7108871045,
        0x7100370fc170f7f70f3e70efd70ebc70e7c70e3b70dfb70dbb70d7c70d3c70cf,
        0xd70cbe70c8070c4170c0370bc570b8870b4a70b0d70ad070a9370a5770a1b709,
        0xde709a3709677092c708f0708b67087b7084070806707cc70792707587071f70,
        0x6e6706ad706747063b70603705ca705927055a70523704eb704b47047d704467,
        0x0410703d9703a37036d7033770301702cc70296702617022c701f7701c37018e,
        0x7015a70126700f2700be7008b70057700246fff16ffbe6ff8b6ff596ff266fef,
        0x46fec26fe906fe5f6fe2d6fdfc6fdcb6fd996fd696fd386fd076fcd76fca76fc,
        0x766fc476fc176fbe76fbb86fb886fb596fb2a6fafb6facc6fa9e6fa6f6fa416f,
        0xa136f9e56f9b76f9896f95c6f92e6f9016f8d46f8a76f87a6f84d6f8216f7f46,
        0xf7c86f79c6f7706f7446f7186f6ed6f6c16f6966f66b6f6406f6156f5ea6f5bf,
        0x6f5956f56a6f5406f5166f4ec6f4c26f4986f46e6f4456f41b6f3f26f3c96f3a,
        0x06f3776f34e6f3256f2fd6f2d46f2ac6f2846f25c6f2346f20c6f1e46f1bd6f1,
        0x956f16e6f1466f11f6f0f86f0d16f0aa6f0846f05d6f0376f0106efea6efc46e,
        0xf9e6ef786ef526ef2d6ef076eee26eebc6ee976ee726ee4d6ee286ee036edde6,
        0xedba6ed956ed716ed4c6ed286ed046ece06ecbc6ec986ec756ec516ec2e6ec0a,
        0x6ebe76ebc46eba16eb7e6eb5b6eb386eb156eaf36ead06eaae6ea8b6ea696ea4,
        0x76ea256ea036e9e16e9c06e99e6e97d6e95b6e93a6e9186e8f76e8d66e8b56e8,
        0x946e8746e8536e8326e8126e7f16e7d16e7b16e7906e7706e7506e7316e7116e,
        0x6f16e6d16e6b26e6926e6736e6546e6346e6156e5f66e5d76e5b96e59a6e57b6,
        0xe55c6e53e6e5206e5016e4e36e4c56e4a76e4896e46b6e44d6e42f6e4116e3f4,
        0x6e3d66e3b96e39b6e37e6e3616e3446e3276e30a6e2ed6e2d06e2b36e2976e27,
        0xa6e25e6e2416e2256e2096e1ed6e1d06e1b46e1996e17d6e1616e1456e12a6e1,
        0x0e6e0f26e0d76e0bc6e0a06e0856e06a6e04f6e0346e0196dffe6dfe46dfc96d,
        0xfae6df946df796df5f6df456df2b6df106def66dedc6dec26dea96de8f6de756,
        0xde5b6de426de286de0f6ddf56dddc6ddc36ddaa6dd916dd786dd5f6dd466dd2d,
        0x6dd146dcfb6dce36dcca6dcb26dc996dc816dc696dc516dc386dc206dc086dbf,
        0x06dbd96dbc16dba96db916db7a6db626db4b6db336db1c6db056daee6dad66da,
        0xbf6daa86da916da7a6da646da4d6da366da206da096d9f36d9dc6d9c66d9af6d,
        0x9996d9836d96d6d9576d9416d92b6d9156d8ff6d8e96d8d46d8be6d8a96d8936,
        0xd87e6d8686d8536d83e6d8296d8136d7fe6d7e96d7d46d7c06d7ab6d7966d781,
        0x6d76d6d7586d7446d72f6d71b6d7066d6f26d6de6d6ca6d6b66d6a26d68e6d67,
        0xa6d6666d6526d63e6d62b6d6176d6036d5f06d5dc6d5c96d5b66d5a26d58f6d5,
        0x7c6d5696d5566d5436d5306d51d6d50a6d4f86d4e56d4d26d4c06d4ad6d49b6d,
        0x4886d4766d4646d4516d43f6d42d6d41b6d4096d3f76d3e56d3d36d3c16d3b06,
        0xd39e6d38c6d37b6d3696d3586d3466d3356d3246d3136d3016d2f06d2df6d2ce,
        0x6d2bd6d2ac6d29b6d28b6d27a6d2696d2596d2486d2376d2276d2176d2066d1f,
        0x66d1e66d1d56d1c56d1b56d1a56d1956d1856d1756d1666d1566d1466d1366d1,
        0x276d1176d1086d0f86d0e96d0da6d0ca6d0bb6d0ac6d09d6d08e6d07f6d0706d,
        0x0616d0526d0436d0346d0266d0176d0086cffa6cfeb6cfdd6cfce6cfc06cfb26,
        0xcfa46cf956cf876cf796cf6b6cf5d6cf4f6cf416cf346cf266cf186cf0a6cefd,
        0x6ceef6cee26ced46cec76ceba6ceac6ce9f6ce926ce856ce786ce6b6ce5e6ce5,
        0x16ce446ce376ce2a6ce1d6ce116ce046cdf76cdeb6cdde6cdd26cdc66cdb96cd,
        0xad6cda16cd956cd896cd7c6cd706cd656cd596cd4d6cd416cd356cd296cd1e6c,
        0xd126cd076ccfb6ccf06cce46ccd96ccce6ccc26ccb76ccac6cca16cc966cc8b6,
        0xcc806cc756cc6a6cc5f6cc556cc4a6cc3f6cc356cc2a6cc206cc156cc0b6cc00,
        0x6cbf66cbec6cbe26cbd86cbcd6cbc36cbb96cbaf6cba66cb9c6cb926cb886cb7,
        0xf6cb756cb6b6cb626cb586cb4f6cb456cb3c6cb336cb2a6cb206cb176cb0e6cb,
        0x056cafc6caf36caea6cae26cad96cad06cac76cabf6cab66caae6caa56ca9d6c,
        0xa946ca8c6ca846ca7c6ca736ca6b6ca636ca5b6ca536ca4b6ca446ca3c6ca346,
        0xca2c6ca256ca1d6ca156ca0e6ca076c9ff6c9f86c9f06c9e96c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9aa6c9a46c99d6c9966c9906c9896c9836c97,
        0xc6c9766c9706c9696c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9016c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bc6c8b86c8b36c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8916c88d6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf87abda7ab9f7ab467aad17aa437a99a7a8db7a8067a71c7a6207a5157a3f,
        0xb7a2d47a1a27a06779f2479ddb79c8d79b3a799e47988d79734795da79480793,
        0x27791d07907978f2478dd178c8178b34789ea788a37875f7861e784e0783a678,
        0x2707813d7800d77ee177db977c9477b7277a547793a778237770f775fe774f17,
        0x73e7772e1771dd770dc76fdf76ee476ded76cf876c0776b1876a2c769427685b,
        0x7677776696765b6764da7640076328762527617f760ae75fdf75f1375e4875d8,
        0x075cb975bf575b3375a72759b4758f77583c75783756cc7561775563754b1754,
        0x0175352752a5751f97514f750a77500074f5a74eb674e1474d7274cd374c3474,
        0xb9774afb74a61749c77492f74899748037476f746dc7464a745b9745297449a7,
        0x440d74380742f57426b741e274159740d27404c73fc673f4273ebf73e3c73dbb,
        0x73d3a73cbb73c3c73bbe73b4173ac573a49739cf73955738dc73864737ed7377,
        0x7737017368c73618735a473532734c07344e733de7336e732ff7329073222731,
        0xb573149730dd730727300772f9d72f3472ecc72e6372dfc72d9572d2f72cc972,
        0xc6472c0072b9c72b3872ad672a7372a12729b072950728f07289072831727d27,
        0x277472717726ba7265d72601725a57254a724ef724957243c723e27238972331,
        0x722d9722827222b721d47217e72128720d37207e7202971fd571f8171f2e71ed,
        0xb71e8971e3771de571d9471d4371cf271ca271c5271c0371bb471b6571b1771a,
        0xc971a7b71a2e719e17199471948718fc718b1718657181a717d0717867173c71,
        0x6f2716a97166071617715cf715877153f714f8714b17146a71423713dd713977,
        0x13527130c712c7712827123e711fa711b6711727112f710ec710a97106671024,
        0x70fe270fa070f5f70f1d70edc70e9c70e5b70e1b70ddb70d9b70d5c70d1d70cd,
        0xe70c9f70c6170c2270be470ba670b6970b2c70aee70ab270a7570a39709fc709,
        0xc170985709497090e708d3708987085d70823707e9707af707757073c7070270,
        0x6c970690706577061f705e6705ae705767053f70507704d070499704627042b7,
        0x03f4703be70388703527031c702e6702b17027c7024670212701dd701a870174,
        0x701407010c700d8700a4700717003e7000a6ffd76ffa56ff726ff406ff0d6fed,
        0xb6fea96fe776fe466fe146fde36fdb26fd816fd506fd206fcef6fcbf6fc8f6fc,
        0x5e6fc2f6fbff6fbcf6fba06fb716fb426fb136fae46fab56fa876fa586fa2a6f,
        0x9fc6f9ce6f9a06f9736f9456f9186f8eb6f8be6f8916f8646f8376f80b6f7de6,
        0xf7b26f7866f75a6f72e6f7036f6d76f6ac6f6806f6556f62a6f5ff6f5d46f5aa,
        0x6f57f6f5556f52b6f5016f4d76f4ad6f4836f4596f4306f4076f3dd6f3b46f38,
        0xb6f3626f33a6f3116f2e86f2c06f2986f2706f2486f2206f1f86f1d06f1a96f1,
        0x816f15a6f1336f10c6f0e56f0be6f0976f0706f04a6f0246effd6efd76efb16e,
        0xf8b6ef656ef3f6ef1a6eef46eecf6eeaa6ee846ee5f6ee3a6ee156edf16edcc6,
        0xeda76ed836ed5e6ed3a6ed166ecf26ecce6ecaa6ec876ec636ec3f6ec1c6ebf9,
        0x6ebd56ebb26eb8f6eb6c6eb496eb276eb046eae16eabf6ea9d6ea7a6ea586ea3,
        0x66ea146e9f26e9d16e9af6e98d6e96c6e94a6e9296e9086e8e76e8c66e8a56e8,
        0x846e8636e8436e8226e8016e7e16e7c16e7a16e7806e7606e7406e7216e7016e,
        0x6e16e6c26e6a26e6836e6636e6446e6256e6066e5e76e5c86e5a96e58a6e56c6,
        0xe54d6e52f6e5106e4f26e4d46e4b66e4986e47a6e45c6e43e6e4206e4036e3e5,
        0x6e3c86e3aa6e38d6e3706e3526e3356e3186e2fb6e2df6e2c26e2a56e2896e26,
        0xc6e2506e2336e2176e1fb6e1df6e1c26e1a66e18b6e16f6e1536e1376e11c6e1,
        0x006e0e56e0c96e0ae6e0936e0786e05d6e0426e0276e00c6dff16dfd66dfbc6d,
        0xfa16df876df6c6df526df386df1d6df036dee96decf6deb56de9c6de826de686,
        0xde4f6de356de1b6de026dde96ddcf6ddb66dd9d6dd846dd6b6dd526dd396dd21,
        0x6dd086dcef6dcd76dcbe6dca66dc8d6dc756dc5d6dc456dc2c6dc146dbfc6dbe,
        0x56dbcd6dbb56db9d6db866db6e6db566db3f6db286db106daf96dae26dacb6da,
        0xb46da9d6da866da6f6da586da426da2b6da146d9fe6d9e76d9d16d9bb6d9a46d,
        0x98e6d9786d9626d94c6d9366d9206d90a6d8f46d8df6d8c96d8b36d89e6d8886,
        0xd8736d85e6d8486d8336d81e6d8096d7f46d7df6d7ca6d7b56d7a06d78c6d777,
        0x6d7626d74e6d7396d7256d7116d6fc6d6e86d6d46d6c06d6ac6d6986d6846d67,
        0x06d65c6d6486d6346d6216d60d6d5fa6d5e66d5d36d5bf6d5ac6d5996d5866d5,
        0x736d55f6d54c6d5396d5276d5146d5016d4ee6d4dc6d4c96d4b66d4a46d4916d,
        0x47f6d46d6d45a6d4486d4366d4246d4126d4006d3ee6d3dc6d3ca6d3b96d3a76,
        0xd3956d3846d3726d3616d34f6d33e6d32c6d31b6d30a6d2f96d2e86d2d76d2c6,
        0x6d2b56d2a46d2936d2826d2726d2616d2506d2406d22f6d21f6d20e6d1fe6d1e,
        0xe6d1de6d1cd6d1bd6d1ad6d19d6d18d6d17d6d16d6d15e6d14e6d13e6d12f6d1,
        0x1f6d1106d1006d0f16d0e16d0d26d0c36d0b36d0a46d0956d0866d0776d0686d,
        0x0596d04a6d03c6d02d6d01e6d0106d0016cff36cfe46cfd66cfc76cfb96cfab6,
        0xcf9d6cf8e6cf806cf726cf646cf566cf486cf3b6cf2d6cf1f6cf116cf046cef6,
        0x6cee96cedb6cece6cec06ceb36cea66ce986ce8b6ce7e6ce716ce646ce576ce4,
        0xa6ce3d6ce316ce246ce176ce0a6cdfe6cdf16cde56cdd86cdcc6cdc06cdb36cd,
        0xa76cd9b6cd8f6cd836cd766cd6a6cd5f6cd536cd476cd3b6cd2f6cd246cd186c,
        0xd0c6cd016ccf56ccea6ccdf6ccd36ccc86ccbd6ccb26cca66cc9b6cc906cc856,
        0xcc7a6cc706cc656cc5a6cc4f6cc456cc3a6cc2f6cc256cc1a6cc106cc066cbfb,
        0x6cbf16cbe76cbdd6cbd26cbc86cbbe6cbb46cbaa6cba16cb976cb8d6cb836cb7,
        0xa6cb706cb676cb5d6cb546cb4a6cb416cb376cb2e6cb256cb1c6cb136cb0a6cb,
        0x016caf86caef6cae66cadd6cad46cacc6cac36cabb6cab26caa96caa16ca996c,
        0xa906ca886ca806ca786ca6f6ca676ca5f6ca576ca4f6ca476ca406ca386ca306,
        0xca286ca216ca196ca126ca0a6ca036c9fb6c9f46c9ed6c9e66c9de6c9d76c9d0,
        0x6c9c96c9c26c9bb6c9b56c9ae6c9a76c9a06c99a6c9936c98c6c9866c97f6c97,
        0x96c9736c96c6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9306c9,
        0x2b6c9256c91f6c91a6c9146c90f6c9096c9046c8ff6c8fa6c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a86c8a46c8a06c89c6c8986c8936c88f6c88b6c8886c8846c8806c87c6c878,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8566c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8326c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 203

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
        checkHeight grid (reachTick 146 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 203 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 203 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 203 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 203 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 203 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 203 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P203
