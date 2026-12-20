import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bf985be385bbf85b8d85b4d85b0085aa685a41859cf85952858cb8583,
        0xb857a28570085656855a6854f08543485373852ad851e4851188504984f7784e,
        0xa384dce84cf884c2084b4884a7084998848c0847e8847118463a845648449084,
        0x3bc842ea84219841498407b83fae83ee383e1983d5183c8b83bc683b0483a428,
        0x3983838c5838098374f83697835e08352b83478833c68331683268831bc83111,
        0x8306882fc082f1a82e7682dd382d3282c9282bf482b5882abd82a238298b828f,
        0x48285e827ca82738826a68261682588824fa8246e823e38235a822d18224a821,
        0xc48213f820bc8203981fb881f3781eb881e3a81dbd81d4181cc681c4c81bd381,
        0xb5b81ae381a6d819f881984819118189e8182d817bc8174c816dd8166f816028,
        0x15968152a814bf81455813ec813848131c812b58124f811e98118581121810bd,
        0x8105b80ff980f9880f3780ed780e7880e1980dbb80d5e80d0180ca580c4980be,
        0xe80b9480b3a80ae180a8980a31809d9809828092c808d6808818082c807d8807,
        0x8480731806de8068c8063a805e98059880548804f8804a98045a8040c803be80,
        0x37080323802d68028a8023f801f3801a88015e80114800ca80081800387fff07,
        0xffa77ff607ff187fed27fe8b7fe457fdff7fdba7fd757fd307fcec7fca87fc64,
        0x7fc217fbde7fb9b7fb597fb177fad57fa947fa537fa137f9d27f9927f9537f91,
        0x37f8d47f8967f8577f8197f7db7f79e7f7607f7237f6e77f6aa7f66e7f6327f5,
        0xf77f5bc7f5817f5467f50c7f4d17f4987f45e7f4247f3eb7f3b27f37a7f3427f,
        0x3097f2d27f29a7f2637f22b7f1f57f1be7f1887f1517f11b7f0e67f0b07f07b7,
        0xf0467f0117efdd7efa87ef747ef407ef0d7eed97eea67ee737ee407ee0e7eddb,
        0x7eda97ed777ed457ed147ece27ecb17ec807ec4f7ec1f7ebee7ebbe7eb8e7eb5,
        0xe7eb2f7eaff7ead07eaa17ea727ea437ea157e9e67e9b87e98a7e95c7e92f7e9,
        0x017e8d47e8a77e87a7e84d7e8217e7f47e7c87e79c7e7707e7447e7197e6ed7e,
        0x6c27e6977e66c7e6417e6167e5ec7e5c27e5977e56d7e5437e51a7e4f07e4c77,
        0xe49d7e4747e44b7e4237e3fa7e3d17e3a97e3817e3597e3317e3097e2e17e2ba,
        0x7e2927e26b7e2447e21d7e1f67e1cf7e1a97e1827e15c7e1367e1107e0ea7e0c,
        0x47e09e7e0797e0537e02e7e0097dfe47dfbf7df9a7df757df517df2c7df087de,
        0xe47dec07de9c7de787de547de317de0d7ddea7ddc77dda37dd807dd5e7dd3b7d,
        0xd187dcf67dcd37dcb17dc8f7dc6c7dc4a7dc297dc077dbe57dbc47dba27db817,
        0xdb607db3e7db1d7dafc7dadc7dabb7da9a7da7a7da597da397da197d9f97d9d9,
        0x7d9b97d9997d9797d95a7d93a7d91b7d8fb7d8dc7d8bd7d89e7d87f7d8607d84,
        0x27d8237d8047d7e67d7c87d7a97d78b7d76d7d74f7d7317d7137d6f67d6d87d6,
        0xba7d69d7d6807d6627d6457d6287d60b7d5ee7d5d17d5b57d5987d57b7d55f7d,
        0x5427d5267d50a7d4ee7d4d27d4b67d49a7d47e7d4627d4467d42b7d40f7d3f47,
        0xd3d97d3bd7d3a27d3877d36c7d3517d3367d31b7d3017d2e67d2cc7d2b17d297,
        0x7d27c7d2627d2487d22e7d2147d1fa7d1e07d1c67d1ad7d1937d1797d1607d14,
        0x77d12d7d1147d0fb7d0e27d0c97d0b07d0977d07e7d0657d04c7d0347d01b7d0,
        0x037cfea7cfd27cfba7cfa27cf897cf717cf597cf417cf2a7cf127cefa7cee27c,
        0xecb7ceb37ce9c7ce847ce6d7ce567ce3f7ce287ce117cdfa7cde37cdcc7cdb57,
        0xcd9e7cd887cd717cd5a7cd447cd2e7cd177cd017cceb7ccd47ccbe7cca87cc92,
        0x7cc7c7cc677cc517cc3b7cc257cc107cbfa7cbe57cbcf7cbba7cba57cb8f7cb7,
        0xa7cb657cb507cb3b7cb267cb117cafc7cae87cad37cabe7caaa7ca957ca817ca,
        0x6c7ca587ca447ca2f7ca1b7ca077c9f37c9df7c9cb7c9b77c9a37c98f7c97c7c,
        0x9687c9547c9417c92d7c91a7c9067c8f37c8e07c8cc7c8b97c8a67c8937c8807,
        0xc86d7c85a7c8477c8347c8217c80f7c7fc7c7e97c7d77c7c47c7b27c7a07c78d,
        0x7c77b7c7697c7567c7447c7327c7207c70e7c6fc7c6ea7c6d97c6c77c6b57c6a,
        0x37c6927c6807c66f7c65d7c64c7c63a7c6297c6187c6067c5f57c5e47c5d37c5,
        0xc27c5b17c5a07c58f7c57e7c56e7c55d7c54c7c53b7c52b7c51a7c50a7c4f97c,
        0x4e97c4d97c4c87c4b87c4a87c4987c4877c4777c4677c4577c4477c4387c4287,
        0xc4187c4087c3f87c3e97c3d97c3ca7c3ba7c3ab7c39b7c38c7c37c7c36d7c35e,
        0x7c34f7c3407c3307c3217c3127c3037c2f47c2e67c2d77c2c87c2b97c2aa7c29,
        0xc7c28d7c27f7c2707c2627c2537c2457c2367c2287c21a7c20b7c1fd7c1ef7c1,
        0xe17c1d37c1c57c1b77c1a97c19b7c18d7c1807c1727c1647c1567c1497c13b7c,
        0x12e7c1207c1137c1057c0f87c0eb7c0dd7c0d07c0c37c0b67c0a97c09c7c08e7,
        0xc0827c0757c0687c05b7c04e7c0417c0347c0287c01b7c00e7c0027bff57bfe9,
        0x7bfdc7bfd07bfc47bfb77bfab7bf9f7bf927bf867bf7a7bf6e7bf627bf567bf4,
        0xa7bf3e7bf327bf267bf1b7bf0f7bf037bef77beec7bee07bed47bec97bebd7be,
        0xb27bea77be9b7be907be857be797be6e7be637be587be4d7be427be377be2c7b,
        0xe217be167be0b7be007bdf57bdeb7bde07bdd57bdcb7bdc07bdb57bdab7bda07,
        0xbd967bd8c7bd817bd777bd6d7bd627bd587bd4e7bd447bd3a7bd307bd267bd1c,
        0x7bd127bd087bcfe7bcf47bceb7bce17bcd77bccd7bcc47bcba7bcb17bca77bc9,
        0xe7bc947bc8b7bc817bc787bc6f7bc667bc5c7bc537bc4a7bc417bc387bc2f7bc,
        0x267bc1d7bc147bc0b7bc027bbf97bbf17bbe87bbdf7bbd77bbce7bbc57bbbd7b,
        0xbb47bbac7bba47bb9b7bb937bb8b7bb827bb7a7bb727bb6a7bb627bb597bb517,
        0xbb497bb417bb397bb327bb2a7bb227bb1a7bb127bb0b7bb037bafb7baf47baec,
        0x7bae57badd7bad67bace7bac77bac07bab87bab17baaa7baa37ba9b7ba947ba8,
        0xd7ba867ba7f7ba787ba717ba6a7ba647ba5d7ba567ba4f7ba487ba427ba3b7ba,
        0x357ba2e7ba277ba217ba1b7ba147ba0e7ba077ba017b9fb7b9f57b9ee7b9e87b,
        0x9e27b9dc7b9d67b9d07b9ca7b9c47b9be7b9b87b9b37b9ad7b9a77b9a17b99c7,
        0xb9967b9907b98b7b9857b9807b97a7b9757b9707b96a7b9657b9607b95b7b955,
        0x7b9507b94b7b9467b9417b93c7b9377b9327b92d7b9287b9247b91f7b91a7b91,
        0x67b9117b90c7b9087b9037b8ff7b8fa7b8f67b8f17b8ed7b8e97b8e47b8e07b8,
        0xdc7b8d87b8d47b8d07b8cc7b8c87b8c47b8c07b8bc7b8b87b8b47b8b07b8ad7b,
        0x8a97b8a57b8a27b89e7b89b7b8977b8947b8907b88d7b8897b8867b8837b8807,
        0xb87c7b8797b8767b8737b8707b86d7b86a7b8677b8647b8617b85f7b85c7b859,
        0x7b8577b8547b8517b84f7b84c7b84a7b8477b8457b8437b8407b83e7b83c7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8267b8247b8227b8,
        0x217b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80d7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bfc85bee85bd185ba685b6d85b2685ad385a7385a08859908590e85883857e,
        0xe85750856aa855fe8554a85491853d38530f852488517d850b084fdf84f0c84e,
        0x3884d6284c8b84bb384adb84a038492b848538477b846a5845ce844f98442584,
        0x35284281841b0840e18401483f4883e7d83db583ced83c2883b6483aa2839e28,
        0x392383867837ac836f28363b83585834d18341e8336e832bf8321283166830bc,
        0x8301482f6d82ec882e2482d8282ce282c4382ba682b0a82a6f829d68293f828a,
        0x98281482781826ef8265e825cf82541824b4824288239e823158228d82207821,
        0x81820fd8207a81ff881f7781ef781e7981dfb81d7f81d0381c8881c0f81b9681,
        0xb1f81aa881a33819be8194a818d781865817f48178481715816a681639815cc8,
        0x1560814f58148a81421813b881350812e8812828121c811b781153810ef8108c,
        0x8102a80fc880f6780f0780ea780e4880dea80d8c80d2f80cd380c7780c1c80bc,
        0x180b6780b0e80ab580a5d80a05809ae8095780901808ab8085680802807ae807,
        0x5a80707806b58066380611805c08057080520804d08048180433803e48039780,
        0x349802fd802b08026480219801ce8018380139800ef800a58005c800147ffcb7,
        0xff847ff3c7fef57feae7fe687fe227fddc7fd977fd527fd0e7fcca7fc867fc42,
        0x7fbff7fbbc7fb7a7fb387faf67fab57fa747fa337f9f27f9b27f9727f9337f8f,
        0x47f8b57f8767f8387f7fa7f7bc7f77f7f7427f7057f6c97f68c7f6507f6157f5,
        0xd97f59e7f5637f5297f4ee7f4b47f47b7f4417f4087f3cf7f3967f35e7f3257f,
        0x2ed7f2b67f27e7f2477f2107f1d97f1a37f16c7f1367f1017f0cb7f0967f0617,
        0xf02c7eff77efc37ef8e7ef5a7ef277eef37eec07ee8c7ee5a7ee277edf47edc2,
        0x7ed907ed5e7ed2c7ecfb7ecca7ec997ec687ec377ec067ebd67eba67eb767eb4,
        0x67eb177eae87eab87ea897ea5b7ea2c7e9fe7e9cf7e9a17e9737e9467e9187e8,
        0xeb7e8be7e8907e8647e8377e80a7e7de7e7b27e7867e75a7e72e7e7037e6d77e,
        0x6ac7e6817e6567e62c7e6017e5d77e5ac7e5827e5587e52f7e5057e4db7e4b27,
        0xe4897e4607e4377e40e7e3e67e3bd7e3957e36d7e3457e31d7e2f57e2cd7e2a6,
        0x7e27f7e2577e2307e2097e1e37e1bc7e1957e16f7e1497e1237e0fd7e0d77e0b,
        0x17e08b7e0667e0407e01b7dff67dfd17dfac7df887df637df3e7df1a7def67de,
        0xd27deae7de8a7de667de427de1f7ddfb7ddd87ddb57dd927dd6f7dd4c7dd297d,
        0xd077dce47dcc27dca07dc7d7dc5b7dc3a7dc187dbf67dbd47dbb37db917db707,
        0xdb4f7db2e7db0d7daec7dacb7daab7da8a7da6a7da497da297da097d9e97d9c9,
        0x7d9a97d9897d9697d94a7d92a7d90b7d8ec7d8cd7d8ae7d88f7d8707d8517d83,
        0x27d8147d7f57d7d77d7b87d79a7d77c7d75e7d7407d7227d7047d6e77d6c97d6,
        0xac7d68e7d6717d6547d6377d61a7d5fd7d5e07d5c37d5a67d58a7d56d7d5517d,
        0x5347d5187d4fc7d4e07d4c47d4a87d48c7d4707d4547d4397d41d7d4027d3e67,
        0xd3cb7d3b07d3957d37a7d35f7d3447d3297d30e7d2f37d2d97d2be7d2a47d28a,
        0x7d26f7d2557d23b7d2217d2077d1ed7d1d37d1ba7d1a07d1867d16d7d1537d13,
        0xa7d1217d1077d0ee7d0d57d0bc7d0a37d08a7d0727d0597d0407d0287d00f7cf,
        0xf77cfde7cfc67cfae7cf967cf7d7cf657cf4d7cf367cf1e7cf067ceee7ced77c,
        0xebf7cea87ce907ce797ce627ce4a7ce337ce1c7ce057cdee7cdd77cdc07cdaa7,
        0xcd937cd7c7cd667cd4f7cd397cd227cd0c7ccf67cce07ccc97ccb37cc9d7cc87,
        0x7cc727cc5c7cc467cc307cc1b7cc057cbf07cbda7cbc57cbaf7cb9a7cb857cb7,
        0x07cb5b7cb467cb317cb1c7cb077caf27cadd7cac97cab47ca9f7ca8b7ca767ca,
        0x627ca4e7ca397ca257ca117c9fd7c9e97c9d57c9c17c9ad7c9997c9857c9727c,
        0x95e7c94a7c9377c9237c9107c8fd7c8e97c8d67c8c37c8b07c89c7c8897c8767,
        0xc8637c8507c83e7c82b7c8187c8057c7f37c7e07c7ce7c7bb7c7a97c7967c784,
        0x7c7727c7607c74d7c73b7c7297c7177c7057c6f37c6e17c6d07c6be7c6ac7c69,
        0xa7c6897c6777c6667c6547c6437c6327c6207c60f7c5fe7c5ed7c5dc7c5ca7c5,
        0xb97c5a97c5987c5877c5767c5657c5547c5447c5337c5237c5127c5027c4f17c,
        0x4e17c4d07c4c07c4b07c4a07c4907c47f7c46f7c45f7c44f7c43f7c4307c4207,
        0xc4107c4007c3f17c3e17c3d17c3c27c3b27c3a37c3937c3847c3757c3657c356,
        0x7c3477c3387c3297c31a7c30b7c2fc7c2ed7c2de7c2cf7c2c07c2b27c2a37c29,
        0x47c2867c2777c2697c25a7c24c7c23d7c22f7c2217c2137c2047c1f67c1e87c1,
        0xda7c1cc7c1be7c1b07c1a27c1947c1867c1797c16b7c15d7c1507c1427c1347c,
        0x1277c1197c10c7c0ff7c0f17c0e47c0d77c0c97c0bc7c0af7c0a27c0957c0887,
        0xc07b7c06e7c0617c0547c0487c03b7c02e7c0217c0157c0087bffc7bfef7bfe3,
        0x7bfd67bfca7bfbd7bfb17bfa57bf997bf8c7bf807bf747bf687bf5c7bf507bf4,
        0x47bf387bf2c7bf207bf157bf097befd7bef17bee67beda7becf7bec37beb87be,
        0xac7bea17be967be8a7be7f7be747be697be5d7be527be477be3c7be317be267b,
        0xe1b7be107be067bdfb7bdf07bde57bddb7bdd07bdc57bdbb7bdb07bda67bd9b7,
        0xbd917bd867bd7c7bd727bd687bd5d7bd537bd497bd3f7bd357bd2b7bd217bd17,
        0x7bd0d7bd037bcf97bcef7bce67bcdc7bcd27bcc97bcbf7bcb57bcac7bca27bc9,
        0x97bc8f7bc867bc7d7bc737bc6a7bc617bc587bc4f7bc457bc3c7bc337bc2a7bc,
        0x217bc187bc107bc077bbfe7bbf57bbec7bbe47bbdb7bbd27bbca7bbc17bbb97b,
        0xbb07bba87bb9f7bb977bb8f7bb867bb7e7bb767bb6e7bb667bb5e7bb557bb4d7,
        0xbb457bb3d7bb367bb2e7bb267bb1e7bb167bb0f7bb077baff7baf87baf07bae8,
        0x7bae17bad97bad27bacb7bac37babc7bab57baad7baa67ba9f7ba987ba917ba8,
        0xa7ba837ba7c7ba757ba6e7ba677ba607ba597ba537ba4c7ba457ba3e7ba387ba,
        0x317ba2b7ba247ba1e7ba177ba117ba0b7ba047b9fe7b9f87b9f27b9eb7b9e57b,
        0x9df7b9d97b9d37b9cd7b9c77b9c17b9bb7b9b57b9b07b9aa7b9a47b99f7b9997,
        0xb9937b98e7b9887b9837b97d7b9787b9727b96d7b9687b9627b95d7b9587b953,
        0x7b94e7b9497b9447b93f7b93a7b9357b9307b92b7b9267b9217b91d7b9187b91,
        0x37b90f7b90a7b9057b9017b8fc7b8f87b8f47b8ef7b8eb7b8e77b8e27b8de7b8,
        0xda7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8ba7b8b67b8b27b8af7b8ab7b,
        0x8a77b8a37b8a07b89c7b8997b8957b8927b88e7b88b7b8887b8847b8817b87e7,
        0xb87b7b8787b8757b8727b86f7b86c7b8697b8667b8637b8607b85d7b85b7b858,
        0x7b8557b8537b8507b84d7b84b7b8497b8467b8447b8417b83f7b83d7b83b7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b81a7b8187b8177b8157b8147b8137b8127b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 247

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
        checkHeight grid (reachTick 206 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P247
