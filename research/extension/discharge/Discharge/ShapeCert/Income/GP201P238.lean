import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P238

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000837fc837f2837e0837c7837a7837818375383720836e6836a58365e8361,
        0x2835c1835698350d834ac83445833db8336c832fa83283832098318c8310c830,
        0x898300382f7b82ef082e6482dd582d4582cb482c2182b8d82af782a61829cb82,
        0x9338289b828028276a826d0826378259e825058246b823d38233a822a1822098,
        0x2171820da8204381fad81f1781e8281ded81d5a81cc681c3481ba281b1181a81,
        0x819f281963818d581848817bc81730816a68161c815938150b81484813fe8137,
        0x8812f481270811ed8116b810ea8106a80feb80f6c80eee80e7180df580d7a80d,
        0x0080c8680c0d80b9580b1e80aa880a32809be8094a808d780864807f38078280,
        0x712806a280634805c680558804ec8048080415803ab80341802d880270802098,
        0x01a28013b800d6800718000d7ffa97ff467fee37fe827fe207fdc07fd607fd00,
        0x7fca27fc437fbe67fb897fb2c7fad07fa757fa1a7f9c07f9667f90d7f8b47f85,
        0xc7f8047f7ad7f7577f7017f6ab7f6567f6017f5ad7f5597f5067f4b37f4617f4,
        0x0f7f3be7f36d7f31d7f2cd7f27d7f22e7f1e07f1917f1437f0f67f0a97f05c7f,
        0x0107efc57ef797ef2e7eee47ee9a7ee507ee067edbd7ed757ed2c7ece57ec9d7,
        0xec567ec0f7ebc97eb837eb3d7eaf77eab27ea6e7ea297e9e57e9a27e95e7e91b,
        0x7e8d97e8967e8547e8127e7d17e7907e74f7e70f7e6ce7e68f7e64f7e6107e5d,
        0x17e5927e5547e5157e4d87e49a7e45d7e4207e3e37e3a77e36b7e32f7e2f37e2,
        0xb87e27d7e2427e2077e1cd7e1937e1597e11f7e0e67e0ad7e0747e03c7e0037d,
        0xfcb7df937df5c7df247deed7deb67de807de497de137dddd7dda77dd727dd3d7,
        0xdd087dcd37dc9e7dc6a7dc357dc017dbce7db9a7db677db337db007dace7da9b,
        0x7da697da377da057d9d37d9a17d9707d93f7d90e7d8dd7d8ac7d87c7d84c7d81,
        0xc7d7ec7d7bc7d78d7d75d7d72e7d6ff7d6d07d6a27d6737d6457d6177d5e97d5,
        0xbb7d58e7d5607d5337d5067d4d97d4ad7d4807d4547d4277d3fb7d3cf7d3a47d,
        0x3787d34d7d3217d2f67d2cb7d2a07d2767d24b7d2217d1f77d1cd7d1a37d1797,
        0xd14f7d1267d0fd7d0d37d0aa7d0817d0597d0307d0087cfdf7cfb77cf8f7cf67,
        0x7cf3f7cf187cef07cec97cea27ce7b7ce547ce2d7ce067cddf7cdb97cd937cd6,
        0xd7cd467cd217ccfb7ccd57ccaf7cc8a7cc657cc407cc1b7cbf67cbd17cbac7cb,
        0x877cb637cb3f7cb1a7caf67cad27caae7ca8b7ca677ca447ca207c9fd7c9da7c,
        0x9b77c9947c9717c94e7c92b7c9097c8e77c8c47c8a27c8807c85e7c83c7c81a7,
        0xc7f97c7d77c7b67c7947c7737c7527c7317c7107c6ef7c6cf7c6ae7c68d7c66d,
        0x7c64d7c62d7c60c7c5ec7c5cc7c5ad7c58d7c56d7c54e7c52e7c50f7c4f07c4d,
        0x17c4b27c4937c4747c4557c4367c4187c3f97c3db7c3bd7c39e7c3807c3627c3,
        0x447c3267c3097c2eb7c2cd7c2b07c2927c2757c2587c23b7c21e7c2017c1e47c,
        0x1c77c1aa7c18d7c1717c1547c1387c11c7c0ff7c0e37c0c77c0ab7c08f7c0747,
        0xc0587c03c7c0217c0057bfea7bfce7bfb37bf987bf7d7bf627bf477bf2c7bf11,
        0x7bef77bedc7bec17bea77be8c7be727be587be3e7be247be0a7bdf07bdd67bdb,
        0xc7bda27bd897bd6f7bd557bd3c7bd237bd097bcf07bcd77bcbe7bca57bc8c7bc,
        0x737bc5a7bc427bc297bc107bbf87bbdf7bbc77bbaf7bb967bb7e7bb667bb4e7b,
        0xb367bb1e7bb067baef7bad77babf7baa87ba907ba797ba627ba4a7ba337ba1c7,
        0xba057b9ee7b9d77b9c07b9a97b9927b97b7b9657b94e7b9387b9217b90b7b8f4,
        0x7b8de7b8c87b8b27b89c7b8867b8707b85a7b8447b82e7b8187b8037b7ed7b7d,
        0x87b7c27b7ad7b7977b7827b76d7b7587b7437b72d7b7187b7047b6ef7b6da7b6,
        0xc57b6b07b69c7b6877b6737b65e7b64a7b6357b6217b60d7b5f87b5e47b5d07b,
        0x5bc7b5a87b5947b5807b56d7b5597b5457b5327b51e7b50a7b4f77b4e47b4d07,
        0xb4bd7b4aa7b4967b4837b4707b45d7b44a7b4377b4247b4117b3ff7b3ec7b3d9,
        0x7b3c77b3b47b3a27b38f7b37d7b36a7b3587b3467b3347b3217b30f7b2fd7b2e,
        0xb7b2d97b2c77b2b67b2a47b2927b2807b26f7b25d7b24c7b23a7b2297b2177b2,
        0x067b1f57b1e37b1d27b1c17b1b07b19f7b18e7b17d7b16c7b15b7b14a7b13a7b,
        0x1297b1187b1087b0f77b0e67b0d67b0c67b0b57b0a57b0957b0847b0747b0647,
        0xb0547b0447b0347b0247b0147b0047aff47afe57afd57afc57afb67afa67af97,
        0x7af877af787af687af597af4a7af3a7af2b7af1c7af0d7aefe7aeef7aee07aed,
        0x17aec27aeb37aea47ae957ae877ae787ae697ae5b7ae4c7ae3e7ae2f7ae217ae,
        0x137ae047adf67ade87adda7adcb7adbd7adaf7ada17ad937ad857ad787ad6a7a,
        0xd5c7ad4e7ad407ad337ad257ad187ad0a7acfd7acef7ace27acd47acc77acba7,
        0xacac7ac9f7ac927ac857ac787ac6b7ac5e7ac517ac447ac377ac2a7ac1e7ac11,
        0x7ac047abf77abeb7abde7abd27abc57abb97abac7aba07ab947ab877ab7b7ab6,
        0xf7ab637ab577ab4b7ab3f7ab337ab277ab1b7ab0f7ab037aaf77aaeb7aae07aa,
        0xd47aac87aabd7aab17aaa67aa9a7aa8f7aa837aa787aa6d7aa627aa567aa4b7a,
        0xa407aa357aa2a7aa1f7aa147aa097a9fe7a9f37a9e87a9dd7a9d37a9c87a9bd7,
        0xa9b37a9a87a99d7a9937a9887a97e7a9747a9697a95f7a9557a94a7a9407a936,
        0x7a92c7a9227a9187a90e7a9047a8fa7a8f07a8e67a8dc7a8d27a8c97a8bf7a8b,
        0x57a8ac7a8a27a8997a88f7a8867a87c7a8737a8697a8607a8577a84e7a8447a8,
        0x3b7a8327a8297a8207a8177a80e7a8057a7fc7a7f37a7ea7a7e27a7d97a7d07a,
        0x7c87a7bf7a7b67a7ae7a7a57a79d7a7947a78c7a7847a77b7a7737a76b7a7637,
        0xa75a7a7527a74a7a7427a73a7a7327a72a7a7227a71a7a7137a70b7a7037a6fb,
        0x7a6f47a6ec7a6e47a6dd7a6d57a6ce7a6c67a6bf7a6b87a6b07a6a97a6a27a69,
        0xa7a6937a68c7a6857a67e7a6777a6707a6697a6627a65b7a6547a64d7a6477a6,
        0x407a6397a6337a62c7a6257a61f7a6187a6127a60b7a6057a5ff7a5f87a5f27a,
        0x5ec7a5e67a5e07a5d97a5d37a5cd7a5c77a5c17a5bb7a5b57a5b07a5aa7a5a47,
        0xa59e7a5997a5937a58d7a5887a5827a57d7a5777a5727a56c7a5677a5627a55c,
        0x7a5577a5527a54d7a5487a5427a53d7a5387a5337a52f7a52a7a5257a5207a51,
        0xb7a5167a5127a50d7a5087a5047a4ff7a4fb7a4f67a4f27a4ed7a4e97a4e57a4,
        0xe07a4dc7a4d87a4d47a4d07a4cc7a4c87a4c47a4c07a4bc7a4b87a4b47a4b07a,
        0x4ac7a4a97a4a57a4a17a49e7a49a7a4977a4937a4907a48c7a4897a4867a4827,
        0xa47f7a47c7a4797a4757a4727a46f7a46c7a4697a4667a4637a4617a45e7a45b,
        0x7a4587a4567a4537a4507a44e7a44b7a4497a4467a4447a4427a43f7a43d7a43,
        0xb7a4387a4367a4347a4327a4307a42e7a42c7a42a7a4287a4267a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4167a4157a4147a4127a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x837fe837f7837e9837d3837b7837948376a8373983703836c58368283638835e,
        0x9835958353b834dc8347883410833a483333832be83246831cb8314c830ca830,
        0x4582fbe82f3582eaa82e1c82d8d82cfc82c6a82bd682b4282aac82a168297e82,
        0x8e78284e827b68271d82683825ea82551824b88241f82386822ed82255821bd8,
        0x21258208e81ff881f6281ecc81e3781da381d1081c7d81beb81b5981ac981a39,
        0x819aa8191c8188e8180181776816eb81661815d78154f814c781441813bb8133,
        0x6812b28122e811ac8112a810aa8102a80fab80f2d80eb080e3380db780d3d80c,
        0xc380c4a80bd180b5a80ae380a6d809f880984809108089d8082b807ba8074980,
        0x6da8066b805fc8058f80522804b68044b803e0803768030d802a48023c801d58,
        0x016e80108800a38003e7ffda7ff777ff147feb27fe517fdf07fd907fd307fcd1,
        0x7fc727fc147fbb77fb5a7fafe7faa27fa477f9ed7f9937f9397f8e07f8887f83,
        0x07f7d97f7827f72b7f6d67f6807f62b7f5d77f5837f5307f4dd7f48a7f4387f3,
        0xe77f3967f3457f2f57f2a57f2567f2077f1b87f16a7f11d7f0cf7f0837f0367e,
        0xfea7ef9f7ef547ef097eebf7ee757ee2b7ede27ed997ed517ed087ecc17ec797,
        0xec327ebec7eba67eb607eb1a7ead57ea907ea4c7ea077e9c37e9807e93d7e8fa,
        0x7e8b77e8757e8337e7f27e7b07e76f7e72f7e6ee7e6ae7e66f7e62f7e5f07e5b,
        0x17e5737e5347e4f67e4b97e47b7e43e7e4017e3c57e3897e34d7e3117e2d57e2,
        0x9a7e25f7e2247e1ea7e1b07e1767e13c7e1037e0ca7e0917e0587e01f7dfe77d,
        0xfaf7df787df407df097ded27de9b7de657de2e7ddf87ddc27dd8d7dd577dd227,
        0xdced7dcb87dc847dc4f7dc1b7dbe77dbb47db807db4d7db1a7dae77dab47da82,
        0x7da507da1e7d9ec7d9ba7d9897d9577d9267d8f57d8c57d8947d8647d8347d80,
        0x47d7d47d7a47d7757d7467d7177d6e87d6b97d68b7d65c7d62e7d6007d5d27d5,
        0xa57d5777d54a7d51d7d4f07d4c37d4967d46a7d43d7d4117d3e57d3ba7d38e7d,
        0x3627d3377d30c7d2e17d2b67d28b7d2617d2367d20c7d1e27d1b87d18e7d1647,
        0xd13b7d1117d0e87d0bf7d0967d06d7d0447d01c7cff37cfcb7cfa37cf7b7cf53,
        0x7cf2c7cf047cedd7ceb57ce8e7ce677ce407ce197cdf37cdcc7cda67cd807cd5,
        0x97cd337cd0e7cce87ccc27cc9d7cc777cc527cc2d7cc087cbe37cbbe7cb9a7cb,
        0x757cb517cb2d7cb087cae47cac07ca9d7ca797ca557ca327ca0f7c9eb7c9c87c,
        0x9a57c9827c95f7c93d7c91a7c8f87c8d57c8b37c8917c86f7c84d7c82b7c80a7,
        0xc7e87c7c67c7a57c7847c7637c7427c7217c7007c6df7c6be7c69e7c67d7c65d,
        0x7c63d7c61c7c5fc7c5dc7c5bd7c59d7c57d7c55e7c53e7c51f7c4ff7c4e07c4c,
        0x17c4a27c4837c4647c4467c4277c4087c3ea7c3cc7c3ad7c38f7c3717c3537c3,
        0x357c3177c2fa7c2dc7c2be7c2a17c2847c2667c2497c22c7c20f7c1f27c1d57c,
        0x1b87c19c7c17f7c1637c1467c12a7c10e7c0f17c0d57c0b97c09d7c0817c0667,
        0xc04a7c02e7c0137bff77bfdc7bfc17bfa67bf8a7bf6f7bf547bf397bf1f7bf04,
        0x7bee97becf7beb47be9a7be7f7be657be4b7be317be177bdfd7bde37bdc97bda,
        0xf7bd957bd7c7bd627bd497bd2f7bd167bcfd7bce47bcca7bcb17bc987bc807bc,
        0x677bc4e7bc357bc1d7bc047bbec7bbd37bbbb7bba37bb8a7bb727bb5a7bb427b,
        0xb2a7bb127bafb7bae37bacb7bab47ba9c7ba857ba6d7ba567ba3f7ba277ba107,
        0xb9f97b9e27b9cb7b9b47b99e7b9877b9707b9597b9437b92c7b9167b9007b8e9,
        0x7b8d37b8bd7b8a77b8917b87b7b8657b84f7b8397b8237b80e7b7f87b7e27b7c,
        0xd7b7b77b7a27b78d7b7777b7627b74d7b7387b7237b70e7b6f97b6e47b6cf7b6,
        0xbb7b6a67b6917b67d7b6687b6547b63f7b62b7b6177b6037b5ee7b5da7b5c67b,
        0x5b27b59e7b58a7b5777b5637b54f7b53b7b5287b5147b5017b4ed7b4da7b4c67,
        0xb4b37b4a07b48d7b47a7b4677b4547b4417b42e7b41b7b4087b3f57b3e37b3d0,
        0x7b3bd7b3ab7b3987b3867b3737b3617b34f7b33d7b32a7b3187b3067b2f47b2e,
        0x27b2d07b2be7b2ad7b29b7b2897b2777b2667b2547b2437b2317b2207b20f7b1,
        0xfd7b1ec7b1db7b1ca7b1b87b1a77b1967b1857b1747b1647b1537b1427b1317b,
        0x1207b1107b0ff7b0ef7b0de7b0ce7b0bd7b0ad7b09d7b08c7b07c7b06c7b05c7,
        0xb04c7b03c7b02c7b01c7b00c7affc7afed7afdd7afcd7afbd7afae7af9e7af8f,
        0x7af7f7af707af617af517af427af337af247af147af057aef67aee77aed87aec,
        0x97aeba7aeac7ae9d7ae8e7ae7f7ae717ae627ae547ae457ae377ae287ae1a7ae,
        0x0b7adfd7adef7ade17add37adc47adb67ada87ad9a7ad8c7ad7e7ad717ad637a,
        0xd557ad477ad3a7ad2c7ad1e7ad117ad037acf67ace87acdb7acce7acc07acb37,
        0xaca67ac997ac8c7ac7e7ac717ac647ac577ac4a7ac3e7ac317ac247ac177ac0a,
        0x7abfe7abf17abe57abd87abcb7abbf7abb37aba67ab9a7ab8e7ab817ab757ab6,
        0x97ab5d7ab517ab457ab397ab2d7ab217ab157ab097aafd7aaf17aae67aada7aa,
        0xce7aac37aab77aaac7aaa07aa957aa897aa7e7aa727aa677aa5c7aa517aa467a,
        0xa3a7aa2f7aa247aa197aa0e7aa037a9f87a9ee7a9e37a9d87a9cd7a9c37a9b87,
        0xa9ad7a9a37a9987a98e7a9837a9797a96e7a9647a95a7a94f7a9457a93b7a931,
        0x7a9277a91d7a9137a9097a8ff7a8f57a8eb7a8e17a8d77a8ce7a8c47a8ba7a8b,
        0x07a8a77a89d7a8947a88a7a8817a8777a86e7a8657a85b7a8527a8497a8407a8,
        0x377a82d7a8247a81b7a8127a8097a8017a7f87a7ef7a7e67a7dd7a7d57a7cc7a,
        0x7c37a7bb7a7b27a7a97a7a17a7997a7907a7887a77f7a7777a76f7a7677a75e7,
        0xa7567a74e7a7467a73e7a7367a72e7a7267a71e7a7167a70f7a7077a6ff7a6f7,
        0x7a6f07a6e87a6e17a6d97a6d17a6ca7a6c37a6bb7a6b47a6ad7a6a57a69e7a69,
        0x77a6907a6897a6817a67a7a6737a66c7a6657a65f7a6587a6517a64a7a6437a6,
        0x3d7a6367a62f7a6297a6227a61c7a6157a60f7a6087a6027a5fc7a5f57a5ef7a,
        0x5e97a5e37a5dc7a5d67a5d07a5ca7a5c47a5be7a5b87a5b37a5ad7a5a77a5a17,
        0xa59b7a5967a5907a58a7a5857a57f7a57a7a5747a56f7a56a7a5647a55f7a55a,
        0x7a5547a54f7a54a7a5457a5407a53b7a5367a5317a52c7a5277a5227a51e7a51,
        0x97a5147a50f7a50b7a5067a5027a4fd7a4f87a4f47a4f07a4eb7a4e77a4e37a4,
        0xde7a4da7a4d67a4d27a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b67a4b27a4ae7a,
        0x4ab7a4a77a4a37a4a07a49c7a4987a4957a4917a48e7a48b7a4877a4847a4817,
        0xa47d7a47a7a4777a4747a4717a46e7a46b7a4687a4657a4627a45f7a45c7a45a,
        0x7a4577a4547a4527a44f7a44c7a44a7a4487a4457a4437a4407a43e7a43c7a43,
        0xa7a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4267a4247a4227a4,
        0x207a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 238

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
        checkHeight grid (reachTick 201 238) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 238 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 238 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P238
