import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3d97a3647a2a47a1a07a05c79ee779d3d79b70799837977b795617933,
        0xb7910c78ed778ca078a6b788387860c783e5781c377fab77d9c77b9577995777,
        0xa0775b5773d1771f87702776e5f76ca076aea7693b76796765f776461762d376,
        0x14b75fcb75e5275cdf75b7275a0d758ad75753755ff754b17536875225750e67,
        0x4fac74e7774d4874c1c74af5749d3748b47479a7468374571744637435874250,
        0x7414c7404c73f4f73e5573d5e73c6a73b7a73a8c739a1738b9737d4736f17361,
        0x1735347345973380732aa731d6731057303672f6872e9e72dd572d0e72c4972b,
        0x8772ac672a077294a7288f727d67271e72668725b47250272451723a2722f472,
        0x2487219d720f47204d71fa671f0271e5e71dbd71d1c71c7d71bdf71b4271aa77,
        0x1a0d71974718dc71845717b07171c71689715f771566714d671448713ba7132e,
        0x712a2712187118e711067107e70ff770f7270eed70e6970de670d6470ce370c6,
        0x370be370b6570ae770a6a709ee70973708f87087e708067078d707167069f706,
        0x29705b470540704cc70459703e770375703047029470224701b570147700d970,
        0x06c6ffff6ff936ff286febe6fe546fdea6fd816fd196fcb16fc4a6fbe46fb7e6,
        0xfb186fab36fa4f6f9eb6f9886f9256f8c36f8616f8006f79f6f73f6f6e06f680,
        0x6f6226f5c36f5666f5086f4ab6f44f6f3f36f3986f33d6f2e26f2886f22e6f1d,
        0x56f17c6f1246f0cc6f0746f01d6efc66ef706ef1a6eec46ee6f6ee1a6edc66ed,
        0x726ed1f6eccb6ec796ec266ebd46eb826eb316eae06ea8f6ea3f6e9ef6e9a06e,
        0x9506e9016e8b36e8656e8176e7c96e77c6e72f6e6e36e6966e64b6e5ff6e5b46,
        0xe5696e51e6e4d46e48a6e4406e3f76e3ae6e3656e31c6e2d46e28c6e2446e1fd,
        0x6e1b66e16f6e1296e0e26e09c6e0576e0116dfcc6df876df436defe6deba6de7,
        0x76de336ddf06ddad6dd6a6dd276dce56dca36dc616dc206dbdf6db9e6db5d6db,
        0x1c6dadc6da9c6da5c6da1c6d9dd6d99e6d95f6d9206d8e26d8a46d8666d8286d,
        0x7ea6d7ad6d7706d7336d6f66d6ba6d67e6d6426d6066d5ca6d58f6d5546d5196,
        0xd4de6d4a36d4696d42f6d3f56d3bb6d3826d3486d30f6d2d66d29d6d2656d22c,
        0x6d1f46d1bc6d1846d14d6d1156d0de6d0a76d0706d0396d0036cfcc6cf966cf6,
        0x06cf2a6cef56cebf6ce8a6ce556ce206cdeb6cdb66cd826cd4e6cd1a6cce66cc,
        0xb26cc7e6cc4b6cc186cbe46cbb26cb7f6cb4c6cb1a6cae76cab56ca836ca516c,
        0xa206c9ee6c9bd6c98c6c95b6c92a6c8f96c8c86c8986c8686c8386c8086c7d86,
        0xc7a86c7796c7496c71a6c6eb6c6bc6c68d6c65e6c6306c6016c5d36c5a56c577,
        0x6c5496c51b6c4ee6c4c06c4936c4666c4396c40c6c3df6c3b36c3866c35a6c32,
        0xe6c3026c2d66c2aa6c27e6c2536c2276c1fc6c1d16c1a66c17b6c1506c1256c0,
        0xfb6c0d06c0a66c07c6c0526c0286bffe6bfd46bfaa6bf816bf586bf2e6bf056b,
        0xedc6beb36be8b6be626be3a6be116bde96bdc16bd996bd716bd496bd216bcfa6,
        0xbcd26bcab6bc846bc5c6bc356bc0e6bbe86bbc16bb9a6bb746bb4d6bb276bb01,
        0x6badb6bab56ba8f6ba696ba446ba1e6b9f96b9d36b9ae6b9896b9646b93f6b91,
        0xa6b8f66b8d16b8ad6b8886b8646b8406b81c6b7f86b7d46b7b06b78c6b7696b7,
        0x456b7226b6ff6b6db6b6b86b6956b6726b64f6b62d6b60a6b5e86b5c56b5a36b,
        0x5816b55e6b53c6b51a6b4f96b4d76b4b56b4946b4726b4516b42f6b40e6b3ed6,
        0xb3cc6b3ab6b38a6b3696b3496b3286b3086b2e76b2c76b2a76b2866b2666b246,
        0x6b2276b2076b1e76b1c76b1a86b1886b1696b14a6b12b6b10b6b0ec6b0cd6b0a,
        0xf6b0906b0716b0526b0346b0166aff76afd96afbb6af9d6af7f6af616af436af,
        0x256af076aeea6aecc6aeaf6ae916ae746ae576ae3a6ae1d6ae006ade36adc66a,
        0xda96ad8c6ad706ad536ad376ad1b6acfe6ace26acc66acaa6ac8e6ac726ac566,
        0xac3a6ac1f6ac036abe86abcc6abb16ab966ab7a6ab5f6ab446ab296ab0e6aaf3,
        0x6aad96aabe6aaa36aa896aa6e6aa546aa3a6aa1f6aa056a9eb6a9d16a9b76a99,
        0xd6a9836a96a6a9506a9366a91d6a9036a8ea6a8d16a8b76a89e6a8856a86c6a8,
        0x536a83a6a8216a8096a7f06a7d76a7bf6a7a66a78e6a7756a75d6a7456a72d6a,
        0x7156a6fd6a6e56a6cd6a6b56a69d6a6866a66e6a6576a63f6a6286a6106a5f96,
        0xa5e26a5cb6a5b46a59d6a5866a56f6a5586a5416a52b6a5146a4fe6a4e76a4d1,
        0x6a4ba6a4a46a48e6a4786a4626a44c6a4366a4206a40a6a3f46a3de6a3c96a3b,
        0x36a39e6a3886a3736a35e6a3486a3336a31e6a3096a2f46a2df6a2ca6a2b56a2,
        0xa16a28c6a2776a2636a24e6a23a6a2256a2116a1fd6a1e96a1d46a1c06a1ac6a,
        0x1986a1856a1716a15d6a1496a1366a1226a10f6a0fb6a0e86a0d46a0c16a0ae6,
        0xa09b6a0886a0756a0626a04f6a03c6a0296a0166a00469ff169fde69fcc69fb9,
        0x69fa769f9569f8269f7069f5e69f4c69f3a69f2869f1669f0469ef269ee169ec,
        0xf69ebd69eac69e9a69e8969e7869e6669e5569e4469e3369e2269e1069dff69d,
        0xef69dde69dcd69dbc69dab69d9b69d8a69d7a69d6969d5969d4969d3869d2869,
        0xd1869d0869cf869ce869cd869cc869cb869ca869c9869c8969c7969c6a69c5a6,
        0x9c4b69c3b69c2c69c1d69c0e69bfe69bef69be069bd169bc269bb369ba569b96,
        0x69b8769b7969b6a69b5b69b4d69b3e69b3069b2269b1469b0569af769ae969ad,
        0xb69acd69abf69ab169aa369a9669a8869a7a69a6d69a5f69a5269a4469a3769a,
        0x2a69a1c69a0f69a02699f5699e8699db699ce699c1699b4699a76999b6998e69,
        0x98169975699686995c6995069943699376992b6991f6991369907698fb698ef6,
        0x98e3698d7698cb698bf698b4698a86989d69891698866987a6986f6986469858,
        0x6984d69842698376982c69821698166980b69801697f6697eb697e0697d6697c,
        0xb697c1697b7697ac697a2697986978d69783697796976f697656975b69752697,
        0x486973e697346972b69721697186970e69705696fb696f2696e9696e0696d669,
        0x6cd696c4696bb696b2696aa696a1696986968f696876967e696756966d696656,
        0x965c696546964c696436963b696336962b696236961b696136960c69604695fc,
        0x695f4695ed695e5695de695d6695cf695c8695c1695b9695b2695ab695a46959,
        0xd695966958f69588695826957b695746956e69567695616955a695546954e695,
        0x48695416953b695356952f69529695236951d69518695126950c695076950169,
        0x4fc694f6694f1694eb694e6694e1694dc694d7694d2694cd694c8694c3694be6,
        0x94b9694b5694b0694ab694a7694a26949e6949a69495694916948d6948969485,
        0x694816947d6947969475694716946e6946a6946769463694606945c694596945,
        0x6694526944f6944c694496944669443694406943e6943b694386943669433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941369411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3ec7a39e7a3037a2217a0fc79fa079e0f79c5379a767987b7966a7944a7921,
        0xf78fed78db778b817894d7871e784f4782cf780b377e9f77c9477a9177897776,
        0xa7774c0772e17710c76f4076d7c76bc276a1076866766c47652a763987620d76,
        0x08975f0c75d9675c2775abe7595b757ff756a8755577540b752c575184750487,
        0x4f1074dde74cb174b8874a6374942748267470e745f9744e9743dc742d3741cd,
        0x740cb73fcc73ed173dd873ce373bf173b0273a167392c738467376273680735a,
        0x2734c6733ec73315732407316d7309d72fcf72f0372e3972d7172cab72be872b,
        0x2672a66729a8728ec7283272779726c37260e7255b724a9723f97234a7229e72,
        0x1f272148720a071ff971f5471eb071e0d71d6c71ccc71c2d71b9071af471a597,
        0x19c07192771890717fb71766716d271640715ae7151e7148f7140171374712e8,
        0x7125d711d37114a710c17103a70fb470f2f70eab70e2770da570d2370ca370c2,
        0x370ba470b2670aa870a2c709b070935708bb70842707c970752706da70664705,
        0xef7057a705067049270420703ae7033c702cc7025c701ec7017e7010f700a270,
        0x0356ffc96ff5e6fef36fe886fe1f6fdb66fd4d6fce56fc7e6fc176fbb16fb4b6,
        0xfae66fa816fa1d6f9ba6f9576f8f46f8926f8316f7d06f76f6f70f6f6b06f651,
        0x6f5f26f5946f5376f4da6f47d6f4216f3c56f36a6f30f6f2b56f25b6f2016f1a,
        0x86f1506f0f86f0a06f0486eff16ef9b6ef456eeef6ee9a6ee456edf06ed9c6ed,
        0x486ecf56eca26ec4f6ebfd6ebab6eb5a6eb086eab86ea676ea176e9c76e9786e,
        0x9296e8da6e88c6e83e6e7f06e7a36e7566e7096e6bc6e6706e6256e5d96e58e6,
        0xe5436e4f96e4af6e4656e41b6e3d26e3896e3406e2f86e2b06e2686e2216e1d9,
        0x6e1926e14c6e1056e0bf6e07a6e0346dfef6dfaa6df656df216dedc6de986de5,
        0x56de116ddce6dd8b6dd496dd066dcc46dc826dc416dbff6dbbe6db7d6db3c6da,
        0xfc6dabc6da7c6da3c6d9fd6d9bd6d97e6d9406d9016d8c36d8856d8476d8096d,
        0x7cc6d78f6d7526d7156d6d86d69c6d6606d6246d5e86d5ad6d5716d5366d4fb6,
        0xd4c16d4866d44c6d4126d3d86d39e6d3656d32c6d2f26d2ba6d2816d2486d210,
        0x6d1d86d1a06d1686d1316d0f96d0c26d08b6d0546d01e6cfe76cfb16cf7b6cf4,
        0x56cf0f6ceda6cea46ce6f6ce3a6ce056cdd16cd9c6cd686cd346cd006cccc6cc,
        0x986cc656cc316cbfe6cbcb6cb986cb656cb336cb016cace6ca9c6ca6a6ca396c,
        0xa076c9d66c9a46c9736c9426c9116c8e16c8b06c8806c8506c8206c7f06c7c06,
        0xc7906c7616c7316c7026c6d36c6a46c6766c6476c6196c5ea6c5bc6c58e6c560,
        0x6c5326c5056c4d76c4aa6c47d6c44f6c4236c3f66c3c96c39c6c3706c3446c31,
        0x86c2ec6c2c06c2946c2686c23d6c2116c1e66c1bb6c1906c1656c13a6c1106c0,
        0xe56c0bb6c0916c0676c03d6c0136bfe96bfbf6bf966bf6c6bf436bf1a6bef16b,
        0xec86be9f6be766be4e6be256bdfd6bdd56bdad6bd856bd5d6bd356bd0d6bce66,
        0xbcbe6bc976bc706bc496bc226bbfb6bbd46bbae6bb876bb616bb3a6bb146baee,
        0x6bac86baa26ba7c6ba576ba316ba0b6b9e66b9c16b99c6b9776b9526b92d6b90,
        0x86b8e36b8bf6b89a6b8766b8526b82e6b80a6b7e66b7c26b79e6b77a6b7576b7,
        0x346b7106b6ed6b6ca6b6a76b6846b6616b63e6b61b6b5f96b5d66b5b46b5926b,
        0x5706b54d6b52b6b5096b4e86b4c66b4a46b4836b4616b4406b41f6b3fe6b3dc6,
        0xb3bb6b39b6b37a6b3596b3386b3186b2f76b2d76b2b76b2966b2766b2566b236,
        0x6b2176b1f76b1d76b1b86b1986b1796b1596b13a6b11b6b0fc6b0dd6b0be6b09,
        0xf6b0806b0626b0436b0256b0066afe86afca6afac6af8e6af706af526af346af,
        0x166aef86aedb6aebd6aea06ae836ae656ae486ae2b6ae0e6adf16add46adb76a,
        0xd9b6ad7e6ad626ad456ad296ad0c6acf06acd46acb86ac9c6ac806ac646ac486,
        0xac2d6ac116abf56abda6abbf6aba36ab886ab6d6ab526ab376ab1c6ab016aae6,
        0x6aacb6aab16aa966aa7c6aa616aa476aa2c6aa126a9f86a9de6a9c46a9aa6a99,
        0x06a9766a95d6a9436a92a6a9106a8f76a8dd6a8c46a8ab6a8926a8796a8606a8,
        0x476a82e6a8156a7fc6a7e46a7cb6a7b26a79a6a7826a7696a7516a7396a7216a,
        0x7096a6f16a6d96a6c16a6a96a6926a67a6a6626a64b6a6336a61c6a6056a5ee6,
        0xa5d66a5bf6a5a86a5916a57a6a5646a54d6a5366a51f6a5096a4f26a4dc6a4c6,
        0x6a4af6a4996a4836a46d6a4576a4416a42b6a4156a3ff6a3e96a3d46a3be6a3a,
        0x96a3936a37e6a3686a3536a33e6a3296a3146a2fe6a2ea6a2d56a2c06a2ab6a2,
        0x966a2826a26d6a2586a2446a2306a21b6a2076a1f36a1df6a1ca6a1b66a1a26a,
        0x18f6a17b6a1676a1536a13f6a12c6a1186a1056a0f16a0de6a0cb6a0b76a0a46,
        0xa0916a07e6a06b6a0586a0456a0326a0206a00d69ffa69fe869fd569fc369fb0,
        0x69f9e69f8c69f7969f6769f5569f4369f3169f1f69f0d69efb69eea69ed869ec,
        0x669eb569ea369e9269e8069e6f69e5e69e4c69e3b69e2a69e1969e0869df769d,
        0xe669dd569dc569db469da369d9369d8269d7269d6169d5169d4069d3069d2069,
        0xd1069d0069cf069ce069cd069cc069cb069ca069c9169c8169c7169c6269c526,
        0x9c4369c3469c2469c1569c0669bf769be869bd969bca69bbb69bac69b9d69b8f,
        0x69b8069b7169b6369b5469b4669b3769b2969b1b69b0c69afe69af069ae269ad,
        0x469ac669ab869aaa69a9d69a8f69a8169a7469a6669a5869a4b69a3e69a3069a,
        0x2369a1669a09699fb699ee699e1699d4699c7699bb699ae699a1699946998869,
        0x97b6996f6996269956699496993d6993169925699196990d69901698f5698e96,
        0x98dd698d1698c5698ba698ae698a2698976988b6988069875698696985e69853,
        0x698486983d69832698276981c6981169806697fb697f0697e6697db697d1697c,
        0x6697bc697b1697a76979d69793697886977e697746976a69760697566974d697,
        0x43697396972f697266971c697136970969700696f7696ed696e4696db696d269,
        0x6c9696c0696b7696ae696a56969c696946968b696826967a6967169669696606,
        0x965869650696486963f696376962f696276961f696176960f6960869600695f8,
        0x695f1695e9695e2695da695d3695cb695c4695bd695b6695af695a8695a16959,
        0xa695936958c695856957e69578695716956b695646955e69557695516954b695,
        0x446953e69538695326952c69526695206951b695156950f6950969504694fe69,
        0x4f9694f3694ee694e9694e4694de694d9694d4694cf694ca694c5694c0694bc6,
        0x94b7694b2694ae694a9694a5694a06949c69498694936948f6948b6948769483,
        0x6947f6947b6947769473694706946c6946869465694616945e6945b694576945,
        0x4694516944e6944b6944869445694426943f6943c69439694376943469432694,
        0x2f6942d6942b69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 201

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
        checkHeight grid (reachTick 133 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 201 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 201 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 201 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 201 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 201 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 201 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P201
