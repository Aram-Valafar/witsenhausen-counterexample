import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fd767f5767e7767d4767bb7679d767797675176723766f0766b87667,
        0xb7663a765f4765a97655a76507764b076454763f5763927632c762c276255761,
        0xe576172760fc760837600875f8a75f0a75e8875e0475d7e75cf675c6d75be275,
        0xb5575ac775a38759a77591675884757f17575d756c8756337559d75507754707,
        0x53d975341752aa752127517a750e27504a74fb274f1a74e8374deb74d5474cbd,
        0x74c2674b8f74af974a63749cd74938748a37480f7477b746e774654745c27453,
        0x07449e7440e7437d742ed7425e741d074142740b47402873f9c73f1073e8573d,
        0xfb73d7173ce873c6073bd873b5173acb73a45739c07393b738b873834737b273,
        0x730736af7362e735ae7352f734b073433733b573339732bc73241731c67314c7,
        0x30d37305a72fe172f6a72ef372e7c72e0672d9172d1d72ca972c3572bc272b50,
        0x72ade72a6d729fd7298d7291d728af72840727d372766726f97268d72621725b,
        0x77254c724e27247972410723a872340722d9722727220c721a672141720dc720,
        0x787201471fb071f4e71eeb71e8971e2871dc771d6771d0771ca771c4871be971,
        0xb8b71b2d71ad071a7371a17719bb7195f71904718a97184f717f57179b717427,
        0x16e97169171639715e27158b71534714de7148871432713dd7138871334712e0,
        0x7128c71239711e67119371141710ef7109d7104c70ffb70fab70f5b70f0b70eb,
        0xc70e6c70e1e70dcf70d8170d3370ce670c9970c4c70bff70bb370b6770b1c70a,
        0xd070a8570a3b709f0709a67095d70913708ca7088170839707f0707a87076070,
        0x719706d27068b70644705fe705b8705727052d704e8704a37045e7041a703d57,
        0x03917034e7030a702c77028470242701ff701bd7017b7013a700f8700b770076,
        0x700366fff56ffb56ff756ff356fef66feb76fe786fe396fdfa6fdbc6fd7e6fd4,
        0x06fd026fcc56fc886fc4b6fc0e6fbd16fb956fb596fb1d6fae16faa56fa6a6fa,
        0x2f6f9f46f9b96f97f6f9456f90b6f8d16f8976f85e6f8246f7eb6f7b26f77a6f,
        0x7416f7096f6d16f6996f6616f6296f5f26f5bb6f5846f54d6f5166f4e06f4aa6,
        0xf4746f43e6f4086f3d26f39d6f3686f3336f2fe6f2c96f2956f2606f22c6f1f8,
        0x6f1c46f1916f15d6f12a6f0f76f0c46f0916f05e6f02c6eff96efc76ef956ef6,
        0x36ef326ef006eecf6ee9d6ee6c6ee3b6ee0b6edda6eda96ed796ed496ed196ec,
        0xe96ecb96ec8a6ec5a6ec2b6ebfc6ebcd6eb9e6eb6f6eb416eb126eae46eab66e,
        0xa886ea5a6ea2c6e9ff6e9d16e9a46e9776e94a6e91d6e8f06e8c36e8976e86a6,
        0xe83e6e8126e7e66e7ba6e78f6e7636e7376e70c6e6e16e6b66e68b6e6606e635,
        0x6e60b6e5e06e5b66e58c6e5626e5386e50e6e4e46e4bb6e4916e4686e43f6e41,
        0x66e3ed6e3c46e39b6e3736e34a6e3226e2f96e2d16e2a96e2816e2596e2326e2,
        0x0a6e1e36e1bb6e1946e16d6e1466e11f6e0f86e0d26e0ab6e0846e05e6e0386e,
        0x0126dfec6dfc66dfa06df7a6df556df2f6df0a6dee46debf6de9a6de756de506,
        0xde2b6de076dde26ddbe6dd996dd756dd516dd2d6dd096dce56dcc16dc9e6dc7a,
        0x6dc576dc336dc106dbed6dbca6dba76db846db616db3e6db1c6daf96dad76dab,
        0x46da926da706da4e6da2c6da0a6d9e86d9c76d9a56d9846d9626d9416d9206d8,
        0xff6d8de6d8bd6d89c6d87b6d85b6d83a6d8196d7f96d7d96d7b96d7986d7786d,
        0x7586d7396d7196d6f96d6d96d6ba6d69a6d67b6d65c6d63d6d61e6d5ff6d5e06,
        0xd5c16d5a26d5836d5656d5466d5286d5096d4eb6d4cd6d4af6d4916d4736d455,
        0x6d4376d4196d3fc6d3de6d3c16d3a36d3866d3696d34c6d32f6d3126d2f56d2d,
        0x86d2bb6d29f6d2826d2656d2496d22d6d2106d1f46d1d86d1bc6d1a06d1846d1,
        0x686d14c6d1316d1156d0fa6d0de6d0c36d0a76d08c6d0716d0566d03b6d0206d,
        0x0056cfea6cfd06cfb56cf9a6cf806cf656cf4b6cf316cf166cefc6cee26cec86,
        0xceae6ce946ce7b6ce616ce476ce2e6ce146cdfb6cde16cdc86cdaf6cd966cd7c,
        0x6cd636cd4a6cd326cd196cd006cce76cccf6ccb66cc9e6cc856cc6d6cc556cc3,
        0xc6cc246cc0c6cbf46cbdc6cbc46cbac6cb956cb7d6cb656cb4e6cb366cb1f6cb,
        0x086caf06cad96cac26caab6ca946ca7d6ca666ca4f6ca386ca216ca0b6c9f46c,
        0x9de6c9c76c9b16c99b6c9846c96e6c9586c9426c92c6c9166c9006c8ea6c8d46,
        0xc8bf6c8a96c8936c87e6c8686c8536c83e6c8286c8136c7fe6c7e96c7d46c7bf,
        0x6c7aa6c7956c7806c76c6c7576c7426c72e6c7196c7056c6f16c6dc6c6c86c6b,
        0x46c6a06c68c6c6786c6646c6506c63c6c6286c6146c6016c5ed6c5da6c5c66c5,
        0xb36c59f6c58c6c5796c5666c5526c53f6c52c6c5196c5066c4f46c4e16c4ce6c,
        0x4bb6c4a96c4966c4846c4716c45f6c44d6c43a6c4286c4166c4046c3f26c3e06,
        0xc3ce6c3bc6c3aa6c3986c3876c3756c3636c3526c3406c32f6c31d6c30c6c2fb,
        0x6c2ea6c2d96c2c76c2b66c2a56c2946c2846c2736c2626c2516c2416c2306c21,
        0xf6c20f6c1ff6c1ee6c1de6c1ce6c1bd6c1ad6c19d6c18d6c17d6c16d6c15d6c1,
        0x4d6c13d6c12e6c11e6c10e6c0ff6c0ef6c0e06c0d06c0c16c0b26c0a36c0936c,
        0x0846c0756c0666c0576c0486c0396c02a6c01c6c00d6bffe6bff06bfe16bfd36,
        0xbfc46bfb66bfa76bf996bf8b6bf7d6bf6e6bf606bf526bf446bf366bf296bf1b,
        0x6bf0d6beff6bef26bee46bed66bec96bebb6beae6bea16be936be866be796be6,
        0xc6be5f6be526be456be386be2b6be1e6be116be046bdf86bdeb6bddf6bdd26bd,
        0xc66bdb96bdad6bda06bd946bd886bd7c6bd706bd646bd586bd4c6bd406bd346b,
        0xd286bd1c6bd116bd056bcf96bcee6bce26bcd76bccc6bcc06bcb56bcaa6bc9f6,
        0xbc936bc886bc7d6bc726bc676bc5d6bc526bc476bc3c6bc326bc276bc1c6bc12,
        0x6bc076bbfd6bbf36bbe86bbde6bbd46bbca6bbc06bbb66bbac6bba26bb986bb8,
        0xe6bb846bb7a6bb716bb676bb5d6bb546bb4a6bb416bb386bb2e6bb256bb1c6bb,
        0x126bb096bb006baf76baee6bae56badc6bad46bacb6bac26baba6bab16baa86b,
        0xaa06ba976ba8f6ba876ba7e6ba766ba6e6ba666ba5e6ba566ba4e6ba466ba3e6,
        0xba366ba2e6ba266ba1f6ba176ba0f6ba086ba006b9f96b9f26b9ea6b9e36b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
        0x36b97c6b9766b9706b9696b9636b95d6b9576b9516b94a6b9446b93f6b9396b9,
        0x336b92d6b9276b9226b91c6b9166b9116b90b6b9066b9016b8fb6b8f66b8f16b,
        0x8ec6b8e76b8e16b8dc6b8d86b8d36b8ce6b8c96b8c46b8c06b8bb6b8b66b8b26,
        0xb8ae6b8a96b8a56b8a16b89c6b8986b8946b8906b88c6b8886b8846b8806b87c,
        0x6b8796b8756b8716b86e6b86a6b8676b8636b8606b85d6b85a6b8566b8536b85,
        0x06b84d6b84a6b8476b8446b8426b83f6b83c6b83a6b8376b8356b8326b8306b8,
        0x2d6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767ff767f9767ee767dd767c7767ac7678b767657673a76709766d47669a7665,
        0xb76617765ce7658276531764db7648276425763c47635f762f77628c7621d761,
        0xab76137760bf7604575fc975f4a75ec975e4675dc175d3a75cb175c2775b9b75,
        0xb0e75a7f759ef7595e758cd7583a757a6757127567d755e875551754bb754247,
        0x538d752f57525e751c67512e7509674ffe74f6674ece74e3774d9f74d0874c71,
        0x74bda74b4374aad74a1774982748ed74858747c4747317469d7460b74578744e,
        0x774456743c574335742a67421774189740fb7406e73fe173f5573eca73e4073d,
        0xb673d2c73ca473c1c73b9473b0e73a8873a027397d738f973876737f37377173,
        0x6ef7366e735ee7356f734f073471733f473377732fa7327f73203731897310f7,
        0x30967301d72fa572f2e72eb772e4172dcc72d5772ce272c6f72bfc72b8972b17,
        0x72aa672a35729c572955728e672877728097279c7272f726c372657725ec7258,
        0x172517724ad72444723dc723747230c722a57223f721d9721737210e720aa720,
        0x4671fe271f7f71f1c71eba71e5971df771d9771d3671cd771c7771c1871bba71,
        0xb5c71afe71aa171a45719e87198d71931718d67187c71822717c87176f717167,
        0x16bd716657160d715b67155f71509714b37145d71407713b27135e7130a712b6,
        0x712627120f711bc7116a71118710c6710757102470fd370f8370f3370ee370e9,
        0x470e4570df670da870d5a70d0c70cbf70c7270c2570bd970b8d70b4170af670a,
        0xab70a6070a15709cb7098170938708ee708a57085d70814707cc707847073d70,
        0x6f5706ae7066870621705db70595705507050a704c5704807043c703f7703b37,
        0x03707032c702e9702a67026370221701de7019c7015a70119700d87009770056,
        0x700156ffd56ff956ff556ff166fed66fe976fe586fe196fddb6fd9d6fd5f6fd2,
        0x16fce36fca66fc696fc2c6fbef6fbb36fb776fb3b6faff6fac36fa886fa4d6fa,
        0x126f9d76f99c6f9626f9286f8ee6f8b46f87a6f8416f8086f7cf6f7966f75d6f,
        0x7256f6ed6f6b56f67d6f6456f60e6f5d66f59f6f5686f5326f4fb6f4c56f48f6,
        0xf4596f4236f3ed6f3b86f3826f34d6f3186f2e46f2af6f27b6f2466f2126f1de,
        0x6f1ab6f1776f1446f1106f0dd6f0aa6f0786f0456f0136efe06efae6ef7c6ef4,
        0xa6ef196eee76eeb66ee856ee546ee236edf26edc26ed916ed616ed316ed016ec,
        0xd16eca16ec726ec436ec136ebe46ebb56eb876eb586eb296eafb6eacd6ea9f6e,
        0xa716ea436ea156e9e86e9ba6e98d6e9606e9336e9066e8da6e8ad6e8816e8546,
        0xe8286e7fc6e7d06e7a46e7796e74d6e7226e6f76e6cb6e6a06e6766e64b6e620,
        0x6e5f66e5cb6e5a16e5776e54d6e5236e4f96e4d06e4a66e47d6e4536e42a6e40,
        0x16e3d86e3b06e3876e35e6e3366e30e6e2e56e2bd6e2956e26d6e2466e21e6e1,
        0xf66e1cf6e1a86e1816e1596e1326e10c6e0e56e0be6e0986e0716e04b6e0256d,
        0xfff6dfd96dfb36df8d6df676df426df1c6def76ded26dead6de886de636de3e6,
        0xde196ddf46ddd06ddab6dd876dd636dd3f6dd1b6dcf76dcd36dcaf6dc8c6dc68,
        0x6dc456dc216dbfe6dbdb6dbb86db956db726db506db2d6db0a6dae86dac66daa,
        0x36da816da5f6da3d6da1b6d9f96d9d86d9b66d9946d9736d9526d9306d90f6d8,
        0xee6d8cd6d8ac6d88c6d86b6d84a6d82a6d8096d7e96d7c96d7a86d7886d7686d,
        0x7486d7296d7096d6e96d6ca6d6aa6d68b6d66b6d64c6d62d6d60e6d5ef6d5d06,
        0xd5b16d5936d5746d5556d5376d5196d4fa6d4dc6d4be6d4a06d4826d4646d446,
        0x6d4286d40b6d3ed6d3d06d3b26d3956d3786d35a6d33d6d3206d3036d2e66d2c,
        0xa6d2ad6d2906d2746d2576d23b6d21e6d2026d1e66d1ca6d1ae6d1926d1766d1,
        0x5a6d13f6d1236d1076d0ec6d0d06d0b56d09a6d07f6d0636d0486d02d6d0126c,
        0xff86cfdd6cfc26cfa86cf8d6cf736cf586cf3e6cf246cf096ceef6ced56cebb6,
        0xcea16ce876ce6e6ce546ce3a6ce216ce076cdee6cdd56cdbb6cda26cd896cd70,
        0x6cd576cd3e6cd256cd0c6ccf46ccdb6ccc26ccaa6cc916cc796cc616cc486cc3,
        0x06cc186cc006cbe86cbd06cbb86cba16cb896cb716cb5a6cb426cb2b6cb136ca,
        0xfc6cae56cacd6cab66ca9f6ca886ca716ca5a6ca446ca2d6ca166ca006c9e96c,
        0x9d26c9bc6c9a66c98f6c9796c9636c94d6c9376c9216c90b6c8f56c8df6c8c96,
        0xc8b46c89e6c8896c8736c85e6c8486c8336c81e6c8096c7f36c7de6c7c96c7b4,
        0x6c7a06c78b6c7766c7616c74d6c7386c7246c70f6c6fb6c6e66c6d26c6be6c6a,
        0xa6c6966c6826c66e6c65a6c6466c6326c61e6c60b6c5f76c5e36c5d06c5bc6c5,
        0xa96c5966c5826c56f6c55c6c5496c5366c5236c5106c4fd6c4ea6c4d76c4c56c,
        0x4b26c49f6c48d6c47a6c4686c4566c4436c4316c41f6c40d6c3fb6c3e96c3d76,
        0xc3c56c3b36c3a16c38f6c37e6c36c6c35b6c3496c3386c3266c3156c3046c2f2,
        0x6c2e16c2d06c2bf6c2ae6c29d6c28c6c27b6c26a6c25a6c2496c2386c2286c21,
        0x76c2076c1f66c1e66c1d66c1c56c1b56c1a56c1956c1856c1756c1656c1556c1,
        0x456c1366c1266c1166c1076c0f76c0e86c0d86c0c96c0b96c0aa6c09b6c08c6c,
        0x07d6c06e6c05f6c0506c0416c0326c0236c0146c0066bff76bfe86bfda6bfcb6,
        0xbfbd6bfaf6bfa06bf926bf846bf766bf676bf596bf4b6bf3d6bf2f6bf226bf14,
        0x6bf066bef86beeb6bedd6bed06bec26beb56bea76be9a6be8d6be7f6be726be6,
        0x56be586be4b6be3e6be316be246be186be0b6bdfe6bdf16bde56bdd86bdcc6bd,
        0xbf6bdb36bda76bd9a6bd8e6bd826bd766bd6a6bd5e6bd526bd466bd3a6bd2e6b,
        0xd226bd176bd0b6bcff6bcf46bce86bcdd6bcd16bcc66bcbb6bcaf6bca46bc996,
        0xbc8e6bc836bc786bc6d6bc626bc576bc4c6bc426bc376bc2c6bc226bc176bc0d,
        0x6bc026bbf86bbed6bbe36bbd96bbcf6bbc56bbbb6bbb16bba76bb9d6bb936bb8,
        0x96bb7f6bb756bb6c6bb626bb596bb4f6bb466bb3c6bb336bb2a6bb206bb176bb,
        0x0e6bb056bafc6baf36baea6bae16bad86bacf6bac76babe6bab56baad6baa46b,
        0xa9c6ba936ba8b6ba826ba7a6ba726ba6a6ba626ba5a6ba526ba4a6ba426ba3a6,
        0xba326ba2a6ba236ba1b6ba136ba0c6ba046b9fd6b9f56b9ee6b9e76b9e06b9d8,
        0x6b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a16b99a6b9936b98d6b9866b98,
        0x06b9796b9736b96c6b9666b9606b95a6b9546b94d6b9476b9416b93c6b9366b9,
        0x306b92a6b9246b91f6b9196b9146b90e6b9096b9036b8fe6b8f96b8f36b8ee6b,
        0x8e96b8e46b8df6b8da6b8d56b8d06b8cb6b8c76b8c26b8bd6b8b96b8b46b8b06,
        0xb8ab6b8a76b8a36b89e6b89a6b8966b8926b88e6b88a6b8866b8826b87e6b87b,
        0x6b8776b8736b8706b86c6b8696b8656b8626b85e6b85b6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8406b83e6b83b6b8386b8366b8336b8316b82f6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8186b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80b6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 186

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
        checkHeight grid (reachTick 142 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 186 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 186 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 186 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 186 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 186 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 186 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P186
