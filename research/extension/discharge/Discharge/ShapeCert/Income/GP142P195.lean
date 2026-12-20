import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bf878bdf78bb778b7e78b3678ae078a7a78a0778987788f978860787b,
        0xc7870c7865378590784c6783f37831a7823b781557806b77f7c77e8a77d9377c,
        0x9a77b9f77aa1779a2778a1777a07769e7759b774997739777294771937709376,
        0xf9276e9476d9676c9a76b9e76aa5769ad768b6767c1766ce765dd764ed763ff7,
        0x631376229761417605b75f7675e9475db375cd475bf775b1d75a447596c75897,
        0x757c4756f2756237555575488753be752f67522f7516a750a774fe574f2574e6,
        0x774daa74cef74c3674b7e74ac874a1374960748ae747fe7474f746a2745f6745,
        0x4b744a2743fb74354742af7420c74169740c87402873f8a73eed73e5073db673,
        0xd1c73c8373bec73b5673ac173a2d7399a7390873877737e873759736cb7363f7,
        0x35b3735297349f734167338f7330873282731fd73179730f67307472ff372f72,
        0x72ef272e7472df672d7972cfc72c8172c0672b8c72b1372a9b72a23729ac7293,
        0x6728c17284c727d872765726f2726817260f7259f7252f724c072452723e4723,
        0x777230a7229e72233721c87215e720f47208c7202371fbc71f5471eee71e8871,
        0xe2271dbd71d5971cf571c9271c2f71bcd71b6c71b0a71aaa71a4a719ea7198b7,
        0x192c718ce7187071813717b77175a716ff716a371648715ee715947153b714e2,
        0x7148971431713d9713827132b712d47127e71228711d37117e7112a710d67108,
        0x27102f70fdc70f8a70f3770ee670e9470e4370df370da270d5370d0370cb470c,
        0x6570c1670bc870b7b70b2d70ae070a9370a47709fb709af7096470918708ce70,
        0x88370839707ef707a67075c70713706cb706827063a705f3705ab705647051d7,
        0x04d7704917044b70405703c07037a70336702f1702ad7026970225701e27019e,
        0x7015b70119700d67009470052700116ffcf6ff8e6ff4d6ff0d6fecc6fe8c6fe4,
        0xc6fe0c6fdcd6fd8e6fd4f6fd106fcd26fc936fc556fc186fbda6fb9d6fb606fb,
        0x236fae66faaa6fa6e6fa326f9f66f9ba6f97f6f9446f9096f8ce6f8946f8596f,
        0x81f6f7e56f7ac6f7726f7396f7006f6c76f68f6f6566f61e6f5e66f5ae6f5766,
        0xf53f6f5076f4d06f4996f4636f42c6f3f66f3c06f38a6f3546f31e6f2e96f2b4,
        0x6f27f6f24a6f2156f1e06f1ac6f1786f1446f1106f0dc6f0a96f0756f0426f00,
        0xf6efdc6efaa6ef776ef456ef136eee16eeaf6ee7d6ee4c6ee1a6ede96edb86ed,
        0x876ed566ed266ecf56ecc56ec956ec656ec356ec066ebd66eba76eb776eb486e,
        0xb1a6eaeb6eabc6ea8e6ea5f6ea316ea036e9d56e9a76e97a6e94c6e91f6e8f26,
        0xe8c56e8986e86b6e83e6e8126e7e56e7b96e78d6e7616e7356e70a6e6de6e6b3,
        0x6e6876e65c6e6316e6066e5db6e5b16e5866e55c6e5316e5076e4dd6e4b36e48,
        0x96e4606e4366e40d6e3e46e3ba6e3916e3686e3406e3176e2ee6e2c66e29e6e2,
        0x756e24d6e2256e1fd6e1d66e1ae6e1866e15f6e1386e1116e0ea6e0c36e09c6e,
        0x0756e04e6e0286e0016dfdb6dfb56df8f6df696df436df1d6def86ded26dead6,
        0xde886de626de3d6de186ddf36ddcf6ddaa6dd856dd616dd3c6dd186dcf46dcd0,
        0x6dcac6dc886dc646dc416dc1d6dbfa6dbd66dbb36db906db6d6db4a6db276db0,
        0x46dae26dabf6da9c6da7a6da586da366da146d9f26d9d06d9ae6d98c6d96a6d9,
        0x496d9276d9066d8e56d8c46d8a36d8826d8616d8406d81f6d7ff6d7de6d7be6d,
        0x79d6d77d6d75d6d73d6d71d6d6fd6d6dd6d6bd6d69e6d67e6d65f6d63f6d6206,
        0xd6016d5e26d5c36d5a46d5856d5666d5476d5296d50a6d4ec6d4cd6d4af6d491,
        0x6d4736d4556d4376d4196d3fb6d3dd6d3c06d3a26d3856d3676d34a6d32d6d31,
        0x06d2f26d2d56d2b96d29c6d27f6d2626d2466d2296d20d6d1f06d1d46d1b86d1,
        0x9c6d1806d1646d1486d12c6d1106d0f56d0d96d0bd6d0a26d0876d06b6d0506d,
        0x0356d01a6cfff6cfe46cfc96cfae6cf946cf796cf5e6cf446cf2a6cf0f6cef56,
        0xcedb6cec16cea76ce8d6ce736ce596ce3f6ce256ce0c6cdf26cdd96cdbf6cda6,
        0x6cd8d6cd746cd5a6cd416cd286cd0f6ccf76ccde6ccc56ccac6cc946cc7b6cc6,
        0x36cc4a6cc326cc1a6cc026cbea6cbd26cbba6cba26cb8a6cb726cb5a6cb436cb,
        0x2b6cb146cafc6cae56cace6cab66ca9f6ca886ca716ca5a6ca436ca2c6ca156c,
        0x9ff6c9e86c9d16c9bb6c9a46c98e6c9786c9616c94b6c9356c91f6c9096c8f36,
        0xc8dd6c8c76c8b26c89c6c8866c8716c85b6c8466c8306c81b6c8066c7f06c7db,
        0x6c7c66c7b16c79c6c7876c7726c75e6c7496c7346c7206c70b6c6f76c6e26c6c,
        0xe6c6ba6c6a56c6916c67d6c6696c6556c6416c62d6c6196c6066c5f26c5de6c5,
        0xcb6c5b76c5a46c5906c57d6c56a6c5566c5436c5306c51d6c50a6c4f76c4e46c,
        0x4d16c4bf6c4ac6c4996c4876c4746c4626c44f6c43d6c42b6c4186c4066c3f46,
        0xc3e26c3d06c3be6c3ac6c39a6c3896c3776c3656c3536c3426c3306c31f6c30e,
        0x6c2fc6c2eb6c2da6c2c96c2b76c2a66c2956c2846c2736c2636c2526c2416c23,
        0x06c2206c20f6c1ff6c1ee6c1de6c1ce6c1bd6c1ad6c19d6c18d6c17d6c16d6c1,
        0x5d6c14d6c13d6c12d6c11d6c10e6c0fe6c0ef6c0df6c0d06c0c06c0b16c0a16c,
        0x0926c0836c0746c0656c0566c0476c0386c0296c01a6c00b6bffd6bfee6bfdf6,
        0xbfd16bfc26bfb46bfa56bf976bf896bf7b6bf6c6bf5e6bf506bf426bf346bf26,
        0x6bf186bf0b6befd6beef6bee16bed46bec66beb96beab6be9e6be916be836be7,
        0x66be696be5c6be4f6be426be356be286be1b6be0e6be016bdf56bde86bddb6bd,
        0xcf6bdc26bdb66bda96bd9d6bd916bd856bd786bd6c6bd606bd546bd486bd3c6b,
        0xd306bd246bd196bd0d6bd016bcf66bcea6bcdf6bcd36bcc86bcbc6bcb16bca66,
        0xbc9b6bc8f6bc846bc796bc6e6bc636bc586bc4e6bc436bc386bc2d6bc236bc18,
        0x6bc0e6bc036bbf96bbee6bbe46bbda6bbd06bbc56bbbb6bbb16bba76bb9d6bb9,
        0x36bb8a6bb806bb766bb6c6bb636bb596bb4f6bb466bb3d6bb336bb2a6bb206bb,
        0x176bb0e6bb056bafc6baf36baea6bae16bad86bacf6bac66babe6bab56baac6b,
        0xaa46ba9b6ba936ba8b6ba826ba7a6ba726ba696ba616ba596ba516ba496ba416,
        0xba396ba316ba2a6ba226ba1a6ba136ba0b6ba046b9fc6b9f56b9ed6b9e66b9df,
        0x6b9d86b9d06b9c96b9c26b9bb6b9b46b9ad6b9a76b9a06b9996b9926b98c6b98,
        0x56b97f6b9786b9726b96b6b9656b95f6b9596b9536b94c6b9466b9406b93a6b9,
        0x356b92f6b9296b9236b91e6b9186b9126b90d6b9076b9026b8fd6b8f76b8f26b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8ca6b8c56b8c16b8bc6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a16b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b8796b8766b8726b86e6b86b6b8676b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfc78bec78bcb78b9b78b5a78b0b78aad78a41789c778940788ac7880d7876,
        0x3786af785f17852a7845c78386782aa781c7780df77ff377f0277e0d77d1677c,
        0x1b77b1f77a21779217781f7771e7761c77519774177731577213771127701276,
        0xf1276e1476d1776c1b76b2176a28769317683b76747766557656476476763897,
        0x629e761b4760cd75fe875f0475e2375d4375c6575b8975ab0759d7759017582d,
        0x7575a7568a755bb754ee754237535975292751cc751087504574f8474ec574e0,
        0x874d4c74c9274bd974b2274a6d749b97490674855747a6746f87464b745a0744,
        0xf77444e743a7743017425d741ba741187407873fd973f3b73e9e73e0373d6873,
        0xccf73c3773ba173b0b73a76739e373951738bf7382f737a07371273685735f97,
        0x356e734e37345a733d27334b732c57323f731bb73137730b57303372fb272f32,
        0x72eb372e3572db772d3a72cbe72c4372bc972b4f72ad772a5f729e872971728f,
        0xb72886728127279e7272c726b972648725d772567724f7724897241a723ad723,
        0x40722d472268721fd7219372129720c07205771fef71f8871f2171ebb71e5571,
        0xdf071d8b71d2771cc471c6171bfe71b9c71b3b71ada71a7a71a1a719ba7195b7,
        0x18fd7189f71842717e5717887172c716d1716767161b715c1715677150e714b5,
        0x7145d71405713ad71356712ff712a971253711fe711a97115471100710ac7105,
        0x87100570fb370f6070f0e70ebd70e6c70e1b70dca70d7a70d2b70cdb70c8c70c,
        0x3e70bef70ba170b5470b0670aba70a6d70a21709d5709897093e708f3708a870,
        0x85e70814707ca7078170738706ef706a77065e70617705cf7058870541704fa7,
        0x04b47046e70428703e27039d7035870313702cf7028b7024770203701c07017d,
        0x7013a700f7700b570073700316fff06ffaf6ff6e6ff2d6feec6feac6fe6c6fe2,
        0xc6fded6fdad6fd6e6fd2f6fcf16fcb26fc746fc366fbf96fbbb6fb7e6fb416fb,
        0x046fac86fa8c6fa4f6fa146f9d86f99d6f9616f9266f8eb6f8b16f8766f83c6f,
        0x8026f7c96f78f6f7566f71d6f6e46f6ab6f6726f63a6f6026f5ca6f5926f55a6,
        0xf5236f4ec6f4b56f47e6f4476f4116f3db6f3a56f36f6f3396f3046f2ce6f299,
        0x6f2646f22f6f1fb6f1c66f1926f15e6f12a6f0f66f0c26f08f6f05c6f0296eff,
        0x66efc36ef906ef5e6ef2c6eefa6eec86ee966ee646ee336ee026edd16eda06ed,
        0x6f6ed3e6ed0e6ecdd6ecad6ec7d6ec4d6ec1d6ebee6ebbe6eb8f6eb606eb316e,
        0xb026ead36eaa56ea766ea486ea1a6e9ec6e9be6e9916e9636e9366e9086e8db6,
        0xe8ae6e8816e8556e8286e7fc6e7cf6e7a36e7776e74b6e71f6e6f46e6c86e69d,
        0x6e6726e6466e61c6e5f16e5c66e59b6e5716e5466e51c6e4f26e4c86e49e6e47,
        0x56e44b6e4226e3f86e3cf6e3a66e37d6e3546e32b6e3036e2da6e2b26e2896e2,
        0x616e2396e2116e1e96e1c26e19a6e1736e14b6e1246e0fd6e0d66e0af6e0886e,
        0x0626e03b6e0156dfee6dfc86dfa26df7c6df566df306df0b6dee56dec06de9a6,
        0xde756de506de2b6de066dde16ddbc6dd986dd736dd4f6dd2a6dd066dce26dcbe,
        0x6dc9a6dc766dc536dc2f6dc0b6dbe86dbc56dba16db7e6db5b6db386db166daf,
        0x36dad06daae6da8b6da696da476da256da036d9e16d9bf6d99d6d97b6d95a6d9,
        0x386d9176d8f56d8d46d8b36d8926d8716d8506d8306d80f6d7ee6d7ce6d7ad6d,
        0x78d6d76d6d74d6d72d6d70d6d6ed6d6cd6d6ad6d68e6d66e6d64f6d6306d6106,
        0xd5f16d5d26d5b36d5946d5756d5576d5386d5196d4fb6d4dc6d4be6d4a06d482,
        0x6d4646d4466d4286d40a6d3ec6d3ce6d3b16d3936d3766d3596d33b6d31e6d30,
        0x16d2e46d2c76d2aa6d28d6d2716d2546d2376d21b6d1ff6d1e26d1c66d1aa6d1,
        0x8e6d1726d1566d13a6d11e6d1026d0e76d0cb6d0b06d0946d0796d05e6d0436d,
        0x0276d00c6cff16cfd76cfbc6cfa16cf866cf6c6cf516cf376cf1c6cf026cee86,
        0xcece6ceb46ce9a6ce806ce666ce4c6ce326ce196cdff6cde56cdcc6cdb36cd99,
        0x6cd806cd676cd4e6cd356cd1c6cd036ccea6ccd16ccb96cca06cc886cc6f6cc5,
        0x76cc3e6cc266cc0e6cbf66cbde6cbc66cbae6cb966cb7e6cb666cb4f6cb376cb,
        0x1f6cb086caf16cad96cac26caab6ca946ca7c6ca656ca4f6ca386ca216ca0a6c,
        0x9f36c9dd6c9c66c9b06c9996c9836c96d6c9566c9406c92a6c9146c8fe6c8e86,
        0xc8d26c8bc6c8a76c8916c87b6c8666c8506c83b6c8266c8106c7fb6c7e66c7d1,
        0x6c7bc6c7a76c7926c77d6c7686c7536c73f6c72a6c7156c7016c6ec6c6d86c6c,
        0x46c6af6c69b6c6876c6736c65f6c64b6c6376c6236c60f6c5fc6c5e86c5d46c5,
        0xc16c5ad6c59a6c5876c5736c5606c54d6c53a6c5276c5146c5016c4ee6c4db6c,
        0x4c86c4b56c4a36c4906c47d6c46b6c4596c4466c4346c4226c40f6c3fd6c3eb6,
        0xc3d96c3c76c3b56c3a36c3916c3806c36e6c35c6c34b6c3396c3286c3166c305,
        0x6c2f46c2e26c2d16c2c06c2af6c29e6c28d6c27c6c26b6c25a6c2496c2396c22,
        0x86c2186c2076c1f76c1e66c1d66c1c56c1b56c1a56c1956c1856c1756c1656c1,
        0x556c1456c1356c1256c1166c1066c0f66c0e76c0d76c0c86c0b86c0a96c09a6c,
        0x08b6c07b6c06c6c05d6c04e6c03f6c0306c0226c0136c0046bff56bfe76bfd86,
        0xbfca6bfbb6bfad6bf9e6bf906bf826bf736bf656bf576bf496bf3b6bf2d6bf1f,
        0x6bf116bf046bef66bee86bedb6becd6bec06beb26bea56be976be8a6be7d6be6,
        0xf6be626be556be486be3b6be2e6be216be146be086bdfb6bdee6bde26bdd56bd,
        0xc96bdbc6bdb06bda36bd976bd8b6bd7e6bd726bd666bd5a6bd4e6bd426bd366b,
        0xd2a6bd1f6bd136bd076bcfc6bcf06bce46bcd96bccd6bcc26bcb76bcab6bca06,
        0xbc956bc8a6bc7f6bc746bc696bc5e6bc536bc486bc3d6bc336bc286bc1e6bc13,
        0x6bc086bbfe6bbf46bbe96bbdf6bbd56bbcb6bbc06bbb66bbac6bba26bb986bb8,
        0xe6bb856bb7b6bb716bb676bb5e6bb546bb4b6bb416bb386bb2e6bb256bb1c6bb,
        0x136bb096bb006baf76baee6bae56badc6bad46bacb6bac26bab96bab16baa86b,
        0xaa06ba976ba8f6ba866ba7e6ba766ba6d6ba656ba5d6ba556ba4d6ba456ba3d6,
        0xba356ba2e6ba266ba1e6ba166ba0f6ba076ba006b9f86b9f16b9ea6b9e26b9db,
        0x6b9d46b9cd6b9c66b9bf6b9b86b9b16b9aa6b9a36b99c6b9966b98f6b9886b98,
        0x26b97b6b9756b96f6b9686b9626b95c6b9566b94f6b9496b9436b93d6b9386b9,
        0x326b92c6b9266b9206b91b6b9156b9106b90a6b9056b8ff6b8fa6b8f56b8f06b,
        0x8ea6b8e56b8e06b8db6b8d66b8d16b8cd6b8c86b8c36b8be6b8ba6b8b56b8b16,
        0xb8ac6b8a86b8a46b89f6b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8786b8746b8706b86d6b8696b8666b8626b85f6b85c6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 195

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
        checkHeight grid (reachTick 142 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 195 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 195 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 195 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 195 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 195 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 195 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P195
