import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fd679f5b79e9279d8079c2c79aa6798e87970779505792ea790bb78e8,
        0x278c41789fa787b27856d7832c780f177ebd77c8f77a6a778507763f77435772,
        0x377704376e5776c7576a9c768cd767077654b76396761eb7604675eaa75d1775,
        0xb8a75a05758867570f7559e75434752d0751727501a74ec874d7b74c3474af17,
        0x49b47487c747497461a744f0743ca742a97418c7407273f5d73e4c73d3e73c34,
        0x73b2d73a2a7392a7382e737347363e7354b7345b7336e732847319c730b772fd,
        0x572ef572e1872d3d72c6572b8f72abc729eb7291b7284f72784726bb725f5725,
        0x307246d723ad722ee7223172176720bc7200571f4f71e9b71de871d3771c8871,
        0xbda71b2e71a83719da719327188c717e771743716a17160071561714c3714267,
        0x138a712f071257711bf711287109270ffe70f6a70ed870e4770db770d2870c9a,
        0x70c0d70b8170af770a6d709e47095c708d57084f707ca70745706c270640705b,
        0xe7053e704be7043f703c170343702c77024b701d070156700dd700646ffec6ff,
        0x756feff6fe896fe146fda06fd2d6fcba6fc486fbd66fb666faf56fa866fa176f,
        0x9a96f93b6f8ce6f8626f7f66f78b6f7216f6b76f64e6f5e56f57d6f5156f4ae6,
        0xf4486f3e26f37d6f3186f2b46f2506f1ed6f18a6f1286f0c66f0656f0046efa4,
        0x6ef446eee56ee866ee286edca6ed6d6ed106ecb46ec586ebfc6eba16eb466eae,
        0xc6ea936ea396e9e06e9886e9306e8d86e8816e82a6e7d46e77e6e7286e6d36e6,
        0x7e6e6296e5d56e5826e52e6e4db6e4896e4376e3e56e3936e3426e2f16e2a16e,
        0x2516e2016e1b26e1636e1146e0c66e0786e02a6dfdd6df906df436def76deab6,
        0xde5f6de146ddc86dd7e6dd336dce96dc9f6dc556dc0c6dbc36db7a6db326daea,
        0x6daa26da5b6da136d9cc6d9866d93f6d8f96d8b36d86e6d8286d7e36d79e6d75,
        0xa6d7166d6d26d68e6d64a6d6076d5c46d5816d53f6d4fd6d4bb6d4796d4386d3,
        0xf66d3b56d3756d3346d2f46d2b46d2746d2346d1f56d1b66d1776d1386d0fa6d,
        0x0bc6d07e6d0406d0026cfc56cf886cf4b6cf0e6ced26ce956ce596ce1e6cde26,
        0xcda76cd6b6cd306ccf56ccbb6cc806cc466cc0c6cbd26cb996cb5f6cb266caed,
        0x6cab46ca7c6ca436ca0b6c9d36c99b6c9636c92c6c8f46c8bd6c8866c8506c81,
        0x96c7e36c7ac6c7766c7406c70b6c6d56c6a06c66b6c6366c6016c5cc6c5976c5,
        0x636c52f6c4fb6c4c76c4936c4606c42d6c3f96c3c66c3936c3616c32e6c2fc6c,
        0x2ca6c2986c2666c2346c2026c1d16c1a06c16e6c13d6c10d6c0dc6c0ab6c07b6,
        0xc04b6c01b6bfeb6bfbb6bf8b6bf5c6bf2c6befd6bece6be9f6be706be426be13,
        0x6bde56bdb76bd896bd5b6bd2d6bcff6bcd26bca46bc776bc4a6bc1d6bbf06bbc,
        0x36bb976bb6a6bb3e6bb126bae56baba6ba8e6ba626ba366ba0b6b9e06b9b56b9,
        0x896b95f6b9346b9096b8df6b8b46b88a6b8606b8366b80c6b7e26b7b86b78e6b,
        0x7656b73c6b7126b6e96b6c06b6976b66f6b6466b61e6b5f56b5cd6b5a56b57d6,
        0xb5556b52d6b5056b4dd6b4b66b48f6b4676b4406b4196b3f26b3cb6b3a56b37e,
        0x6b3576b3316b30b6b2e56b2bf6b2996b2736b24d6b2276b2026b1dc6b1b76b19,
        0x26b16d6b1486b1236b0fe6b0d96b0b46b0906b06b6b0476b0236afff6afdb6af,
        0xb76af936af6f6af4c6af286af056aee16aebe6ae9b6ae786ae556ae326ae106a,
        0xded6adca6ada86ad856ad636ad416ad1f6acfd6acdb6acb96ac986ac766ac546,
        0xac336ac126abf06abcf6abae6ab8d6ab6c6ab4b6ab2b6ab0a6aaea6aac96aaa9,
        0x6aa886aa686aa486aa286aa086a9e86a9c96a9a96a9896a96a6a94a6a92b6a90,
        0xc6a8ed6a8ce6a8af6a8906a8716a8526a8346a8156a7f76a7d86a7ba6a79c6a7,
        0x7d6a75f6a7416a7246a7066a6e86a6ca6a6ad6a68f6a6726a6546a6376a61a6a,
        0x5fd6a5e06a5c36a5a66a5896a56d6a5506a5336a5176a4fb6a4de6a4c26a4a66,
        0xa48a6a46e6a4526a4366a41a6a3ff6a3e36a3c76a3ac6a3916a3756a35a6a33f,
        0x6a3246a3096a2ee6a2d36a2b86a29d6a2836a2686a24e6a2336a2196a1fe6a1e,
        0x46a1ca6a1b06a1966a17c6a1626a1486a12f6a1156a0fc6a0e26a0c96a0af6a0,
        0x966a07d6a0646a04b6a0326a0196a00069fe769fce69fb669f9d69f8569f6c69,
        0xf5469f3b69f2369f0b69ef369edb69ec369eab69e9369e7b69e6469e4c69e356,
        0x9e1d69e0669dee69dd769dc069da969d9269d7b69d6469d4d69d3669d1f69d08,
        0x69cf269cdb69cc569cae69c9869c8269c6b69c5569c3f69c2969c1369bfd69be,
        0x769bd269bbc69ba669b9169b7b69b6669b5069b3b69b2669b1069afb69ae669a,
        0xd169abc69aa769a9369a7e69a6969a5469a4069a2b69a1769a03699ee699da69,
        0x9c6699b26999e6998969976699626994e6993a6992669913698ff698ec698d86,
        0x98c5698b16989e6988b6987869865698526983f6982c6981969806697f3697e1,
        0x697ce697bb697a9697966978469772697606974d6973b697296971769705696f,
        0x3696e1696d0696be696ac6969b69689696786966669655696436963269621696,
        0x10695ff695ee695dd695cc695bb695aa69599695896957869568695576954769,
        0x536695266951669505694f5694e5694d5694c5694b5694a56949669486694766,
        0x946769457694476943869429694196940a693fb693ec693dc693cd693be693af,
        0x693a06939269383693746936569357693486933a6932b6931d6930f69300692f,
        0x2692e4692d6692c8692ba692ac6929e69290692826927569267692596924c692,
        0x3e69231692246921669209691fc691ef691e1691d4691c7691bb691ae691a169,
        0x194691876917b6916e6916269155691496913c6913069124691176910b690ff6,
        0x90f3690e7690db690cf690c4690b8690ac690a069095690896907e6907269067,
        0x6905c69050690456903a6902f69024690196900e6900368ff868fee68fe368fd,
        0x868fce68fc368fb968fae68fa468f9968f8f68f8568f7b68f7168f6768f5d68f,
        0x5368f4968f3f68f3568f2c68f2268f1868f0f68f0568efc68ef368ee968ee068,
        0xed768ece68ec568ebb68eb368eaa68ea168e9868e8f68e8668e7e68e7568e6d6,
        0x8e6468e5c68e5368e4b68e4368e3b68e3268e2a68e2268e1a68e1268e0b68e03,
        0x68dfb68df368dec68de468ddd68dd568dce68dc668dbf68db868db168daa68da,
        0x368d9c68d9568d8e68d8768d8068d7968d7368d6c68d6568d5f68d5968d5268d,
        0x4c68d4668d3f68d3968d3368d2d68d2768d2168d1b68d1668d1068d0a68d0468,
        0xcff68cf968cf468cef68ce968ce468cdf68cda68cd468ccf68cca68cc568cc16,
        0x8cbc68cb768cb268cae68ca968ca568ca068c9c68c9768c9368c8f68c8b68c87,
        0x68c8368c7f68c7b68c7768c7368c6f68c6c68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79feb79f9979ef679e0879cd479b67799c4797f479602793f3791cd78f9a78d5,
        0xd78b19788d17868b784487820a77fd277da177b7877959777437753677332771,
        0x3976f4976d6376b86769b2767e7766267646e762be7611675f7675dde75c4e75,
        0xac575944757c975654754e7753807521f750c474f6f74e2074cd674b9174a517,
        0x4917747e1746b0745847445c7433874219740fe73fe773ed373dc473cb873baf,
        0x73aab739a9738ab737b0736b8735c4734d2733e4732f87320f731297304572f6,
        0x472e8672daa72cd172bfa72b2572a5372982728b4727e97271f7265772592724,
        0xce7240d7234d7228f721d3721197206071fa971ef471e4171d8f71cdf71c3171,
        0xb8371ad871a2e71986718df7183971795716f271650715b07151271474713d87,
        0x133d712a37120a71173710dd7104870fb470f2170e8f70dff70d6f70ce170c53,
        0x70bc770b3c70ab170a28709a070918708927080c707877070470681705ff7057,
        0xe704fd7047e704007038270305702897020d7019370119700a0700286ffb16ff,
        0x3a6fec46fe4f6fdda6fd666fcf36fc816fc0f6fb9e6fb2d6fabd6fa4e6f9e06f,
        0x9726f9056f8986f82c6f7c16f7566f6ec6f6826f6196f5b16f5496f4e26f47b6,
        0xf4156f3af6f34a6f2e66f2826f21e6f1bb6f1596f0f76f0956f0346efd46ef74,
        0x6ef146eeb56ee576edf96ed9b6ed3e6ece26ec866ec2a6ebce6eb746eb196eab,
        0xf6ea666ea0d6e9b46e95c6e9046e8ac6e8556e7ff6e7a96e7536e6fd6e6a86e6,
        0x546e5ff6e5ab6e5586e5056e4b26e4606e40e6e3bc6e36b6e31a6e2c96e2796e,
        0x2296e1da6e18a6e13c6e0ed6e09f6e0516e0036dfb66df696df1d6ded16de856,
        0xde396ddee6dda36dd586dd0e6dcc46dc7a6dc316dbe86db9f6db566db0e6dac6,
        0x6da7e6da376d9f06d9a96d9626d91c6d8d66d8906d84b6d8066d7c16d77c6d73,
        0x86d6f46d6b06d66c6d6296d5e66d5a36d5606d51e6d4dc6d49a6d4586d4176d3,
        0xd66d3956d3546d3146d2d46d2946d2546d2156d1d56d1966d1586d1196d0db6d,
        0x09d6d05f6d0216cfe46cfa66cf696cf2d6cef06ceb46ce776ce3b6ce006cdc46,
        0xcd896cd4e6cd136ccd86cc9e6cc636cc296cbef6cbb66cb7c6cb436cb0a6cad1,
        0x6ca986ca5f6ca276c9ef6c9b76c97f6c9486c9106c8d96c8a26c86b6c8346c7f,
        0xe6c7c76c7916c75b6c7256c6f06c6ba6c6856c6506c61b6c5e66c5b26c57d6c5,
        0x496c5156c4e16c4ad6c47a6c4466c4136c3e06c3ad6c37a6c3476c3156c2e36c,
        0x2b16c27f6c24d6c21b6c1ea6c1b86c1876c1566c1256c0f46c0c46c0936c0636,
        0xc0336c0036bfd36bfa36bf736bf446bf156bee66beb76be886be596be2a6bdfc,
        0x6bdce6bda06bd726bd446bd166bce86bcbb6bc8e6bc606bc336bc066bbda6bba,
        0xd6bb806bb546bb286bafb6bacf6baa46ba786ba4c6ba216b9f56b9ca6b99f6b9,
        0x746b9496b91e6b8f46b8c96b89f6b8756b84b6b8216b7f76b7cd6b7a36b77a6b,
        0x7506b7276b6fe6b6d56b6ac6b6836b65a6b6326b6096b5e16b5b96b5916b5696,
        0xb5416b5196b4f16b4ca6b4a26b47b6b4546b42d6b4066b3df6b3b86b3916b36b,
        0x6b3446b31e6b2f86b2d26b2ac6b2866b2606b23a6b2146b1ef6b1ca6b1a46b17,
        0xf6b15a6b1356b1106b0eb6b0c76b0a26b07e6b0596b0356b0116afed6afc96af,
        0xa56af816af5e6af3a6af166aef36aed06aead6ae8a6ae676ae446ae216adfe6a,
        0xddc6adb96ad976ad746ad526ad306ad0e6acec6acca6aca86ac876ac656ac446,
        0xac226ac016abe06abbf6ab9e6ab7d6ab5c6ab3b6ab1a6aafa6aad96aab96aa99,
        0x6aa786aa586aa386aa186a9f86a9d86a9b96a9996a97a6a95a6a93b6a91c6a8f,
        0xc6a8dd6a8be6a89f6a8806a8626a8436a8246a8066a7e76a7c96a7ab6a78d6a7,
        0x6e6a7506a7326a7156a6f76a6d96a6bc6a69e6a6816a6636a6466a6296a60b6a,
        0x5ee6a5d16a5b56a5986a57b6a55e6a5426a5256a5096a4ec6a4d06a4b46a4986,
        0xa47c6a4606a4446a4286a40c6a3f16a3d56a3ba6a39e6a3836a3686a34c6a331,
        0x6a3166a2fb6a2e06a2c56a2ab6a2906a2756a25b6a2406a2266a20c6a1f16a1d,
        0x76a1bd6a1a36a1896a16f6a1556a13c6a1226a1086a0ef6a0d56a0bc6a0a36a0,
        0x896a0706a0576a03e6a0256a00c69ff369fdb69fc269fa969f9169f7869f6069,
        0xf4869f2f69f1769eff69ee769ecf69eb769e9f69e8769e7069e5869e4069e296,
        0x9e1169dfa69de369dcb69db469d9d69d8669d6f69d5869d4169d2a69d1469cfd,
        0x69ce769cd069cba69ca369c8d69c7769c6069c4a69c3469c1e69c0869bf269bd,
        0xc69bc769bb169b9b69b8669b7069b5b69b4669b3069b1b69b0669af169adc69a,
        0xc769ab269a9d69a8869a7369a5f69a4a69a3669a2169a0d699f8699e4699d069,
        0x9bc699a869993699806996c6995869944699306991c69909698f5698e2698ce6,
        0x98bb698a869894698816986e6985b6984869835698226980f697fd697ea697d7,
        0x697c5697b2697a06978d6977b69769697566974469732697206970e696fc696e,
        0xa696d8696c7696b5696a369692696806966f6965d6964c6963b6962a69618696,
        0x07695f6695e5695d4695c3695b3695a26959169580695706955f6954f6953e69,
        0x52e6951e6950e694fd694ed694dd694cd694bd694ad6949e6948e6947e6946e6,
        0x945f6944f6944069430694216941269402693f3693e4693d5693c6693b7693a8,
        0x693996938a6937b6936d6935e693506934169333693246931669307692f9692e,
        0xb692dd692cf692c1692b3692a569297692896927b6926e692606925369245692,
        0x386922a6921d6921069202691f5691e8691db691ce691c1691b4691a76919a69,
        0x18e6918169174691686915b6914f69142691366912a6911e6911169105690f96,
        0x90ed690e1690d5690c9690be690b2690a66909b6908f69084690786906d69061,
        0x690566904b6904069035690296901e690146900968ffe68ff368fe868fde68fd,
        0x368fc868fbe68fb368fa968f9f68f9468f8a68f8068f7668f6c68f6268f5868f,
        0x4e68f4468f3a68f3068f2768f1d68f1468f0a68f0168ef768eee68ee568edb68,
        0xed268ec968ec068eb768eae68ea568e9c68e9468e8b68e8268e7968e7168e686,
        0x8e6068e5868e4f68e4768e3f68e3768e2e68e2668e1e68e1668e0f68e0768dff,
        0x68df768df068de868de068dd968dd168dca68dc368dbc68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7d68d7668d6f68d6968d6268d5c68d5568d4f68d,
        0x4968d4268d3c68d3668d3068d2a68d2468d1e68d1868d1368d0d68d0768d0268,
        0xcfc68cf768cf168cec68ce768ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb568cb068cab68ca768ca268c9e68c9a68c9568c9168c8d68c8968c85,
        0x68c8168c7d68c7968c7568c7168c6d68c6a68c6668c6368c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4968c4668c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1168c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 200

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
        checkHeight grid (reachTick 131 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 200 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 200 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 200 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 200 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 200 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P200
