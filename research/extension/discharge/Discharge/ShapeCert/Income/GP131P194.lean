import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787ec787b17874f786c87861d785547846978365782477811277fc877e7,
        0x077d0877b9377a147788e7770177571773dc77245770ae76f1776d8176bec76a,
        0x59768ca7673c765b37642d762ab7612e75fb575e4075cd175b64759fe7589b75,
        0x73d755e57549075340751f4750ae74f6b74e2c74cf274bbc74a8a7495d748337,
        0x470d745eb744cd743b27429b741877407773f6a73e6173d5b73c5873b5873a5c,
        0x739627386b737777368673598734ac733c3732dd731f9731187303972f5d72e8,
        0x372dab72cd572c0272b3172a6272995728ca728017273a72675725b2724f1724,
        0x3272374722b8721fe721467208f71fda71f2771e7571dc571d1671c6971bbe71,
        0xb1471a6b719c47191e71879717d67173471694715f571557714ba7141e713847,
        0x12eb71253711bd711277109370fff70f6d70edc70e4c70dbd70d2f70ca270c16,
        0x70b8b70b0170a78709f070969708e27085d707d970755706d370651705d07055,
        0x0704d170452703d570358702dc70261701e67016d700f47007c700046ff8e6ff,
        0x186fea36fe2e6fdba6fd476fcd56fc636fbf26fb816fb126faa36fa346f9c66f,
        0x9596f8ec6f8806f8156f7aa6f7406f6d66f66d6f6056f59d6f5356f4cf6f4686,
        0xf4036f39d6f3396f2d56f2716f20e6f1ab6f1496f0e86f0876f0266efc66ef67,
        0x6ef086eea96ee4b6eded6ed906ed336ecd76ec7b6ec206ebc56eb6a6eb106eab,
        0x66ea5d6ea046e9ac6e9546e8fc6e8a56e84e6e7f86e7a26e74d6e6f76e6a36e6,
        0x4e6e5fa6e5a66e5536e5006e4ae6e45c6e40a6e3b86e3676e3176e2c66e2766e,
        0x2266e1d76e1886e1396e0eb6e09d6e04f6e0026dfb56df686df1c6ded06de846,
        0xde396ddee6dda36dd586dd0e6dcc46dc7b6dc316dbe86dba06db576db0f6dac7,
        0x6da806da386d9f16d9ab6d9646d91e6d8d86d8936d84d6d8086d7c36d77f6d73,
        0xa6d6f66d6b36d66f6d62c6d5e96d5a66d5646d5216d4df6d49e6d45c6d41b6d3,
        0xda6d3996d3586d3186d2d86d2986d2596d2196d1da6d19b6d15c6d11e6d0e06d,
        0x0a26d0646d0266cfe96cfac6cf6f6cf326cef66ceb96ce7d6ce416ce066cdca6,
        0xcd8f6cd546cd196ccde6cca46cc6a6cc306cbf66cbbc6cb836cb496cb106cad7,
        0x6ca9f6ca666ca2e6c9f66c9be6c9866c94f6c9176c8e06c8a96c8726c83b6c80,
        0x56c7cf6c7996c7636c72d6c6f76c6c26c68d6c6586c6236c5ee6c5b96c5856c5,
        0x516c51d6c4e96c4b56c4816c44e6c41b6c3e86c3b56c3826c3506c31d6c2eb6c,
        0x2b96c2876c2556c2236c1f26c1c06c18f6c15e6c12d6c0fd6c0cc6c09c6c06b6,
        0xc03b6c00b6bfdb6bfac6bf7c6bf4d6bf1d6beee6bebf6be906be626be336be05,
        0x6bdd66bda86bd7a6bd4c6bd1f6bcf16bcc46bc966bc696bc3c6bc0f6bbe26bbb,
        0x66bb896bb5d6bb316bb046bad86baad6ba816ba556ba2a6b9fe6b9d36b9a86b9,
        0x7d6b9526b9276b8fd6b8d26b8a86b87e6b8546b82a6b8006b7d66b7ac6b7836b,
        0x7596b7306b7076b6de6b6b56b68c6b6646b63b6b6136b5ea6b5c26b59a6b5726,
        0xb54a6b5226b4fb6b4d36b4ac6b4846b45d6b4366b40f6b3e86b3c16b39b6b374,
        0x6b34e6b3276b3016b2db6b2b56b28f6b2696b2436b21e6b1f86b1d36b1ae6b18,
        0x86b1636b13e6b11a6b0f56b0d06b0ac6b0876b0636b03e6b01a6aff66afd26af,
        0xae6af8b6af676af436af206aefc6aed96aeb66ae936ae706ae4d6ae2a6ae086a,
        0xde56adc26ada06ad7e6ad5b6ad396ad176acf56acd36acb26ac906ac6e6ac4d6,
        0xac2c6ac0a6abe96abc86aba76ab866ab656ab446ab246ab036aae26aac26aaa2,
        0x6aa826aa616aa416aa216aa016a9e26a9c26a9a26a9836a9636a9446a9256a90,
        0x56a8e66a8c76a8a86a88a6a86b6a84c6a82d6a80f6a7f06a7d26a7b46a7966a7,
        0x786a7596a73c6a71e6a7006a6e26a6c56a6a76a68a6a66c6a64f6a6326a6146a,
        0x5f76a5da6a5bd6a5a16a5846a5676a54b6a52e6a5126a4f56a4d96a4bd6a4a16,
        0xa4856a4696a44d6a4316a4156a3fa6a3de6a3c26a3a76a38c6a3706a3556a33a,
        0x6a31f6a3046a2e96a2ce6a2b36a2996a27e6a2636a2496a22f6a2146a1fa6a1e,
        0x06a1c66a1ac6a1926a1786a15e6a1446a12b6a1116a0f76a0de6a0c46a0ab6a0,
        0x926a0796a0606a0476a02e6a01569ffc69fe369fca69fb269f9969f8169f6869,
        0xf5069f3869f1f69f0769eef69ed769ebf69ea769e9069e7869e6069e4969e316,
        0x9e1a69e0269deb69dd469dbc69da569d8e69d7769d6069d4969d3369d1c69d05,
        0x69cef69cd869cc269cab69c9569c7e69c6869c5269c3c69c2669c1069bfa69be,
        0x469bcf69bb969ba369b8e69b7869b6369b4d69b3869b2369b0e69af869ae369a,
        0xce69aba69aa569a9069a7b69a6669a5269a3d69a2969a1469a00699ec699d769,
        0x9c3699af6999b69987699736995f6994b699386992469910698fd698e9698d66,
        0x98c2698af6989c6988969875698626984f6983c698296981769804697f1697de,
        0x697cc697b9697a76979469782697706975d6974b69739697276971569703696f,
        0x1696df696ce696bc696aa696996968769676696646965369642696306961f696,
        0x0e695fd695ec695db695ca695b9695a869598695876957769566695556954569,
        0x535695246951469504694f4694e4694d4694c4694b4694a46949469484694756,
        0x9465694566944669437694276941869409693f9693ea693db693cc693bd693ae,
        0x6939f693906938269373693646935669347693386932a6931c6930d692ff692f,
        0x1692e3692d5692c7692b9692ab6929d6928f692816927469266692586924b692,
        0x3d69230692226921569208691fb691ee691e0691d3691c6691ba691ad691a069,
        0x193691866917a6916d6916169154691486913b6912f69123691176910a690fe6,
        0x90f2690e6690da690cf690c3690b7690ab690a069094690896907d6907269066,
        0x6905b6905069045690396902e69023690186900d6900268ff868fed68fe268fd,
        0x868fcd68fc268fb868fae68fa368f9968f8f68f8468f7a68f7068f6668f5c68f,
        0x5268f4868f3f68f3568f2b68f2168f1868f0e68f0568efb68ef268ee968ee068,
        0xed668ecd68ec468ebb68eb268ea968ea068e9768e8f68e8668e7d68e7568e6c6,
        0x8e6468e5b68e5368e4b68e4268e3a68e3268e2a68e2268e1a68e1268e0a68e03,
        0x68dfb68df368deb68de468ddc68dd568dcd68dc668dbf68db868db068da968da,
        0x268d9b68d9468d8d68d8768d8068d7968d7268d6c68d6568d5f68d5868d5268d,
        0x4c68d4568d3f68d3968d3368d2d68d2768d2168d1b68d1568d1068d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cdf68cd968cd468ccf68cca68cc568cc06,
        0x8cbc68cb768cb268cae68ca968ca468ca068c9c68c9768c9368c8f68c8b68c87,
        0x68c8268c7e68c7b68c7768c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787f6787ce787807870b78672785b8784de783e6782d5781ab7806b77f1a77db,
        0xa77c4c77ad27794f777c577637774a47730e7717776fe076e4a76cb476b20769,
        0x8f7680176676764ee7636a761ea7606f75ef975d8775c1975aaf7594b757eb75,
        0x68f75539753e6752987514f7500b74eca74d8e74c5674b22749f2748c77479f7,
        0x467b7455b7443e7432574210740fe73ff073ee573ddd73cd973bd873ad9739de,
        0x738e6737f1736fe7360e7352173437733507326a73188730a872fca72eef72e1,
        0x672d3f72c6b72b9972ac9729fb7292f728657279d726d7726137255172491723,
        0xd2723167225b721a2720ea7203471f8071ece71e1d71d6d71cc071c1371b6871,
        0xabf71a1771970718cb7182771785716e471644715a5715087146c713d1713377,
        0x129f7120871171710dd7104970fb670f2470e9470e0470d7670ce870c5c70bd0,
        0x70b4670abc70a34709ac70925708a07081b70797707147069170610705907051,
        0x07049170413703967031a7029e70223701a970130700b8700406ffc96ff536fe,
        0xdd6fe686fdf46fd816fd0e6fc9c6fc2a6fbb96fb496fada6fa6b6f9fd6f98f6f,
        0x9226f8b66f84a6f7df6f7756f70b6f6a16f6396f5d06f5696f5026f49b6f4356,
        0xf3d06f36b6f3076f2a36f23f6f1dd6f17a6f1196f0b76f0566eff66ef966ef37,
        0x6eed86ee7a6ee1c6edbe6ed616ed056eca96ec4d6ebf26eb976eb3d6eae36ea8,
        0xa6ea316e9d86e9806e9286e8d16e87a6e8236e7cd6e7776e7226e6cd6e6786e6,
        0x246e5d06e57d6e52a6e4d76e4856e4336e3e16e3906e33f6e2ee6e29e6e24e6e,
        0x1ff6e1af6e1616e1126e0c46e0766e0296dfdb6df8f6df426def66deaa6de5e6,
        0xde136ddc86dd7e6dd336dce96dc9f6dc566dc0d6dbc46db7b6db336daeb6daa3,
        0x6da5c6da156d9ce6d9876d9416d8fb6d8b56d8706d82b6d7e66d7a16d75d6d71,
        0x86d6d56d6916d64d6d60a6d5c76d5856d5426d5006d4be6d47d6d43b6d3fa6d3,
        0xb96d3796d3386d2f86d2b86d2786d2396d1fa6d1bb6d17c6d13d6d0ff6d0c16d,
        0x0836d0456d0086cfca6cf8d6cf506cf146ced76ce9b6ce5f6ce236cde86cdac6,
        0xcd716cd366ccfc6ccc16cc876cc4d6cc136cbd96cb9f6cb666cb2d6caf46cabb,
        0x6ca826ca4a6ca126c9da6c9a26c96a6c9336c8fc6c8c46c88d6c8576c8206c7e,
        0xa6c7b46c77e6c7486c7126c6dd6c6a76c6726c63d6c6086c5d46c59f6c56b6c5,
        0x376c5036c4cf6c49b6c4686c4346c4016c3ce6c39b6c3696c3366c3046c2d26c,
        0x2a06c26e6c23c6c20a6c1d96c1a86c1776c1466c1156c0e46c0b46c0836c0536,
        0xc0236bff36bfc36bf946bf646bf356bf066bed76bea86be796be4a6be1c6bdee,
        0x6bdbf6bd916bd636bd366bd086bcda6bcad6bc806bc536bc266bbf96bbcc6bb9,
        0xf6bb736bb476bb1a6baee6bac26ba976ba6b6ba3f6ba146b9e96b9be6b9936b9,
        0x686b93d6b9126b8e86b8bd6b8936b8696b83f6b8156b7eb6b7c16b7986b76e6b,
        0x7456b71c6b6f36b6ca6b6a16b6786b64f6b6276b5fe6b5d66b5ae6b5866b55e6,
        0xb5366b50e6b4e76b4bf6b4986b4716b4496b4226b3fb6b3d56b3ae6b3876b361,
        0x6b33a6b3146b2ee6b2c86b2a26b27c6b2566b2316b20b6b1e66b1c06b19b6b17,
        0x66b1516b12c6b1076b0e26b0be6b0996b0756b0516b02c6b0086afe46afc06af,
        0x9c6af796af556af326af0e6aeeb6aec86aea46ae816ae5e6ae3c6ae196adf66a,
        0xdd46adb16ad8f6ad6d6ad4a6ad286ad066ace46acc36aca16ac7f6ac5e6ac3c6,
        0xac1b6abfa6abd86abb76ab966ab756ab556ab346ab136aaf36aad26aab26aa92,
        0x6aa716aa516aa316aa116a9f26a9d26a9b26a9936a9736a9546a9346a9156a8f,
        0x66a8d76a8b86a8996a87a6a85b6a83d6a81e6a8006a7e16a7c36a7a56a7876a7,
        0x686a74b6a72d6a70f6a6f16a6d36a6b66a6986a67b6a65d6a6406a6236a6066a,
        0x5e96a5cc6a5af6a5926a5766a5596a53c6a5206a5046a4e76a4cb6a4af6a4936,
        0xa4776a45b6a43f6a4236a4076a3ec6a3d06a3b56a3996a37e6a3636a3486a32c,
        0x6a3116a2f66a2dc6a2c16a2a66a28b6a2716a2566a23c6a2216a2076a1ed6a1d,
        0x36a1b96a19f6a1856a16b6a1516a1376a11e6a1046a0eb6a0d16a0b86a09f6a0,
        0x856a06c6a0536a03a6a0216a00869fef69fd769fbe69fa569f8d69f7469f5c69,
        0xf4469f2c69f1369efb69ee369ecb69eb369e9b69e8469e6c69e5469e3d69e256,
        0x9e0e69df669ddf69dc869db169d9a69d8369d6c69d5569d3e69d2769d1069cfa,
        0x69ce369ccd69cb669ca069c8a69c7369c5d69c4769c3169c1b69c0569bef69bd,
        0x969bc469bae69b9869b8369b6d69b5869b4369b2d69b1869b0369aee69ad969a,
        0xc469aaf69a9a69a8569a7169a5c69a4769a3369a1e69a0a699f6699e1699cd69,
        0x9b9699a5699916997d6996969955699416992e6991a69906698f3698df698cc6,
        0x98b9698a5698926987f6986c698596984669833698206980d697fa697e8697d5,
        0x697c3697b06979e6978b69779697676975469742697306971e6970c696fa696e,
        0x8696d7696c5696b3696a1696906967e6966d6965c6964a696396962869617696,
        0x05695f4695e3695d3695c2695b1695a06958f6957f6956e6955e6954d6953d69,
        0x52d6951c6950c694fc694ec694dc694cc694bc694ac6949c6948c6947d6946d6,
        0x945d6944e6943e6942f6941f6941069401693f2693e3693d3693c4693b5693a7,
        0x69398693896937a6936b6935d6934e6934069331693236931569306692f8692e,
        0xa692dc692ce692c0692b2692a469296692886927a6926d6925f6925269244692,
        0x37692296921c6920f69201691f4691e7691da691cd691c0691b3691a66919969,
        0x18d6918069173691676915a6914e6914269135691296911d6911169104690f86,
        0x90ec690e0690d5690c9690bd690b1690a66909a6908e69083690776906c69061,
        0x690556904a6903f69034690296901e690136900868ffd68ff268fe868fdd68fd,
        0x268fc868fbd68fb368fa868f9e68f9468f8a68f7f68f7568f6b68f6168f5768f,
        0x4d68f4368f3a68f3068f2668f1d68f1368f0a68f0068ef768eed68ee468edb68,
        0xed268ec968ec068eb768eae68ea568e9c68e9368e8a68e8268e7968e7168e686,
        0x8e6068e5768e4f68e4768e3e68e3668e2e68e2668e1e68e1668e0e68e0668dff,
        0x68df768def68de868de068dd968dd168dca68dc368dbb68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7c68d7668d6f68d6968d6268d5c68d5568d4f68d,
        0x4968d4268d3c68d3668d3068d2a68d2468d1e68d1868d1268d0d68d0768d0268,
        0xcfc68cf668cf168cec68ce668ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb568cb068cab68ca768ca268c9e68c9968c9568c9168c8d68c8968c84,
        0x68c8068c7d68c7968c7568c7168c6d68c6a68c6668c6368c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4968c4668c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1168c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 194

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
        checkHeight grid (reachTick 131 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 194 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 194 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 194 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 194 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 194 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 194 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P194
