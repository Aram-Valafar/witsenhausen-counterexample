import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fe757f9757f0757e4757d4757c2757ab757927577575754757317570,
        0xa756e0756b375683756507561a755e2755a67556875527754e37549d75455754,
        0x0a753bd7536d7531b752c7752717521a751c07516475107750a87504774fe574,
        0xf8174f1c74eb574e4d74de474d7a74d0f74ca274c3474bc674b5774ae774a757,
        0x4a04749917491e748aa74836747c17474c746d674660745e974573744fb74484,
        0x7440c743957431d742a57422c741b47413c740c37404b73fd273f5a73ee273e6,
        0x973df173d7973d0173c8973c1273b9a73b2373aac73a35739bf73948738d2738,
        0x5c737e773772736fd7368873614735a07352c734b873445733d373360732ee73,
        0x27d7320b7319b7312a730ba7304a72fdb72f6c72efd72e8f72e2172db472d477,
        0x2cda72c6e72c0272b9772b2c72ac272a57729ee729847291b728b37284b727e3,
        0x7277c72715726af72649725e37257e72519724b572451723ed7238a72327722c,
        0x57226372201721a07213f720df7207f7201f71fc071f6171f0371ea571e4771d,
        0xea71d8d71d3171cd471c7971c1d71bc271b6871b0e71ab471a5a71a01719a871,
        0x950718f8718a071849717f27179b71745716ef7169a71645715f07159b715477,
        0x14f3714a07144c713fa713a77135571303712b27126071210711bf7116f7111f,
        0x710cf710807103170fe270f9470f4670ef870eab70e5e70e1170dc470d7870d2,
        0xc70ce170c9570c4a70bff70bb570b6b70b2170ad770a8e70a45709fc709b3709,
        0x6b70923708dc708947084d70806707bf7077970733706ed706a7706627061d70,
        0x5d8705947054f7050b704c77048470441703fd703bb7037870336702f4702b27,
        0x02707022f701ed701ac7016c7012b700eb700ab7006b7002c6ffec6ffad6ff6e,
        0x6ff306fef16feb36fe756fe376fdf96fdbc6fd7f6fd426fd056fcc96fc8c6fc5,
        0x06fc146fbd86fb9d6fb626fb266faeb6fab16fa766fa3c6fa026f9c86f98e6f9,
        0x556f91b6f8e26f8a96f8706f8386f7ff6f7c76f78f6f7576f71f6f6e86f6b16f,
        0x67a6f6436f60c6f5d56f59f6f5696f5326f4fd6f4c76f4916f45c6f4276f3f26,
        0xf3bd6f3886f3546f31f6f2eb6f2b76f2836f24f6f21c6f1e96f1b56f1826f14f,
        0x6f11d6f0ea6f0b86f0856f0536f0216eff06efbe6ef8c6ef5b6ef2a6eef96eec,
        0x86ee976ee676ee366ee066edd66eda66ed766ed466ed176ece76ecb86ec896ec,
        0x5a6ec2b6ebfc6ebce6eb9f6eb716eb436eb156eae76eab96ea8c6ea5e6ea316e,
        0xa046e9d76e9aa6e97d6e9506e9246e8f76e8cb6e89f6e8736e8476e81b6e7f06,
        0xe7c46e7996e76e6e7436e7186e6ed6e6c26e6976e66d6e6426e6186e5ee6e5c4,
        0x6e59a6e5706e5476e51d6e4f46e4cb6e4a16e4786e44f6e4276e3fe6e3d56e3a,
        0xd6e3846e35c6e3346e30c6e2e46e2bc6e2956e26d6e2466e21e6e1f76e1d06e1,
        0xa96e1826e15b6e1346e10e6e0e76e0c16e09b6e0756e04f6e0296e0036dfdd6d,
        0xfb76df926df6d6df476df226defd6ded86deb36de8e6de696de456de206ddfc6,
        0xddd86ddb36dd8f6dd6b6dd476dd246dd006dcdc6dcb96dc956dc726dc4f6dc2c,
        0x6dc096dbe66dbc36dba06db7e6db5b6db396db166daf46dad26dab06da8e6da6,
        0xc6da4a6da286da076d9e56d9c46d9a26d9816d9606d93f6d91e6d8fd6d8dc6d8,
        0xbb6d89b6d87a6d85a6d8396d8196d7f96d7d96d7b96d7996d7796d7596d7396d,
        0x71a6d6fa6d6db6d6bb6d69c6d67d6d65e6d63f6d6206d6016d5e26d5c46d5a56,
        0xd5866d5686d54a6d52b6d50d6d4ef6d4d16d4b36d4956d4776d45a6d43c6d41e,
        0x6d4016d3e46d3c66d3a96d38c6d36f6d3526d3356d3186d2fb6d2de6d2c26d2a,
        0x56d2896d26c6d2506d2346d2186d1fc6d1e06d1c46d1a86d18c6d1706d1556d1,
        0x396d11e6d1026d0e76d0cb6d0b06d0956d07a6d05f6d0446d0296d00f6cff46c,
        0xfd96cfbf6cfa46cf8a6cf6f6cf556cf3b6cf216cf076ceed6ced36ceb96ce9f6,
        0xce866ce6c6ce526ce396ce206ce066cded6cdd46cdba6cda16cd886cd6f6cd57,
        0x6cd3e6cd256cd0c6ccf46ccdb6ccc36ccaa6cc926cc7a6cc616cc496cc316cc1,
        0x96cc016cbe96cbd26cbba6cba26cb8a6cb736cb5b6cb446cb2d6cb156cafe6ca,
        0xe76cad06cab96caa26ca8b6ca746ca5d6ca476ca306ca196ca036c9ec6c9d66c,
        0x9c06c9a96c9936c97d6c9676c9516c93b6c9256c90f6c8f96c8e46c8ce6c8b86,
        0xc8a36c88d6c8786c8636c84d6c8386c8236c80e6c7f96c7e46c7cf6c7ba6c7a5,
        0x6c7906c77c6c7676c7526c73e6c7296c7156c7016c6ec6c6d86c6c46c6b06c69,
        0xc6c6886c6746c6606c64c6c6396c6256c6116c5fe6c5ea6c5d76c5c36c5b06c5,
        0x9d6c5896c5766c5636c5506c53d6c52a6c5176c5046c4f26c4df6c4cc6c4ba6c,
        0x4a76c4956c4826c4706c45e6c44b6c4396c4276c4156c4036c3f16c3df6c3cd6,
        0xc3bb6c3aa6c3986c3866c3756c3636c3526c3406c32f6c31d6c30c6c2fb6c2ea,
        0x6c2d96c2c86c2b76c2a66c2956c2846c2736c2636c2526c2416c2316c2206c21,
        0x06c1ff6c1ef6c1df6c1cf6c1be6c1ae6c19e6c18e6c17e6c16e6c15f6c14f6c1,
        0x3f6c12f6c1206c1106c1016c0f16c0e26c0d26c0c36c0b46c0a56c0956c0866c,
        0x0776c0686c0596c04a6c03c6c02d6c01e6c00f6c0016bff26bfe46bfd56bfc76,
        0xbfb86bfaa6bf9c6bf8e6bf806bf716bf636bf556bf476bf3a6bf2c6bf1e6bf10,
        0x6bf026bef56bee76beda6becc6bebf6beb16bea46be976be8a6be7c6be6f6be6,
        0x26be556be486be3b6be2f6be226be156be086bdfc6bdef6bde26bdd66bdca6bd,
        0xbd6bdb16bda46bd986bd8c6bd806bd746bd686bd5c6bd506bd446bd386bd2c6b,
        0xd216bd156bd096bcfe6bcf26bce76bcdb6bcd06bcc56bcb96bcae6bca36bc986,
        0xbc8d6bc826bc776bc6c6bc616bc566bc4b6bc416bc366bc2c6bc216bc166bc0c,
        0x6bc026bbf76bbed6bbe36bbd96bbce6bbc46bbba6bbb06bba66bb9c6bb936bb8,
        0x96bb7f6bb756bb6c6bb626bb596bb4f6bb466bb3c6bb336bb2a6bb206bb176bb,
        0x0e6bb056bafc6baf36baea6bae16bad86bad06bac76babe6bab66baad6baa56b,
        0xa9c6ba946ba8b6ba836ba7b6ba736ba6a6ba626ba5a6ba526ba4a6ba426ba3b6,
        0xba336ba2b6ba236ba1c6ba146ba0d6ba056b9fe6b9f66b9ef6b9e86b9e06b9d9,
        0x6b9d26b9cb6b9c46b9bd6b9b66b9af6b9a96b9a26b99b6b9946b98e6b9876b98,
        0x16b97a6b9746b96e6b9676b9616b95b6b9556b94f6b9496b9436b93d6b9376b9,
        0x316b92b6b9266b9206b91a6b9156b90f6b90a6b9046b8ff6b8fa6b8f56b8ef6b,
        0x8ea6b8e56b8e06b8db6b8d66b8d26b8cd6b8c86b8c36b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b8806b87c,
        0x6b8786b8746b8716b86d6b86a6b8666b8636b8606b85c6b8596b8566b8536b85,
        0x06b84d6b84a6b8476b8446b8416b83f6b83c6b8396b8376b8346b8326b8306b8,
        0x2d6b82b6b8296b8276b8246b8226b8206b81f6b81d6b81b6b8196b8176b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757ff757fc757f5757ea757dc757cb757b67579e7578375764757427571d756f,
        0x5756ca7569b7566a75635755fe755c4755877554775505754c0754797542f753,
        0xe37539575344752f17529c75245751ed7519275135750d7750777501674fb374,
        0xf4e74ee874e8174e1974daf74d4474cd874c6b74bfd74b8e74b1e74aae74a3c7,
        0x49ca74957748e474870747fb74786747117469b74625745ae74537744c074448,
        0x743d074358742e074268741f074178740ff740877400e73f9673f1e73ea573e2,
        0xd73db573d3d73cc573c4d73bd673b5f73ae773a70739fa739837390d73897738,
        0x21737ac73737736c27364e735d973566734f27347f7340c7339973327732b573,
        0x244731d373162730f2730827301272fa372f3472ec672e5872dea72d7d72d117,
        0x2ca472c3872bcd72b6172af772a8c72a22729b972950728e77287f72817727af,
        0x72748726e27267b72616725b07254b724e7724827241f723bb72358722f67229,
        0x472232721d07216f7210f720af7204f71fef71f9171f3271ed471e7671e1871d,
        0xbb71d5f71d0271ca771c4b71bf071b9571b3b71ae171a8771a2e719d57197c71,
        0x924718cc718757181d717c7717707171a716c47166f7161a715c5715717151d7,
        0x14c97147671423713d07137e7132c712da7128971238711e77119771147710f7,
        0x710a8710597100a70fbb70f6d70f1f70ed270e8470e3770deb70d9e70d5270d0,
        0x670cbb70c7070c2570bda70b9070b4670afc70ab270a6970a20709d87098f709,
        0x47708ff708b87087070829707e37079c7075670710706ca7068570640705fb70,
        0x5b6705717052d704e9704a6704627041f703dc703997035770315702d3702917,
        0x024f7020e701cd7018c7014b7010b700cb7008b7004b7000c6ffcd6ff8e6ff4f,
        0x6ff106fed26fe946fe566fe186fddb6fd9d6fd606fd236fce76fcaa6fc6e6fc3,
        0x26fbf66fbbb6fb7f6fb446fb096face6fa936fa596fa1f6f9e56f9ab6f9716f9,
        0x386f8ff6f8c56f88d6f8546f81b6f7e36f7ab6f7736f73b6f7046f6cc6f6956f,
        0x65e6f6276f5f06f5ba6f5846f54d6f5176f4e26f4ac6f4776f4416f40c6f3d76,
        0xf3a26f36e6f3396f3056f2d16f29d6f2696f2366f2026f1cf6f19c6f1696f136,
        0x6f1036f0d16f09f6f06c6f03a6f0086efd76efa56ef746ef436ef116eee06eeb,
        0x06ee7f6ee4e6ee1e6edee6edbe6ed8e6ed5e6ed2f6ecff6ecd06eca06ec716ec,
        0x436ec146ebe56ebb76eb886eb5a6eb2c6eafe6ead06eaa36ea756ea486ea1a6e,
        0x9ed6e9c06e9936e9676e93a6e90e6e8e16e8b56e8896e85d6e8316e8066e7da6,
        0xe7af6e7836e7586e72d6e7026e6d76e6ad6e6826e6586e62d6e6036e5d96e5af,
        0x6e5856e55c6e5326e5096e4df6e4b66e48d6e4646e43b6e4126e3ea6e3c16e39,
        0x96e3706e3486e3206e2f86e2d06e2a86e2816e2596e2326e20b6e1e36e1bc6e1,
        0x956e16f6e1486e1216e0fb6e0d46e0ae6e0886e0626e03c6e0166dff06dfca6d,
        0xfa56df7f6df5a6df356df0f6deea6dec56dea16de7c6de576de336de0e6ddea6,
        0xddc66dda16dd7d6dd596dd366dd126dcee6dccb6dca76dc846dc606dc3d6dc1a,
        0x6dbf76dbd46dbb26db8f6db6c6db4a6db276db056dae36dac16da9f6da7d6da5,
        0xb6da396da176d9f66d9d46d9b36d9926d9706d94f6d92e6d90d6d8ec6d8cc6d8,
        0xab6d88a6d86a6d8496d8296d8096d7e96d7c96d7a96d7896d7696d7496d7296d,
        0x70a6d6ea6d6cb6d6ac6d68c6d66d6d64e6d62f6d6106d5f26d5d36d5b46d5966,
        0xd5776d5596d53a6d51c6d4fe6d4e06d4c26d4a46d4866d4686d44b6d42d6d410,
        0x6d3f26d3d56d3b86d39a6d37d6d3606d3436d3266d30a6d2ed6d2d06d2b46d29,
        0x76d27b6d25e6d2426d2266d20a6d1ee6d1d26d1b66d19a6d17e6d1626d1476d1,
        0x2b6d1106d0f46d0d96d0be6d0a36d0886d06d6d0526d0376d01c6d0016cfe76c,
        0xfcc6cfb16cf976cf7d6cf626cf486cf2e6cf146cefa6cee06cec66ceac6ce926,
        0xce796ce5f6ce466ce2c6ce136cdf96cde06cdc76cdae6cd956cd7c6cd636cd4a,
        0x6cd316cd196cd006cce76cccf6ccb66cc9e6cc866cc6e6cc556cc3d6cc256cc0,
        0xd6cbf56cbdd6cbc66cbae6cb966cb7f6cb676cb506cb386cb216cb0a6caf36ca,
        0xdb6cac46caad6ca966ca7f6ca696ca526ca3b6ca256ca0e6c9f86c9e16c9cb6c,
        0x9b46c99e6c9886c9726c95c6c9466c9306c91a6c9046c8ee6c8d96c8c36c8ae6,
        0xc8986c8836c86d6c8586c8436c82d6c8186c8036c7ee6c7d96c7c46c7af6c79b,
        0x6c7866c7716c75d6c7486c7346c71f6c70b6c6f76c6e26c6ce6c6ba6c6a66c69,
        0x26c67e6c66a6c6566c6426c62f6c61b6c6076c5f46c5e06c5cd6c5ba6c5a66c5,
        0x936c5806c56d6c55a6c5476c5346c5216c50e6c4fb6c4e86c4d66c4c36c4b06c,
        0x49e6c48b6c4796c4676c4546c4426c4306c41e6c40c6c3fa6c3e86c3d66c3c46,
        0xc3b26c3a16c38f6c37d6c36c6c35a6c3496c3376c3266c3156c3046c2f26c2e1,
        0x6c2d06c2bf6c2ae6c29d6c28d6c27c6c26b6c25a6c24a6c2396c2296c2186c20,
        0x86c1f76c1e76c1d76c1c76c1b66c1a66c1966c1866c1766c1676c1576c1476c1,
        0x376c1286c1186c1086c0f96c0e96c0da6c0cb6c0bb6c0ac6c09d6c08e6c07f6c,
        0x0706c0616c0526c0436c0346c0256c0176c0086bffa6bfeb6bfdc6bfce6bfc06,
        0xbfb16bfa36bf956bf876bf786bf6a6bf5c6bf4e6bf406bf336bf256bf176bf09,
        0x6befc6beee6bee06bed36bec66beb86beab6be9d6be906be836be766be696be5,
        0xc6be4f6be426be356be286be1b6be0f6be026bdf56bde96bddc6bdd06bdc36bd,
        0xb76bdab6bd9e6bd926bd866bd7a6bd6e6bd626bd566bd4a6bd3e6bd326bd276b,
        0xd1b6bd0f6bd046bcf86bced6bce16bcd66bcca6bcbf6bcb46bca96bc9d6bc926,
        0xbc876bc7c6bc716bc676bc5c6bc516bc466bc3b6bc316bc266bc1c6bc116bc07,
        0x6bbfc6bbf26bbe86bbde6bbd36bbc96bbbf6bbb56bbab6bba16bb976bb8e6bb8,
        0x46bb7a6bb716bb676bb5d6bb546bb4a6bb416bb386bb2e6bb256bb1c6bb136bb,
        0x0a6bb016baf86baef6bae66badd6bad46bacb6bac36baba6bab16baa96baa06b,
        0xa986ba906ba876ba7f6ba776ba6f6ba666ba5e6ba566ba4e6ba466ba3f6ba376,
        0xba2f6ba276ba206ba186ba106ba096ba016b9fa6b9f36b9eb6b9e46b9dd6b9d6,
        0x6b9cf6b9c86b9c16b9ba6b9b36b9ac6b9a56b99e6b9986b9916b98b6b9846b97,
        0xe6b9776b9716b96a6b9646b95e6b9586b9526b94c6b9466b9406b93a6b9346b9,
        0x2e6b9286b9236b91d6b9186b9126b90d6b9076b9026b8fd6b8f76b8f26b8ed6b,
        0x8e86b8e36b8de6b8d96b8d46b8cf6b8ca6b8c66b8c16b8bc6b8b86b8b36b8af6,
        0xb8aa6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87e6b87a,
        0x6b8766b8736b86f6b86b6b8686b8656b8616b85e6b85b6b8576b8546b8516b84,
        0xe6b84b6b8486b8466b8436b8406b83d6b83b6b8386b8366b8336b8316b82e6b8,
        0x2c6b82a6b8286b8266b8236b8216b8206b81e6b81c6b81a6b8186b8176b8156b,
        0x8136b8126b8116b80f6b80e6b80d6b80b6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 182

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
        checkHeight grid (reachTick 142 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 142 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 142 182 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 142 182 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 182 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P182
