import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P237

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000833fe833fa833f2833e7833d8833c7833b38339c8338183364833448332,
        0x1832fb832d3832a7832798324983216831e0831a88316e83132830f3830b2830,
        0x6f8302a82fe482f9b82f5182f0482eb782e6882e1782dc582d7182d1c82cc682,
        0xc6f82c1682bbd82b6282b0782aab82a4e829f08299182932828d282872828108,
        0x27af8274d826eb8268882625825c18255e824fa8249682431823cd8236882304,
        0x8229f8223b821d6821718210d820a88204481fdf81f7b81f1781eb381e4f81de,
        0xb81d8881d2581cc281c5f81bfc81b9a81b3881ad681a7581a14819b381952818,
        0xf28189281833817d38177581716816b88165a815fc8159f81542814e68148a81,
        0x42e813d3813788131d812c38126981210811b78115e81106810ae8105680fff8,
        0x0fa980f5280efc80ea780e5180dfd80da880d5480d0080cad80c5a80c0880bb5,
        0x80b6480b1280ac180a7180a20809d08098180932808e38089480846807f8807a,
        0xb8075e80711806c5806798062e805e2805978054d80503804b98046f80426803,
        0xdd803958034c80304802bd802768022f801e8801a28015c80116800d18008c80,
        0x048800037ffbf7ff7b7ff387fef57feb27fe6f7fe2d7fdeb7fdaa7fd687fd277,
        0xfce67fca67fc657fc267fbe67fba67fb677fb297faea7faac7fa6e7fa307f9f2,
        0x7f9b57f9787f93b7f8ff7f8c37f8877f84b7f8107f7d57f79a7f75f7f7247f6e,
        0xa7f6b07f6777f63d7f6047f5cb7f5927f55a7f5217f4e97f4b17f47a7f4427f4,
        0x0b7f3d47f39e7f3677f3317f2fb7f2c57f28f7f25a7f2257f1f07f1bb7f1867f,
        0x1527f11e7f0ea7f0b67f0827f04f7f01c7efe97efb67ef847ef517ef1f7eeed7,
        0xeebb7ee8a7ee587ee277edf67edc57ed957ed647ed347ed047ecd47eca47ec75,
        0x7ec457ec167ebe77ebb87eb897eb5b7eb2c7eafe7ead07eaa27ea757ea477ea1,
        0xa7e9ed7e9c07e9937e9667e9397e90d7e8e17e8b57e8897e85d7e8327e8067e7,
        0xdb7e7b07e7857e75a7e72f7e7057e6da7e6b07e6867e65c7e6327e6097e5df7e,
        0x5b67e58d7e5637e53a7e5127e4e97e4c17e4987e4707e4487e4207e3f87e3d07,
        0xe3a97e3817e35a7e3337e30c7e2e57e2be7e2977e2717e24a7e2247e1fe7e1d8,
        0x7e1b27e18c7e1677e1417e11c7e0f77e0d17e0ac7e0877e0637e03e7e0197dff,
        0x57dfd17dfac7df887df647df417df1d7def97ded67deb27de8f7de6c7de497de,
        0x267de037dde07ddbe7dd9b7dd797dd567dd347dd127dcf07dcce7dcac7dc8b7d,
        0xc697dc487dc267dc057dbe47dbc37dba27db817db617db407db1f7daff7dadf7,
        0xdabe7da9e7da7e7da5e7da3e7da1f7d9ff7d9df7d9c07d9a17d9817d9627d943,
        0x7d9247d9057d8e67d8c87d8a97d88a7d86c7d84e7d82f7d8117d7f37d7d57d7b,
        0x77d7997d77c7d75e7d7417d7237d7067d6e87d6cb7d6ae7d6917d6747d6577d6,
        0x3a7d61e7d6017d5e57d5c87d5ac7d5907d5737d5577d53b7d51f7d5037d4e87d,
        0x4cc7d4b07d4957d4797d45e7d4437d4277d40c7d3f17d3d67d3bb7d3a07d3867,
        0xd36b7d3507d3367d31b7d3017d2e77d2cc7d2b27d2987d27e7d2647d24a7d230,
        0x7d2177d1fd7d1e47d1ca7d1b17d1977d17e7d1657d14c7d1327d1197d1017d0e,
        0x87d0cf7d0b67d09e7d0857d06c7d0547d03c7d0237d00b7cff37cfdb7cfc37cf,
        0xab7cf937cf7b7cf637cf4c7cf347cf1c7cf057ceed7ced67cebf7cea77ce907c,
        0xe797ce627ce4b7ce347ce1d7ce067cdf07cdd97cdc27cdac7cd957cd7f7cd697,
        0xcd527cd3c7cd267cd107ccfa7cce47ccce7ccb87cca27cc8c7cc777cc617cc4c,
        0x7cc367cc217cc0b7cbf67cbe17cbcb7cbb67cba17cb8c7cb777cb627cb4d7cb3,
        0x87cb247cb0f7cafa7cae67cad17cabd7caa87ca947ca807ca6c7ca577ca437ca,
        0x2f7ca1b7ca077c9f37c9df7c9cc7c9b87c9a47c9917c97d7c9697c9567c9437c,
        0x92f7c91c7c9097c8f57c8e27c8cf7c8bc7c8a97c8967c8837c8717c85e7c84b7,
        0xc8387c8267c8137c8017c7ee7c7dc7c7c97c7b77c7a57c7937c7807c76e7c75c,
        0x7c74a7c7387c7267c7147c7037c6f17c6df7c6ce7c6bc7c6aa7c6997c6877c67,
        0x67c6657c6537c6427c6317c6207c60f7c5fd7c5ec7c5db7c5cb7c5ba7c5a97c5,
        0x987c5877c5777c5667c5557c5457c5347c5247c5137c5037c4f37c4e27c4d27c,
        0x4c27c4b27c4a27c4927c4827c4727c4627c4527c4427c4337c4237c4137c4047,
        0xc3f47c3e47c3d57c3c67c3b67c3a77c3987c3887c3797c36a7c35b7c34c7c33d,
        0x7c32e7c31f7c3107c3017c2f27c2e37c2d57c2c67c2b77c2a97c29a7c28c7c27,
        0xd7c26f7c2607c2527c2447c2357c2277c2197c20b7c1fd7c1ef7c1e17c1d37c1,
        0xc57c1b77c1a97c19b7c18e7c1807c1727c1657c1577c14a7c13c7c12f7c1217c,
        0x1147c1067c0f97c0ec7c0df7c0d27c0c47c0b77c0aa7c09d7c0907c0837c0777,
        0xc06a7c05d7c0507c0447c0377c02a7c01e7c0117c0057bff87bfec7bfdf7bfd3,
        0x7bfc77bfba7bfae7bfa27bf967bf8a7bf7e7bf727bf667bf5a7bf4e7bf427bf3,
        0x67bf2a7bf1f7bf137bf077befc7bef07bee47bed97becd7bec27beb77beab7be,
        0xa07be957be897be7e7be737be687be5d7be527be477be3c7be317be267be1b7b,
        0xe107be067bdfb7bdf07bde57bddb7bdd07bdc67bdbb7bdb17bda67bd9c7bd927,
        0xbd877bd7d7bd737bd687bd5e7bd547bd4a7bd407bd367bd2c7bd227bd187bd0e,
        0x7bd057bcfb7bcf17bce77bcde7bcd47bcca7bcc17bcb77bcae7bca47bc9b7bc9,
        0x27bc887bc7f7bc767bc6c7bc637bc5a7bc517bc487bc3f7bc367bc2d7bc247bc,
        0x1b7bc127bc097bc017bbf87bbef7bbe77bbde7bbd57bbcd7bbc47bbbc7bbb37b,
        0xbab7bba37bb9a7bb927bb8a7bb817bb797bb717bb697bb617bb597bb517bb497,
        0xbb417bb397bb317bb297bb227bb1a7bb127bb0b7bb037bafb7baf47baec7bae5,
        0x7badd7bad67bacf7bac77bac07bab97bab17baaa7baa37ba9c7ba957ba8e7ba8,
        0x77ba807ba797ba727ba6b7ba647ba5d7ba577ba507ba497ba437ba3c7ba367ba,
        0x2f7ba297ba227ba1c7ba157ba0f7ba097ba027b9fc7b9f67b9f07b9ea7b9e37b,
        0x9dd7b9d77b9d17b9cb7b9c67b9c07b9ba7b9b47b9ae7b9a97b9a37b99d7b9987,
        0xb9927b98d7b9877b9827b97c7b9777b9717b96c7b9677b9627b95c7b9577b952,
        0x7b94d7b9487b9437b93e7b9397b9347b92f7b92a7b9267b9217b91c7b9177b91,
        0x37b90e7b90a7b9057b9017b8fc7b8f87b8f37b8ef7b8eb7b8e67b8e27b8de7b8,
        0xda7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8ba7b8b67b8b27b8af7b8ab7b,
        0x8a77b8a47b8a07b89d7b8997b8967b8927b88f7b88b7b8887b8857b8827b87e7,
        0xb87b7b8787b8757b8727b86f7b86c7b8697b8667b8637b8617b85e7b85b7b858,
        0x7b8567b8537b8517b84e7b84b7b8497b8477b8447b8427b8407b83d7b83b7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8257b8247b8227b8,
        0x207b81f7b81d7b81c7b81a7b8197b8177b8167b8147b8137b8127b8117b8107b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x833ff833fc833f6833ec833e0833d0833bd833a78338f8337383354833328330,
        0xe832e7832bd83290832618322f831fb831c48318b8315083112830d283091830,
        0x4d8300782fbf82f7682f2a82ede82e8f82e3f82dee82d9b82d4682cf182c9a82,
        0xc4282bea82b9082b3582ad982a7c82a1f829c08296182902828a282841827df8,
        0x277e8271c826b982656825f38258f8252b824c782463823ff8239b82336822d1,
        0x8226d82208821a38213f820da820768201181fad81f4981ee581e8181e1d81db,
        0xa81d5681cf381c9081c2e81bcb81b6981b0781aa681a44819e38198381922818,
        0xc28186281803817a481745816e7816898162b815ce8157181514814b88145c81,
        0x400813a58134a812f0812968123c811e38118a81132810da810828102b80fd48,
        0x0f7d80f2780ed180e7c80e2780dd280d7e80d2a80cd780c8380c3180bde80b8c,
        0x80b3b80aea80a9980a48809f8809a8809598090a808bb8086d8081f807d28078,
        0x480738806eb8069f8065380608805bd8057280528804de804948044a80401803,
        0xb98037080328802e180299802528020b801c58017f80139800f4800af8006a80,
        0x0257ffe17ff9d7ff5a7ff167fed37fe917fe4e7fe0c7fdca7fd897fd487fd077,
        0xfcc67fc867fc457fc067fbc67fb877fb487fb097facb7fa8d7fa4f7fa117f9d4,
        0x7f9977f95a7f91d7f8e17f8a57f8697f82d7f7f27f7b77f77c7f7427f7077f6c,
        0xd7f6937f65a7f6207f5e77f5ae7f5767f53d7f5057f4cd7f4967f45e7f4277f3,
        0xf07f3b97f3827f34c7f3167f2e07f2aa7f2747f23f7f20a7f1d57f1a17f16c7f,
        0x1387f1047f0d07f09c7f0697f0367f0027efd07ef9d7ef6b7ef387ef067eed47,
        0xeea37ee717ee407ee0f7edde7edad7ed7c7ed4c7ed1c7ecec7ecbc7ec8c7ec5d,
        0x7ec2d7ebfe7ebcf7eba17eb727eb447eb157eae77eab97ea8b7ea5e7ea307ea0,
        0x37e9d67e9a97e97c7e9507e9237e8f77e8cb7e89f7e8737e8477e81c7e7f07e7,
        0xc57e79a7e76f7e7457e71a7e6ef7e6c57e69b7e6717e6477e61d7e5f47e5ca7e,
        0x5a17e5787e54f7e5267e4fd7e4d57e4ac7e4847e45c7e4347e40c7e3e47e3bc7,
        0xe3957e36e7e3467e31f7e2f87e2d17e2ab7e2847e25e7e2377e2117e1eb7e1c5,
        0x7e19f7e17a7e1547e12e7e1097e0e47e0bf7e09a7e0757e0507e02c7e0077dfe,
        0x37dfbf7df9a7df767df527df2f7df0b7dee77dec47dea17de7d7de5a7de377de,
        0x147ddf27ddcf7ddac7dd8a7dd677dd457dd237dd017dcdf7dcbd7dc9c7dc7a7d,
        0xc597dc377dc167dbf57dbd47dbb37db927db717db507db307db0f7daef7dace7,
        0xdaae7da8e7da6e7da4e7da2e7da0f7d9ef7d9d07d9b07d9917d9727d9537d934,
        0x7d9157d8f67d8d77d8b87d89a7d87b7d85d7d83f7d8207d8027d7e47d7c67d7a,
        0x87d78b7d76d7d74f7d7327d7147d6f77d6da7d6bd7d6a07d6837d6667d6497d6,
        0x2c7d60f7d5f37d5d67d5ba7d59e7d5817d5657d5497d52d7d5117d4f67d4da7d,
        0x4be7d4a37d4877d46c7d4507d4357d41a7d3ff7d3e47d3c97d3ae7d3937d3787,
        0xd35e7d3437d3287d30e7d2f47d2d97d2bf7d2a57d28b7d2717d2577d23d7d224,
        0x7d20a7d1f07d1d77d1bd7d1a47d18b7d1717d1587d13f7d1267d10d7d0f47d0d,
        0xb7d0c37d0aa7d0917d0797d0607d0487d02f7d0177cfff7cfe77cfcf7cfb77cf,
        0x9f7cf877cf6f7cf577cf407cf287cf117cef97cee27ceca7ceb37ce9c7ce857c,
        0xe6e7ce577ce407ce297ce127cdfb7cde47cdce7cdb77cda17cd8a7cd747cd5d7,
        0xcd477cd317cd1b7cd057ccef7ccd97ccc37ccad7cc977cc827cc6c7cc567cc41,
        0x7cc2b7cc167cc017cbeb7cbd67cbc17cbac7cb977cb827cb6d7cb587cb437cb2,
        0xe7cb197cb057caf07cadc7cac77cab37ca9e7ca8a7ca767ca617ca4d7ca397ca,
        0x257ca117c9fd7c9e97c9d67c9c27c9ae7c99a7c9877c9737c9607c94c7c9397c,
        0x9267c9127c8ff7c8ec7c8d97c8c67c8b37c8a07c88d7c87a7c8677c8547c8427,
        0xc82f7c81c7c80a7c7f77c7e57c7d37c7c07c7ae7c79c7c7897c7777c7657c753,
        0x7c7417c72f7c71d7c70c7c6fa7c6e87c6d67c6c57c6b37c6a27c6907c67f7c66,
        0xd7c65c7c64b7c6397c6287c6177c6067c5f57c5e47c5d37c5c27c5b17c5a07c5,
        0x907c57f7c56e7c55e7c54d7c53d7c52c7c51c7c50b7c4fb7c4eb7c4da7c4ca7c,
        0x4ba7c4aa7c49a7c48a7c47a7c46a7c45a7c44a7c43a7c42b7c41b7c40b7c3fc7,
        0xc3ec7c3dd7c3cd7c3be7c3ae7c39f7c3907c3817c3717c3627c3537c3447c335,
        0x7c3267c3177c3087c2f97c2eb7c2dc7c2cd7c2bf7c2b07c2a17c2937c2847c27,
        0x67c2677c2597c24b7c23c7c22e7c2207c2127c2047c1f67c1e87c1da7c1cc7c1,
        0xbe7c1b07c1a27c1957c1877c1797c16b7c15e7c1507c1437c1357c1287c11a7c,
        0x10d7c1007c0f37c0e57c0d87c0cb7c0be7c0b17c0a47c0977c08a7c07d7c0707,
        0xc0637c0577c04a7c03d7c0317c0247c0177c00b7bffe7bff27bfe57bfd97bfcd,
        0x7bfc17bfb47bfa87bf9c7bf907bf847bf787bf6c7bf607bf547bf487bf3c7bf3,
        0x07bf247bf197bf0d7bf017bef67beea7bedf7bed37bec87bebc7beb17bea67be,
        0x9a7be8f7be847be797be6d7be627be577be4c7be417be367be2b7be217be167b,
        0xe0b7be007bdf57bdeb7bde07bdd57bdcb7bdc07bdb67bdab7bda17bd977bd8c7,
        0xbd827bd787bd6e7bd637bd597bd4f7bd457bd3b7bd317bd277bd1d7bd137bd09,
        0x7bd007bcf67bcec7bce27bcd97bccf7bcc67bcbc7bcb37bca97bca07bc967bc8,
        0xd7bc847bc7a7bc717bc687bc5f7bc567bc4c7bc437bc3a7bc317bc287bc207bc,
        0x177bc0e7bc057bbfc7bbf47bbeb7bbe27bbda7bbd17bbc97bbc07bbb87bbaf7b,
        0xba77bb9e7bb967bb8e7bb867bb7d7bb757bb6d7bb657bb5d7bb557bb4d7bb457,
        0xbb3d7bb357bb2d7bb267bb1e7bb167bb0e7bb077baff7baf87baf07bae87bae1,
        0x7bada7bad27bacb7bac47babc7bab57baae7baa77ba9f7ba987ba917ba8a7ba8,
        0x37ba7c7ba757ba6f7ba687ba617ba5a7ba537ba4d7ba467ba3f7ba397ba327ba,
        0x2c7ba257ba1f7ba187ba127ba0c7ba057b9ff7b9f97b9f37b9ed7b9e77b9e07b,
        0x9da7b9d47b9ce7b9c97b9c37b9bd7b9b77b9b17b9ab7b9a67b9a07b99a7b9957,
        0xb98f7b98a7b9847b97f7b9797b9747b96f7b9697b9647b95f7b95a7b9557b950,
        0x7b94a7b9457b9407b93c7b9377b9327b92d7b9287b9237b91f7b91a7b9157b91,
        0x17b90c7b9077b9037b8fe7b8fa7b8f67b8f17b8ed7b8e97b8e47b8e07b8dc7b8,
        0xd87b8d47b8d07b8cc7b8c87b8c47b8c07b8bc7b8b87b8b47b8b17b8ad7b8a97b,
        0x8a67b8a27b89e7b89b7b8977b8947b8907b88d7b88a7b8867b8837b8807b87d7,
        0xb87a7b8777b8747b8707b86e7b86b7b8687b8657b8627b85f7b85c7b85a7b857,
        0x7b8547b8527b84f7b84d7b84a7b8487b8457b8437b8417b83e7b83c7b83a7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8267b8247b8237b8217b8,
        0x1f7b81e7b81c7b81b7b8197b8187b8167b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 237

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
        checkHeight grid (reachTick 206 237) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 237 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 237 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P237
