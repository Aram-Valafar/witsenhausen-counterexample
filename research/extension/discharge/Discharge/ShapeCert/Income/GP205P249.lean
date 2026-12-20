import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863f5863d38639b8634d862eb86276861ed86153860aa85ff185f2a85e5,
        0x885d7c85c9585ba685ab0859b4858b4857af856a78559c854918538385275851,
        0x678505984f4c84e4084d3584c2c84b2584a208491d8481d8471e846228452984,
        0x4328433e8424c8415d8407183f8883ea283dbe83cdd83bfe83b2283a49839738,
        0x389f837cd836fe8363283568834a0833db833188325783199830dc8302282f6a,
        0x82eb582e0182d4f82c9f82bf182b4682a9c829f48294d828a98280682765826c,
        0x6826288258c824f282459823c28232c822988220582173820e48205581fc881f,
        0x3c81eb281e2881da081d1a81c9481c1081b8d81b0b81a8b81a0b8198d8190f81,
        0x893818188179e81725816ad81636815c08154b814d781464813f181380813108,
        0x12a081232811c481157810eb810808101580fac80f4380edb80e7380e0d80da7,
        0x80d4280cde80c7a80c1780bb580b5480af380a9380a34809d58097780919808b,
        0xc8086080805807aa8074f806f58069c80644805ec805948053d804e780491804,
        0x3c803e7803938033f802ec8029980247801f5801a48015480103800b48006480,
        0x0167ffc77ff797ff2c7fedf7fe937fe477fdfb7fdb07fd657fd1a7fcd17fc877,
        0xfc3e7fbf57fbad7fb657fb1d7fad67fa8f7fa497fa037f9bd7f9787f9337f8ee,
        0x7f8aa7f8667f8237f7e07f79d7f75b7f7187f6d77f6957f6547f6137f5d37f59,
        0x37f5537f5137f4d47f4957f4577f4187f3da7f39d7f35f7f3227f2e57f2a97f2,
        0x6d7f2317f1f57f1ba7f17f7f1447f1097f0cf7f0957f05b7f0227efe87efaf7e,
        0xf777ef3e7ef067eece7ee967ee5f7ee287edf17edba7ed837ed4d7ed177ece17,
        0xecac7ec767ec417ec0c7ebd87eba37eb6f7eb3b7eb077ead47eaa17ea6d7ea3b,
        0x7ea087e9d57e9a37e9717e93f7e90e7e8dc7e8ab7e87a7e8497e8187e7e87e7b,
        0x87e7877e7587e7287e6f87e6c97e69a7e66b7e63c7e60e7e5df7e5b17e5837e5,
        0x557e5277e4fa7e4cd7e49f7e4727e4467e4197e3ec7e3c07e3947e3687e33c7e,
        0x3117e2e57e2ba7e28f7e2647e2397e20e7e1e47e1b97e18f7e1657e13b7e1117,
        0xe0e87e0be7e0957e06c7e0437e01a7dff17dfc87dfa07df787df507df287df00,
        0x7ded87deb07de897de627de3a7de137dded7ddc67dd9f7dd797dd527dd2c7dd0,
        0x67dce07dcba7dc947dc6f7dc497dc247dbff7dbda7dbb57db907db6b7db477db,
        0x227dafe7dada7dab67da927da6e7da4a7da267da037d9df7d9bc7d9997d9767d,
        0x9537d9307d90e7d8eb7d8c97d8a67d8847d8627d8407d81e7d7fc7d7da7d7b97,
        0xd7977d7767d7557d7337d7127d6f17d6d17d6b07d68f7d66f7d64e7d62e7d60e,
        0x7d5ed7d5cd7d5ae7d58e7d56e7d54e7d52f7d50f7d4f07d4d17d4b27d4937d47,
        0x47d4557d4367d4177d3f97d3da7d3bc7d39e7d37f7d3617d3437d3257d3087d2,
        0xea7d2cc7d2af7d2917d2747d2567d2397d21c7d1ff7d1e27d1c57d1a87d18c7d,
        0x16f7d1537d1367d11a7d0fe7d0e17d0c57d0a97d08d7d0727d0567d03a7d01f7,
        0xd0037cfe87cfcc7cfb17cf967cf7b7cf607cf457cf2a7cf0f7cef47ceda7cebf,
        0x7cea57ce8a7ce707ce567ce3b7ce217ce077cded7cdd37cdba7cda07cd867cd6,
        0xd7cd537cd3a7cd207cd077ccee7ccd57ccbc7cca37cc8a7cc717cc587cc3f7cc,
        0x277cc0e7cbf67cbdd7cbc57cbad7cb947cb7c7cb647cb4c7cb347cb1c7cb057c,
        0xaed7cad57cabe7caa67ca8f7ca777ca607ca497ca317ca1a7ca037c9ec7c9d57,
        0xc9be7c9a87c9917c97a7c9637c94d7c9367c9207c90a7c8f37c8dd7c8c77c8b1,
        0x7c89b7c8857c86f7c8597c8437c82d7c8187c8027c7ed7c7d77c7c27c7ac7c79,
        0x77c7827c76d7c7577c7427c72d7c7187c7037c6ef7c6da7c6c57c6b07c69c7c6,
        0x877c6737c65e7c64a7c6367c6217c60d7c5f97c5e57c5d17c5bd7c5a97c5957c,
        0x5817c56e7c55a7c5467c5337c51f7c50c7c4f87c4e57c4d27c4be7c4ab7c4987,
        0xc4857c4727c45f7c44c7c4397c4267c4137c4017c3ee7c3db7c3c97c3b67c3a4,
        0x7c3917c37f7c36d7c35b7c3487c3367c3247c3127c3007c2ee7c2dc7c2ca7c2b,
        0x97c2a77c2957c2847c2727c2607c24f7c23e7c22c7c21b7c2097c1f87c1e77c1,
        0xd67c1c57c1b47c1a37c1927c1817c1707c15f7c14f7c13e7c12d7c11d7c10c7c,
        0x0fc7c0eb7c0db7c0ca7c0ba7c0aa7c09a7c0897c0797c0697c0597c0497c0397,
        0xc0297c0197c00a7bffa7bfea7bfdb7bfcb7bfbb7bfac7bf9c7bf8d7bf7e7bf6e,
        0x7bf5f7bf507bf417bf317bf227bf137bf047bef57bee67bed77bec97beba7bea,
        0xb7be9c7be8e7be7f7be707be627be537be457be377be287be1a7be0c7bdfd7bd,
        0xef7bde17bdd37bdc57bdb77bda97bd9b7bd8d7bd7f7bd727bd647bd567bd487b,
        0xd3b7bd2d7bd207bd127bd057bcf77bcea7bcdd7bccf7bcc27bcb57bca87bc9b7,
        0xbc8e7bc817bc747bc677bc5a7bc4d7bc407bc337bc277bc1a7bc0d7bc017bbf4,
        0x7bbe87bbdb7bbcf7bbc27bbb67bbaa7bb9d7bb917bb857bb797bb6d7bb607bb5,
        0x47bb487bb3c7bb317bb257bb197bb0d7bb017baf67baea7bade7bad37bac77ba,
        0xbc7bab07baa57ba997ba8e7ba837ba777ba6c7ba617ba567ba4b7ba3f7ba347b,
        0xa297ba1e7ba147ba097b9fe7b9f37b9e87b9de7b9d37b9c87b9be7b9b37b9a87,
        0xb99e7b9947b9897b97f7b9747b96a7b9607b9567b94b7b9417b9377b92d7b923,
        0x7b9197b90f7b9057b8fb7b8f17b8e87b8de7b8d47b8cb7b8c17b8b77b8ae7b8a,
        0x47b89b7b8917b8887b87e7b8757b86c7b8637b8597b8507b8477b83e7b8357b8,
        0x2c7b8237b81a7b8117b8087b7ff7b7f67b7ee7b7e57b7dc7b7d37b7cb7b7c27b,
        0x7ba7b7b17b7a97b7a07b7987b7907b7877b77f7b7777b76f7b7667b75e7b7567,
        0xb74e7b7467b73e7b7367b72e7b7267b71e7b7177b70f7b7077b7007b6f87b6f0,
        0x7b6e97b6e17b6da7b6d27b6cb7b6c37b6bc7b6b57b6ae7b6a67b69f7b6987b69,
        0x17b68a7b6837b67c7b6757b66e7b6677b6607b6597b6527b64c7b6457b63e7b6,
        0x387b6317b62a7b6247b61d7b6177b6117b60a7b6047b5fe7b5f77b5f17b5eb7b,
        0x5e57b5df7b5d97b5d37b5cd7b5c77b5c17b5bb7b5b57b5af7b5a97b5a47b59e7,
        0xb5987b5937b58d7b5887b5827b57d7b5777b5727b56c7b5677b5627b55d7b557,
        0x7b5527b54d7b5487b5437b53e7b5397b5347b52f7b52a7b5257b5217b51c7b51,
        0x77b5127b50e7b5097b5057b5007b4fc7b4f77b4f37b4ee7b4ea7b4e67b4e17b4,
        0xdd7b4d97b4d57b4d17b4cd7b4c97b4c57b4c17b4bd7b4b97b4b57b4b17b4ae7b,
        0x4aa7b4a67b4a37b49f7b49b7b4987b4947b4917b48e7b48a7b4877b4847b4807,
        0xb47d7b47a7b4777b4747b4717b46e7b46b7b4687b4657b4627b45f7b45c7b45a,
        0x7b4577b4547b4527b44f7b44d7b44a7b4487b4457b4437b4417b43e7b43c7b43,
        0xa7b4387b4357b4337b4317b42f7b42d7b42b7b42a7b4287b4267b4247b4227b4,
        0x217b41f7b41e7b41c7b41a7b4197b4187b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40d7b40b7b40b7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863fa863e4863b7863748631c862b0862318619f860fe8604c85f8d85ec085de,
        0x985d0785c1c85b2a85a31859338583085729856208551585409852fb851ec850,
        0xdf84fd184ec584db984caf84ba784aa18499d8489b8479c8469e845a4844ac84,
        0x3b7842c4841d4840e683ffc83f1483e2f83d4c83c6d83b9083ab5839dd839088,
        0x38358376583697835cc835038343d83378832b7831f78313a8307f82fc682f0f,
        0x82e5a82da782cf782c4882b9b82af082a47829a0828fb82857827b5827158267,
        0x7825da8253f824a58240d82376822e18224e821bc8212b8209c8200e81f8281e,
        0xf681e6d81de481d5d81cd781c5281bce81b4c81acb81a4b819cc8194e818d181,
        0x855817db81761816e981671815fb81585815118149d8142a813b881348812d88,
        0x1269811fa8118d81121810b58104a80fe080f7780f0f80ea780e4080dda80d74,
        0x80d1080cac80c4980be680b8480b2380ac380a6380a04809a680948808eb8088,
        0xe80832807d78077c80722806c98067080617805c08056980512804bc80466804,
        0x11803bd8036980315802c2802708021e801cd8017c8012b800db8008c8003d7f,
        0xfee7ffa07ff537ff057feb97fe6c7fe217fdd57fd8a7fd407fcf57fcac7fc627,
        0xfc197fbd17fb897fb417fafa7fab37fa6c7fa267f9e07f99b7f9557f9117f8cc,
        0x7f8887f8457f8017f7be7f77c7f7397f6f77f6b67f6757f6347f5f37f5b37f57,
        0x37f5337f4f47f4b57f4767f4377f3f97f3bb7f37e7f3417f3047f2c77f28b7f2,
        0x4f7f2137f1d77f19c7f1617f1267f0ec7f0b27f0787f03e7f0057efcc7ef937e,
        0xf5a7ef227eeea7eeb27ee7a7ee437ee0c7edd57ed9f7ed687ed327ecfc7ecc67,
        0xec917ec5c7ec277ebf27ebbe7eb897eb557eb217eaee7eaba7ea877ea547ea21,
        0x7e9ef7e9bc7e98a7e9587e9267e8f57e8c37e8927e8617e8317e8007e7d07e79,
        0xf7e7707e7407e7107e6e17e6b17e6827e6547e6257e5f67e5c87e59a7e56c7e5,
        0x3e7e5117e4e37e4b67e4897e45c7e42f7e4037e3d67e3aa7e37e7e3527e3267e,
        0x2fb7e2cf7e2a47e2797e24e7e2237e1f97e1ce7e1a47e17a7e1507e1267e0fc7,
        0xe0d37e0a97e0807e0577e02e7e0057dfdd7dfb47df8c7df647df3c7df147deec,
        0x7dec47de9d7de757de4e7de277de007ddd97ddb27dd8c7dd657dd3f7dd197dcf,
        0x37dccd7dca77dc827dc5c7dc377dc117dbec7dbc77dba27db7e7db597db347db,
        0x107daec7dac87daa47da807da5c7da387da157d9f17d9ce7d9ab7d9887d9657d,
        0x9427d91f7d8fc7d8da7d8b77d8957d8737d8517d82f7d80d7d7eb7d7c97d7a87,
        0xd7877d7657d7447d7237d7027d6e17d6c07d69f7d67f7d65e7d63e7d61e7d5fe,
        0x7d5dd7d5bd7d59e7d57e7d55e7d53f7d51f7d5007d4e07d4c17d4a27d4837d46,
        0x47d4457d4277d4087d3ea7d3cb7d3ad7d38e7d3707d3527d3347d3167d2f97d2,
        0xdb7d2bd7d2a07d2827d2657d2487d22b7d20e7d1f17d1d47d1b77d19a7d17d7d,
        0x1617d1447d1287d10c7d0ef7d0d37d0b77d09b7d07f7d0647d0487d02c7d0117,
        0xcff57cfda7cfbf7cfa37cf887cf6d7cf527cf377cf1c7cf027cee77cecc7ceb2,
        0x7ce977ce7d7ce637ce487ce2e7ce147cdfa7cde07cdc77cdad7cd937cd797cd6,
        0x07cd467cd2d7cd147ccfa7cce17ccc87ccaf7cc967cc7d7cc657cc4c7cc337cc,
        0x1b7cc027cbea7cbd17cbb97cba17cb887cb707cb587cb407cb287cb107caf97c,
        0xae17cac97cab27ca9a7ca837ca6c7ca547ca3d7ca267ca0f7c9f87c9e17c9ca7,
        0xc9b37c99c7c9857c96f7c9587c9427c92b7c9157c8ff7c8e87c8d27c8bc7c8a6,
        0x7c8907c87a7c8647c84e7c8387c8237c80d7c7f77c7e27c7cc7c7b77c7a27c78,
        0xc7c7777c7627c74d7c7387c7237c70e7c6f97c6e47c6cf7c6bb7c6a67c6927c6,
        0x7d7c6697c6547c6407c62c7c6177c6037c5ef7c5db7c5c77c5b37c59f7c58b7c,
        0x5777c5647c5507c53c7c5297c5157c5027c4ef7c4db7c4c87c4b57c4a27c48e7,
        0xc47b7c4687c4557c4427c4307c41d7c40a7c3f77c3e57c3d27c3c07c3ad7c39b,
        0x7c3887c3767c3647c3517c33f7c32d7c31b7c3097c2f77c2e57c2d37c2c17c2b,
        0x07c29e7c28c7c27b7c2697c2587c2467c2357c2237c2127c2017c1f07c1de7c1,
        0xcd7c1bc7c1ab7c19a7c1897c1797c1687c1577c1467c1367c1257c1147c1047c,
        0x0f37c0e37c0d37c0c27c0b27c0a27c0917c0817c0717c0617c0517c0417c0317,
        0xc0217c0127c0027bff27bfe27bfd37bfc37bfb47bfa47bf957bf857bf767bf67,
        0x7bf577bf487bf397bf2a7bf1b7bf0c7befd7beee7bedf7bed07bec17beb27bea,
        0x47be957be867be787be697be5b7be4c7be3e7be2f7be217be137be057bdf67bd,
        0xe87bdda7bdcc7bdbe7bdb07bda27bd947bd867bd787bd6b7bd5d7bd4f7bd427b,
        0xd347bd277bd197bd0c7bcfe7bcf17bce37bcd67bcc97bcbc7bcae7bca17bc947,
        0xbc877bc7a7bc6d7bc607bc537bc477bc3a7bc2d7bc207bc147bc077bbfa7bbee,
        0x7bbe17bbd57bbc87bbbc7bbb07bba37bb977bb8b7bb7f7bb737bb667bb5a7bb4,
        0xe7bb427bb367bb2b7bb1f7bb137bb077bafb7baf07bae47bad87bacd7bac17ba,
        0xb67baaa7ba9f7ba947ba887ba7d7ba727ba667ba5b7ba507ba457ba3a7ba2f7b,
        0xa247ba197ba0e7ba037b9f87b9ee7b9e37b9d87b9cd7b9c37b9b87b9ae7b9a37,
        0xb9997b98e7b9847b97a7b96f7b9657b95b7b9507b9467b93c7b9327b9287b91e,
        0x7b9147b90a7b9007b8f67b8ed7b8e37b8d97b8cf7b8c67b8bc7b8b27b8a97b89,
        0xf7b8967b88d7b8837b87a7b8707b8677b85e7b8557b84c7b8427b8397b8307b8,
        0x277b81e7b8157b80c7b8047b7fb7b7f27b7e97b7e07b7d87b7cf7b7c77b7be7b,
        0x7b57b7ad7b7a57b79c7b7947b78b7b7837b77b7b7737b76a7b7627b75a7b7527,
        0xb74a7b7427b73a7b7327b72a7b7227b71b7b7137b70b7b7037b6fc7b6f47b6ed,
        0x7b6e57b6dd7b6d67b6cf7b6c77b6c07b6b87b6b17b6aa7b6a37b69c7b6947b68,
        0xd7b6867b67f7b6787b6717b66a7b6637b65d7b6567b64f7b6487b6427b63b7b6,
        0x347b62e7b6277b6217b61a7b6147b60d7b6077b6017b5fa7b5f47b5ee7b5e87b,
        0x5e27b5dc7b5d67b5d07b5ca7b5c47b5be7b5b87b5b27b5ac7b5a77b5a17b59b7,
        0xb5957b5907b58a7b5857b57f7b57a7b5747b56f7b56a7b5647b55f7b55a7b555,
        0x7b5507b54a7b5457b5407b53b7b5367b5317b52d7b5287b5237b51e7b5197b51,
        0x57b5107b50b7b5077b5027b4fe7b4f97b4f57b4f17b4ec7b4e87b4e47b4df7b4,
        0xdb7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b77b4b37b4af7b4ac7b,
        0x4a87b4a47b4a17b49d7b49a7b4967b4937b48f7b48c7b4897b4857b4827b47f7,
        0xb47c7b4787b4757b4727b46f7b46c7b4697b4667b4637b4617b45e7b45b7b458,
        0x7b4567b4537b4507b44e7b44b7b4497b4467b4447b4427b43f7b43d7b43b7b43,
        0x97b4377b4347b4327b4307b42e7b42c7b42b7b4297b4277b4257b4237b4227b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 249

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
        checkHeight grid (reachTick 205 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P249
