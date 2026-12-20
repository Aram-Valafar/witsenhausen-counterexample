import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ff885fde85fb485f7a85f2f85ed785e6e85df885d7685ce685c4b85ba,
        0x685af885a4085980858b9857ec8571a856438556785488853a7852c2851dc850,
        0xf48500c84f2284e3984d4f84c6584b7d84a95849ae848c8847e3847008461e84,
        0x53d8445f84382842a7841ce840f78402283f4f83e7e83daf83ce283c1783b4d8,
        0x3a86839c1838ff8383e8377f836c2836078354e83497833e28332e8327d831cd,
        0x8311f8307382fc982f2082e7a82dd482d3182c8f82bef82b5182ab482a188297,
        0xe828e68284f827b982725826938260182572824e382456823ca8233f822b6822,
        0x2e821a7821218209d8201981f9781f1681e9681e1881d9a81d1d81ca281c2781,
        0xbae81b3581abe81a47819d28195d818e981877818058179481724816b4816468,
        0x15d98156c81500814958142b813c281359812f18128a81224811be81159810f5,
        0x810928102f80fcd80f6c80f0b80eab80e4c80ded80d8f80d3280cd580c7980c1,
        0xd80bc280b6880b0e80ab580a5c80a04809ad8095680900808aa8085480800807,
        0xab8075880705806b2806608060e805bd8056c8051c804cc8047d8042e803e080,
        0x39280344802f7802ab8025f80213801c88017d80133800e98009f800568000d7,
        0xffc57ff7d7ff357feee7fea77fe617fe1b7fdd57fd907fd4b7fd067fcc27fc7e,
        0x7fc3a7fbf77fbb47fb727fb307faee7faac7fa6b7fa2a7f9ea7f9a97f96a7f92,
        0xa7f8eb7f8ac7f86d7f82f7f7f17f7b37f7767f7387f6fc7f6bf7f6837f6477f6,
        0x0b7f5d07f5947f55a7f51f7f4e57f4ab7f4717f4377f3fe7f3c57f38c7f3547f,
        0x31b7f2e37f2ac7f2747f23d7f2067f1cf7f1987f1627f12c7f0f67f0c17f08b7,
        0xf0567f0217efec7efb87ef847ef507ef1c7eee87eeb57ee827ee4f7ee1c7edea,
        0x7edb77ed857ed537ed227ecf07ecbf7ec8e7ec5d7ec2c7ebfc7ebcb7eb9b7eb6,
        0xb7eb3c7eb0c7eadd7eaae7ea7f7ea507ea217e9f37e9c47e9967e9687e93b7e9,
        0x0d7e8e07e8b37e8867e8597e82c7e8007e7d37e7a77e77b7e74f7e7247e6f87e,
        0x6cd7e6a17e6767e64c7e6217e5f67e5cc7e5a27e5787e54e7e5247e4fa7e4d17,
        0xe4a77e47e7e4557e42c7e4037e3db7e3b27e38a7e3627e33a7e3127e2ea7e2c3,
        0x7e29b7e2747e24d7e2267e1ff7e1d87e1b17e18b7e1647e13e7e1187e0f27e0c,
        0xc7e0a67e0817e05b7e0367e0117dfec7dfc77dfa27df7d7df587df347df107de,
        0xeb7dec77dea37de7f7de5c7de387de147ddf17ddce7ddab7dd887dd657dd427d,
        0xd1f7dcfc7dcda7dcb87dc957dc737dc517dc2f7dc0d7dbec7dbca7dba97db877,
        0xdb667db457db247db037dae27dac17daa07da807da5f7da3f7da1f7d9ff7d9df,
        0x7d9bf7d99f7d97f7d95f7d9407d9207d9017d8e27d8c37d8a47d8857d8667d84,
        0x77d8287d80a7d7eb7d7cd7d7af7d7907d7727d7547d7367d7187d6fb7d6dd7d6,
        0xbf7d6a27d6857d6677d64a7d62d7d6107d5f37d5d67d5b97d59d7d5807d5637d,
        0x5477d52b7d50e7d4f27d4d67d4ba7d49e7d4827d4677d44b7d42f7d4147d3f87,
        0xd3dd7d3c27d3a67d38b7d3707d3557d33a7d3207d3057d2ea7d2d07d2b57d29b,
        0x7d2807d2667d24c7d2327d2187d1fe7d1e47d1ca7d1b17d1977d17d7d1647d14,
        0xa7d1317d1187d0fe7d0e57d0cc7d0b37d09a7d0827d0697d0507d0377d01f7d0,
        0x067cfee7cfd67cfbd7cfa57cf8d7cf757cf5d7cf457cf2d7cf157cefd7cee67c,
        0xece7ceb77ce9f7ce887ce707ce597ce427ce2b7ce147cdfd7cde67cdcf7cdb87,
        0xcda17cd8b7cd747cd5d7cd477cd307cd1a7cd047ccee7ccd77ccc17ccab7cc95,
        0x7cc7f7cc697cc547cc3e7cc287cc137cbfd7cbe77cbd27cbbd7cba77cb927cb7,
        0xd7cb687cb537cb3e7cb297cb147caff7caea7cad57cac17caac7ca987ca837ca,
        0x6f7ca5a7ca467ca327ca1d7ca097c9f57c9e17c9cd7c9b97c9a57c9927c97e7c,
        0x96a7c9567c9437c92f7c91c7c9087c8f57c8e27c8ce7c8bb7c8a87c8957c8827,
        0xc86f7c85c7c8497c8367c8237c8117c7fe7c7eb7c7d97c7c67c7b47c7a17c78f,
        0x7c77d7c76b7c7587c7467c7347c7227c7107c6fe7c6ec7c6da7c6c97c6b77c6a,
        0x57c6937c6827c6707c65f7c64d7c63c7c62b7c6197c6087c5f77c5e67c5d57c5,
        0xc47c5b37c5a27c5917c5807c56f7c55e7c54e7c53d7c52c7c51c7c50b7c4fb7c,
        0x4ea7c4da7c4ca7c4b97c4a97c4997c4897c4797c4697c4597c4497c4397c4297,
        0xc4197c40a7c3fa7c3ea7c3db7c3cb7c3bb7c3ac7c39c7c38d7c37e7c36e7c35f,
        0x7c3507c3417c3327c3237c3147c3057c2f67c2e77c2d87c2c97c2ba7c2ac7c29,
        0xd7c28e7c2807c2717c2637c2547c2467c2377c2297c21b7c20d7c1fe7c1f07c1,
        0xe27c1d47c1c67c1b87c1aa7c19c7c18e7c1817c1737c1657c1577c14a7c13c7c,
        0x12f7c1217c1147c1067c0f97c0ec7c0de7c0d17c0c47c0b77c0aa7c09c7c08f7,
        0xc0827c0757c0697c05c7c04f7c0427c0357c0297c01c7c00f7c0037bff67bfea,
        0x7bfdd7bfd17bfc47bfb87bfac7bf9f7bf937bf877bf7b7bf6f7bf637bf577bf4,
        0xb7bf3f7bf337bf277bf1b7bf0f7bf047bef87beec7bee17bed57beca7bebe7be,
        0xb37bea77be9c7be917be857be7a7be6f7be647be587be4d7be427be377be2c7b,
        0xe217be167be0c7be017bdf67bdeb7bde07bdd67bdcb7bdc17bdb67bdac7bda17,
        0xbd977bd8c7bd827bd787bd6d7bd637bd597bd4f7bd447bd3a7bd307bd267bd1c,
        0x7bd127bd087bcff7bcf57bceb7bce17bcd87bcce7bcc47bcbb7bcb17bca87bc9,
        0xe7bc957bc8b7bc827bc797bc6f7bc667bc5d7bc547bc4a7bc417bc387bc2f7bc,
        0x267bc1d7bc147bc0c7bc037bbfa7bbf17bbe87bbe07bbd77bbce7bbc67bbbd7b,
        0xbb57bbac7bba47bb9c7bb937bb8b7bb837bb7a7bb727bb6a7bb627bb5a7bb527,
        0xbb4a7bb427bb3a7bb327bb2a7bb227bb1a7bb137bb0b7bb037bafc7baf47baec,
        0x7bae57badd7bad67bacf7bac77bac07bab97bab17baaa7baa37ba9c7ba957ba8,
        0xd7ba867ba7f7ba787ba717ba6b7ba647ba5d7ba567ba4f7ba497ba427ba3b7ba,
        0x357ba2e7ba287ba217ba1b7ba147ba0e7ba087ba017b9fb7b9f57b9ef7b9e87b,
        0x9e27b9dc7b9d67b9d07b9ca7b9c47b9be7b9b97b9b37b9ad7b9a77b9a27b99c7,
        0xb9967b9917b98b7b9867b9807b97b7b9757b9707b96a7b9657b9607b95b7b956,
        0x7b9507b94b7b9467b9417b93c7b9377b9327b92d7b9297b9247b91f7b91a7b91,
        0x67b9117b90c7b9087b9037b8ff7b8fa7b8f67b8f17b8ed7b8e97b8e57b8e07b8,
        0xdc7b8d87b8d47b8d07b8cc7b8c87b8c47b8c07b8bc7b8b87b8b47b8b07b8ad7b,
        0x8a97b8a57b8a27b89e7b89b7b8977b8947b8907b88d7b8897b8867b8837b8807,
        0xb87c7b8797b8767b8737b8707b86d7b86a7b8677b8647b8627b85f7b85c7b859,
        0x7b8577b8547b8517b84f7b84c7b84a7b8477b8457b8437b8407b83e7b83c7b83,
        0xa7b8377b8357b8337b8317b82f7b82d7b82b7b8297b8287b8267b8247b8227b8,
        0x217b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80d7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ffc85feb85fc985f9785f5485f0385ea285e3385db785d2e85c9885bf885b4,
        0xf85a9b859df8591c8585285782856ae855d4854f785416853348524e85167850,
        0x7f84f9684ead84dc384cd984bf084b0884a208493a84854847708468e845ad84,
        0x4cd843f0843148423a841628408c83fb883ee683e1583d4783c7b83bb183ae98,
        0x3a238395f8389e837de8372083664835aa834f28343b83387832d58322483176,
        0x830c98301e82f7482ecd82e2782d8282ce082c3f82b9f82b0282a65829cb8293,
        0x28289a828048276f826dc8264a825b98252a8249c8240f82384822fa82271821,
        0xea82164820df8205b81fd881f5681ed681e5781dd981d5b81cdf81c6481bea81,
        0xb7181af981a8281a0c8199781923818b08183d817cc8175b816ec8167d8160f8,
        0x15a281536814cb81460813f68138d81325812bd81257811f18118c81127810c3,
        0x8106080ffe80f9c80f3b80edb80e7b80e1c80dbe80d6080d0380ca780c4b80be,
        0xf80b9580b3b80ae180a8880a30809d8809818092b808d48087f8082a807d5807,
        0x828072e806db8068980637805e58059480544804f4804a48045580407803b980,
        0x36b8031e802d18028580239801ed801a2801588010e800c48007a800317ffe97,
        0xffa17ff597ff117feca7fe847fe3e7fdf87fdb27fd6d7fd287fce47fca07fc5c,
        0x7fc197fbd67fb937fb517fb0f7facd7fa8c7fa4b7fa0a7f9c97f9897f94a7f90,
        0xa7f8cb7f88c7f84e7f8107f7d27f7947f7577f71a7f6dd7f6a17f6657f6297f5,
        0xed7f5b27f5777f53c7f5027f4c77f48e7f4547f41a7f3e17f3a87f3707f3377f,
        0x2ff7f2c77f2907f2587f2217f1ea7f1b47f17d7f1477f1117f0db7f0a67f0717,
        0xf03c7f0077efd27ef9e7ef6a7ef367ef027eecf7ee9b7ee687ee367ee037edd0,
        0x7ed9e7ed6c7ed3a7ed097ecd77eca67ec757ec447ec147ebe37ebb37eb837eb5,
        0x37eb247eaf47eac57ea967ea677ea387ea0a7e9dc7e9ad7e97f7e9527e9247e8,
        0xf77e8c97e89c7e86f7e8427e8167e7e97e7bd7e7917e7657e7397e70e7e6e27e,
        0x6b77e68c7e6617e6367e60c7e5e17e5b77e58d7e5637e5397e50f7e4e57e4bc7,
        0xe4937e46a7e4417e4187e3ef7e3c77e39e7e3767e34e7e3267e2fe7e2d67e2af,
        0x7e2877e2607e2397e2127e1eb7e1c47e19e7e1777e1517e12b7e1057e0df7e0b,
        0x97e0937e06e7e0497e0237dffe7dfd97dfb47df8f7df6b7df467df227defd7de,
        0xd97deb57de917de6d7de4a7de267de037dddf7ddbc7dd997dd767dd537dd307d,
        0xd0e7dceb7dcc97dca67dc847dc627dc407dc1e7dbfd7dbdb7dbb97db987db777,
        0xdb557db347db137daf27dad17dab17da907da707da4f7da2f7da0f7d9ef7d9cf,
        0x7d9af7d98f7d96f7d9507d9307d9117d8f27d8d27d8b37d8947d8757d8567d83,
        0x87d8197d7fb7d7dc7d7be7d7a07d7817d7637d7457d7277d70a7d6ec7d6ce7d6,
        0xb17d6937d6767d6597d63c7d61e7d6017d5e57d5c87d5ab7d58e7d5727d5557d,
        0x5397d51d7d5007d4e47d4c87d4ac7d4907d4747d4597d43d7d4227d4067d3eb7,
        0xd3cf7d3b47d3997d37e7d3637d3487d32d7d3127d2f87d2dd7d2c27d2a87d28e,
        0x7d2737d2597d23f7d2257d20b7d1f17d1d77d1bd7d1a47d18a7d1717d1577d13,
        0xe7d1247d10b7d0f27d0d97d0c07d0a77d08e7d0757d05c7d0447d02b7d0137cf,
        0xfa7cfe27cfc97cfb17cf997cf817cf697cf517cf397cf217cf097cef27ceda7c,
        0xec27ceab7ce937ce7c7ce657ce4d7ce367ce1f7ce087cdf17cdda7cdc37cdad7,
        0xcd967cd7f7cd697cd527cd3c7cd257cd0f7ccf97cce27cccc7ccb67cca07cc8a,
        0x7cc747cc5e7cc497cc337cc1d7cc087cbf27cbdd7cbc77cbb27cb9d7cb877cb7,
        0x27cb5d7cb487cb337cb1e7cb097caf47cae07cacb7cab67caa27ca8d7ca797ca,
        0x647ca507ca3c7ca287ca137c9ff7c9eb7c9d77c9c37c9af7c99b7c9887c9747c,
        0x9607c94d7c9397c9267c9127c8ff7c8eb7c8d87c8c57c8b27c89e7c88b7c8787,
        0xc8657c8537c8407c82d7c81a7c8077c7f57c7e27c7d07c7bd7c7ab7c7987c786,
        0x7c7747c7617c74f7c73d7c72b7c7197c7077c6f57c6e37c6d17c6c07c6ae7c69,
        0xc7c68b7c6797c6687c6567c6457c6337c6227c6117c6007c5ee7c5dd7c5cc7c5,
        0xbb7c5aa7c5997c5887c5787c5677c5567c5457c5357c5247c5147c5037c4f37c,
        0x4e27c4d27c4c27c4b17c4a17c4917c4817c4717c4617c4517c4417c4317c4217,
        0xc4117c4027c3f27c3e27c3d37c3c37c3b47c3a47c3957c3857c3767c3677c358,
        0x7c3487c3397c32a7c31b7c30c7c2fd7c2ee7c2df7c2d07c2c27c2b37c2a47c29,
        0x67c2877c2787c26a7c25b7c24d7c23f7c2307c2227c2147c2067c1f77c1e97c1,
        0xdb7c1cd7c1bf7c1b17c1a37c1957c1887c17a7c16c7c15e7c1517c1437c1357c,
        0x1287c11a7c10d7c1007c0f27c0e57c0d87c0ca7c0bd7c0b07c0a37c0967c0897,
        0xc07c7c06f7c0627c0557c0487c03c7c02f7c0227c0167c0097bffc7bff07bfe3,
        0x7bfd77bfcb7bfbe7bfb27bfa67bf997bf8d7bf817bf757bf697bf5d7bf517bf4,
        0x57bf397bf2d7bf217bf157bf0a7befe7bef27bee77bedb7becf7bec47beb87be,
        0xad7bea27be967be8b7be807be747be697be5e7be537be487be3d7be327be277b,
        0xe1c7be117be067bdfb7bdf17bde67bddb7bdd17bdc67bdbb7bdb17bda67bd9c7,
        0xbd917bd877bd7d7bd727bd687bd5e7bd547bd4a7bd3f7bd357bd2b7bd217bd17,
        0x7bd0d7bd047bcfa7bcf07bce67bcdc7bcd37bcc97bcbf7bcb67bcac7bca37bc9,
        0x97bc907bc877bc7d7bc747bc6b7bc617bc587bc4f7bc467bc3d7bc347bc2b7bc,
        0x227bc197bc107bc077bbfe7bbf67bbed7bbe47bbdb7bbd37bbca7bbc27bbb97b,
        0xbb17bba87bba07bb977bb8f7bb877bb7f7bb767bb6e7bb667bb5e7bb567bb4e7,
        0xbb467bb3e7bb367bb2e7bb267bb1e7bb177bb0f7bb077baff7baf87baf07bae9,
        0x7bae17bada7bad27bacb7bac47babc7bab57baae7baa67ba9f7ba987ba917ba8,
        0xa7ba837ba7c7ba757ba6e7ba677ba607ba5a7ba537ba4c7ba457ba3f7ba387ba,
        0x317ba2b7ba247ba1e7ba187ba117ba0b7ba047b9fe7b9f87b9f27b9ec7b9e57b,
        0x9df7b9d97b9d37b9cd7b9c77b9c17b9bb7b9b67b9b07b9aa7b9a47b99f7b9997,
        0xb9937b98e7b9887b9837b97d7b9787b9737b96d7b9687b9637b95d7b9587b953,
        0x7b94e7b9497b9447b93f7b93a7b9357b9307b92b7b9267b9217b91d7b9187b91,
        0x37b90f7b90a7b9067b9017b8fc7b8f87b8f47b8ef7b8eb7b8e77b8e27b8de7b8,
        0xda7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8ba7b8b67b8b27b8af7b8ab7b,
        0x8a77b8a47b8a07b89c7b8997b8957b8927b88f7b88b7b8887b8857b8817b87e7,
        0xb87b7b8787b8757b8727b86f7b86c7b8697b8667b8637b8607b85d7b85b7b858,
        0x7b8557b8537b8507b84d7b84b7b8497b8467b8447b8417b83f7b83d7b83b7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b81a7b8187b8177b8157b8147b8137b8127b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 248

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
        checkHeight grid (reachTick 206 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P248
