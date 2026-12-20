import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P239

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083bfe83bf683bea83bd983bc383ba983b8983b6683b3d83b1183ae083aa,
        0xb83a7183a34839f2839ae8396583919838c98387783821837c88376d8370e836,
        0xad8364a835e58357d83513834a78343a833cb8335a832e883274831ff8318983,
        0x1128309a8302182fa782f2d82eb282e3782dba82d3e82cc182c4482bc782b498,
        0x2acc82a4e829d082952828d582857827da8275c826df82663825e68256a824ee,
        0x82472823f78237c82302822888220e821958211d820a58202d81fb681f3f81ec,
        0x981e5481ddf81d6a81cf681c8381c1081b9e81b2c81abb81a4b819db8196c818,
        0xfd8188f81822817b581748816dc81671816078159d81534814cb81463813fb81,
        0x3948132d812c881262811fe8119981136810d3810708100e80fad80f4c80eec8,
        0x0e8c80e2d80dce80d7080d1380cb680c5980bfd80ba280b4780aec80a9280a39,
        0x809e0809878092f808d8808818082a807d48077f8072a806d5806818062d805d,
        0xa8058780534804e38049180440803ef8039f8034f80300802b18026280214801,
        0xc7801798012c800e080094800487fffd7ffb27ff677ff1d7fed37fe8a7fe417f,
        0xdf87fdb07fd687fd207fcd97fc927fc4c7fc057fbc07fb7a7fb357faf07faac7,
        0xfa677fa247f9e07f99d7f95a7f9187f8d57f8937f8527f8117f7d07f78f7f74e,
        0x7f70e7f6cf7f68f7f6507f6117f5d27f5947f5567f5187f4db7f49e7f4617f42,
        0x47f3e87f3ab7f3707f3347f2f97f2be7f2837f2487f20e7f1d47f19a7f1617f1,
        0x277f0ee7f0b57f07d7f0457f00d7efd57ef9d7ef667ef2f7eef87eec17ee8b7e,
        0xe547ee1e7ede97edb37ed7e7ed497ed147ecdf7ecab7ec767ec427ec0f7ebdb7,
        0xeba87eb747eb417eb0f7eadc7eaaa7ea777ea457ea147e9e27e9b17e9807e94e,
        0x7e91e7e8ed7e8bd7e88c7e85c7e82c7e7fd7e7cd7e79e7e76f7e7407e7117e6e,
        0x27e6b47e6867e6577e6297e5fc7e5ce7e5a17e5737e5467e5197e4ed7e4c07e4,
        0x947e4677e43b7e40f7e3e47e3b87e38d7e3617e3367e30b7e2e07e2b67e28b7e,
        0x2617e2367e20c7e1e27e1b97e18f7e1657e13c7e1137e0ea7e0c17e0987e0707,
        0xe0477e01f7dff77dfce7dfa77df7f7df577df307df087dee17deba7de937de6c,
        0x7de457de1f7ddf87ddd27ddac7dd867dd607dd3a7dd147dcee7dcc97dca47dc7,
        0xf7dc597dc347dc107dbeb7dbc67dba27db7e7db597db357db117daed7daca7da,
        0xa67da827da5f7da3c7da187d9f57d9d27d9b07d98d7d96a7d9487d9257d9037d,
        0x8e17d8bf7d89d7d87b7d8597d8377d8167d7f47d7d37d7b27d7917d7707d74f7,
        0xd72e7d70d7d6ed7d6cc7d6ac7d68b7d66b7d64b7d62b7d60b7d5eb7d5cb7d5ac,
        0x7d58c7d56d7d54e7d52e7d50f7d4f07d4d17d4b27d4937d4757d4567d4387d41,
        0x97d3fb7d3dd7d3bf7d3a17d3837d3657d3477d3297d30c7d2ee7d2d17d2b37d2,
        0x967d2797d25c7d23f7d2227d2057d1e97d1cc7d1af7d1937d1777d15a7d13e7d,
        0x1227d1067d0ea7d0ce7d0b27d0967d07b7d05f7d0447d0287d00d7cff27cfd67,
        0xcfbb7cfa07cf857cf6b7cf507cf357cf1a7cf007cee57cecb7ceb17ce967ce7c,
        0x7ce627ce487ce2e7ce147cdfb7cde17cdc77cdae7cd947cd7b7cd617cd487cd2,
        0xf7cd167ccfd7cce47cccb7ccb27cc997cc807cc687cc4f7cc377cc1e7cc067cb,
        0xed7cbd57cbbd7cba57cb8d7cb757cb5d7cb457cb2d7cb167cafe7cae77cacf7c,
        0xab87caa07ca897ca727ca5b7ca437ca2c7ca157c9fe7c9e87c9d17c9ba7c9a37,
        0xc98d7c9767c9607c94a7c9337c91d7c9077c8f17c8da7c8c47c8ae7c8997c883,
        0x7c86d7c8577c8427c82c7c8167c8017c7eb7c7d67c7c17c7ac7c7967c7817c76,
        0xc7c7577c7427c72d7c7187c7047c6ef7c6da7c6c67c6b17c69d7c6887c6747c6,
        0x607c64b7c6377c6237c60f7c5fb7c5e77c5d37c5bf7c5ab7c5977c5847c5707c,
        0x55c7c5497c5357c5227c50f7c4fb7c4e87c4d57c4c27c4af7c49b7c4887c4767,
        0xc4637c4507c43d7c42a7c4187c4057c3f27c3e07c3cd7c3bb7c3a97c3967c384,
        0x7c3727c3607c34d7c33b7c3297c3177c3067c2f47c2e27c2d07c2be7c2ad7c29,
        0xb7c28a7c2787c2677c2557c2447c2327c2217c2107c1ff7c1ee7c1dd7c1cc7c1,
        0xbb7c1aa7c1997c1887c1777c1667c1567c1457c1357c1247c1147c1037c0f37c,
        0x0e27c0d27c0c27c0b27c0a17c0917c0817c0717c0617c0517c0417c0327c0227,
        0xc0127c0027bff37bfe37bfd37bfc47bfb47bfa57bf967bf867bf777bf687bf59,
        0x7bf497bf3a7bf2b7bf1c7bf0d7befe7beef7bee17bed27bec37beb47bea67be9,
        0x77be887be7a7be6b7be5d7be4f7be407be327be247be157be077bdf97bdeb7bd,
        0xdd7bdcf7bdc17bdb37bda57bd977bd897bd7c7bd6e7bd607bd537bd457bd387b,
        0xd2a7bd1d7bd0f7bd027bcf47bce77bcda7bccd7bcbf7bcb27bca57bc987bc8b7,
        0xbc7e7bc717bc647bc587bc4b7bc3e7bc317bc257bc187bc0b7bbff7bbf27bbe6,
        0x7bbd97bbcd7bbc17bbb47bba87bb9c7bb907bb847bb777bb6b7bb5f7bb537bb4,
        0x77bb3c7bb307bb247bb187bb0c7bb017baf57bae97bade7bad27bac77babb7ba,
        0xb07baa47ba997ba8e7ba827ba777ba6c7ba617ba567ba4b7ba407ba357ba2a7b,
        0xa1f7ba147ba097b9fe7b9f37b9e97b9de7b9d37b9c97b9be7b9b47b9a97b99f7,
        0xb9947b98a7b9807b9757b96b7b9617b9577b94c7b9427b9387b92e7b9247b91a,
        0x7b9107b9077b8fd7b8f37b8e97b8df7b8d67b8cc7b8c27b8b97b8af7b8a67b89,
        0xc7b8937b88a7b8807b8777b86e7b8647b85b7b8527b8497b8407b8377b82e7b8,
        0x257b81c7b8137b80a7b8017b7f87b7f07b7e77b7de7b7d67b7cd7b7c57b7bc7b,
        0x7b47b7ab7b7a37b79a7b7927b78a7b7817b7797b7717b7697b7617b7597b7517,
        0xb7497b7417b7397b7317b7297b7217b7197b7127b70a7b7027b6fb7b6f37b6eb,
        0x7b6e47b6dc7b6d57b6ce7b6c67b6bf7b6b87b6b07b6a97b6a27b69b7b6947b68,
        0xd7b6867b67f7b6787b6717b66a7b6637b65c7b6557b64f7b6487b6417b63b7b6,
        0x347b62d7b6277b6207b61a7b6147b60d7b6077b6017b5fa7b5f47b5ee7b5e87b,
        0x5e27b5dc7b5d67b5d07b5ca7b5c47b5be7b5b87b5b27b5ac7b5a77b5a17b59b7,
        0xb5967b5907b58b7b5857b5807b57a7b5757b56f7b56a7b5657b5607b55a7b555,
        0x7b5507b54b7b5467b5417b53c7b5377b5327b52d7b5287b5237b51f7b51a7b51,
        0x57b5117b50c7b5077b5037b4fe7b4fa7b4f67b4f17b4ed7b4e97b4e47b4e07b4,
        0xdc7b4d87b4d47b4cf7b4cb7b4c77b4c37b4c07b4bc7b4b87b4b47b4b07b4ad7b,
        0x4a97b4a57b4a27b49e7b49a7b4977b4937b4907b48d7b4897b4867b4837b4807,
        0xb47c7b4797b4767b4737b4707b46d7b46a7b4677b4647b4617b45f7b45c7b459,
        0x7b4567b4547b4517b44f7b44c7b44a7b4477b4457b4427b4407b43e7b43c7b43,
        0x97b4377b4357b4337b4317b42f7b42d7b42b7b4297b4277b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40d7b40c7b40b7b40a7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83bff83bfa83bf083be183bce83bb683b9983b7783b5283b2783af883ac583a8,
        0xe83a5283a13839d0839898393f838f1838a08384c837f48379a8373d836de836,
        0x7c83617835b183548834dd83470834028339283321832ae83239831c48314d83,
        0x0d68305d82fe482f6a82eef82e7482df882d7c82cff82c8282c0582b8882b0a8,
        0x2a8c82a0f829918291382896828188279b8271e826a182624825a88252c824b0,
        0x82435823b98233f822c58224b821d282159820e08206981ff181f7a81f0481e8,
        0xe81e1981da481d3081cbc81c4981bd781b6581af481a8381a13819a381934818,
        0xc681858817eb8177e81712816a78163c815d281568814ff814968142f813c781,
        0x360812fa8129581230811cb8116781104810a18103f80fde80f7c80f1c80ebc8,
        0x0e5c80dfe80d9f80d4180ce480c8780c2b80bcf80b7480b1980abf80a6580a0c,
        0x809b38095b80903808ac80855807ff807a980754806ff806ab8065780603805b,
        0x08055e8050b804ba8046880418803c78037780328802d88028a8023b801ed801,
        0xa08015380106800ba8006e800227ffd77ff8d7ff427fef87feaf7fe657fe1c7f,
        0xdd47fd8c7fd447fcfd7fcb67fc6f7fc287fbe27fb9d7fb577fb127face7fa897,
        0xfa457fa027f9be7f97b7f9397f8f67f8b47f8737f8317f7f07f7af7f76f7f72e,
        0x7f6ee7f6af7f66f7f6307f5f27f5b37f5757f5377f4f97f4bc7f47f7f4427f40,
        0x67f3c97f38d7f3527f3167f2db7f2a07f2657f22b7f1f17f1b77f17d7f1447f1,
        0x0b7f0d27f0997f0617f0287eff17efb97ef817ef4a7ef137eedc7eea67ee6f7e,
        0xe397ee037edce7ed987ed637ed2e7ecf97ecc57ec917ec5c7ec287ebf57ebc17,
        0xeb8e7eb5b7eb287eaf57eac37ea917ea5e7ea2d7e9fb7e9c97e9987e9677e936,
        0x7e9057e8d57e8a47e8747e8447e8147e7e57e7b57e7867e7577e7287e6fa7e6c,
        0xb7e69d7e66e7e6407e6137e5e57e5b77e58a7e55d7e5307e5037e4d67e4aa7e4,
        0x7e7e4517e4257e3f97e3ce7e3a27e3777e34c7e3217e2f67e2cb7e2a07e2767e,
        0x24b7e2217e1f77e1cd7e1a47e17a7e1517e1277e0fe7e0d57e0ad7e0847e05b7,
        0xe0337e00b7dfe27dfba7df937df6b7df437df1c7def47decd7dea67de7f7de59,
        0x7de327de0b7dde57ddbf7dd997dd737dd4d7dd277dd017dcdc7dcb67dc917dc6,
        0xc7dc477dc227dbfd7dbd97dbb47db907db6b7db477db237daff7dadb7dab87da,
        0x947da717da4d7da2a7da077d9e47d9c17d99e7d97b7d9597d9367d9147d8f27d,
        0x8d07d8ae7d88c7d86a7d8487d8277d8057d7e47d7c27d7a17d7807d75f7d73e7,
        0xd71e7d6fd7d6dc7d6bc7d69b7d67b7d65b7d63b7d61b7d5fb7d5db7d5bc7d59c,
        0x7d57d7d55d7d53e7d51f7d5007d4e17d4c27d4a37d4847d4657d4477d4287d40,
        0xa7d3ec7d3ce7d3b07d3927d3747d3567d3387d31b7d2fd7d2e07d2c27d2a57d2,
        0x887d26b7d24e7d2317d2147d1f77d1da7d1be7d1a17d1857d1687d14c7d1307d,
        0x1147d0f87d0dc7d0c07d0a47d0897d06d7d0517d0367d01b7cfff7cfe47cfc97,
        0xcfae7cf937cf787cf5d7cf427cf287cf0d7cef37ced87cebe7cea47ce897ce6f,
        0x7ce557ce3b7ce217ce077cdee7cdd47cdba7cda17cd877cd6e7cd557cd3b7cd2,
        0x27cd097ccf07ccd77ccbe7cca57cc8d7cc747cc5b7cc437cc2a7cc127cbfa7cb,
        0xe17cbc97cbb17cb997cb817cb697cb517cb397cb227cb0a7caf27cadb7cac37c,
        0xaac7ca957ca7d7ca667ca4f7ca387ca217ca0a7c9f37c9dc7c9c67c9af7c9987,
        0xc9827c96b7c9557c93e7c9287c9127c8fc7c8e57c8cf7c8b97c8a37c88e7c878,
        0x7c8627c84c7c8377c8217c80c7c7f67c7e17c7cb7c7b67c7a17c78c7c7777c76,
        0x27c74d7c7387c7237c70e7c6f97c6e57c6d07c6bb7c6a77c6927c67e7c66a7c6,
        0x557c6417c62d7c6197c6057c5f17c5dd7c5c97c5b57c5a17c58e7c57a7c5667c,
        0x5537c53f7c52c7c5187c5057c4f27c4de7c4cb7c4b87c4a57c4927c47f7c46c7,
        0xc4597c4467c4347c4217c40e7c3fc7c3e97c3d77c3c47c3b27c39f7c38d7c37b,
        0x7c3697c3577c3447c3327c3207c30e7c2fd7c2eb7c2d97c2c77c2b67c2a47c29,
        0x27c2817c26f7c25e7c24c7c23b7c22a7c2197c2077c1f67c1e57c1d47c1c37c1,
        0xb27c1a17c1907c1807c16f7c15e7c14d7c13d7c12c7c11c7c10b7c0fb7c0eb7c,
        0x0da7c0ca7c0ba7c0a97c0997c0897c0797c0697c0597c0497c0397c02a7c01a7,
        0xc00a7bffa7bfeb7bfdb7bfcc7bfbc7bfad7bf9d7bf8e7bf7f7bf6f7bf607bf51,
        0x7bf427bf337bf247bf157bf067bef77bee87bed97beca7bebc7bead7be9e7be9,
        0x07be817be737be647be567be477be397be2b7be1d7be0e7be007bdf27bde47bd,
        0xd67bdc87bdba7bdac7bd9e7bd907bd837bd757bd677bd597bd4c7bd3e7bd317b,
        0xd237bd167bd087bcfb7bcee7bce07bcd37bcc67bcb97bcac7bc9f7bc927bc857,
        0xbc787bc6b7bc5e7bc517bc447bc387bc2b7bc1e7bc127bc057bbf97bbec7bbe0,
        0x7bbd37bbc77bbbb7bbae7bba27bb967bb8a7bb7e7bb717bb657bb597bb4d7bb4,
        0x17bb367bb2a7bb1e7bb127bb067bafb7baef7bae47bad87bacc7bac17bab57ba,
        0xaa7ba9f7ba937ba887ba7d7ba727ba667ba5b7ba507ba457ba3a7ba2f7ba247b,
        0xa197ba0e7ba047b9f97b9ee7b9e37b9d97b9ce7b9c37b9b97b9ae7b9a47b99a7,
        0xb98f7b9857b97a7b9707b9667b95c7b9527b9477b93d7b9337b9297b91f7b915,
        0x7b90b7b9027b8f87b8ee7b8e47b8db7b8d17b8c77b8be7b8b47b8ab7b8a17b89,
        0x87b88e7b8857b87c7b8727b8697b8607b8577b84d7b8447b83b7b8327b8297b8,
        0x207b8177b80e7b8067b7fd7b7f47b7eb7b7e37b7da7b7d17b7c97b7c07b7b87b,
        0x7af7b7a77b79e7b7967b78e7b7867b77d7b7757b76d7b7657b75d7b7557b74d7,
        0xb7457b73d7b7357b72d7b7257b71d7b7157b70e7b7067b6fe7b6f77b6ef7b6e8,
        0x7b6e07b6d97b6d17b6ca7b6c37b6bb7b6b47b6ad7b6a67b69e7b6977b6907b68,
        0x97b6827b67b7b6747b66d7b6667b6607b6597b6527b64b7b6457b63e7b6377b6,
        0x317b62a7b6247b61d7b6177b6107b60a7b6047b5fe7b5f77b5f17b5eb7b5e57b,
        0x5df7b5d97b5d37b5cd7b5c77b5c17b5bb7b5b57b5af7b5aa7b5a47b59e7b5997,
        0xb5937b58d7b5887b5827b57d7b5777b5727b56d7b5677b5627b55d7b5587b553,
        0x7b54d7b5487b5437b53e7b5397b5347b5307b52b7b5267b5217b51c7b5187b51,
        0x37b50e7b50a7b5057b5017b4fc7b4f87b4f37b4ef7b4eb7b4e67b4e27b4de7b4,
        0xda7b4d67b4d27b4cd7b4c97b4c57b4c27b4be7b4ba7b4b67b4b27b4ae7b4ab7b,
        0x4a77b4a37b4a07b49c7b4997b4957b4927b48e7b48b7b4887b4847b4817b47e7,
        0xb47b7b4787b4757b4717b46e7b46c7b4697b4667b4637b4607b45d7b45b7b458,
        0x7b4557b4537b4507b44d7b44b7b4487b4467b4447b4417b43f7b43d7b43b7b43,
        0x87b4367b4347b4327b4307b42e7b42c7b42a7b4287b4277b4257b4237b4217b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4117b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 239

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
        checkHeight grid (reachTick 205 239) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 239 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 239 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P239
