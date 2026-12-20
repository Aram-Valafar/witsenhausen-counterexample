import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fc777ee777d8777b9777917776177729776e8776a077650775f87759,
        0x977533774c677452773d97735a772d57724b771bc771287709076ff476f5476e,
        0xb076e0976d5f76cb276c0276b5076a9c769e67692f76876767bb766ff7664376,
        0x585764c7764087634876288761c9761097604875f8875ec975e0975d4a75c8b7,
        0x5bcc75b0e75a5175994758d87581c75762756a8755ef755367547f753c875313,
        0x7525e751ab750f87504674f9574ee574e3774d8974cdc74c3174b8674adc74a3,
        0x47498c748e6748407479c746f974656745b57451574476743d77433a7429e742,
        0x0374169740d07403773fa073f0a73e7573de173d4d73cbb73c2a73b9973b0a73,
        0xa7b739ed73961738d57384a737c073736736ae73626735a07351a73495734117,
        0x338e7330b732897320873188731097308a7300d72f9072f1372e9872e1d72da3,
        0x72d2a72cb172c3972bc272b4c72ad672a61729ec72979729057289372821727b,
        0x072740726d072661725f27258472517724aa7243e723d272367722fd72293722,
        0x2a721c172159720f27208b7202471fbe71f5971ef471e9071e2c71dc971d6671,
        0xd0471ca271c4171be071b8071b2071ac171a6271a03719a671948718eb7188f7,
        0x1833717d77177c71721716c77166d71614715bb715627150a714b37145b71404,
        0x713ae7135871302712ad7125871204711b07115c71108710b6710637101170fb,
        0xf70f6d70f1c70ecc70e7b70e2b70ddc70d8c70d3d70cef70ca070c5270c0570b,
        0xb770b6a70b1e70ad270a8670a3a709ef709a4709597090e708c47087b7083170,
        0x7e87079f707577070e706c67067f70637705f0705a9705637051d704d7704917,
        0x044c70406703c27037d70339702f5702b17026d7022a701e7701a47016270120,
        0x700de7009c7005b700196ffd86ff986ff576ff176fed76fe976fe586fe196fdd,
        0x96fd9b6fd5c6fd1e6fce06fca26fc646fc276fbe96fbac6fb706fb336faf76fa,
        0xbb6fa7f6fa436fa086f9cc6f9916f9576f91c6f8e26f8a76f86d6f8346f7fa6f,
        0x7c16f7876f74e6f7166f6dd6f6a56f66c6f6346f5fc6f5c56f58d6f5566f51f6,
        0xf4e86f4b16f47b6f4456f40e6f3d86f3a36f36d6f3386f3026f2cd6f2986f264,
        0x6f22f6f1fb6f1c76f1936f15f6f12b6f0f86f0c46f0916f05e6f02b6eff86efc,
        0x66ef946ef616ef2f6eefe6eecc6ee9a6ee696ee386ee076edd66eda56ed746ed,
        0x446ed136ece36ecb36ec836ec546ec246ebf56ebc66eb966eb676eb396eb0a6e,
        0xadb6eaad6ea7f6ea516ea236e9f56e9c76e99a6e96c6e93f6e9126e8e56e8b86,
        0xe88b6e85f6e8326e8066e7da6e7ae6e7826e7566e72b6e6ff6e6d46e6a86e67d,
        0x6e6526e6276e5fd6e5d26e5a86e57d6e5536e5296e4ff6e4d56e4ab6e4826e45,
        0x86e42f6e4066e3dc6e3b36e38b6e3626e3396e3116e2e86e2c06e2986e2706e2,
        0x486e2206e1f86e1d16e1a96e1826e15a6e1336e10c6e0e56e0bf6e0986e0716e,
        0x04b6e0246dffe6dfd86dfb26df8c6df666df406df1b6def56ded06deab6de856,
        0xde606de3b6de176ddf26ddcd6dda96dd846dd606dd3b6dd176dcf36dccf6dcab,
        0x6dc886dc646dc406dc1d6dbfa6dbd66dbb36db906db6d6db4a6db286db056dae,
        0x26dac06da9d6da7b6da596da376da156d9f36d9d16d9af6d98e6d96c6d94b6d9,
        0x296d9086d8e76d8c66d8a56d8846d8636d8426d8226d8016d7e16d7c06d7a06d,
        0x7806d7606d7406d7206d7006d6e06d6c16d6a16d6826d6626d6436d6246d6056,
        0xd5e66d5c76d5a86d5896d56a6d54c6d52d6d50e6d4f06d4d26d4b46d4956d477,
        0x6d4596d43b6d41e6d4006d3e26d3c56d3a76d38a6d36c6d34f6d3326d3156d2f,
        0x86d2db6d2be6d2a16d2856d2686d24b6d22f6d2136d1f66d1da6d1be6d1a26d1,
        0x866d16a6d14e6d1326d1176d0fb6d0df6d0c46d0a96d08d6d0726d0576d03c6d,
        0x0216d0066cfeb6cfd06cfb56cf9b6cf806cf656cf4b6cf316cf166cefc6cee26,
        0xcec86ceae6ce946ce7a6ce606ce476ce2d6ce136cdfa6cde06cdc76cdae6cd94,
        0x6cd7b6cd626cd496cd306cd176ccfe6cce66cccd6ccb46cc9c6cc836cc6b6cc5,
        0x36cc3a6cc226cc0a6cbf26cbda6cbc26cbaa6cb926cb7a6cb636cb4b6cb346cb,
        0x1c6cb056caed6cad66cabf6caa86ca916ca7a6ca636ca4c6ca356ca1e6ca076c,
        0x9f16c9da6c9c46c9ad6c9976c9806c96a6c9546c93e6c9286c9126c8fc6c8e66,
        0xc8d06c8ba6c8a56c88f6c87a6c8646c84f6c8396c8246c80f6c7f96c7e46c7cf,
        0x6c7ba6c7a56c7906c77c6c7676c7526c73d6c7296c7146c7006c6eb6c6d76c6c,
        0x36c6af6c69a6c6866c6726c65e6c64a6c6366c6236c60f6c5fb6c5e86c5d46c5,
        0xc06c5ad6c59a6c5866c5736c5606c54d6c53a6c5266c5136c5016c4ee6c4db6c,
        0x4c86c4b56c4a36c4906c47e6c46b6c4596c4466c4346c4226c4106c3fe6c3eb6,
        0xc3d96c3c76c3b66c3a46c3926c3806c36f6c35d6c34b6c33a6c3286c3176c306,
        0x6c2f46c2e36c2d26c2c16c2b06c29f6c28e6c27d6c26c6c25b6c24b6c23a6c22,
        0x96c2196c2086c1f86c1e76c1d76c1c76c1b66c1a66c1966c1866c1766c1666c1,
        0x566c1466c1366c1276c1176c1076c0f86c0e86c0d96c0c96c0ba6c0ab6c09b6c,
        0x08c6c07d6c06e6c05f6c0506c0416c0326c0236c0146c0066bff76bfe86bfda6,
        0xbfcb6bfbd6bfaf6bfa06bf926bf846bf756bf676bf596bf4b6bf3d6bf2f6bf21,
        0x6bf146bf066bef86beea6bedd6becf6bec26beb46bea76be996be8c6be7f6be7,
        0x26be656be576be4a6be3d6be306be246be176be0a6bdfd6bdf16bde46bdd76bd,
        0xcb6bdbe6bdb26bda66bd996bd8d6bd816bd756bd696bd5d6bd516bd456bd396b,
        0xd2d6bd216bd156bd0a6bcfe6bcf26bce76bcdb6bcd06bcc56bcb96bcae6bca36,
        0xbc986bc8c6bc816bc766bc6b6bc606bc566bc4b6bc406bc356bc2b6bc206bc16,
        0x6bc0b6bc016bbf66bbec6bbe26bbd76bbcd6bbc36bbb96bbaf6bba56bb9b6bb9,
        0x16bb876bb7d6bb746bb6a6bb606bb576bb4d6bb446bb3a6bb316bb286bb1e6bb,
        0x156bb0c6bb036bafa6baf16bae86badf6bad66bacd6bac56babc6bab36baab6b,
        0xaa26ba9a6ba916ba896ba816ba786ba706ba686ba606ba586ba506ba486ba406,
        0xba386ba306ba286ba216ba196ba116ba0a6ba026b9fb6b9f36b9ec6b9e56b9de,
        0x6b9d66b9cf6b9c86b9c16b9ba6b9b36b9ac6b9a66b99f6b9986b9916b98b6b98,
        0x46b97e6b9776b9716b96b6b9646b95e6b9586b9526b94c6b9466b9406b93a6b9,
        0x346b92e6b9286b9236b91d6b9176b9126b90c6b9076b9016b8fc6b8f76b8f26b,
        0x8ec6b8e76b8e26b8dd6b8d86b8d36b8cf6b8ca6b8c56b8c06b8bc6b8b76b8b36,
        0xb8ae6b8aa6b8a56b8a16b89d6b8996b8946b8906b88c6b8886b8856b8816b87d,
        0x6b8796b8756b8726b86e6b86b6b8676b8646b8606b85d6b85a6b8576b8546b85,
        0x06b84d6b84a6b8486b8456b8426b83f6b83c6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fe777f5777e3777c8777a5777797774577708776c47767877623775c87756,
        0x6774fc7748c774167739977317772907720377172770dc7704276fa376f0176e,
        0x5c76db376d0876c5976ba976af676a417698a768d2768187675c766a0765e376,
        0x52576467763a7762e87622876168760a875fe875f2875e6875da975cea75c2b7,
        0x5b6d75aaf759f2759357587a757bf757047564b75592754da754237536d752b8,
        0x75204751517509e74fed74f3d74e8e74ddf74d3274c8674bdb74b3174a88749e,
        0x07493974893747ee7474a746a77460574565744c57442674388742ec74250741,
        0xb67411c7408373fec73f5573ebf73e2a73d9773d0473c7273be173b5173ac273,
        0xa34739a77391a7388f738047377b736f27366a735e37355d734d773453733cf7,
        0x334c732ca73249731c873148730ca7304b72fce72f5172ed572e5a72de072d66,
        0x72ced72c7572bfe72b8772b1172a9b72a26729b27293f728cc7285a727e97277,
        0x8727087269872629725bb7254d724e072474724087239d72332722c87225e721,
        0xf57218d72125720be7205771ff171f8b71f2671ec271e5e71dfa71d9771d3571,
        0xcd371c7171c1071bb071b5071af071a9171a32719d4719777191a718bd718617,
        0x1805717a97174f716f47169a71640715e77158f71536714de7148771430713d9,
        0x713837132d712d7712827122e711d97118671132710df7108c7103a70fe870f9,
        0x670f4570ef470ea370e5370e0370db470d6570d1670cc770c7970c2b70bde70b,
        0x9170b4470af870aab70a6070a14709c97097e70934708e97089f708567080d70,
        0x7c47077b70732706ea706a27065b70614705cd7058670540704fa704b47046e7,
        0x0429703e47039f7035b70317702d37028f7024c70209701c67018370141700ff,
        0x700bd7007b7003a6fff96ffb86ff776ff376fef76feb76fe776fe386fdf96fdb,
        0xa6fd7b6fd3d6fcff6fcc16fc836fc456fc086fbcb6fb8e6fb516fb156fad96fa,
        0x9d6fa616fa256f9ea6f9af6f9746f9396f8ff6f8c46f88a6f8506f8176f7dd6f,
        0x7a46f76b6f7326f6f96f6c16f6886f6506f6186f5e16f5a96f5726f53b6f5046,
        0xf4cd6f4966f4606f4296f3f36f3be6f3886f3526f31d6f2e86f2b36f27e6f249,
        0x6f2156f1e16f1ad6f1796f1456f1116f0de6f0ab6f0786f0456f0126efdf6efa,
        0xd6ef7a6ef486ef166eee56eeb36ee826ee506ee1f6edee6edbd6ed8d6ed5c6ed,
        0x2c6ecfb6eccb6ec9b6ec6c6ec3c6ec0c6ebdd6ebae6eb7f6eb506eb216eaf36e,
        0xac46ea966ea686ea3a6ea0c6e9de6e9b06e9836e9566e9296e8fb6e8cf6e8a26,
        0xe8756e8496e81c6e7f06e7c46e7986e76c6e7406e7156e6e96e6be6e6936e668,
        0x6e63d6e6126e5e76e5bd6e5926e5686e53e6e5146e4ea6e4c06e4976e46d6e44,
        0x46e41a6e3f16e3c86e39f6e3766e34d6e3256e2fc6e2d46e2ac6e2846e25c6e2,
        0x346e20c6e1e46e1bd6e1956e16e6e1476e1206e0f96e0d26e0ab6e0856e05e6e,
        0x0386e0116dfeb6dfc56df9f6df796df536df2e6df086dee36debd6de986de736,
        0xde4e6de296de046dddf6ddbb6dd966dd726dd4e6dd296dd056dce16dcbd6dc9a,
        0x6dc766dc526dc2f6dc0b6dbe86dbc56dba26db7f6db5c6db396db166daf46dad,
        0x16daaf6da8c6da6a6da486da266da046d9e26d9c06d99f6d97d6d95b6d93a6d9,
        0x196d8f86d8d66d8b56d8946d8746d8536d8326d8126d7f16d7d16d7b06d7906d,
        0x7706d7506d7306d7106d6f06d6d16d6b16d6916d6726d6536d6336d6146d5f56,
        0xd5d66d5b76d5986d5796d55b6d53c6d51e6d4ff6d4e16d4c36d4a46d4866d468,
        0x6d44a6d42d6d40f6d3f16d3d36d3b66d3986d37b6d35e6d3416d3236d3066d2e,
        0x96d2cd6d2b06d2936d2766d25a6d23d6d2216d2046d1e86d1cc6d1b06d1946d1,
        0x786d15c6d1406d1246d1096d0ed6d0d26d0b66d09b6d0806d0646d0496d02e6d,
        0x0136cff86cfdd6cfc36cfa86cf8d6cf736cf586cf3e6cf236cf096ceef6ced56,
        0xcebb6cea16ce876ce6d6ce536ce3a6ce206ce066cded6cdd46cdba6cda16cd88,
        0x6cd6f6cd566cd3d6cd246cd0b6ccf26ccd96ccc16cca86cc906cc776cc5f6cc4,
        0x66cc2e6cc166cbfe6cbe66cbce6cbb66cb9e6cb866cb6f6cb576cb3f6cb286cb,
        0x106caf96cae26caca6cab36ca9c6ca856ca6e6ca576ca406ca296ca136c9fc6c,
        0x9e56c9cf6c9b86c9a26c98c6c9756c95f6c9496c9336c91d6c9076c8f16c8db6,
        0xc8c56c8b06c89a6c8846c86f6c8596c8446c82f6c8196c8046c7ef6c7da6c7c5,
        0x6c7b06c79b6c7866c7716c75c6c7486c7336c71f6c70a6c6f66c6e16c6cd6c6b,
        0x96c6a46c6906c67c6c6686c6546c6406c62d6c6196c6056c5f16c5de6c5ca6c5,
        0xb76c5a36c5906c57d6c5696c5566c5436c5306c51d6c50a6c4f76c4e46c4d16c,
        0x4bf6c4ac6c4996c4876c4746c4626c4506c43d6c42b6c4196c4076c3f46c3e26,
        0xc3d06c3bf6c3ad6c39b6c3896c3776c3666c3546c3436c3316c3206c30e6c2fd,
        0x6c2ec6c2db6c2c96c2b86c2a76c2966c2856c2746c2646c2536c2426c2326c22,
        0x16c2106c2006c1f06c1df6c1cf6c1bf6c1ae6c19e6c18e6c17e6c16e6c15e6c1,
        0x4e6c13e6c12f6c11f6c10f6c1006c0f06c0e16c0d16c0c26c0b26c0a36c0946c,
        0x0856c0766c0666c0576c0486c03a6c02b6c01c6c00d6bffe6bff06bfe16bfd36,
        0xbfc46bfb66bfa76bf996bf8b6bf7d6bf6e6bf606bf526bf446bf366bf286bf1a,
        0x6bf0d6beff6bef16bee46bed66bec86bebb6bead6bea06be936be866be786be6,
        0xb6be5e6be516be446be376be2a6be1d6be106be046bdf76bdea6bdde6bdd16bd,
        0xc56bdb86bdac6bd9f6bd936bd876bd7b6bd6f6bd636bd576bd4b6bd3f6bd336b,
        0xd276bd1b6bd0f6bd046bcf86bced6bce16bcd66bcca6bcbf6bcb46bca86bc9d6,
        0xbc926bc876bc7c6bc716bc666bc5b6bc506bc456bc3b6bc306bc256bc1b6bc10,
        0x6bc066bbfb6bbf16bbe76bbdc6bbd26bbc86bbbe6bbb46bbaa6bba06bb966bb8,
        0xc6bb826bb796bb6f6bb656bb5c6bb526bb496bb3f6bb366bb2c6bb236bb1a6bb,
        0x116bb086bafe6baf56baec6bae36badb6bad26bac96bac06bab86baaf6baa66b,
        0xa9e6ba956ba8d6ba856ba7c6ba746ba6c6ba646ba5c6ba546ba4c6ba446ba3c6,
        0xba346ba2c6ba246ba1d6ba156ba0e6ba066b9ff6b9f76b9f06b9e86b9e16b9da,
        0x6b9d36b9cc6b9c56b9be6b9b76b9b06b9a96b9a26b99b6b9956b98e6b9876b98,
        0x16b97a6b9746b96e6b9676b9616b95b6b9556b94f6b9496b9436b93d6b9376b9,
        0x316b92b6b9256b9206b91a6b9146b90f6b90a6b9046b8ff6b8f96b8f46b8ef6b,
        0x8ea6b8e56b8e06b8db6b8d66b8d16b8cc6b8c76b8c36b8be6b8b96b8b56b8b06,
        0xb8ac6b8a86b8a36b89f6b89b6b8976b8926b88e6b88a6b8866b8836b87f6b87b,
        0x6b8776b8746b8706b86c6b8696b8656b8626b85f6b85b6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8186b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 190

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
        checkHeight grid (reachTick 142 190) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 142 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 190 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 190 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 190 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 190 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 190 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 190 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P190
