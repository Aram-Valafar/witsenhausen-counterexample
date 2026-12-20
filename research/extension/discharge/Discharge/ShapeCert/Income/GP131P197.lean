import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793e37938e7930279241791507903778ef178d8d78c0a78a6d788bb786f,
        0xa7852c783527817277f8e77da777bc2779dc777f8776187743d772667709376e,
        0xc776d0276b4276989767d57662976484762e67614e75fbe75e3275cae75b3075,
        0x9b775846756da7557375413752b8751637501274ec774d8174c4074b04749cc7,
        0x48987476a7464074519743f7742d9741bf740a973f9673e8873d7c73c7473b70,
        0x73a6f73971738767377e7368a73598734a9733bd732d4731ed731097302872f4,
        0x972e6d72d9372cbb72be672b1372a4272974728a7727dd727147264e7258a724,
        0xc772407723487228b721d0721177205f71fa971ef571e4371d9271ce271c3571,
        0xb8871ade71a347198d718e6718417179e716fb7165a715bb7151c7147f713e37,
        0x1349712b07121771180710eb7105670fc270f3070e9f70e0e70d7f70cf170c64,
        0x70bd870b4d70ac370a39709b17092a708a47081e7079a7071670694706127059,
        0x170511704927041370396703197029d70222701a77012e700b57003d6ffc66ff,
        0x4f6fed96fe646fdef6fd7c6fd096fc966fc256fbb46fb436fad36fa646f9f66f,
        0x9886f91b6f8ae6f8436f7d76f76c6f7026f6996f6306f5c76f5606f4f86f4926,
        0xf42c6f3c66f3616f2fc6f2986f2356f1d26f16f6f10e6f0ac6f04b6efeb6ef8b,
        0x6ef2b6eecc6ee6e6ee106edb26ed556ecf96ec9c6ec416ebe56eb8b6eb306ead,
        0x66ea7d6ea246e9cb6e9736e91b6e8c36e86c6e8166e7bf6e76a6e7146e6bf6e6,
        0x6a6e6166e5c26e56f6e51c6e4c96e4766e4246e3d36e3816e3306e2e06e28f6e,
        0x2406e1f06e1a16e1526e1036e0b56e0676e01a6dfcd6df806df336dee76de9b6,
        0xde4f6de046ddb96dd6e6dd246dcda6dc906dc476dbfe6dbb56db6c6db246dadc,
        0x6da946da4d6da056d9bf6d9786d9326d8ec6d8a66d8606d81b6d7d66d7916d74,
        0xd6d7096d6c56d6816d63e6d5fb6d5b86d5756d5336d4f16d4af6d46d6d42c6d3,
        0xeb6d3aa6d3696d3296d2e86d2a86d2696d2296d1ea6d1ab6d16c6d12d6d0ef6d,
        0x0b16d0736d0356cff86cfbb6cf7e6cf416cf046cec86ce8c6ce506ce146cdd86,
        0xcd9d6cd626cd276ccec6ccb16cc776cc3d6cc036cbc96cb906cb566cb1d6cae4,
        0x6caab6ca736ca3b6ca026c9ca6c9926c95b6c9236c8ec6c8b56c87e6c8476c81,
        0x16c7da6c7a46c76e6c7386c7036c6cd6c6986c6636c62e6c5f96c5c46c5906c5,
        0x5c6c5276c4f46c4c06c48c6c4596c4256c3f26c3bf6c38c6c35a6c3276c2f56c,
        0x2c36c2916c25f6c22d6c1fc6c1ca6c1996c1686c1376c1066c0d56c0a56c0756,
        0xc0446c0146bfe46bfb56bf856bf566bf266bef76bec86be996be6a6be3c6be0d,
        0x6bddf6bdb16bd836bd556bd276bcf96bccc6bc9f6bc716bc446bc176bbea6bbb,
        0xe6bb916bb656bb386bb0c6bae06bab46ba886ba5d6ba316ba066b9db6b9af6b9,
        0x846b95a6b92f6b9046b8da6b8af6b8856b85b6b8316b8076b7dd6b7b36b78a6b,
        0x7606b7376b70e6b6e56b6bc6b6936b66a6b6426b6196b5f16b5c86b5a06b5786,
        0xb5506b5286b5016b4d96b4b26b48a6b4636b43c6b4156b3ee6b3c76b3a16b37a,
        0x6b3536b32d6b3076b2e16b2bb6b2956b26f6b2496b2236b1fe6b1d86b1b36b18,
        0xe6b1696b1446b11f6b0fa6b0d56b0b16b08c6b0686b0446b01f6affb6afd76af,
        0xb36af906af6c6af486af256af016aede6aebb6ae986ae756ae526ae2f6ae0c6a,
        0xdea6adc76ada56ad826ad606ad3e6ad1c6acfa6acd86acb66ac946ac736ac516,
        0xac306ac0f6abed6abcc6abab6ab8a6ab696ab486ab286ab076aae76aac66aaa6,
        0x6aa866aa656aa456aa256aa056a9e66a9c66a9a66a9876a9676a9486a9286a90,
        0x96a8ea6a8cb6a8ac6a88d6a86e6a8506a8316a8136a7f46a7d66a7b76a7996a7,
        0x7b6a75d6a73f6a7216a7036a6e66a6c86a6aa6a68d6a6706a6526a6356a6186a,
        0x5fb6a5de6a5c16a5a46a5876a56a6a54e6a5316a5156a4f86a4dc6a4c06a4a46,
        0xa4886a46c6a4506a4346a4186a3fc6a3e16a3c56a3aa6a38f6a3736a3586a33d,
        0x6a3226a3076a2ec6a2d16a2b66a29b6a2816a2666a24c6a2316a2176a1fd6a1e,
        0x26a1c86a1ae6a1946a17a6a1616a1476a12d6a1136a0fa6a0e06a0c76a0ae6a0,
        0x946a07b6a0626a0496a0306a01769ffe69fe569fcd69fb469f9b69f8369f6b69,
        0xf5269f3a69f2269f0969ef169ed969ec169eaa69e9269e7a69e6269e4b69e336,
        0x9e1c69e0469ded69dd669dbe69da769d9069d7969d6269d4b69d3569d1e69d07,
        0x69cf069cda69cc369cad69c9769c8069c6a69c5469c3e69c2869c1269bfc69be,
        0x669bd069bbb69ba569b8f69b7a69b6469b4f69b3a69b2469b0f69afa69ae569a,
        0xd069abb69aa669a9169a7d69a6869a5369a3f69a2a69a1669a01699ed699d969,
        0x9c5699b16999c6998869975699616994d699396992569912698fe698eb698d76,
        0x98c4698b06989d6988a6987769864698516983e6982b6981869805697f2697e0,
        0x697cd697bb697a86979669783697716975f6974c6973a697286971669704696f,
        0x2696e1696cf696bd696ab6969a69688696776966569654696436963169620696,
        0x0f695fe695ed695dc695cb695ba695aa69599695886957869567695566954669,
        0x536695256951569505694f5694e5694d5694c5694b5694a56949569485694766,
        0x9466694566944769437694286941969409693fa693eb693dc693cd693be693af,
        0x693a0693916938269374693656935669348693396932b6931c6930e69300692f,
        0x2692e3692d5692c7692b9692ab6929d69290692826927469267692596924b692,
        0x3e69230692236921669209691fb691ee691e1691d4691c7691ba691ad691a069,
        0x194691876917a6916e6916169155691486913c6913069123691176910b690ff6,
        0x90f3690e7690db690cf690c3690b7690ac690a069095690896907e6907269067,
        0x6905b69050690456903a6902f69024690196900e6900368ff868fed68fe368fd,
        0x868fcd68fc368fb868fae68fa468f9968f8f68f8568f7b68f7168f6668f5d68f,
        0x5368f4968f3f68f3568f2b68f2268f1868f0f68f0568efc68ef268ee968ee068,
        0xed768ecd68ec468ebb68eb268ea968ea168e9868e8f68e8668e7e68e7568e6d6,
        0x8e6468e5c68e5368e4b68e4368e3a68e3268e2a68e2268e1a68e1268e0a68e03,
        0x68dfb68df368dec68de468ddd68dd568dce68dc668dbf68db868db168da968da,
        0x268d9b68d9468d8e68d8768d8068d7968d7368d6c68d6568d5f68d5868d5268d,
        0x4c68d4668d3f68d3968d3368d2d68d2768d2168d1b68d1568d1068d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cdf68cd968cd468ccf68cca68cc568cc16,
        0x8cbc68cb768cb268cae68ca968ca568ca068c9c68c9768c9368c8f68c8b68c87,
        0x68c8368c7f68c7b68c7768c7368c6f68c6c68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793f2793b979348792a1791c8790c278f9378e3d78cc978b3978991787d77861,
        0x07843c7825f7807c77e9777cb177acb778e677704775277734e7717976faa76d,
        0xe176c1f76a62768ac766fd76554763b3762187608475ef675d6e75bed75a7275,
        0x8fd7578e75625754c1753647520c750b974f6b74e2374cdf74ba074a66749317,
        0x4800746d4745ab74487743677424b741337401f73f0e73e0173cf773bf173aee,
        0x739ef738f3737f97370373610735207343273348732607317b7309872fb872ed,
        0xa72dff72d2672c5072b7c72aaa729da7290d7284172778726b1725eb72528724,
        0x66723a7722e97222d72173720bb7200471f4f71e9c71dea71d3a71c8b71bde71,
        0xb3371a89719e07193971893717ef7174c716aa7160a7156b714cd71431713967,
        0x12fc71263711cc71135710a07100c70f7970ee770e5670dc670d3870caa70c1e,
        0x70b9270b0770a7e709f57096d708e770861707dc70758706d570653705d17055,
        0x1704d170452703d470357702db7025f701e47016a700f170079700016ff8a6ff,
        0x146fe9e6fe296fdb56fd426fccf6fc5d6fbec6fb7b6fb0b6fa9c6fa2d6f9bf6f,
        0x9516f8e56f8786f80d6f7a26f7376f6cd6f6646f5fb6f5936f52c6f4c56f45e6,
        0xf3f96f3936f32e6f2ca6f2666f2036f1a16f13e6f0dd6f07c6f01b6efbb6ef5b,
        0x6eefc6ee9d6ee3f6ede16ed846ed276ecca6ec6e6ec136ebb86eb5d6eb036eaa,
        0x96ea506e9f76e99f6e9476e8ef6e8986e8416e7ea6e7946e73f6e6e96e6956e6,
        0x406e5ec6e5986e5456e4f26e49f6e44d6e3fb6e3aa6e3596e3086e2b86e2676e,
        0x2186e1c86e1796e12b6e0dc6e08e6e0406dff36dfa66df596df0d6dec16de756,
        0xde2a6ddde6dd946dd496dcff6dcb56dc6b6dc226dbd96db906db486db006dab8,
        0x6da706da296d9e26d99b6d9556d90f6d8c96d8836d83e6d7f96d7b46d76f6d72,
        0xb6d6e76d6a36d6606d61c6d5d96d5966d5546d5126d4d06d48e6d44c6d40b6d3,
        0xca6d3896d3496d3086d2c86d2896d2496d20a6d1ca6d18b6d14d6d10e6d0d06d,
        0x0926d0546d0176cfd96cf9c6cf5f6cf226cee66ceaa6ce6d6ce326cdf66cdba6,
        0xcd7f6cd446cd096cccf6cc946cc5a6cc206cbe66cbac6cb736cb3a6cb016cac8,
        0x6ca8f6ca576ca1e6c9e66c9ae6c9776c93f6c9086c8d16c89a6c8636c82c6c7f,
        0x66c7bf6c7896c7536c71e6c6e86c6b36c67d6c6486c6136c5df6c5aa6c5766c5,
        0x426c50d6c4da6c4a66c4726c43f6c40c6c3d96c3a66c3736c3406c30e6c2dc6c,
        0x2aa6c2786c2466c2146c1e36c1b16c1806c14f6c11e6c0ee6c0bd6c08d6c05c6,
        0xc02c6bffc6bfcc6bf9d6bf6d6bf3e6bf0f6bee06beb16be826be536be246bdf6,
        0x6bdc86bd9a6bd6c6bd3e6bd106bce36bcb56bc886bc5b6bc2e6bc016bbd46bba,
        0x76bb7b6bb4f6bb226baf66baca6ba9e6ba736ba476ba1c6b9f06b9c56b99a6b9,
        0x6f6b9446b9196b8ef6b8c46b89a6b8706b8466b81c6b7f26b7c86b79e6b7756b,
        0x74c6b7226b6f96b6d06b6a76b67f6b6566b62d6b6056b5dd6b5b46b58c6b5646,
        0xb53c6b5156b4ed6b4c56b49e6b4776b4506b4286b4016b3db6b3b46b38d6b367,
        0x6b3406b31a6b2f46b2ce6b2a86b2826b25c6b2366b2116b1eb6b1c66b1a16b17,
        0xb6b1566b1316b10c6b0e86b0c36b09f6b07a6b0566b0316b00d6afe96afc56af,
        0xa16af7e6af5a6af376af136aef06aecc6aea96ae866ae636ae406ae1e6adfb6a,
        0xdd86adb66ad936ad716ad4f6ad2d6ad0b6ace96acc76aca56ac846ac626ac416,
        0xac1f6abfe6abdd6abbc6ab9b6ab7a6ab596ab386ab176aaf76aad66aab66aa96,
        0x6aa766aa556aa356aa156a9f66a9d66a9b66a9966a9776a9576a9386a9196a8f,
        0xa6a8db6a8bc6a89d6a87e6a85f6a8406a8226a8036a7e56a7c76a7a86a78a6a7,
        0x6c6a74e6a7306a7126a6f46a6d76a6b96a69c6a67e6a6616a6446a6266a6096a,
        0x5ec6a5cf6a5b26a5956a5796a55c6a5406a5236a5076a4ea6a4ce6a4b26a4966,
        0xa47a6a45e6a4426a4266a40a6a3ef6a3d36a3b86a39c6a3816a3666a34a6a32f,
        0x6a3146a2f96a2de6a2c36a2a96a28e6a2736a2596a23e6a2246a20a6a1f06a1d,
        0x56a1bb6a1a16a1876a16d6a1546a13a6a1206a1076a0ed6a0d46a0ba6a0a16a0,
        0x886a06f6a0556a03c6a0236a00b69ff269fd969fc069fa869f8f69f7769f5e69,
        0xf4669f2e69f1669efd69ee569ecd69eb569e9e69e8669e6e69e5669e3f69e276,
        0x9e1069df969de169dca69db369d9c69d8569d6e69d5769d4069d2969d1269cfc,
        0x69ce569ccf69cb869ca269c8b69c7569c5f69c4969c3369c1d69c0769bf169bd,
        0xb69bc669bb069b9a69b8569b6f69b5a69b4469b2f69b1a69b0569af069adb69a,
        0xc669ab169a9c69a8769a7269a5e69a4969a3569a2069a0c699f7699e3699cf69,
        0x9bb699a7699926997e6996b69957699436992f6991c69908698f4698e1698cd6,
        0x98ba698a769894698806986d6985a6984769834698216980e697fc697e9697d6,
        0x697c4697b16979f6978c6977a697686975669743697316971f6970d696fb696e,
        0x9696d8696c6696b4696a369691696806966e6965d6964b6963a6962969618696,
        0x07695f5695e5695d4695c3695b2695a169590695806956f6955f6954e6953e69,
        0x52d6951d6950d694fd694ed694dd694cd694bd694ad6949d6948d6947d6946e6,
        0x945e6944f6943f69430694206941169402693f3693e3693d4693c5693b6693a7,
        0x693986938a6937b6936c6935e6934f6934069332693246931569307692f9692e,
        0xb692dc692ce692c0692b2692a469297692896927b6926d692606925269245692,
        0x376922a6921c6920f69202691f5691e8691db691ce691c1691b4691a76919a69,
        0x18d6918169174691676915b6914e6914269136691296911d6911169105690f96,
        0x90ed690e1690d5690c9690bd690b2690a66909a6908f69083690786906c69061,
        0x690566904b6903f69034690296901e690136900868ffd68ff368fe868fdd68fd,
        0x368fc868fbe68fb368fa968f9e68f9468f8a68f8068f7668f6c68f6168f5868f,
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

private def grid := tile 131 197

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
        checkHeight grid (reachTick 131 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 197 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 197 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 197 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 197 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 197 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 197 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P197
