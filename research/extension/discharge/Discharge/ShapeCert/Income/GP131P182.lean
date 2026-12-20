import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fb757ed757d5757b3757887575475717756d1756837562c755cd7556,
        0x7754f9754837540775384752fb7526c751d77513d7509e74ffb74f5374ea774d,
        0xf774d4474c8d74bd474b1874a5974999748d6748127474c74684745bc744f374,
        0x4287435e74292741c6740fa7402d73f6173e9473dc873cfc73c3073b6573a9a7,
        0x39d0739067383d73775736ad735e6735207345b73397732d373211731507308f,
        0x72fd072f1272e5472d9872cdd72c2372b6a72ab2729fb7294672891727de7272,
        0xc7267a725cb7251c7246e723c1723167226b721c27211a7207371fcc71f2871e,
        0x8471de171d3f71c9e71bff71b6071ac271a267198a718f071856717be7172671,
        0x690715fa71565714d27143f713ad7131c7128c711fd7116f710e27105570fca7,
        0x0f3f70eb670e2d70da570d1d70c9770c1170b8d70b0970a8570a037098170900,
        0x70880708017078370705706887060b70590705157049b70421703a870330702b,
        0x970242701cc70156700e27006d6fffa6ff876ff156fea36fe326fdc26fd526fc,
        0xe36fc756fc076fb996fb2c6fac06fa556f9e96f97f6f9156f8ac6f8436f7da6f,
        0x7726f70b6f6a46f63e6f5d96f5736f50f6f4aa6f4476f3e46f3816f31f6f2bd6,
        0xf25c6f1fb6f19b6f13b6f0db6f07c6f01e6efc06ef626ef056eea86ee4c6edf0,
        0x6ed956ed3a6ecdf6ec856ec2b6ebd26eb796eb206eac86ea716ea196e9c26e96,
        0xc6e9166e8c06e86a6e8156e7c16e76c6e7186e6c56e6726e61f6e5cc6e57a6e5,
        0x286e4d76e4866e4356e3e56e3956e3456e2f56e2a66e2586e2096e1bb6e16d6e,
        0x1206e0d36e0866e0396dfed6dfa16df566df0b6dec06de756de2a6dde06dd976,
        0xdd4d6dd046dcbb6dc726dc2a6dbe26db9a6db536db0b6dac46da7e6da376d9f1,
        0x6d9ab6d9656d9206d8db6d8966d8526d80d6d7c96d7856d7426d6fe6d6bb6d67,
        0x96d6366d5f46d5b26d5706d52e6d4ed6d4ac6d46b6d42a6d3ea6d3a96d3696d3,
        0x2a6d2ea6d2ab6d26c6d22d6d1ee6d1b06d1726d1346d0f66d0b86d07b6d03e6d,
        0x0016cfc46cf886cf4c6cf106ced46ce986ce5d6ce216cde66cdac6cd716cd366,
        0xccfc6ccc26cc886cc4f6cc156cbdc6cba36cb6a6cb316caf96cac06ca886ca50,
        0x6ca186c9e16c9a96c9726c93b6c9046c8cd6c8976c8616c82a6c7f46c7bf6c78,
        0x96c7536c71e6c6e96c6b46c67f6c64a6c6166c5e26c5ae6c57a6c5466c5126c4,
        0xdf6c4ab6c4786c4456c4126c3e06c3ad6c37b6c3486c3166c2e46c2b36c2816c,
        0x2506c21e6c1ed6c1bc6c18b6c15a6c12a6c0fa6c0c96c0996c0696c0396c00a6,
        0xbfda6bfab6bf7b6bf4c6bf1d6beee6bec06be916be636be356be066bdd86bdab,
        0x6bd7d6bd4f6bd226bcf46bcc76bc9a6bc6d6bc406bc146bbe76bbbb6bb8e6bb6,
        0x26bb366bb0a6badf6bab36ba876ba5c6ba316ba066b9db6b9b06b9856b95a6b9,
        0x306b9056b8db6b8b16b8876b85d6b8336b80a6b7e06b7b66b78d6b7646b73b6b,
        0x7126b6e96b6c06b6986b66f6b6476b61e6b5f66b5ce6b5a66b57e6b5576b52f6,
        0xb5086b4e06b4b96b4926b46b6b4446b41d6b3f66b3cf6b3a96b3836b35c6b336,
        0x6b3106b2ea6b2c46b29e6b2796b2536b22e6b2086b1e36b1be6b1996b1746b14,
        0xf6b12a6b1056b0e16b0bc6b0986b0746b0506b02c6b0086afe46afc06af9c6af,
        0x796af556af326af0f6aeec6aec86aea56ae836ae606ae3d6ae1a6adf86add66a,
        0xdb36ad916ad6f6ad4d6ad2b6ad096ace76acc66aca46ac826ac616ac406ac1e6,
        0xabfd6abdc6abbb6ab9a6ab7a6ab596ab386ab186aaf76aad76aab76aa976aa77,
        0x6aa576aa376aa176a9f76a9d76a9b86a9986a9796a95a6a93b6a91b6a8fc6a8d,
        0xd6a8be6a8a06a8816a8626a8446a8256a8076a7e96a7ca6a7ac6a78e6a7706a7,
        0x526a7346a7176a6f96a6db6a6be6a6a16a6836a6666a6496a62c6a60f6a5f26a,
        0x5d56a5b86a59b6a57f6a5626a5466a5296a50d6a4f16a4d46a4b86a49c6a4806,
        0xa4656a4496a42d6a4116a3f66a3da6a3bf6a3a46a3886a36d6a3526a3376a31c,
        0x6a3016a2e66a2cc6a2b16a2966a27c6a2616a2476a22d6a2126a1f86a1de6a1c,
        0x46a1aa6a1906a1766a15d6a1436a1296a1106a0f66a0dd6a0c46a0aa6a0916a0,
        0x786a05f6a0466a02d6a01469ffc69fe369fca69fb269f9969f8169f6969f5069,
        0xf3869f2069f0869ef069ed869ec069ea869e9169e7969e6169e4a69e3269e1b6,
        0x9e0469dec69dd569dbe69da769d9069d7969d6269d4b69d3569d1e69d0769cf1,
        0x69cda69cc469cad69c9769c8169c6b69c5569c3f69c2969c1369bfd69be769bd,
        0x169bbc69ba669b9169b7b69b6669b5169b3b69b2669b1169afc69ae769ad269a,
        0xbd69aa869a9369a7f69a6a69a5669a4169a2d69a1869a04699f0699db699c769,
        0x9b36999f6998b6997769963699506993c699286991569901698ee698da698c76,
        0x98b4698a06988d6987a6986769854698416982e6981c69809697f6697e4697d1,
        0x697be697ac6979a697876977569763697516973f6972c6971b69709696f7696e,
        0x5696d3696c2696b06969e6968d6967b6966a6965969647696366962569614696,
        0x03695f2695e1695d0695bf695ae6959e6958d6957d6956c6955c6954b6953b69,
        0x52b6951a6950a694fa694ea694da694ca694ba694aa6949a6948b6947b6946b6,
        0x945c6944c6943d6942e6941e6940f69400693f1693e2693d2693c3693b5693a6,
        0x6939769388693796936b6935c6934e6933f69331693226931469306692f8692e,
        0x9692db692cd692bf692b1692a469296692886927a6926d6925f6925269244692,
        0x37692296921c6920f69201691f4691e7691da691cd691c0691b3691a76919a69,
        0x18d6918169174691676915b6914f69142691366912a6911d6911169105690f96,
        0x90ed690e1690d5690ca690be690b2690a66909b6908f69084690786906d69062,
        0x690566904b69040690356902a6901f690146900968ffe68ff468fe968fde68fd,
        0x468fc968fbf68fb468faa68f9f68f9568f8b68f8168f7768f6d68f6368f5968f,
        0x4f68f4568f3b68f3168f2868f1e68f1568f0b68f0268ef868eef68ee668edd68,
        0xed368eca68ec168eb868eaf68ea668e9e68e9568e8c68e8368e7b68e7268e6a6,
        0x8e6168e5968e5168e4868e4068e3868e3068e2868e2068e1868e1068e0868e00,
        0x68df968df168de968de268dda68dd368dcc68dc468dbd68db668daf68da868da,
        0x168d9a68d9368d8c68d8568d7e68d7868d7168d6a68d6468d5d68d5768d5168d,
        0x4a68d4468d3e68d3868d3268d2c68d2668d2068d1a68d1468d0f68d0968d0368,
        0xcfe68cf868cf368ced68ce868ce368cde68cd968cd368cce68cc968cc568cc06,
        0x8cbb68cb668cb168cad68ca868ca468c9f68c9b68c9768c9268c8e68c8a68c86,
        0x68c8268c7e68c7a68c7668c7268c6f68c6b68c6768c6468c6068c5d68c5a68c5,
        0x668c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3368c,
        0x3168c2e68c2c68c2a68c2768c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757fe757f4757e1757c47579d7576e75736756f4756aa75658755fd7559a7553,
        0x0754be75445753c57533f752b3752217518a750ed7504c74fa774efd74e4e74d,
        0x9d74ce874c3074b7674ab8749f87493774873747ae746e874620745577448d74,
        0x3c2742f77422b7415f7409373fc773efa73e2e73d6273c9673bca73aff73a347,
        0x396a738a1737d8737107364973583734bd733f87333473272731b0730ef7302f,
        0x72f7072eb272df672d3a72c7f72bc672b0e72a56729a0728eb7283772784726d,
        0x37262272573724c4724177236b722c0722167216d720c67201f71f7a71ed571e,
        0x3271d9071cee71c4e71baf71b1171a74719d87193d718a37180a71772716db71,
        0x645715af7151b71488713f671364712d471245711b6711287109b7100f70f847,
        0x0efa70e7170de870d6170cda70c5470bcf70b4a70ac770a44709c270941708c0,
        0x70841707c270743706c670649705cd70552704d77045e703e47036c702f47027,
        0xd70207701917011c700a7700346ffc06ff4e6fedc6fe6b6fdfa6fd8a6fd1b6fc,
        0xac6fc3d6fbd06fb636faf66fa8a6fa1f6f9b46f94a6f8e06f8776f80e6f7a66f,
        0x73f6f6d86f6716f60b6f5a66f5416f4dc6f4786f4156f3b26f3506f2ee6f28c6,
        0xf22b6f1cb6f16a6f10b6f0ac6f04d6efef6ef916ef346eed76ee7a6ee1e6edc2,
        0x6ed676ed0c6ecb26ec586ebfe6eba56eb4d6eaf46ea9c6ea456e9ee6e9976e94,
        0x16e8eb6e8956e8406e7eb6e7966e7426e6ef6e69b6e6486e5f56e5a36e5516e5,
        0x006e4ae6e45d6e40d6e3bd6e36d6e31d6e2ce6e27f6e2306e1e26e1946e1476e,
        0x0f96e0ac6e0606e0136dfc76df7c6df306dee56de9a6de506de056ddbb6dd726,
        0xdd286dcdf6dc976dc4e6dc066dbbe6db766db2f6dae86daa16da5a6da146d9ce,
        0x6d9886d9436d8fe6d8b96d8746d82f6d7eb6d7a76d7646d7206d6dd6d69a6d65,
        0x76d6156d5d36d5916d54f6d50d6d4cc6d48b6d44a6d40a6d3c96d3896d34a6d3,
        0x0a6d2ca6d28b6d24c6d20e6d1cf6d1916d1536d1156d0d76d09a6d05d6d0206c,
        0xfe36cfa66cf6a6cf2e6cef26ceb66ce7a6ce3f6ce046cdc96cd8e6cd546cd196,
        0xccdf6cca56cc6b6cc326cbf86cbbf6cb866cb4d6cb156cadc6caa46ca6c6ca34,
        0x6c9fd6c9c56c98e6c9576c9206c8e96c8b26c87c6c8456c80f6c7d96c7a46c76,
        0xe6c7396c7036c6ce6c6996c6656c6306c5fc6c5c86c5946c5606c52c6c4f86c4,
        0xc56c4926c45f6c42c6c3f96c3c66c3946c3616c32f6c2fd6c2cb6c29a6c2686c,
        0x2376c2066c1d56c1a46c1736c1426c1126c0e16c0b16c0816c0516c0216bff26,
        0xbfc26bf936bf646bf356bf066bed76bea86be7a6be4c6be1d6bdef6bdc16bd94,
        0x6bd666bd386bd0b6bcde6bcb16bc846bc576bc2a6bbfd6bbd16bba56bb786bb4,
        0xc6bb206baf46bac96ba9d6ba726ba466ba1b6b9f06b9c56b99a6b9706b9456b9,
        0x1b6b8f06b8c66b89c6b8726b8486b81e6b7f56b7cb6b7a26b7796b74f6b7266b,
        0x6fd6b6d56b6ac6b6836b65b6b6336b60a6b5e26b5ba6b5926b56b6b5436b51b6,
        0xb4f46b4cd6b4a56b47e6b4576b4306b4096b3e36b3bc6b3966b36f6b3496b323,
        0x6b2fd6b2d76b2b16b28b6b2666b2406b21b6b1f66b1d06b1ab6b1866b1616b13,
        0xc6b1186b0f36b0cf6b0aa6b0866b0626b03e6b01a6aff66afd26afae6af8b6af,
        0x676af446af206aefd6aeda6aeb76ae946ae716ae4e6ae2c6ae096ade76adc46a,
        0xda26ad806ad5e6ad3c6ad1a6acf86acd66acb56ac936ac726ac506ac2f6ac0e6,
        0xabed6abcc6abab6ab8a6ab696ab496ab286ab086aae76aac76aaa76aa876aa67,
        0x6aa476aa276aa076a9e76a9c86a9a86a9896a9696a94a6a92b6a90c6a8ed6a8c,
        0xe6a8af6a8906a8726a8536a8356a8166a7f86a7d96a7bb6a79d6a77f6a7616a7,
        0x436a7266a7086a6ea6a6cd6a6af6a6926a6756a6576a63a6a61d6a6006a5e36a,
        0x5c66a5aa6a58d6a5706a5546a5376a51b6a4ff6a4e36a4c66a4aa6a48e6a4726,
        0xa4576a43b6a41f6a4046a3e86a3cd6a3b16a3966a37b6a3606a3446a3296a30f,
        0x6a2f46a2d96a2be6a2a46a2896a26e6a2546a23a6a21f6a2056a1eb6a1d16a1b,
        0x76a19d6a1836a1696a1506a1366a11d6a1036a0ea6a0d06a0b76a09e6a0856a0,
        0x6c6a0536a03a6a0216a00869fef69fd769fbe69fa669f8d69f7569f5c69f4469,
        0xf2c69f1469efc69ee469ecc69eb469e9c69e8569e6d69e5569e3e69e2769e0f6,
        0x9df869de169dc969db269d9b69d8469d6d69d5769d4069d2969d1369cfc69ce5,
        0x69ccf69cb969ca269c8c69c7669c6069c4a69c3469c1e69c0869bf269bdc69bc,
        0x769bb169b9c69b8669b7169b5b69b4669b3169b1c69b0669af169adc69ac869a,
        0xb369a9e69a8969a7469a6069a4b69a3769a2269a0e699fa699e6699d1699bd69,
        0x9a969995699816996d6995a69946699326991f6990b698f8698e4698d1698bd6,
        0x98aa6989769884698716985e6984b698386982569812697ff697ed697da697c8,
        0x697b5697a3697906977e6976c6975a6974869736697236971269700696ee696d,
        0xc696ca696b9696a769696696846967369661696506963f6962e6961c6960b695,
        0xfa695e9695d8695c8695b7695a66959569585695746956469553695436953369,
        0x5226951269502694f2694e2694d2694c2694b2694a2694936948369473694646,
        0x94546944569435694266941769407693f8693e9693da693cb693bc693ad6939e,
        0x6938f6938169372693636935569346693386932a6931b6930d692ff692f0692e,
        0x2692d4692c6692b8692aa6929d6928f692816927369266692586924b6923d692,
        0x30692236921569208691fb691ee691e1691d4691c7691ba691ad691a06919469,
        0x1876917a6916e6916169155691486913c6913069123691176910b690ff690f36,
        0x90e7690db690cf690c4690b8690ac690a1690956908a6907e69073690676905c,
        0x69051690466903b6902f69024690196900f6900468ff968fee68fe468fd968fc,
        0xe68fc468fb968faf68fa568f9a68f9068f8668f7c68f7268f6868f5e68f5468f,
        0x4a68f4068f3668f2d68f2368f1968f1068f0668efd68ef468eea68ee168ed868,
        0xecf68ec668ebd68eb468eab68ea268e9968e9068e8868e7f68e7768e6e68e666,
        0x8e5d68e5568e4c68e4468e3c68e3468e2c68e2468e1c68e1468e0c68e0468dfd,
        0x68df568ded68de668dde68dd768dcf68dc868dc168db968db268dab68da468d9,
        0xd68d9668d8f68d8868d8268d7b68d7468d6e68d6768d6168d5a68d5468d4d68d,
        0x4768d4168d3b68d3568d2f68d2968d2368d1d68d1768d1168d0c68d0668d0068,
        0xcfb68cf668cf068ceb68ce568ce068cdb68cd668cd168ccc68cc768cc268cbd6,
        0x8cb968cb468caf68cab68ca668ca268c9d68c9968c9568c9068c8c68c8868c84,
        0x68c8068c7c68c7868c7468c7168c6d68c6968c6668c6268c5f68c5b68c5868c5,
        0x568c5268c4e68c4b68c4868c4568c4268c4068c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1868c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 182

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
        checkHeight grid (reachTick 131 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 182 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 182 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 182 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 182 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 182 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 182 :=
    (Slice.join 134591
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 182 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 182 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 182 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 182 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P182
