import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fd777f4777e5777d0777b5777947776d777417770f776d87769b7765,
        0xa77613775c77757677520774c677468774067739f77335772c777255771e0771,
        0x68770ed7706f76fee76f6b76ee576e5d76dd376d4676cb976c2976b9776b0476,
        0xa70769db76944768ad768147677b766e176646765aa7650f76472763d6763397,
        0x629c761ff76162760c47602775f8a75eed75e5075db475d1775c7b75bdf75b44,
        0x75aa975a0e75974758da75841757a87571075679755e27554b754b5754207538,
        0xb752f775264751d17513f750ae7501d74f8d74efe74e6f74de174d5474cc774c,
        0x3c74bb074b2674a9c74a137498b749037487d747f674771746ec74668745e574,
        0x562744e07445f743df7435f742e074261741e374166740ea7406e73ff373f797,
        0x3eff73e8673e0d73d9673d1f73ca873c3273bbd73b4873ad573a61739ee7397c,
        0x7390b7389a7382a737ba7374b736dc7366f736017359473528734bd73451733e,
        0x77337d73314732ab73242731db731737310d730a67304172fdc72f7772f1372e,
        0xaf72e4c72de972d8772d2572cc472c6372c0372ba372b4472ae572a8772a2972,
        0x9cc7296f72912728b67285a727ff727a47274a726f0726967263d725e57258c7,
        0x2535724dd724867242f723d9723837232e722d97228472230721dc7218872135,
        0x720e2720907203e71fec71f9b71f4a71ef971ea971e5971e0a71dba71d6c71d1,
        0xd71ccf71c8171c3371be671b9971b4d71b0171ab571a6971a1e719d371988719,
        0x3e718f4718aa7186171818717cf717877173e716f7716af7166871621715da71,
        0x5937154d71507714c27147c71437713f2713ae7136a71326712e27129f7125b7,
        0x1218711d671193711517110f710ce7108c7104b7100a70fc970f8970f4970f09,
        0x70ec970e8a70e4a70e0b70dcd70d8e70d5070d1270cd470c9670c5970c1c70bd,
        0xf70ba270b6670b2970aed70ab170a7670a3a709ff709c4709897094f70915708,
        0xda708a0708677082d707f4707bb707827074970710706d8706a0706687063070,
        0x5f9705c17058a705537051c704e6704af70479704437040d703d7703a27036c7,
        0x033770302702cd702997026470230701fc701c870194701607012d700fa700c7,
        0x70094700617002e6fffc6ffca6ff976ff656ff346ff026fed16fe9f6fe6e6fe3,
        0xd6fe0c6fddc6fdab6fd7b6fd4a6fd1a6fcea6fcbb6fc8b6fc5c6fc2c6fbfd6fb,
        0xce6fb9f6fb706fb426fb136fae56fab76fa896fa5b6fa2d6fa006f9d26f9a56f,
        0x9786f94b6f91e6f8f16f8c56f8986f86c6f8406f8136f7e86f7bc6f7906f7646,
        0xf7396f70e6f6e36f6b86f68d6f6626f6376f60d6f5e26f5b86f58e6f5646f53a,
        0x6f5106f4e76f4bd6f4946f46b6f4416f4186f3ef6f3c76f39e6f3756f34d6f32,
        0x56f2fd6f2d46f2ac6f2856f25d6f2356f20e6f1e66f1bf6f1986f1716f14a6f1,
        0x236f0fc6f0d66f0af6f0896f0636f03d6f0176eff16efcb6efa56ef7f6ef5a6e,
        0xf346ef0f6eeea6eec56eea06ee7b6ee566ee326ee0d6ede96edc46eda06ed7c6,
        0xed586ed346ed106ecec6ecc96eca56ec826ec5e6ec3b6ec186ebf56ebd26ebaf,
        0x6eb8c6eb696eb476eb246eb026eae06eabe6ea9b6ea796ea586ea366ea146e9f,
        0x26e9d16e9af6e98e6e96d6e94c6e92b6e90a6e8e96e8c86e8a76e8876e8666e8,
        0x466e8256e8056e7e56e7c56e7a56e7856e7656e7456e7266e7066e6e76e6c76e,
        0x6a86e6896e66a6e64a6e62c6e60d6e5ee6e5cf6e5b06e5926e5736e5556e5376,
        0xe5196e4fa6e4dc6e4be6e4a16e4836e4656e4476e42a6e40c6e3ef6e3d26e3b4,
        0x6e3976e37a6e35d6e3406e3236e3076e2ea6e2cd6e2b16e2946e2786e25c6e23,
        0xf6e2236e2076e1eb6e1cf6e1b36e1986e17c6e1606e1456e1296e10e6e0f26e0,
        0xd76e0bc6e0a16e0866e06b6e0506e0356e01b6e0006dfe56dfcb6dfb06df966d,
        0xf7c6df616df476df2d6df136def96dedf6dec66deac6de926de796de5f6de466,
        0xde2c6de136ddfa6dde06ddc76ddae6dd956dd7c6dd646dd4b6dd326dd196dd01,
        0x6dce86dcd06dcb86dc9f6dc876dc6f6dc576dc3f6dc276dc0f6dbf76dbdf6dbc,
        0x86dbb06db986db816db6a6db526db3b6db246db0c6daf56dade6dac76dab06da,
        0x9a6da836da6c6da556da3f6da286da126d9fb6d9e56d9cf6d9b86d9a26d98c6d,
        0x9766d9606d94a6d9346d91f6d9096d8f36d8de6d8c86d8b36d89d6d8886d8736,
        0xd85d6d8486d8336d81e6d8096d7f46d7df6d7ca6d7b66d7a16d78c6d7786d763,
        0x6d74f6d73a6d7266d7126d6fe6d6e96d6d56d6c16d6ad6d6996d6866d6726d65,
        0xe6d64a6d6376d6236d6106d5fc6d5e96d5d56d5c26d5af6d59c6d5896d5766d5,
        0x636d5506d53d6d52a6d5176d5046d4f26d4df6d4cd6d4ba6d4a86d4956d4836d,
        0x4716d45f6d44c6d43a6d4286d4166d4046d3f36d3e16d3cf6d3bd6d3ac6d39a6,
        0xd3896d3776d3666d3546d3436d3326d3206d30f6d2fe6d2ed6d2dc6d2cb6d2ba,
        0x6d2aa6d2996d2886d2776d2676d2566d2466d2356d2256d2156d2046d1f46d1e,
        0x46d1d46d1c46d1b46d1a46d1946d1846d1746d1646d1556d1456d1356d1266d1,
        0x166d1076d0f86d0e86d0d96d0ca6d0bb6d0ab6d09c6d08d6d07e6d0706d0616d,
        0x0526d0436d0346d0266d0176d0096cffa6cfec6cfdd6cfcf6cfc16cfb26cfa46,
        0xcf966cf886cf7a6cf6c6cf5e6cf506cf426cf356cf276cf196cf0c6cefe6cef1,
        0x6cee36ced66cec86cebb6ceae6cea16ce946ce866ce796ce6c6ce5f6ce536ce4,
        0x66ce396ce2c6ce1f6ce136ce066cdfa6cded6cde16cdd46cdc86cdbc6cdb06cd,
        0xa36cd976cd8b6cd7f6cd736cd676cd5b6cd4f6cd446cd386cd2c6cd216cd156c,
        0xd0a6ccfe6ccf36cce76ccdc6ccd16ccc56ccba6ccaf6cca46cc996cc8e6cc836,
        0xcc786cc6d6cc636cc586cc4d6cc436cc386cc2d6cc236cc196cc0e6cc046cbfa,
        0x6cbef6cbe56cbdb6cbd16cbc76cbbd6cbb36cba96cb9f6cb966cb8c6cb826cb7,
        0x96cb6f6cb666cb5c6cb536cb496cb406cb376cb2d6cb246cb1b6cb126cb096cb,
        0x006caf76caee6cae66cadd6cad46cacb6cac36caba6cab26caa96caa16ca986c,
        0xa906ca886ca806ca786ca6f6ca676ca5f6ca576ca4f6ca486ca406ca386ca306,
        0xca296ca216ca1a6ca126ca0b6ca036c9fc6c9f56c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a86c9a16c99a6c9946c98d6c9876c9806c97,
        0xa6c9746c96d6c9676c9616c95b6c9556c94f6c9496c9436c93d6c9376c9316c9,
        0x2c6c9266c9206c91b6c9156c9106c90a6c9056c9006c8fb6c8f56c8f06c8eb6c,
        0x8e66c8e16c8dc6c8d76c8d26c8ce6c8c96c8c46c8c06c8bb6c8b76c8b26c8ae6,
        0xc8a96c8a56c8a16c89d6c8996c8956c8916c88d6c8896c8856c8816c87d6c87a,
        0x6c8766c8726c86f6c86b6c8686c8646c8616c85e6c85b6c8576c8546c8516c84,
        0xe6c84b6c8486c8466c8436c8406c83d6c83b6c8386c8366c8336c8316c82f6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fe777f8777ec777da777c2777a4777817775777728776f4776ba7767a7763,
        0x6775ed7759e7754b774f37749777437773d27736a772fe7728e7721b771a4771,
        0x2a770ae7702e76fac76f2776ea176e1776d8c76cff76c7076be076b4e76aba76,
        0xa257698f768f876860767c77672d76693765f87655c764c07642476387762ea7,
        0x624d761b0761137607675fd875f3b75e9e75e0275d6575cc975c2d75b9175af6,
        0x75a5b759c1759277588e757f57575c756c47562d75596755007546a753d57534,
        0x1752ad7521a75188750f67506574fd574f4574eb674e2874d9a74d0d74c8174b,
        0xf674b6b74ae174a58749cf74947748c074839747b37472e746aa74626745a374,
        0x5217449f7441f7439e7431f742a074222741a574128740ac7403073fb673f3c7,
        0x3ec273e4973dd173d5a73ce373c6d73bf773b8373b0e73a9b73a28739b573943,
        0x738d273862737f27378273714736a573638735cb7355e734f2734877341c733b,
        0x273348732df732767320e731a773140730d9730737300e72fa972f4572ee172e,
        0x7d72e1a72db872d5672cf572c9472c3372bd372b7472b1572ab672a58729fa72,
        0x99d72940728e4728887282d727d2727777271d726c37266a72611725b8725607,
        0x2509724b17245b72404723ae7235872303722ae7225a72206721b27215f7210c,
        0x720b9720677201571fc471f7271f2271ed171e8171e3171de271d9371d4471cf,
        0x671ca871c5a71c0d71bc071b7371b2771adb71a8f71a44719f8719ae71963719,
        0x19718cf718867183c717f4717ab717637171a716d37168b71644715fd715b771,
        0x5707152a714e47149f7145a71415713d07138c7134871304712c07127d7123a7,
        0x11f7711b47117271130710ee710ad7106b7102a70fea70fa970f6970f2970ee9,
        0x70ea970e6a70e2b70dec70dad70d6f70d3170cf370cb570c7870c3a70bfd70bc,
        0x070b8470b4770b0b70acf70a9470a5870a1d709e2709a77096c70932708f7708,
        0xbd708847084a70810707d77079e707657072d706f4706bc706847064c7061470,
        0x5dd705a67056e7053870501704ca704947045e70428703f2703bc70387703527,
        0x031d702e8702b37027e7024a70216701e2701ae7017a7014770113700e0700ad,
        0x7007a70048700156ffe36ffb06ff7e6ff4d6ff1b6fee96feb86fe876fe566fe2,
        0x56fdf46fdc36fd936fd636fd326fd026fcd36fca36fc736fc446fc156fbe66fb,
        0xb76fb886fb596fb2b6fafc6face6faa06fa726fa446fa176f9e96f9bc6f98e6f,
        0x9616f9346f9086f8db6f8ae6f8826f8566f8296f7fd6f7d26f7a66f77a6f74f6,
        0xf7236f6f86f6cd6f6a26f6776f64d6f6226f5f86f5cd6f5a36f5796f54f6f525,
        0x6f4fc6f4d26f4a86f47f6f4566f42d6f4046f3db6f3b26f38a6f3616f3396f31,
        0x16f2e86f2c06f2996f2716f2496f2226f1fa6f1d36f1ac6f1846f15d6f1376f1,
        0x106f0e96f0c36f09c6f0766f0506f02a6f0046efde6efb86ef926ef6d6ef476e,
        0xf226eefd6eed76eeb26ee8d6ee696ee446ee1f6edfb6edd66edb26ed8e6ed6a6,
        0xed466ed226ecfe6ecda6ecb76ec936ec706ec4d6ec296ec066ebe36ebc06eb9e,
        0x6eb7b6eb586eb366eb136eaf16eacf6eaad6ea8a6ea696ea476ea256ea036e9e,
        0x26e9c06e99f6e97d6e95c6e93b6e91a6e8f96e8d86e8b86e8976e8766e8566e8,
        0x356e8156e7f56e7d56e7b56e7956e7756e7556e7356e7166e6f66e6d76e6b86e,
        0x6986e6796e65a6e63b6e61c6e5fd6e5de6e5c06e5a16e5836e5646e5466e5286,
        0xe50a6e4eb6e4cd6e4af6e4926e4746e4566e4396e41b6e3fe6e3e06e3c36e3a6,
        0x6e3896e36c6e34f6e3326e3156e2f86e2dc6e2bf6e2a26e2866e26a6e24d6e23,
        0x16e2156e1f96e1dd6e1c16e1a56e18a6e16e6e1526e1376e11b6e1006e0e56e0,
        0xca6e0ae6e0936e0786e05d6e0436e0286e00d6dff36dfd86dfbe6dfa36df896d,
        0xf6e6df546df3a6df206df066deec6ded26deb96de9f6de856de6c6de526de396,
        0xde1f6de066dded6ddd46ddbb6dda26dd896dd706dd576dd3e6dd266dd0d6dcf5,
        0x6dcdc6dcc46dcab6dc936dc7b6dc636dc4b6dc336dc1b6dc036dbeb6dbd46dbb,
        0xc6dba46db8d6db756db5e6db476db2f6db186db016daea6dad36dabc6daa56da,
        0x8e6da776da616da4a6da336da1d6da076d9f06d9da6d9c46d9ad6d9976d9816d,
        0x96b6d9556d93f6d92a6d9146d8fe6d8e86d8d36d8bd6d8a86d8936d87d6d8686,
        0xd8536d83e6d8296d8146d7ff6d7ea6d7d56d7c06d7ab6d7976d7826d76e6d759,
        0x6d7456d7306d71c6d7086d6f46d6df6d6cb6d6b76d6a36d6906d67c6d6686d65,
        0x46d6416d62d6d6196d6066d5f26d5df6d5cc6d5b96d5a56d5926d57f6d56c6d5,
        0x596d5466d5336d5216d50e6d4fb6d4e96d4d66d4c36d4b16d49f6d48c6d47a6d,
        0x4686d4566d4436d4316d41f6d40d6d3fc6d3ea6d3d86d3c66d3b56d3a36d3916,
        0xd3806d36e6d35d6d34c6d33a6d3296d3186d3076d2f66d2e56d2d46d2c36d2b2,
        0x6d2a16d2906d2806d26f6d25f6d24e6d23e6d22d6d21d6d20c6d1fc6d1ec6d1d,
        0xc6d1cc6d1bc6d1ac6d19c6d18c6d17c6d16c6d15d6d14d6d13d6d12e6d11e6d1,
        0x0f6d0ff6d0f06d0e16d0d16d0c26d0b36d0a46d0956d0866d0776d0686d0596d,
        0x04b6d03c6d02d6d01e6d0106d0016cff36cfe56cfd66cfc86cfba6cfab6cf9d6,
        0xcf8f6cf816cf736cf656cf576cf496cf3c6cf2e6cf206cf136cf056cef76ceea,
        0x6cedc6cecf6cec26ceb56cea76ce9a6ce8d6ce806ce736ce666ce596ce4c6ce3,
        0xf6ce336ce266ce196ce0d6ce006cdf36cde76cddb6cdce6cdc26cdb66cda96cd,
        0x9d6cd916cd856cd796cd6d6cd616cd556cd4a6cd3e6cd326cd266cd1b6cd0f6c,
        0xd046ccf86cced6cce26ccd66cccb6ccc06ccb56ccaa6cc9e6cc936cc896cc7e6,
        0xcc736cc686cc5d6cc536cc486cc3d6cc336cc286cc1e6cc136cc096cbff6cbf5,
        0x6cbea6cbe06cbd66cbcc6cbc26cbb86cbae6cba46cb9b6cb916cb876cb7d6cb7,
        0x46cb6a6cb616cb576cb4e6cb456cb3b6cb326cb296cb206cb176cb0e6cb056ca,
        0xfc6caf36caea6cae16cad86cad06cac76cabf6cab66caad6caa56ca9d6ca946c,
        0xa8c6ca846ca7c6ca736ca6b6ca636ca5b6ca536ca4c6ca446ca3c6ca346ca2d6,
        0xca256ca1d6ca166ca0e6ca076ca006c9f86c9f16c9ea6c9e36c9db6c9d46c9cd,
        0x6c9c66c9bf6c9b96c9b26c9ab6c9a46c99e6c9976c9906c98a6c9836c97d6c97,
        0x76c9706c96a6c9646c95e6c9586c9526c94c6c9466c9406c93a6c9346c92e6c9,
        0x296c9236c91e6c9186c9136c90d6c9086c9026c8fd6c8f86c8f36c8ee6c8e96c,
        0x8e46c8df6c8da6c8d56c8d06c8cb6c8c76c8c26c8bd6c8b96c8b46c8b06c8ac6,
        0xc8a76c8a36c89f6c89b6c8976c8936c88f6c88b6c8876c8836c87f6c87b6c878,
        0x6c8746c8706c86d6c86a6c8666c8636c85f6c85c6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8446c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 190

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
        checkHeight grid (reachTick 146 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 190 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 190 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 190 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 190 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 190 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 190 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P190
