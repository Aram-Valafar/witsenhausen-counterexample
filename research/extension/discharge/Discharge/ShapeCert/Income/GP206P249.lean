import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863f6863d8863a7863638630d862a68622d861a58610e8606a85fb885ef,
        0xd85e3685d6685c8e85baf85ac9859df858f0857fc857078560f8551585419853,
        0x1d85221851258502984f2d84e3384d3a84c4284b4c84a5884965848758478684,
        0x69a845b0844c8843e2842ff8421f841408406483f8a83eb383dde83d0b83c3b8,
        0x3b6d83aa1839d8839118384c83789836c98360a8354e83494833dc8332683272,
        0x831c0831108306282fb682f0b82e6382dbc82d1782c7382bd282b3282a94829f,
        0x78295c828c28282a82794826ff8266b825d982548824b98242b8239f82313822,
        0x8a8220182179820f38206e81fea81f6881ee781e6681de781d6981cec81c7081,
        0xbf681b7c81b0381a8b81a158199f8192a818b681843817d181760816f0816818,
        0x1613815a581538814cc81461813f78138e81325812bd81256811f08118a81125,
        0x810c18105e80ffb80f9980f3880ed780e7780e1880db980d5b80cfe80ca180c4,
        0x580bea80b8f80b3580adb80a8280a29809d18097a80923808cd8087780822807,
        0xcd8077980726806d3806808062e805dc8058b8053b804eb8049b8044c803fd80,
        0x3af8036180314802c78027b8022f801e3801988014d80103800b980070800267,
        0xffde7ff967ff4e7ff067febf7fe787fe327fdec7fda77fd617fd1d7fcd87fc94,
        0x7fc507fc0d7fbca7fb877fb457fb037fac17fa7f7fa3e7f9fe7f9bd7f97d7f93,
        0xd7f8fe7f8bf7f8807f8427f8037f7c57f7887f74a7f70d7f6d17f6947f6587f6,
        0x1c7f5e17f5a57f56a7f5307f4f57f4bb7f4817f4477f40e7f3d57f39c7f3637f,
        0x32b7f2f27f2bb7f2837f24c7f2147f1de7f1a77f1707f13a7f1047f0cf7f0997,
        0xf0647f02f7effa7efc57ef917ef5d7ef297eef57eec27ee8f7ee5c7ee297edf6,
        0x7edc47ed917ed5f7ed2e7ecfc7eccb7ec9a7ec697ec387ec077ebd77eba77eb7,
        0x77eb477eb177eae87eab87ea897ea5a7ea2c7e9fd7e9cf7e9a17e9737e9457e9,
        0x177e8ea7e8bd7e8907e8637e8367e8097e7dd7e7b17e7857e7597e72d7e7017e,
        0x6d67e6ab7e6807e6557e62a7e5ff7e5d57e5aa7e5807e5567e52c7e5037e4d97,
        0xe4b07e4867e45d7e4347e40c7e3e37e3ba7e3927e36a7e3427e31a7e2f27e2ca,
        0x7e2a37e27b7e2547e22d7e2067e1df7e1b97e1927e16c7e1457e11f7e0f97e0d,
        0x37e0ad7e0887e0627e03d7e0187dff27dfcd7dfa87df847df5f7df3b7df167de,
        0xf27dece7deaa7de867de627de3e7de1b7ddf77ddd47ddb17dd8e7dd6b7dd487d,
        0xd257dd027dce07dcbd7dc9b7dc797dc577dc357dc137dbf17dbd07dbae7db8d7,
        0xdb6b7db4a7db297db087dae77dac67daa67da857da657da447da247da047d9e4,
        0x7d9c47d9a47d9847d9647d9457d9257d9067d8e77d8c87d8a87d8897d86b7d84,
        0xc7d82d7d80e7d7f07d7d27d7b37d7957d7777d7597d73b7d71d7d6ff7d6e17d6,
        0xc47d6a67d6897d66c7d64e7d6317d6147d5f77d5da7d5bd7d5a17d5847d5687d,
        0x54b7d52f7d5127d4f67d4da7d4be7d4a27d4867d46a7d44f7d4337d4187d3fc7,
        0xd3e17d3c57d3aa7d38f7d3747d3597d33e7d3237d3097d2ee7d2d37d2b97d29e,
        0x7d2847d26a7d24f7d2357d21b7d2017d1e77d1ce7d1b47d19a7d1817d1677d14,
        0xe7d1347d11b7d1027d0e97d0cf7d0b67d09d7d0857d06c7d0537d03a7d0227d0,
        0x097cff17cfd87cfc07cfa87cf907cf787cf607cf487cf307cf187cf007cee87c,
        0xed17ceb97cea27ce8a7ce737ce5c7ce457ce2d7ce167cdff7cde87cdd17cdbb7,
        0xcda47cd8d7cd767cd607cd497cd337cd1d7cd067ccf07ccda7ccc47ccae7cc98,
        0x7cc827cc6c7cc567cc407cc2a7cc157cbff7cbea7cbd47cbbf7cbaa7cb947cb7,
        0xf7cb6a7cb557cb407cb2b7cb167cb017caec7cad87cac37caae7ca9a7ca857ca,
        0x717ca5c7ca487ca347ca1f7ca0b7c9f77c9e37c9cf7c9bb7c9a77c9937c9807c,
        0x96c7c9587c9457c9317c91e7c90a7c8f77c8e47c8d07c8bd7c8aa7c8977c8847,
        0xc8717c85e7c84b7c8387c8257c8127c8007c7ed7c7db7c7c87c7b67c7a37c791,
        0x7c77e7c76c7c75a7c7487c7367c7247c7127c7007c6ee7c6dc7c6ca7c6b87c6a,
        0x77c6957c6837c6727c6607c64f7c63d7c62c7c61b7c60a7c5f87c5e77c5d67c5,
        0xc57c5b47c5a37c5927c5817c5717c5607c54f7c53e7c52e7c51d7c50d7c4fc7c,
        0x4ec7c4db7c4cb7c4bb7c4ab7c49a7c48a7c47a7c46a7c45a7c44a7c43a7c42a7,
        0xc41b7c40b7c3fb7c3eb7c3dc7c3cc7c3bd7c3ad7c39e7c38e7c37f7c3707c360,
        0x7c3517c3427c3337c3247c3157c3067c2f77c2e87c2d97c2ca7c2bb7c2ad7c29,
        0xe7c28f7c2817c2727c2647c2557c2477c2387c22a7c21c7c20e7c1ff7c1f17c1,
        0xe37c1d57c1c77c1b97c1ab7c19d7c18f7c1827c1747c1667c1587c14b7c13d7c,
        0x1307c1227c1157c1077c0fa7c0ec7c0df7c0d27c0c57c0b87c0aa7c09d7c0907,
        0xc0837c0767c0697c05c7c0507c0437c0367c0297c01d7c0107c0037bff77bfea,
        0x7bfde7bfd17bfc57bfb97bfac7bfa07bf947bf887bf7c7bf707bf637bf577bf4,
        0xb7bf407bf347bf287bf1c7bf107bf047bef97beed7bee17bed67beca7bebf7be,
        0xb37bea87be9d7be917be867be7b7be6f7be647be597be4e7be437be387be2d7b,
        0xe227be177be0c7be017bdf67bdec7bde17bdd67bdcc7bdc17bdb77bdac7bda27,
        0xbd977bd8d7bd827bd787bd6e7bd637bd597bd4f7bd457bd3b7bd317bd277bd1d,
        0x7bd137bd097bcff7bcf57bceb7bce27bcd87bcce7bcc57bcbb7bcb27bca87bc9,
        0xf7bc957bc8c7bc827bc797bc707bc667bc5d7bc547bc4b7bc427bc397bc307bc,
        0x277bc1e7bc157bc0c7bc037bbfa7bbf17bbe97bbe07bbd77bbcf7bbc67bbbe7b,
        0xbb57bbad7bba47bb9c7bb947bb8b7bb837bb7b7bb727bb6a7bb627bb5a7bb527,
        0xbb4a7bb427bb3a7bb327bb2a7bb227bb1b7bb137bb0b7bb047bafc7baf47baed,
        0x7bae57bade7bad67bacf7bac77bac07bab97bab17baaa7baa37ba9c7ba957ba8,
        0xe7ba877ba807ba797ba727ba6b7ba647ba5d7ba567ba507ba497ba427ba3c7ba,
        0x357ba2e7ba287ba217ba1b7ba147ba0e7ba087ba017b9fb7b9f57b9ef7b9e97b,
        0x9e27b9dc7b9d67b9d07b9ca7b9c47b9bf7b9b97b9b37b9ad7b9a77b9a27b99c7,
        0xb9967b9917b98b7b9867b9807b97b7b9757b9707b96b7b9657b9607b95b7b956,
        0x7b9517b94b7b9467b9417b93c7b9377b9327b92e7b9297b9247b91f7b91a7b91,
        0x67b9117b90c7b9087b9037b8ff7b8fa7b8f67b8f27b8ed7b8e97b8e57b8e07b8,
        0xdc7b8d87b8d47b8d07b8cc7b8c87b8c47b8c07b8bc7b8b87b8b47b8b17b8ad7b,
        0x8a97b8a57b8a27b89e7b89b7b8977b8947b8907b88d7b88a7b8867b8837b8807,
        0xb87d7b8797b8767b8737b8707b86d7b86a7b8677b8647b8627b85f7b85c7b859,
        0x7b8577b8547b8517b84f7b84c7b84a7b8477b8457b8437b8407b83e7b83c7b83,
        0xa7b8377b8357b8337b8317b82f7b82d7b82b7b8297b8287b8267b8247b8227b8,
        0x217b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80e7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863fb863e7863c08638586338862d986269861e886159860bb8601085f5a85e9,
        0x985dcd85cf985c1d85b3b85a538596685875857808568a85591854968539a852,
        0x9e851a2850a684faa84eaf84db584cbd84bc684ad1849de848ec847fd8470f84,
        0x6248453b84454843708428e841ae840d183ff683f1e83e4783d7483ca283bd38,
        0x3b0683a3c83974838ae837ea8372883669835ac834f18343883381832cc83219,
        0x83168830b98300b82f6082eb682e0f82d6982cc582c2282b8182ae282a45829a,
        0x98290f82876827df82749826b582622825908250082472823e582359822ce822,
        0x45821bd82136820b08202c81fa981f2781ea681e2681da881d2a81cae81c3381,
        0xbb881b3f81ac781a50819d981964818f08187d8180a8179981728816b88164a8,
        0x15dc8156e81502814978142c813c281359812f18128981223811bd81158810f3,
        0x8108f8102c80fca80f6880f0780ea780e4780de880d8a80d2c80ccf80c7380c1,
        0x780bbc80b6280b0880aae80a55809fd809a68094e808f8808a28084c807f8807,
        0xa38074f806fc806a98065780605805b48056380513804c38047380424803d680,
        0x3888033a802ed802a18025480209801bd8017280128800de800948004b800027,
        0xffba7ff727ff2a7fee37fe9c7fe557fe0f7fdc97fd847fd3f7fcfa7fcb67fc72,
        0x7fc2e7fbeb7fba87fb667fb237fae27faa07fa5f7fa1e7f9dd7f99d7f95d7f91,
        0xe7f8de7f89f7f8617f8227f7e47f7a77f7697f72c7f6ef7f6b27f6767f63a7f5,
        0xfe7f5c37f5887f54d7f5127f4d87f49e7f4647f42a7f3f17f3b87f37f7f3477f,
        0x30e7f2d67f29f7f2677f2307f1f97f1c27f18c7f1557f11f7f0e97f0b47f07e7,
        0xf0497f0147efe07efab7ef777ef437ef0f7eedc7eea87ee757ee427ee0f7eddd,
        0x7edab7ed787ed477ed157ece37ecb27ec817ec507ec1f7ebef7ebbf7eb8f7eb5,
        0xf7eb2f7eaff7ead07eaa17ea727ea437ea147e9e67e9b87e98a7e95c7e92e7e9,
        0x017e8d37e8a67e8797e84c7e8207e7f37e7c77e79b7e76f7e7437e7177e6ec7e,
        0x6c07e6957e66a7e63f7e6147e5ea7e5c07e5957e56b7e5417e5177e4ee7e4c47,
        0xe49b7e4727e4497e4207e3f77e3cf7e3a67e37e7e3567e32e7e3067e2de7e2b7,
        0x7e28f7e2687e2417e21a7e1f37e1cc7e1a57e17f7e1587e1327e10c7e0e67e0c,
        0x07e09b7e0757e04f7e02a7e0057dfe07dfbb7df967df717df4d7df287df047de,
        0xe07debc7de987de747de507de2c7de097dde67ddc27dd9f7dd7c7dd597dd367d,
        0xd147dcf17dccf7dcac7dc8a7dc687dc467dc247dc027dbe17dbbf7db9d7db7c7,
        0xdb5b7db3a7db197daf87dad77dab67da957da757da547da347da147d9f47d9d4,
        0x7d9b47d9947d9747d9557d9357d9167d8f67d8d77d8b87d8997d87a7d85b7d83,
        0xc7d81e7d7ff7d7e17d7c27d7a47d7867d7687d74a7d72c7d70e7d6f07d6d37d6,
        0xb57d6987d67a7d65d7d6407d6237d6067d5e97d5cc7d5af7d5927d5767d5597d,
        0x53d7d5217d5047d4e87d4cc7d4b07d4947d4787d45d7d4417d4257d40a7d3ee7,
        0xd3d37d3b87d39d7d3817d3667d34c7d3317d3167d2fb7d2e17d2c67d2ac7d291,
        0x7d2777d25d7d2427d2287d20e7d1f47d1da7d1c17d1a77d18d7d1747d15a7d14,
        0x17d1287d10e7d0f57d0dc7d0c37d0aa7d0917d0787d05f7d0477d02e7d0167cf,
        0xfd7cfe57cfcc7cfb47cf9c7cf847cf6c7cf547cf3c7cf247cf0c7cef47cedd7c,
        0xec57ceae7ce967ce7f7ce677ce507ce397ce227ce0b7cdf47cddd7cdc67cdaf7,
        0xcd987cd827cd6b7cd557cd3e7cd287cd117ccfb7cce57cccf7ccb97cca37cc8d,
        0x7cc777cc617cc4b7cc357cc207cc0a7cbf47cbdf7cbca7cbb47cb9f7cb8a7cb7,
        0x47cb5f7cb4a7cb357cb207cb0b7caf77cae27cacd7cab97caa47ca8f7ca7b7ca,
        0x667ca527ca3e7ca2a7ca157ca017c9ed7c9d97c9c57c9b17c99d7c98a7c9767c,
        0x9627c94f7c93b7c9277c9147c9017c8ed7c8da7c8c77c8b37c8a07c88d7c87a7,
        0xc8677c8547c8417c82f7c81c7c8097c7f67c7e47c7d17c7bf7c7ac7c79a7c788,
        0x7c7757c7637c7517c73f7c72d7c71b7c7097c6f77c6e57c6d37c6c17c6af7c69,
        0xe7c68c7c67b7c6697c6587c6467c6357c6237c6127c6017c5f07c5df7c5ce7c5,
        0xbd7c5ac7c59b7c58a7c5797c5687c5577c5477c5367c5257c5157c5047c4f47c,
        0x4e47c4d37c4c37c4b37c4a27c4927c4827c4727c4627c4527c4427c4327c4227,
        0xc4137c4037c3f37c3e47c3d47c3c47c3b57c3a57c3967c3877c3777c3687c359,
        0x7c34a7c33a7c32b7c31c7c30d7c2fe7c2ef7c2e07c2d27c2c37c2b47c2a57c29,
        0x77c2887c2797c26b7c25c7c24e7c2407c2317c2237c2157c2067c1f87c1ea7c1,
        0xdc7c1ce7c1c07c1b27c1a47c1967c1887c17b7c16d7c15f7c1527c1447c1367c,
        0x1297c11b7c10e7c1007c0f37c0e67c0d97c0cb7c0be7c0b17c0a47c0977c08a7,
        0xc07d7c0707c0637c0567c0497c03c7c0307c0237c0167c00a7bffd7bff17bfe4,
        0x7bfd87bfcb7bfbf7bfb37bfa67bf9a7bf8e7bf827bf767bf697bf5d7bf517bf4,
        0x57bf3a7bf2e7bf227bf167bf0a7beff7bef37bee77bedc7bed07bec57beb97be,
        0xae7bea27be977be8c7be807be757be6a7be5f7be537be487be3d7be327be277b,
        0xe1c7be127be077bdfc7bdf17bde67bddc7bdd17bdc67bdbc7bdb17bda77bd9c7,
        0xbd927bd887bd7d7bd737bd697bd5e7bd547bd4a7bd407bd367bd2c7bd227bd18,
        0x7bd0e7bd047bcfa7bcf07bce77bcdd7bcd37bcc97bcc07bcb67bcad7bca37bc9,
        0xa7bc907bc877bc7e7bc747bc6b7bc627bc597bc4f7bc467bc3d7bc347bc2b7bc,
        0x227bc197bc107bc077bbff7bbf67bbed7bbe47bbdc7bbd37bbca7bbc27bbb97b,
        0xbb17bba87bba07bb987bb8f7bb877bb7f7bb777bb6e7bb667bb5e7bb567bb4e7,
        0xbb467bb3e7bb367bb2e7bb267bb1f7bb177bb0f7bb077bb007baf87baf07bae9,
        0x7bae17bada7bad37bacb7bac47babc7bab57baae7baa77ba9f7ba987ba917ba8,
        0xa7ba837ba7c7ba757ba6e7ba677ba617ba5a7ba537ba4c7ba467ba3f7ba387ba,
        0x327ba2b7ba257ba1e7ba187ba117ba0b7ba057b9fe7b9f87b9f27b9ec7b9e67b,
        0x9df7b9d97b9d37b9cd7b9c77b9c27b9bc7b9b67b9b07b9aa7b9a47b99f7b9997,
        0xb9947b98e7b9887b9837b97d7b9787b9737b96d7b9687b9637b95d7b9587b953,
        0x7b94e7b9497b9447b93f7b93a7b9357b9307b92b7b9267b9227b91d7b9187b91,
        0x37b90f7b90a7b9067b9017b8fd7b8f87b8f47b8ef7b8eb7b8e77b8e27b8de7b8,
        0xda7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8ba7b8b67b8b27b8af7b8ab7b,
        0x8a77b8a47b8a07b89c7b8997b8957b8927b88f7b88b7b8887b8857b8817b87e7,
        0xb87b7b8787b8757b8727b86f7b86c7b8697b8667b8637b8607b85d7b85b7b858,
        0x7b8557b8537b8507b84e7b84b7b8497b8467b8447b8417b83f7b83d7b83b7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b81a7b8187b8177b8157b8147b8137b8127b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 249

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
        checkHeight grid (reachTick 206 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P249
