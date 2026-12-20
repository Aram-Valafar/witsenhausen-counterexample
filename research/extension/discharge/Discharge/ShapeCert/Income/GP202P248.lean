import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ff285fc785f8085f1d85ea185e0f85d6385ca585bd385af0859fd858f,
        0xf857f5856e1855c5854a38537b852508512284ff184ec084d8f84c5e84b2c849,
        0xfd848d0847a48467b845548443184310841f3840d983fc283eae83d9e83c9283,
        0xb8883a838398083881837868368e83599834a8833b9832cf831e683102830208,
        0x2f4182e6582d8c82cb682be382b1282a4482979828b0827ea8272682665825a6,
        0x824e98242e82376822c08220c8215a820ab81ffd81f5181ea881e0081d5a81cb,
        0x581c1381b7281ad381a368199a8190081868817d18173c816a88161681585814,
        0xf581467813db8134f812c58123c811b58112f810aa8102680fa480f2280ea280,
        0xe2380da580d2880cad80c3280bb880b4080ac880a52809dc80967808f4808818,
        0x080f8079e8072e806bf80651805e4805778050b804a180436803cd80365802fd,
        0x8029680230801ca80166801028009e8003c7ffda7ff797ff187feb97fe597fdf,
        0xb7fd9d7fd407fce37fc877fc2c7fbd17fb777fb1d7fac47fa6c7fa147f9bd7f9,
        0x667f9107f8ba7f8657f8117f7bc7f7697f7167f6c37f6717f6207f5cf7f57e7f,
        0x52e7f4df7f48f7f4417f3f27f3a57f3577f30b7f2be7f2727f2277f1db7f1917,
        0xf1467f0fc7f0b37f06a7f0217efd97ef917ef4a7ef027eebc7ee757ee2f7edea,
        0x7eda47ed607ed1b7ecd77ec937ec507ec0c7ebca7eb877eb457eb037eac27ea8,
        0x17ea407e9ff7e9bf7e97f7e9407e9017e8c27e8837e8457e8077e7c97e78c7e7,
        0x4e7e7127e6d57e6997e65d7e6217e5e67e5aa7e5707e5357e4fb7e4c17e4877e,
        0x44d7e4147e3db7e3a27e3697e3317e2f97e2c17e28a7e2537e21c7e1e57e1ae7,
        0xe1787e1427e10c7e0d67e0a17e06c7e0377e0027dfcd7df997df657df317defe,
        0x7deca7de977de647de317ddff7ddcc7dd9a7dd687dd367dd057dcd37dca27dc7,
        0x17dc417dc107dbe07dbaf7db7f7db507db207daf17dac17da927da637da357da,
        0x067d9d87d9aa7d97c7d94e7d9207d8f37d8c57d8987d86b7d83f7d8127d7e67d,
        0x7b97d78d7d7617d7357d70a7d6de7d6b37d6887d65d7d6327d6087d5dd7d5b37,
        0xd5887d55e7d5357d50b7d4e17d4b87d48e7d4657d43c7d4137d3eb7d3c27d39a,
        0x7d3717d3497d3217d2f97d2d27d2aa7d2837d25b7d2347d20d7d1e67d1bf7d19,
        0x97d1727d14c7d1267d1007d0da7d0b47d08e7d0687d0437d01e7cff87cfd37cf,
        0xae7cf8a7cf657cf407cf1c7cef77ced37ceaf7ce8b7ce677ce437ce207cdfc7c,
        0xdd97cdb57cd927cd6f7cd4c7cd297cd077cce47ccc27cc9f7cc7d7cc5b7cc397,
        0xcc177cbf57cbd37cbb27cb907cb6f7cb4d7cb2c7cb0b7caea7cac97caa87ca88,
        0x7ca677ca477ca267ca067c9e67c9c67c9a67c9867c9667c9467c9277c9077c8e,
        0x87c8c97c8a97c88a7c86b7c84c7c82e7c80f7c7f07c7d27c7b37c7957c7777c7,
        0x597c73b7c71d7c6ff7c6e17c6c37c6a67c6887c66b7c64d7c6307c6137c5f67c,
        0x5d97c5bc7c59f7c5827c5667c5497c52d7c5107c4f47c4d87c4bb7c49f7c4837,
        0xc4677c44c7c4307c4147c3f97c3dd7c3c27c3a67c38b7c3707c3557c33a7c31f,
        0x7c3047c2e97c2cf7c2b47c29a7c27f7c2657c24a7c2307c2167c1fc7c1e27c1c,
        0x87c1ae7c1947c17b7c1617c1477c12e7c1147c0fb7c0e27c0c97c0b07c0977c0,
        0x7e7c0657c04c7c0337c01a7c0027bfe97bfd17bfb87bfa07bf887bf6f7bf577b,
        0xf3f7bf277bf0f7bef77bee07bec87beb07be997be817be6a7be527be3b7be247,
        0xbe0d7bdf57bdde7bdc77bdb07bd9a7bd837bd6c7bd557bd3f7bd287bd127bcfb,
        0x7bce57bccf7bcb87bca27bc8c7bc767bc607bc4a7bc347bc1e7bc097bbf37bbd,
        0xd7bbc87bbb27bb9d7bb887bb727bb5d7bb487bb337bb1e7bb097baf47badf7ba,
        0xca7bab57baa07ba8c7ba777ba637ba4e7ba3a7ba257ba117b9fd7b9e97b9d47b,
        0x9c07b9ac7b9987b9847b9717b95d7b9497b9357b9227b90e7b8fb7b8e77b8d47,
        0xb8c07b8ad7b89a7b8877b8737b8607b84d7b83a7b8277b8157b8027b7ef7b7dc,
        0x7b7ca7b7b77b7a47b7927b77f7b76d7b75b7b7487b7367b7247b7127b7007b6e,
        0xe7b6dc7b6ca7b6b87b6a67b6947b6837b6717b65f7b64e7b63c7b62b7b6197b6,
        0x087b5f77b5e57b5d47b5c37b5b27b5a17b5907b57f7b56e7b55d7b54c7b53b7b,
        0x52a7b51a7b5097b4f97b4e87b4d77b4c77b4b77b4a67b4967b4867b4767b4657,
        0xb4557b4457b4357b4257b4157b4057b3f67b3e67b3d67b3c67b3b77b3a77b398,
        0x7b3887b3797b3697b35a7b34a7b33b7b32c7b31d7b30e7b2ff7b2f07b2e17b2d,
        0x27b2c37b2b47b2a57b2967b2877b2797b26a7b25b7b24d7b23e7b2307b2227b2,
        0x137b2057b1f77b1e87b1da7b1cc7b1be7b1b07b1a27b1947b1867b1787b16a7b,
        0x15c7b14e7b1417b1337b1257b1187b10a7b0fd7b0ef7b0e27b0d57b0c77b0ba7,
        0xb0ad7b09f7b0927b0857b0787b06b7b05e7b0517b0447b0377b02a7b01e7b011,
        0x7b0047aff87afeb7afde7afd27afc57afb97afac7afa07af947af877af7b7af6,
        0xf7af637af577af4b7af3f7af337af277af1b7af0f7af037aef77aeeb7aee07ae,
        0xd47aec87aebd7aeb17aea67ae9a7ae8f7ae837ae787ae6d7ae617ae567ae4b7a,
        0xe407ae357ae2a7ae1f7ae147ae097adfe7adf37ade87addd7add27adc87adbd7,
        0xadb27ada87ad9d7ad937ad887ad7e7ad737ad697ad5f7ad547ad4a7ad407ad36,
        0x7ad2c7ad217ad177ad0d7ad037acf97acf07ace67acdc7acd27acc87acbf7acb,
        0x57acab7aca27ac987ac8f7ac857ac7c7ac727ac697ac607ac567ac4d7ac447ac,
        0x3b7ac327ac297ac207ac177ac0e7ac057abfc7abf37abea7abe17abd97abd07a,
        0xbc77abbf7abb67abad7aba57ab9c7ab947ab8c7ab837ab7b7ab737ab6a7ab627,
        0xab5a7ab527ab4a7ab427ab3a7ab327ab2a7ab227ab1a7ab127ab0a7ab037aafb,
        0x7aaf37aaec7aae47aadc7aad57aacd7aac67aabf7aab77aab07aaa97aaa17aa9,
        0xa7aa937aa8c7aa857aa7e7aa777aa707aa697aa627aa5b7aa547aa4d7aa467aa,
        0x407aa397aa327aa2c7aa257aa1f7aa187aa127aa0b7aa057a9ff7a9f87a9f27a,
        0x9ec7a9e57a9df7a9d97a9d37a9cd7a9c77a9c17a9bb7a9b57a9af7a9aa7a9a47,
        0xa99e7a9987a9937a98d7a9887a9827a97c7a9777a9727a96c7a9677a9617a95c,
        0x7a9577a9527a94d7a9477a9427a93d7a9387a9337a92e7a9297a9257a9207a91,
        0xb7a9167a9127a90d7a9087a9047a8ff7a8fb7a8f67a8f27a8ed7a8e97a8e57a8,
        0xe07a8dc7a8d87a8d47a8d07a8cc7a8c87a8c47a8c07a8bc7a8b87a8b47a8b07a,
        0x8ac7a8a97a8a57a8a17a89e7a89a7a8977a8937a8907a88c7a8897a8857a8827,
        0xa87f7a87c7a8797a8757a8727a86f7a86c7a8697a8667a8637a8617a85e7a85b,
        0x7a8587a8567a8537a8507a84e7a84b7a8497a8467a8447a8417a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a8207a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ff985fdc85fa385f4e85edf85e5885db885d0385c3b85b6085a768597d8587,
        0x98576a85652855328540e852e4851b88508884f5784e2684cf584bc384a93849,
        0x65848388470e845e6844c18439f84280841648404c83f3783e2583d1783c0c83,
        0xb0483a00839008380283709836138351f8342f833438325a831738309082faf8,
        0x2ed282df882d2082c4c82b7a82aaa829de829148284c82787826c58260482547,
        0x8248b823d28231b82266821b3821028205381fa781efc81e5381dac81d0781c6,
        0x481bc281b2281a84819e88194d818b48181c81786816f18165e815cd8153d814,
        0xae81421813958130a81280811f881172810ec8106880fe580f6380ee280e6280,
        0xde480d6780cea80c6f80bf580b7c80b0480a8d80a17809a28092d808ba808488,
        0x07d780766806f7806888061a805ad80541804d68046b804028039980331802c9,
        0x80263801fd8019880134800d08006d8000b7ffa97ff487fee87fe897fe2a7fdc,
        0xc7fd6e7fd117fcb57fc597fbfe7fba47fb4a7faf17fa987fa407f9e87f9917f9,
        0x3b7f8e57f88f7f83b7f7e67f7937f73f7f6ec7f69a7f6487f5f77f5a67f5567f,
        0x5067f4b77f4687f41a7f3cc7f37e7f3317f2e47f2987f24c7f2017f1b67f16b7,
        0xf1217f0d87f08e7f0457effd7efb57ef6d7ef267eedf7ee987ee527ee0c7edc7,
        0x7ed827ed3d7ecf97ecb57ec717ec2e7ebeb7eba87eb667eb247eae27eaa17ea6,
        0x07ea207e9df7e99f7e9607e9207e8e17e8a27e8647e8267e7e87e7aa7e76d7e7,
        0x307e6f37e6b77e67b7e63f7e6037e5c87e58d7e5527e5187e4de7e4a47e46a7e,
        0x4307e3f77e3be7e3867e34d7e3157e2dd7e2a67e26e7e2377e2007e1c97e1937,
        0xe15d7e1277e0f17e0bb7e0867e0517e01c7dfe87dfb37df7f7df4b7df177dee4,
        0x7deb07de7d7de4a7de187dde57ddb37dd817dd4f7dd1d7dcec7dcbb7dc8a7dc5,
        0x97dc287dbf87dbc77db977db677db387db087dad97daaa7da7b7da4c7da1d7d9,
        0xef7d9c17d9937d9657d9377d9097d8dc7d8af7d8827d8557d8287d7fc7d7cf7d,
        0x7a37d7777d74b7d7207d6f47d6c97d69e7d6727d6487d61d7d5f27d5c87d59e7,
        0xd5737d5497d5207d4f67d4cc7d4a37d47a7d4517d4287d3ff7d3d67d3ae7d386,
        0x7d35d7d3357d30d7d2e67d2be7d2967d26f7d2487d2217d1fa7d1d37d1ac7d18,
        0x67d15f7d1397d1137d0ed7d0c77d0a17d07b7d0567d0307d00b7cfe67cfc17cf,
        0x9c7cf777cf527cf2e7cf097cee57cec17ce9d7ce797ce557ce317ce0e7cdea7c,
        0xdc77cda47cd817cd5e7cd3b7cd187ccf57ccd37ccb07cc8e7cc6c7cc4a7cc287,
        0xcc067cbe47cbc27cba17cb7f7cb5e7cb3d7cb1c7cafa7cada7cab97ca987ca77,
        0x7ca577ca367ca167c9f67c9d67c9b67c9967c9767c9567c9377c9177c8f87c8d,
        0x87c8b97c89a7c87b7c85c7c83d7c81e7c8007c7e17c7c37c7a47c7867c7687c7,
        0x4a7c72c7c70e7c6f07c6d27c6b47c6977c6797c65c7c63f7c6217c6047c5e77c,
        0x5ca7c5ad7c5917c5747c5577c53b7c51e7c5027c4e67c4c97c4ad7c4917c4757,
        0xc45a7c43e7c4227c4067c3eb7c3cf7c3b47c3997c37e7c3627c3477c32c7c312,
        0x7c2f77c2dc7c2c17c2a77c28c7c2727c2587c23d7c2237c2097c1ef7c1d57c1b,
        0xb7c1a17c1877c16e7c1547c13b7c1217c1087c0ef7c0d57c0bc7c0a37c08a7c0,
        0x717c0587c03f7c0277c00e7bff57bfdd7bfc47bfac7bf947bf7c7bf637bf4b7b,
        0xf337bf1b7bf037beec7bed47bebc7bea47be8d7be757be5e7be477be2f7be187,
        0xbe017bdea7bdd37bdbc7bda57bd8e7bd777bd617bd4a7bd337bd1d7bd067bcf0,
        0x7bcda7bcc37bcad7bc977bc817bc6b7bc557bc3f7bc297bc147bbfe7bbe87bbd,
        0x37bbbd7bba87bb927bb7d7bb687bb527bb3d7bb287bb137bafe7bae97bad47ba,
        0xc07baab7ba967ba827ba6d7ba587ba447ba307ba1b7ba077b9f37b9df7b9ca7b,
        0x9b67b9a27b98e7b97b7b9677b9537b93f7b92c7b9187b9047b8f17b8dd7b8ca7,
        0xb8b77b8a37b8907b87d7b86a7b8577b8447b8317b81e7b80b7b7f87b7e67b7d3,
        0x7b7c07b7ae7b79b7b7897b7767b7647b7527b73f7b72d7b71b7b7097b6f77b6e,
        0x57b6d37b6c17b6af7b69d7b68b7b67a7b6687b6567b6457b6337b6227b6117b5,
        0xff7b5ee7b5dd7b5cb7b5ba7b5a97b5987b5877b5767b5657b5547b5447b5337b,
        0x5227b5117b5017b4f07b4e07b4cf7b4bf7b4ae7b49e7b48e7b47e7b46d7b45d7,
        0xb44d7b43d7b42d7b41d7b40d7b3fd7b3ee7b3de7b3ce7b3bf7b3af7b39f7b390,
        0x7b3807b3717b3617b3527b3437b3347b3247b3157b3067b2f77b2e87b2d97b2c,
        0xa7b2bb7b2ac7b29e7b28f7b2807b2717b2637b2547b2467b2377b2297b21a7b2,
        0x0c7b1fe7b1ef7b1e17b1d37b1c57b1b77b1a97b19b7b18d7b17f7b1717b1637b,
        0x1557b1487b13a7b12c7b11f7b1117b1047b0f67b0e97b0db7b0ce7b0c17b0b37,
        0xb0a67b0997b08c7b07f7b0727b0647b0587b04b7b03e7b0317b0247b0177b00b,
        0x7affe7aff17afe57afd87afcc7afbf7afb37afa67af9a7af8e7af817af757af6,
        0x97af5d7af517af457af397af2d7af217af157af097aefd7aef17aee57aeda7ae,
        0xce7aec27aeb77aeab7aea07ae947ae897ae7e7ae727ae677ae5c7ae517ae457a,
        0xe3a7ae2f7ae247ae197ae0e7ae037adf87aded7ade37add87adcd7adc27adb87,
        0xadad7ada27ad987ad8d7ad837ad797ad6e7ad647ad597ad4f7ad457ad3b7ad31,
        0x7ad277ad1c7ad127ad087acfe7acf57aceb7ace17acd77accd7acc47acba7acb,
        0x07aca77ac9d7ac937ac8a7ac817ac777ac6e7ac647ac5b7ac527ac497ac3f7ac,
        0x367ac2d7ac247ac1b7ac127ac097ac007abf77abef7abe67abdd7abd47abcc7a,
        0xbc37abba7abb27aba97aba17ab987ab907ab877ab7f7ab777ab6f7ab667ab5e7,
        0xab567ab4e7ab467ab3e7ab367ab2e7ab267ab1e7ab167ab0e7ab077aaff7aaf7,
        0x7aaef7aae87aae07aad97aad17aaca7aac27aabb7aab47aaac7aaa57aa9e7aa9,
        0x77aa8f7aa887aa817aa7a7aa737aa6c7aa657aa5e7aa577aa517aa4a7aa437aa,
        0x3c7aa367aa2f7aa287aa227aa1b7aa157aa0e7aa087aa027a9fb7a9f57a9ef7a,
        0x9e97a9e27a9dc7a9d67a9d07a9ca7a9c47a9be7a9b87a9b27a9ad7a9a77a9a17,
        0xa99b7a9967a9907a98a7a9857a97f7a97a7a9747a96f7a9697a9647a95f7a95a,
        0x7a9547a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9227a91d7a91,
        0x97a9147a90f7a90b7a9067a9017a8fd7a8f87a8f47a8f07a8eb7a8e77a8e27a8,
        0xde7a8da7a8d67a8d27a8ce7a8ca7a8c67a8c27a8be7a8ba7a8b67a8b27a8ae7a,
        0x8aa7a8a77a8a37a89f7a89c7a8987a8957a8917a88e7a88a7a8877a8847a8817,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a85a,
        0x7a8577a8547a8527a84f7a84c7a84a7a8477a8457a8437a8407a83e7a83c7a83,
        0xa7a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 248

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
        checkHeight grid (reachTick 202 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P248
