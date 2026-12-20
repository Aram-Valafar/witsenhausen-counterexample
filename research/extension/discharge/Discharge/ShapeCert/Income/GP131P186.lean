import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767f8767e1767bb7678676742766f17669176625765ab7652576493763f,
        0x776351762a0761e6761247605a75f8975eb275dd475cf175c0a75b1e75a2e759,
        0x3b758457574c756527555575458753597525a7515a7505a74f5974e5974d5974,
        0xc5974b5b74a5d74960748647476a7467074577744807438b74297741a5740b47,
        0x3fc573ed773dec73d0273c1973b3373a4e7396b7388a737aa736cd735f173517,
        0x7343e7336873293731c0730ee7301f72f5172e8472dba72cf172c2a72b6472aa,
        0x0729de7291d7285e727a0726e47262a72571724b9724037234e7229b721e9721,
        0x397208a71fdc71f3071e8571ddb71d3271c8b71be671b4171a9e719fc7195b71,
        0x8bb7181d7177f716e371648715ae715157147e713e771351712bd7122a711977,
        0x11067107570fe670f5770eca70e3d70db270d2770c9d70c1570b8d70b0670a80,
        0x709fa70976708f270870707ee7076d706ed7066d705ef70571704f470477703f,
        0xc70381703077028e702157019d70126700af7003a6ffc56ff506fedc6fe696fd,
        0xf76fd856fd146fca46fc346fbc46fb566fae86fa7b6fa0e6f9a26f9366f8cb6f,
        0x8606f7f76f78d6f7256f6bc6f6556f5ee6f5876f5216f4bc6f4576f3f26f38e6,
        0xf32b6f2c86f2666f2046f1a26f1416f0e16f0816f0216efc26ef646ef066eea8,
        0x6ee4b6edee6ed926ed366ecda6ec7f6ec256ebcb6eb716eb186eabf6ea666ea0,
        0xe6e9b76e95f6e9086e8b26e85c6e8066e7b16e75c6e7076e6b36e65f6e60c6e5,
        0xb96e5666e5146e4c26e4706e41f6e3ce6e37d6e32d6e2dd6e28e6e23f6e1f06e,
        0x1a16e1536e1056e0b76e06a6e01d6dfd16df846df386deed6dea16de566de0c6,
        0xddc16dd776dd2d6dce46dc9a6dc516dc096dbc06db786db306dae96daa26da5b,
        0x6da146d9cd6d9876d9416d8fc6d8b66d8716d82c6d7e86d7a46d7606d71c6d6d,
        0x86d6956d6526d60f6d5cd6d58a6d5486d5066d4c56d4836d4426d4026d3c16d3,
        0x816d3406d3006d2c16d2816d2426d2036d1c46d1866d1476d1096d0cb6d08e6d,
        0x0506d0136cfd66cf996cf5d6cf206cee46cea86ce6c6ce316cdf56cdba6cd7f6,
        0xcd456cd0a6ccd06cc966cc5c6cc226cbe86cbaf6cb766cb3d6cb046cacb6ca93,
        0x6ca5b6ca236c9eb6c9b36c97c6c9446c90d6c8d66c89f6c8696c8326c7fc6c7c,
        0x66c7906c75b6c7256c6f06c6ba6c6856c6516c61c6c5e76c5b36c57f6c54b6c5,
        0x176c4e36c4b06c47c6c4496c4166c3e36c3b16c37e6c34c6c3196c2e76c2b56c,
        0x2836c2526c2206c1ef6c1be6c18d6c15c6c12b6c0fb6c0ca6c09a6c06a6c03a6,
        0xc00a6bfda6bfab6bf7b6bf4c6bf1d6beee6bebf6be906be626be346be056bdd7,
        0x6bda96bd7b6bd4d6bd206bcf26bcc56bc986bc6b6bc3e6bc116bbe46bbb86bb8,
        0xc6bb5f6bb336bb076badb6baaf6ba846ba586ba2d6ba026b9d76b9ac6b9816b9,
        0x566b92b6b9016b8d66b8ac6b8826b8586b82e6b8046b7db6b7b16b7886b75e6b,
        0x7356b70c6b6e36b6ba6b6926b6696b6416b6186b5f06b5c86b5a06b5786b5506,
        0xb5286b5016b4d96b4b26b48b6b4646b43d6b4166b3ef6b3c86b3a26b37b6b355,
        0x6b32e6b3086b2e26b2bc6b2966b2716b24b6b2256b2006b1db6b1b56b1906b16,
        0xb6b1466b1226b0fd6b0d86b0b46b08f6b06b6b0476b0236afff6afdb6afb76af,
        0x936af706af4c6af296af056aee26aebf6ae9c6ae796ae566ae336ae116adee6a,
        0xdcc6ada96ad876ad656ad436ad216acff6acdd6acbb6ac9a6ac786ac576ac356,
        0xac146abf36abd26abb16ab906ab6f6ab4e6ab2e6ab0d6aaed6aacc6aaac6aa8c,
        0x6aa6c6aa4c6aa2c6aa0c6a9ec6a9cd6a9ad6a98d6a96e6a94f6a92f6a9106a8f,
        0x16a8d26a8b36a8946a8766a8576a8386a81a6a7fc6a7dd6a7bf6a7a16a7836a7,
        0x656a7476a7296a70b6a6ed6a6d06a6b26a6956a6786a65a6a63d6a6206a6036a,
        0x5e66a5c96a5ac6a58f6a5736a5566a53a6a51d6a5016a4e56a4c96a4ac6a4906,
        0xa4746a4596a43d6a4216a4056a3ea6a3ce6a3b36a3976a37c6a3616a3466a32b,
        0x6a3106a2f56a2da6a2bf6a2a56a28a6a26f6a2556a23b6a2206a2066a1ec6a1d,
        0x26a1b86a19e6a1846a16a6a1506a1376a11d6a1046a0ea6a0d16a0b76a09e6a0,
        0x856a06c6a0536a03a6a0216a00869fef69fd769fbe69fa569f8d69f7569f5c69,
        0xf4469f2c69f1469efb69ee369ecc69eb469e9c69e8469e6c69e5569e3d69e266,
        0x9e0e69df769de069dc969db269d9a69d8369d6c69d5669d3f69d2869d1169cfb,
        0x69ce469cce69cb769ca169c8b69c7569c5e69c4869c3269c1c69c0669bf169bd,
        0xb69bc569baf69b9a69b8469b6f69b5a69b4469b2f69b1a69b0569af069adb69a,
        0xc669ab169a9c69a8769a7369a5e69a4969a3569a2069a0c699f8699e3699cf69,
        0x9bb699a7699936997f6996b6995769944699306991c69909698f5698e2698ce6,
        0x98bb698a869894698816986e6985b69848698356982269810697fd697ea697d8,
        0x697c5697b3697a06978e6977b69769697576974569733697216970f696fd696e,
        0xb696d9696c8696b6696a46969369681696706965e6964d6963c6962b69619696,
        0x08695f7695e6695d5695c5695b4695a369592695826957169561695506954069,
        0x5306951f6950f694ff694ef694df694cf694bf694af6949f6948f69480694706,
        0x9460694516944169432694236941369404693f5693e6693d7693c8693b9693aa,
        0x6939b6938c6937d6936f6936069352693436933569326693186930a692fb692e,
        0xd692df692d1692c3692b5692a7692996928b6927e69270692626925569247692,
        0x3a6922d6921f6921269205691f7691ea691dd691d0691c3691b6691aa6919d69,
        0x19069183691776916a6915e6915169145691396912c691206911469108690fc6,
        0x90f0690e4690d8690cc690c0690b5690a96909d69092690866907b6906f69064,
        0x690596904d69042690376902c69021690166900b6900068ff668feb68fe068fd,
        0x668fcb68fc068fb668fac68fa168f9768f8d68f8368f7868f6e68f6468f5a68f,
        0x5168f4768f3d68f3368f2968f2068f1668f0d68f0368efa68ef168ee768ede68,
        0xed568ecc68ec368eba68eb168ea868e9f68e9668e8d68e8568e7c68e7468e6b6,
        0x8e6368e5a68e5268e4a68e4168e3968e3168e2968e2168e1968e1168e0968e01,
        0x68dfa68df268dea68de368ddb68dd468dcd68dc568dbe68db768db068da868da,
        0x168d9a68d9468d8d68d8668d7f68d7868d7268d6b68d6568d5e68d5868d5168d,
        0x4b68d4568d3f68d3868d3268d2c68d2668d2068d1b68d1568d0f68d0968d0468,
        0xcfe68cf968cf368cee68ce968ce368cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbb68cb768cb268cad68ca968ca468ca068c9b68c9768c9368c8e68c8a68c86,
        0x68c8268c7e68c7a68c7668c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fc767ed767ce767a1767647671a766c17665b765e876568764dc76445763a,
        0x4762f87624276184760be75ff175f1d75e4275d6275c7d75b9375aa5759b3758,
        0xbf757c8756ce755d3754d6753d7752d8751d9750d974fd874ed874dd874cd874,
        0xbd974adb749de748e1747e6746ec745f3744fb74405743107421d7412c7403c7,
        0x3f4d73e6173d7673c8d73ba573ac0739dc738fa738197373b7365e73583734aa,
        0x733d2732fd73229731567308672fb772eea72e1f72d5572c8d72bc772b0272a3,
        0xf7297d728bd727ff7274272686725cd725147245d723a8722f47224172190720,
        0xe17203271f8571eda71e2f71d8671cdf71c3871b9371aef71a4c719ab7190b71,
        0x86c717ce7173171695715fb71562714c9714327139c7130771273711e07114e7,
        0x10bd7102d70f9e70f1070e8370df770d6c70ce270c5970bd170b4970ac270a3d,
        0x709b870934708b17082f707ad7072d706ad7062e705af70532704b570439703b,
        0xe70344702ca70251701d970161700ea700746ffff6ff8a6ff166fea36fe306fd,
        0xbe6fd4c6fcdc6fc6b6fbfc6fb8d6fb1f6fab16fa446f9d86f96c6f9006f8966f,
        0x82b6f7c26f7596f6f06f6886f6216f5ba6f5546f4ee6f4896f4246f3c06f35d6,
        0xf2f96f2976f2356f1d36f1726f1116f0b16f0516eff26ef936ef356eed76ee79,
        0x6ee1c6edc06ed646ed086ecad6ec526ebf86eb9e6eb446eaeb6ea926ea3a6e9e,
        0x26e98b6e9346e8dd6e8876e8316e7db6e7866e7316e6dd6e6896e6366e5e26e5,
        0x8f6e53d6e4eb6e4996e4476e3f66e3a66e3556e3056e2b56e2666e2176e1c86e,
        0x17a6e12c6e0de6e0916e0446dff76dfaa6df5e6df136dec76de7c6de316dde66,
        0xdd9c6dd526dd086dcbf6dc766dc2d6dbe46db9c6db546db0d6dac56da7e6da37,
        0x6d9f16d9aa6d9646d91e6d8d96d8946d84f6d80a6d7c66d7816d73e6d6fa6d6b,
        0x66d6736d6306d5ee6d5ab6d5696d5276d4e66d4a46d4636d4226d3e16d3a16d3,
        0x606d3206d2e16d2a16d2626d2236d1e46d1a56d1676d1286d0ea6d0ad6d06f6d,
        0x0326cff56cfb86cf7b6cf3e6cf026cec66ce8a6ce4f6ce136cdd86cd9d6cd626,
        0xcd276cced6ccb36cc796cc3f6cc056cbcc6cb926cb596cb206cae86caaf6ca77,
        0x6ca3f6ca076c9cf6c9976c9606c9296c8f26c8bb6c8846c84e6c8176c7e16c7a,
        0xb6c7756c7406c70a6c6d56c6a06c66b6c6366c6026c5cd6c5996c5656c5316c4,
        0xfd6c4c96c4966c4636c4306c3fd6c3ca6c3976c3656c3326c3006c2ce6c29c6c,
        0x26b6c2396c2086c1d66c1a56c1746c1446c1136c0e26c0b26c0826c0526c0226,
        0xbff26bfc36bf936bf646bf356bf056bed76bea86be796be4b6be1c6bdee6bdc0,
        0x6bd926bd646bd376bd096bcdc6bcae6bc816bc546bc286bbfb6bbce6bba26bb7,
        0x56bb496bb1d6baf16bac56ba9a6ba6e6ba436ba176b9ec6b9c16b9966b96b6b9,
        0x416b9166b8ec6b8c16b8976b86d6b8436b8196b7f06b7c66b79c6b7736b74a6b,
        0x7216b6f86b6cf6b6a66b67d6b6556b62c6b6046b5dc6b5b46b58c6b5646b53c6,
        0xb5156b4ed6b4c66b49e6b4776b4506b4296b4026b3db6b3b56b38e6b3686b342,
        0x6b31b6b2f56b2cf6b2a96b2836b25e6b2386b2136b1ed6b1c86b1a36b17e6b15,
        0x96b1346b10f6b0eb6b0c66b0a26b07d6b0596b0356b0116afed6afc96afa56af,
        0x816af5e6af3a6af176aef46aed16aeae6ae8b6ae686ae456ae226ae006addd6a,
        0xdbb6ad986ad766ad546ad326ad106acee6accc6acab6ac896ac686ac466ac256,
        0xac046abe26abc16aba06ab806ab5f6ab3e6ab1e6aafd6aadd6aabc6aa9c6aa7c,
        0x6aa5c6aa3c6aa1c6a9fc6a9dc6a9bd6a99d6a97e6a95e6a93f6a9206a9016a8e,
        0x26a8c36a8a46a8856a8666a8486a8296a80b6a7ec6a7ce6a7b06a7926a7746a7,
        0x566a7386a71a6a6fc6a6df6a6c16a6a46a6866a6696a64c6a62e6a6116a5f46a,
        0x5d76a5bb6a59e6a5816a5656a5486a52c6a50f6a4f36a4d76a4ba6a49e6a4826,
        0xa4666a44b6a42f6a4136a3f86a3dc6a3c16a3a56a38a6a36f6a3536a3386a31d,
        0x6a3026a2e76a2cd6a2b26a2976a27d6a2626a2486a22d6a2136a1f96a1df6a1c,
        0x56a1ab6a1916a1776a15d6a1436a12a6a1106a0f76a0dd6a0c46a0ab6a0916a0,
        0x786a05f6a0466a02d6a01469ffc69fe369fca69fb269f9969f8169f6869f5069,
        0xf3869f2069f0769eef69ed769ec069ea869e9069e7869e6169e4969e3269e1a6,
        0x9e0369deb69dd469dbd69da669d8f69d7869d6169d4a69d3369d1d69d0669cf0,
        0x69cd969cc369cac69c9669c8069c6969c5369c3d69c2769c1169bfc69be669bd,
        0x069bba69ba569b8f69b7a69b6469b4f69b3a69b2469b0f69afa69ae569ad069a,
        0xbb69aa669a9269a7d69a6869a5469a3f69a2b69a1669a02699ee699d9699c569,
        0x9b16999d6998969975699616994d6993a6992669912698ff698eb698d8698c56,
        0x98b16989e6988b6987869865698526983f6982c6981969806697f4697e1697ce,
        0x697bc697a9697976978569772697606974e6973c6972a6971869706696f4696e,
        0x2696d0696bf696ad6969b6968a69678696676965669644696336962269611696,
        0x00695ef695de695cd695bc695ab6959b6958a6957a6956969558695486953869,
        0x5276951769507694f7694e7694d7694c7694b7694a7694976948869478694686,
        0x9459694496943a6942a6941b6940c693fd693ed693de693cf693c0693b1693a2,
        0x69394693856937669367693596934a6933c6932d6931f6931169302692f4692e,
        0x6692d8692ca692bc692ae692a0692926928569277692696925c6924e69241692,
        0x3369226692196920b691fe691f1691e4691d7691ca691bd691b0691a36919669,
        0x18a6917d6917169164691586914b6913f69132691266911a6910e69102690f66,
        0x90ea690de690d2690c6690ba690af690a3690976908c69080690756906a6905e,
        0x69053690486903d69032690276901c690116900668ffb68ff068fe668fdb68fd,
        0x068fc668fbb68fb168fa668f9c68f9268f8868f7e68f7368f6968f5f68f5568f,
        0x4c68f4268f3868f2e68f2568f1b68f1268f0868eff68ef568eec68ee368ed968,
        0xed068ec768ebe68eb568eac68ea368e9b68e9268e8968e8068e7868e6f68e676,
        0x8e5e68e5668e4e68e4568e3d68e3568e2d68e2568e1d68e1568e0d68e0568dfe,
        0x68df668dee68de768ddf68dd868dd068dc968dc268dba68db368dac68da568d9,
        0xe68d9768d9068d8968d8268d7c68d7568d6e68d6868d6168d5b68d5468d4e68d,
        0x4868d4268d3b68d3568d2f68d2968d2368d1e68d1868d1268d0c68d0768d0168,
        0xcfb68cf668cf168ceb68ce668ce168cdc68cd668cd168ccc68cc768cc268cbe6,
        0x8cb968cb468cb068cab68ca668ca268c9d68c9968c9568c9168c8c68c8868c84,
        0x68c8068c7c68c7868c7568c7168c6d68c6968c6668c6268c5f68c5c68c5868c5,
        0x568c5268c4f68c4b68c4868c4568c4268c4068c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 186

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
        checkHeight grid (reachTick 131 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 186 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 186 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 186 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 186 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 186 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 186 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P186
