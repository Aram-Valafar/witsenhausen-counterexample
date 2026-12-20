import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ff077fc277f7577f0a77e8377de277d2677c5477b6c77a6f779607784,
        0x377717775dd774997734c771f87709d76f3e76dd976c7376b0b769a176836766,
        0xcc76563763fb762947612f75fcd75e6d75d1075bb675a607590c757bc7567075,
        0x526753e17529f751617502674eef74dbc74c8c74b5f74a3774912747f0746d17,
        0x45b77449f7438b7427a7416c7406173f5973e5573d5373c5573b5973a607396a,
        0x738777378673698735ad734c4733dd732f973218731397305c72f8172ea972dd,
        0x372cff72c2e72b5e72a90729c5728fb728347276e726aa725e87252872469723,
        0xad722f27223972181720cb7201771f6471eb371e0371d5571ca971bfe71b5471,
        0xaac71a057195f718bb7181871777716d7716387159a714fd71462713c87132f7,
        0x1298712017116b710d77104470fb270f2170e9170e0270d7470ce770c5b70bd0,
        0x70b4670abd70a35709ae70928708a27081e7079a707187069670615705957051,
        0x6704977041a7039d70321702a57022b701b170138700c0700496ffd26ff5c6fe,
        0xe66fe726fdfe6fd8b6fd186fca66fc356fbc46fb556fae56fa776fa096f99b6f,
        0x92e6f8c26f8576f7ec6f7816f7186f6af6f6466f5de6f5766f50f6f4a96f4436,
        0xf3de6f3796f3156f2b16f24e6f1eb6f1896f1276f0c66f0656f0056efa56ef46,
        0x6eee76ee896ee2b6edce6ed716ed156ecb96ec5d6ec026eba76eb4d6eaf36ea9,
        0xa6ea416e9e86e9906e9386e8e16e88a6e8346e7dd6e7886e7326e6de6e6896e6,
        0x356e5e16e58e6e53a6e4e86e4956e4446e3f26e3a16e3506e2ff6e2af6e25f6e,
        0x2106e1c16e1726e1236e0d56e0876e03a6dfed6dfa06df536df076debb6de706,
        0xde246ddd96dd8f6dd456dcfa6dcb16dc676dc1e6dbd56db8d6db446dafc6dab5,
        0x6da6d6da266d9df6d9996d9536d90c6d8c76d8816d83c6d7f76d7b26d76e6d72,
        0xa6d6e66d6a26d65f6d61c6d5d96d5966d5546d5126d4d06d48e6d44d6d40c6d3,
        0xcb6d38a6d34a6d3096d2c96d28a6d24a6d20b6d1cc6d18d6d14e6d1106d0d26d,
        0x0946d0566d0196cfdb6cf9e6cf616cf256cee86ceac6ce706ce346cdf96cdbd6,
        0xcd826cd476cd0d6ccd26cc986cc5d6cc236cbea6cbb06cb776cb3e6cb056cacc,
        0x6ca936ca5b6ca236c9ea6c9b36c97b6c9436c90c6c8d56c89e6c8676c8316c7f,
        0xa6c7c46c78e6c7586c7226c6ed6c6b86c6826c64d6c6196c5e46c5af6c57b6c5,
        0x476c5136c4df6c4ab6c4786c4456c4116c3de6c3ac6c3796c3466c3146c2e26c,
        0x2b06c27e6c24c6c21a6c1e96c1b86c1876c1566c1256c0f46c0c46c0936c0636,
        0xc0336c0036bfd36bfa36bf746bf456bf156bee66beb76be896be5a6be2b6bdfd,
        0x6bdcf6bda16bd736bd456bd176bcea6bcbc6bc8f6bc626bc356bc086bbdb6bba,
        0xf6bb826bb566bb2a6bafd6bad26baa66ba7a6ba4e6ba236b9f86b9cc6b9a16b9,
        0x766b94c6b9216b8f66b8cc6b8a26b8776b84d6b8236b7fa6b7d06b7a66b77d6b,
        0x7536b72a6b7016b6d86b6af6b6866b65e6b6356b60d6b5e46b5bc6b5946b56c6,
        0xb5446b51d6b4f56b4cd6b4a66b47f6b4586b4306b40a6b3e36b3bc6b3956b36f,
        0x6b3486b3226b2fc6b2d66b2b06b28a6b2646b23e6b2196b1f36b1ce6b1a96b18,
        0x46b15e6b13a6b1156b0f06b0cb6b0a76b0826b05e6b03a6b0166aff26afce6af,
        0xaa6af866af626af3f6af1b6aef86aed56aeb26ae8f6ae6c6ae496ae266ae036a,
        0xde16adbe6ad9c6ad796ad576ad356ad136acf16accf6acae6ac8c6ac6a6ac496,
        0xac286ac066abe56abc46aba36ab826ab616ab406ab206aaff6aadf6aabe6aa9e,
        0x6aa7e6aa5e6aa3e6aa1e6a9fe6a9de6a9be6a99f6a97f6a9606a9406a9216a90,
        0x26a8e36a8c46a8a56a8866a8676a8496a82a6a80c6a7ed6a7cf6a7b16a7926a7,
        0x746a7566a7386a71b6a6fd6a6df6a6c16a6a46a6866a6696a64c6a62f6a6116a,
        0x5f46a5d76a5bb6a59e6a5816a5646a5486a52b6a50f6a4f36a4d66a4ba6a49e6,
        0xa4826a4666a44a6a42e6a4136a3f76a3db6a3c06a3a46a3896a36e6a3536a337,
        0x6a31c6a3016a2e66a2cc6a2b16a2966a27c6a2616a2476a22c6a2126a1f86a1d,
        0xd6a1c36a1a96a18f6a1756a15c6a1426a1286a10f6a0f56a0dc6a0c26a0a96a0,
        0x906a0776a05d6a0446a02b6a01369ffa69fe169fc869fb069f9769f7f69f6669,
        0xf4e69f3669f1d69f0569eed69ed569ebd69ea569e8e69e7669e5e69e4769e2f6,
        0x9e1869e0069de969dd269dbb69da369d8c69d7569d5e69d4869d3169d1a69d03,
        0x69ced69cd669cc069ca969c9369c7d69c6769c5069c3a69c2469c0e69bf969be,
        0x369bcd69bb769ba269b8c69b7769b6169b4c69b3769b2169b0c69af769ae269a,
        0xcd69ab869aa369a8e69a7a69a6569a5069a3c69a2769a13699ff699ea699d669,
        0x9c2699ae6999a69986699726995e6994a69936699236990f698fb698e8698d46,
        0x98c1698ae6989b6988769874698616984e6983b698286981569803697f0697dd,
        0x697cb697b8697a669793697816976f6975c6974a69738697266971469702696f,
        0x0696de696cd696bb696a96969869686696756966369652696416962f6961e696,
        0x0d695fc695eb695da695c9695b8695a869597695866957669565695556954469,
        0x534695246951369503694f3694e3694d3694c3694b3694a36949369484694746,
        0x9464694556944569436694266941769408693f9693e9693da693cb693bc693ad,
        0x6939e69390693816937269363693556934669338693296931b6930d692fe692f,
        0x0692e2692d4692c6692b8692aa6929c6928e692816927369265692586924a692,
        0x3d6922f692226921569207691fa691ed691e0691d3691c6691b9691ac6919f69,
        0x19369186691796916d6916069154691476913b6912f69122691166910a690fe6,
        0x90f2690e6690da690ce690c2690b7690ab6909f69094690886907d6907169066,
        0x6905b6904f69044690396902e69023690186900d6900268ff768fed68fe268fd,
        0x768fcd68fc268fb868fad68fa368f9968f8e68f8468f7a68f7068f6668f5c68f,
        0x5268f4868f3e68f3568f2b68f2168f1868f0e68f0568efb68ef268ee968edf68,
        0xed668ecd68ec468ebb68eb268ea968ea068e9768e8e68e8668e7d68e7568e6c6,
        0x8e6468e5b68e5368e4b68e4268e3a68e3268e2a68e2268e1a68e1268e0a68e02,
        0x68dfb68df368deb68de468ddc68dd568dcd68dc668dbf68db768db068da968da,
        0x268d9b68d9468d8d68d8668d8068d7968d7268d6c68d6568d5f68d5868d5268d,
        0x4c68d4568d3f68d3968d3368d2d68d2768d2168d1b68d1568d1068d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbc68cb768cb268cad68ca968ca468ca068c9c68c9768c9368c8f68c8b68c86,
        0x68c8268c7e68c7b68c7768c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ff877fd977f9b77f3f77ec677e3277d8477cbc77bdf77aed779e7778d0777a,
        0xb776797753a773f1772a07714976fec76e8a76d2476bbd76a54768ea7677f766,
        0x16764ad76346761e07607c75f1b75dbd75c6275b0a759b47586275714755ca75,
        0x4827533f751fe750c274f8974e5474d2374bf474aca749a37488074760746437,
        0x452a7441474301741f2740e573fdc73ed673dd373cd373bd673adc739e4738f0,
        0x737fe7370e7362173537734507336b73288731a8730ca72fee72f1572e3e72d6,
        0x972c9672bc572af772a2a7295f72897727d07270b7264972587724c87240b723,
        0x4f72295721dc721267207171fbd71f0b71e5b71dac71cff71c5371ba871aff71,
        0xa58719b27190d71869717c77172671687715e87154b714af714157137b712e37,
        0x124c711b6711217108d70ffb70f6970ed970e4970dbb70d2d70ca170c1570b8b,
        0x70b0170a79709f17096b708e570860707dc70759706d770655705d570555704d,
        0x670458703db7035f702e370268701ee70175700fc700847000d6ff976ff216fe,
        0xac6fe386fdc46fd516fcdf6fc6d6fbfd6fb8c6fb1d6faae6fa406f9d26f9656f,
        0x8f86f88c6f8216f7b76f74c6f6e36f67a6f6126f5aa6f5436f4dc6f4766f4106,
        0xf3ab6f3476f2e36f27f6f21c6f1ba6f1586f0f76f0966f0356efd56ef766ef17,
        0x6eeb86ee5a6edfd6ed9f6ed436ece66ec8b6ec2f6ebd46eb7a6eb206eac66ea6,
        0xd6ea146e9bc6e9646e90d6e8b56e85f6e8086e7b36e75d6e7086e6b36e65f6e6,
        0x0b6e5b76e5646e5116e4bf6e46c6e41b6e3c96e3786e3276e2d76e2876e2376e,
        0x1e86e1996e14a6e0fc6e0ae6e0616e0136dfc66df7a6df2d6dee16de956de4a6,
        0xddff6ddb46dd6a6dd1f6dcd66dc8c6dc436dbfa6dbb16db696db206dad96da91,
        0x6da4a6da036d9bc6d9766d92f6d8ea6d8a46d85f6d81a6d7d56d7906d74c6d70,
        0x86d6c46d6816d63d6d5fa6d5b76d5756d5336d4f16d4af6d46d6d42c6d3eb6d3,
        0xaa6d36a6d3296d2e96d2a96d26a6d22a6d1eb6d1ac6d16e6d12f6d0f16d0b36d,
        0x0756d0376cffa6cfbd6cf806cf436cf076ceca6ce8e6ce526ce176cddb6cda06,
        0xcd656cd2a6ccef6ccb56cc7b6cc406cc076cbcd6cb936cb5a6cb216cae86caaf,
        0x6ca776ca3f6ca066c9cf6c9976c95f6c9286c8f16c8ba6c8836c84c6c8166c7d,
        0xf6c7a96c7736c73d6c7086c6d26c69d6c6686c6336c5fe6c5ca6c5956c5616c5,
        0x2d6c4f96c4c56c4926c45e6c42b6c3f86c3c56c3926c3606c32d6c2fb6c2c96c,
        0x2976c2656c2336c2026c1d06c19f6c16e6c13d6c10c6c0dc6c0ab6c07b6c04b6,
        0xc01b6bfeb6bfbb6bf8c6bf5c6bf2d6befe6becf6bea06be716be436be146bde6,
        0x6bdb86bd8a6bd5c6bd2e6bd006bcd36bca66bc786bc4b6bc1e6bbf26bbc56bb9,
        0x86bb6c6bb406bb146bae76babc6ba906ba646ba396ba0d6b9e26b9b76b98c6b9,
        0x616b9366b90c6b8e16b8b76b88c6b8626b8386b80e6b7e56b7bb6b7916b7686b,
        0x73f6b7166b6ec6b6c46b69b6b6726b6496b6216b5f96b5d06b5a86b5806b5586,
        0xb5306b5096b4e16b4ba6b4926b46b6b4446b41d6b3f66b3cf6b3a96b3826b35c,
        0x6b3356b30f6b2e96b2c36b29d6b2776b2516b22c6b2066b1e16b1bb6b1966b17,
        0x16b14c6b1276b1026b0de6b0b96b0956b0706b04c6b0286b0046afe06afbc6af,
        0x986af746af516af2d6af0a6aee66aec36aea06ae7d6ae5a6ae376ae156adf26a,
        0xdcf6adad6ad8b6ad686ad466ad246ad026ace06acbe6ac9d6ac7b6ac5a6ac386,
        0xac176abf66abd56abb36ab936ab726ab516ab306ab106aaef6aacf6aaae6aa8e,
        0x6aa6e6aa4e6aa2e6aa0e6a9ee6a9ce6a9af6a98f6a9706a9506a9316a9126a8f,
        0x26a8d36a8b46a8966a8776a8586a8396a81b6a7fc6a7de6a7c06a7a26a7836a7,
        0x656a7476a7296a70c6a6ee6a6d06a6b36a6956a6786a65a6a63d6a6206a6036a,
        0x5e66a5c96a5ac6a58f6a5736a5566a53a6a51d6a5016a4e46a4c86a4ac6a4906,
        0xa4746a4586a43c6a4206a4056a3e96a3ce6a3b26a3976a37b6a3606a3456a32a,
        0x6a30f6a2f46a2d96a2be6a2a46a2896a26e6a2546a2396a21f6a2056a1eb6a1d,
        0x06a1b66a19c6a1826a1696a14f6a1356a11b6a1026a0e86a0cf6a0b66a09c6a0,
        0x836a06a6a0516a0386a01f6a00669fed69fd569fbc69fa369f8b69f7269f5a69,
        0xf4269f2a69f1169ef969ee169ec969eb169e9a69e8269e6a69e5269e3b69e236,
        0x9e0c69df569ddd69dc669daf69d9869d8169d6a69d5369d3c69d2569d0f69cf8,
        0x69ce269ccb69cb569c9e69c8869c7269c5c69c4569c2f69c1969c0369bee69bd,
        0x869bc269bac69b9769b8169b6c69b5769b4169b2c69b1769b0269aec69ad769a,
        0xc269aae69a9969a8469a6f69a5b69a4669a3269a1d69a09699f4699e0699cc69,
        0x9b8699a4699906997c6996869954699406992c6991969905698f2698de698cb6,
        0x98b7698a4698916987e6986b6985869845698326981f6980c697f9697e7697d4,
        0x697c1697af6979c6978a697786976569753697416972f6971d6970b696f9696e,
        0x7696d5696c4696b2696a06968f6967d6966c6965b69649696386962769616696,
        0x05695f4695e3695d2695c1695b06959f6958f6957e6956d6955d6954c6953c69,
        0x52c6951b6950b694fb694eb694db694cb694bb694ab6949b6948b6947c6946c6,
        0x945d6944d6943d6942e6941f6940f69400693f1693e2693d3693c4693b5693a6,
        0x6939769388693796936b6935c6934e6933f69331693226931469306692f7692e,
        0x9692db692cd692bf692b1692a369295692886927a6926c6925f6925169243692,
        0x36692296921b6920e69201691f4691e6691d9691cc691bf691b3691a66919969,
        0x18c6918069173691666915a6914d6914169135691286911c6911069104690f86,
        0x90ec690e0690d4690c8690bc690b1690a5690996908e69082690776906c69060,
        0x690556904a6903f69033690286901d690126900868ffd68ff268fe768fdd68fd,
        0x268fc768fbd68fb268fa868f9e68f9368f8968f7f68f7568f6b68f6168f5768f,
        0x4d68f4368f3968f3068f2668f1c68f1368f0968f0068ef668eed68ee468edb68,
        0xed168ec868ebf68eb668ead68ea468e9c68e9368e8a68e8168e7968e7068e686,
        0x8e5f68e5768e4f68e4668e3e68e3668e2e68e2668e1e68e1668e0e68e0668dfe,
        0x68df768def68de768de068dd868dd168dca68dc268dbb68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7c68d7668d6f68d6868d6268d5b68d5568d4f68d,
        0x4868d4268d3c68d3668d3068d2a68d2468d1e68d1868d1268d0d68d0768d0168,
        0xcfc68cf668cf168cec68ce668ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb468cb068cab68ca768ca268c9e68c9968c9568c9168c8d68c8968c84,
        0x68c8068c7c68c7968c7568c7168c6d68c6a68c6668c6368c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4868c4668c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1168c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 192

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
        checkHeight grid (reachTick 131 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 192 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 192 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 192 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 192 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 192 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 192 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P192
