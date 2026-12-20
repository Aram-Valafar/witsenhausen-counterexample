import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P238

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000837fe837f9837ef837e3837d2837be837a78378c8376d8374b83726836f,
        0xe836d2836a3836718363c83604835ca8358c8354c83509834c48347d83432833,
        0xe68339883348832f5832a18324b831f38319a8313f830e3830848302582fc582,
        0xf6382f0182e9d82e3882dd382d6d82d0682c9e82c3582bcc82b6282af882a8e8,
        0x2a23829b78294c828e082874828088279b8272f826c282656825e98257c82510,
        0x824a382437823ca8235e822f2822868221b821af82144820d98206e8200481f9,
        0xa81f3081ec781e5d81df581d8c81d2481cbc81c5581bee81b8781b2181abb81a,
        0x56819f18198c81928818c581861817fe8179c8173a816d88167781617815b681,
        0x557814f7814988143a813dc8137e81321812c5812688120d811b181157810fc8,
        0x10a28104980fef80f9780f3f80ee780e8f80e3880de280d8c80d3680ce180c8c,
        0x80c3880be480b9080b3d80aea80a9880a46809f5809a48095380903808b38086,
        0x380814807c58077780729806db8068e80641805f5805a98055d80512804c7804,
        0x7c80432803e88039f803558030c802c48027c80234801ed801a58015f8011880,
        0x0d28008c80047800027ffbd7ff787ff347fef07fead7fe6a7fe277fde47fda27,
        0xfd607fd1e7fcdd7fc9c7fc5b7fc1a7fbda7fb9a7fb5b7fb1b7fadc7fa9d7fa5f,
        0x7fa217f9e37f9a57f9677f92a7f8ed7f8b17f8747f8387f7fc7f7c17f7867f74,
        0xa7f7107f6d57f69b7f6617f6277f5ed7f5b47f57b7f5427f5097f4d17f4997f4,
        0x617f4297f3f27f3bb7f3847f34d7f3167f2e07f2aa7f2747f23f7f2097f1d47f,
        0x19f7f16a7f1367f1017f0cd7f0997f0657f0327effe7efcb7ef987ef667ef337,
        0xef017eecf7ee9d7ee6b7ee397ee087edd77eda67ed757ed447ed147ece47ecb4,
        0x7ec847ec547ec257ebf57ebc67eb977eb687eb3a7eb0b7eadd7eaaf7ea817ea5,
        0x37ea257e9f87e9cb7e99e7e9717e9447e9177e8eb7e8be7e8927e8667e83b7e8,
        0x0f7e7e37e7b87e78d7e7627e7377e70c7e6e27e6b77e68d7e6637e6397e60f7e,
        0x5e57e5bc7e5927e5697e5407e5177e4ee7e4c57e49d7e4747e44c7e4247e3fc7,
        0xe3d47e3ac7e3857e35d7e3367e30f7e2e87e2c17e29a7e2737e24d7e2267e200,
        0x7e1da7e1b47e18e7e1687e1427e11d7e0f87e0d27e0ad7e0887e0637e03e7e01,
        0xa7dff57dfd17dfac7df887df647df407df1c7def87ded57deb17de8e7de6b7de,
        0x487de247de027dddf7ddbc7dd997dd777dd547dd327dd107dcee7dccc7dcaa7d,
        0xc887dc677dc457dc247dc027dbe17dbc07db9f7db7e7db5d7db3d7db1c7dafb7,
        0xdadb7dabb7da9a7da7a7da5a7da3a7da1b7d9fb7d9db7d9bc7d99c7d97d7d95e,
        0x7d93f7d91f7d9007d8e27d8c37d8a47d8867d8677d8497d82a7d80c7d7ee7d7d,
        0x07d7b27d7947d7767d7597d73b7d71d7d7007d6e37d6c57d6a87d68b7d66e7d6,
        0x517d6347d6187d5fb7d5de7d5c27d5a67d5897d56d7d5517d5357d5197d4fd7d,
        0x4e17d4c57d4aa7d48e7d4727d4577d43c7d4207d4057d3ea7d3cf7d3b47d3997,
        0xd37e7d3647d3497d32e7d3147d2fa7d2df7d2c57d2ab7d2917d2777d25d7d243,
        0x7d2297d20f7d1f57d1dc7d1c27d1a97d18f7d1767d15d7d1447d12b7d1127d0f,
        0x97d0e07d0c77d0ae7d0957d07d7d0647d04c7d0337d01b7d0037cfeb7cfd37cf,
        0xba7cfa27cf8b7cf737cf5b7cf437cf2c7cf147cefc7cee57cece7ceb67ce9f7c,
        0xe887ce717ce5a7ce427ce2c7ce157cdfe7cde77cdd07cdba7cda37cd8d7cd767,
        0xcd607cd4a7cd337cd1d7cd077ccf17ccdb7ccc57ccaf7cc997cc847cc6e7cc58,
        0x7cc437cc2d7cc187cc027cbed7cbd87cbc27cbad7cb987cb837cb6e7cb597cb4,
        0x47cb2f7cb1b7cb067caf17cadd7cac87cab47ca9f7ca8b7ca777ca627ca4e7ca,
        0x3a7ca267ca127c9fe7c9ea7c9d67c9c27c9af7c99b7c9877c9747c9607c94d7c,
        0x9397c9267c9137c8ff7c8ec7c8d97c8c67c8b37c8a07c88d7c87a7c8677c8547,
        0xc8427c82f7c81c7c80a7c7f77c7e57c7d27c7c07c7ae7c79b7c7897c7777c765,
        0x7c7537c7417c72f7c71d7c70b7c6f97c6e87c6d67c6c47c6b37c6a17c6907c67,
        0xe7c66d7c65b7c64a7c6397c6287c6167c6057c5f47c5e37c5d27c5c17c5b07c5,
        0xa07c58f7c57e7c56d7c55d7c54c7c53c7c52b7c51b7c50a7c4fa7c4ea7c4d97c,
        0x4c97c4b97c4a97c4997c4897c4797c4697c4597c4497c4397c4297c41a7c40a7,
        0xc3fa7c3eb7c3db7c3cc7c3bc7c3ad7c39e7c38e7c37f7c3707c3617c3527c343,
        0x7c3347c3257c3167c3077c2f87c2e97c2da7c2cc7c2bd7c2ae7c2a07c2917c28,
        0x37c2747c2667c2577c2497c23b7c22c7c21e7c2107c2027c1f47c1e67c1d87c1,
        0xca7c1bc7c1ae7c1a07c1937c1857c1777c1697c15c7c14e7c1417c1337c1267c,
        0x1187c10b7c0fe7c0f17c0e37c0d67c0c97c0bc7c0af7c0a27c0957c0887c07b7,
        0xc06e7c0617c0547c0487c03b7c02e7c0227c0157c0097bffc7bff07bfe37bfd7,
        0x7bfcb7bfbe7bfb27bfa67bf9a7bf8d7bf817bf757bf697bf5d7bf517bf467bf3,
        0xa7bf2e7bf227bf167bf0b7beff7bef37bee87bedc7bed17bec57beba7beae7be,
        0xa37be987be8d7be817be767be6b7be607be557be4a7be3f7be347be297be1e7b,
        0xe137be087bdfe7bdf37bde87bdde7bdd37bdc87bdbe7bdb37bda97bd9f7bd947,
        0xbd8a7bd807bd757bd6b7bd617bd577bd4d7bd437bd397bd2f7bd257bd1b7bd11,
        0x7bd077bcfd7bcf37bcea7bce07bcd67bccd7bcc37bcba7bcb07bca77bc9d7bc9,
        0x47bc8a7bc817bc787bc6f7bc657bc5c7bc537bc4a7bc417bc387bc2f7bc267bc,
        0x1d7bc147bc0b7bc037bbfa7bbf17bbe87bbe07bbd77bbcf7bbc67bbbe7bbb57b,
        0xbad7bba47bb9c7bb947bb8b7bb837bb7b7bb737bb6b7bb627bb5a7bb527bb4a7,
        0xbb437bb3b7bb337bb2b7bb237bb1b7bb147bb0c7bb047bafd7baf57baee7bae6,
        0x7badf7bad77bad07bac87bac17baba7bab37baab7baa47ba9d7ba967ba8f7ba8,
        0x87ba817ba7a7ba737ba6c7ba657ba5f7ba587ba517ba4a7ba447ba3d7ba377ba,
        0x307ba297ba237ba1d7ba167ba107ba0a7ba037b9fd7b9f77b9f17b9ea7b9e47b,
        0x9de7b9d87b9d27b9cc7b9c67b9c17b9bb7b9b57b9af7b9a97b9a47b99e7b9987,
        0xb9937b98d7b9887b9827b97d7b9777b9727b96d7b9677b9627b95d7b9587b953,
        0x7b94e7b9497b9447b93f7b93a7b9357b9307b92b7b9267b9217b91d7b9187b91,
        0x37b90f7b90a7b9067b9017b8fd7b8f87b8f47b8ef7b8eb7b8e77b8e37b8de7b8,
        0xda7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8ba7b8b77b8b37b8af7b8ab7b,
        0x8a87b8a47b8a07b89d7b8997b8967b8927b88f7b88c7b8887b8857b8827b87f7,
        0xb87b7b8787b8757b8727b86f7b86c7b8697b8667b8647b8617b85e7b85b7b859,
        0x7b8567b8537b8517b84e7b84c7b8497b8477b8447b8427b8407b83d7b83b7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8257b8247b8227b8,
        0x207b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x837ff837fb837f4837e9837da837c8837b2837998377c8375c8373983712836e,
        0x8836ba8368a8365683620835e7835ab8356c8352a834e7834a0834578340c833,
        0xbf833708331e832cb832768321f831c68316c83110830b38305582ff582f9482,
        0xf3282ecf82e6b82e0682da082d3982cd182c6982c0082b9782b2d82ac382a588,
        0x29ed8298282916828aa8283e827d182765826f88268c8261f825b282546824d9,
        0x8246d824008239482328822bc82250821e5821798210e820a38203981fcf81f6,
        0x581efb81e9281e2981dc081d5881cf081c8881c2181bba81b5481aee81a8881a,
        0x23819bf8195a818f68189381830817cd8176b81709816a881647815e68158681,
        0x527814c8814698140b813ad81350812f3812968123a811df8118481129810cf8,
        0x10758101c80fc380f6b80f1380ebb80e6480e0d80db780d6180d0b80cb680c62,
        0x80c0e80bba80b6780b1480ac180a6f80a1d809cc8097b8092b808da8088b8083,
        0xb807ed8079e8075080702806b5806688061b805cf8058380537804ec804a1804,
        0x578040d803c38037a80331802e8802a08025880210801c9801828013b800f580,
        0x0af8006a800247ffdf7ff9b7ff567ff127fecf7fe8b7fe487fe057fdc37fd817,
        0xfd3f7fcfd7fcbc7fc7b7fc3b7fbfa7fbba7fb7a7fb3b7fafc7fabd7fa7e7fa40,
        0x7fa017f9c47f9867f9497f90c7f8cf7f8937f8567f81a7f7df7f7a37f7687f72,
        0xd7f6f27f6b87f67e7f6447f60a7f5d17f5977f55e7f5267f4ed7f4b57f47d7f4,
        0x457f40e7f3d67f39f7f3687f3327f2fb7f2c57f28f7f2597f2247f1ee7f1b97f,
        0x1847f1507f11b7f0e77f0b37f07f7f04b7f0187efe57efb27ef7f7ef4c7ef1a7,
        0xeee87eeb67ee847ee527ee217edef7edbe7ed8d7ed5d7ed2c7ecfc7eccc7ec9c,
        0x7ec6c7ec3c7ec0d7ebde7ebae7eb807eb517eb227eaf47eac67ea987ea6a7ea3,
        0xc7ea0f7e9e17e9b47e9877e95a7e92d7e9017e8d57e8a87e87c7e8507e8257e7,
        0xf97e7ce7e7a27e7777e74c7e7217e6f77e6cc7e6a27e6787e64e7e6247e5fa7e,
        0x5d07e5a77e57e7e5547e52b7e5027e4da7e4b17e4887e4607e4387e4107e3e87,
        0xe3c07e3987e3717e34a7e3227e2fb7e2d47e2ad7e2877e2607e2397e2137e1ed,
        0x7e1c77e1a17e17b7e1557e1307e10a7e0e57e0c07e09b7e0767e0517e02c7e00,
        0x77dfe37dfbe7df9a7df767df527df2e7df0a7dee77dec37dea07de7c7de597de,
        0x367de137ddf07ddcd7ddab7dd887dd667dd437dd217dcff7dcdd7dcbb7dc997d,
        0xc777dc567dc347dc137dbf27dbd17dbaf7db8f7db6e7db4d7db2c7db0c7daeb7,
        0xdacb7daab7da8a7da6a7da4a7da2a7da0b7d9eb7d9cb7d9ac7d98d7d96d7d94e,
        0x7d92f7d9107d8f17d8d27d8b37d8957d8767d8587d8397d81b7d7fd7d7df7d7c,
        0x17d7a37d7857d7677d74a7d72c7d70f7d6f17d6d47d6b77d69a7d67d7d6607d6,
        0x437d6267d6097d5ed7d5d07d5b47d5977d57b7d55f7d5437d5277d50b7d4ef7d,
        0x4d37d4b77d49c7d4807d4657d4497d42e7d4137d3f87d3dd7d3c27d3a77d38c7,
        0xd3717d3567d33c7d3217d3077d2ec7d2d27d2b87d29e7d2847d26a7d2507d236,
        0x7d21c7d2027d1e97d1cf7d1b67d19c7d1837d16a7d1507d1377d11e7d1057d0e,
        0xc7d0d37d0bb7d0a27d0897d0717d0587d0407d0277d00f7cff77cfdf7cfc67cf,
        0xae7cf967cf7f7cf677cf4f7cf377cf207cf087cef17ced97cec27ceab7ce937c,
        0xe7c7ce657ce4e7ce377ce207ce097cdf27cddc7cdc57cdae7cd987cd817cd6b7,
        0xcd557cd3e7cd287cd127ccfc7cce67ccd07ccba7cca47cc8e7cc797cc637cc4d,
        0x7cc387cc227cc0d7cbf87cbe27cbcd7cbb87cba37cb8e7cb797cb647cb4f7cb3,
        0xa7cb257cb107cafc7cae77cad27cabe7caaa7ca957ca817ca6d7ca587ca447ca,
        0x307ca1c7ca087c9f47c9e07c9cc7c9b97c9a57c9917c97e7c96a7c9567c9437c,
        0x9307c91c7c9097c8f67c8e37c8cf7c8bc7c8a97c8967c8847c8717c85e7c84b7,
        0xc8387c8267c8137c8017c7ee7c7dc7c7c97c7b77c7a57c7927c7807c76e7c75c,
        0x7c74a7c7387c7267c7147c7027c6f07c6df7c6cd7c6bb7c6aa7c6987c6877c67,
        0x57c6647c6537c6417c6307c61f7c60e7c5fd7c5ec7c5db7c5ca7c5b97c5a87c5,
        0x977c5867c5767c5657c5547c5447c5337c5237c5127c5027c4f27c4e17c4d17c,
        0x4c17c4b17c4a17c4917c4817c4717c4617c4517c4417c4317c4227c4127c4027,
        0xc3f37c3e37c3d47c3c47c3b57c3a57c3967c3877c3787c3687c3597c34a7c33b,
        0x7c32c7c31d7c30e7c2ff7c2f07c2e27c2d37c2c47c2b67c2a77c2987c28a7c27,
        0xb7c26d7c25e7c2507c2427c2347c2257c2177c2097c1fb7c1ed7c1df7c1d17c1,
        0xc37c1b57c1a77c1997c18c7c17e7c1707c1637c1557c1487c13a7c12d7c11f7c,
        0x1127c1047c0f77c0ea7c0dd7c0d07c0c27c0b57c0a87c09b7c08e7c0817c0747,
        0xc0687c05b7c04e7c0417c0357c0287c01b7c00f7c0027bff67bfe97bfdd7bfd1,
        0x7bfc47bfb87bfac7bfa07bf947bf877bf7b7bf6f7bf637bf577bf4b7bf407bf3,
        0x47bf287bf1c7bf107bf057bef97beee7bee27bed67becb7bec07beb47bea97be,
        0x9d7be927be877be7c7be717be657be5a7be4f7be447be397be2e7be237be197b,
        0xe0e7be037bdf87bdee7bde37bdd87bdce7bdc37bdb97bdae7bda47bd997bd8f7,
        0xbd857bd7a7bd707bd667bd5c7bd527bd487bd3e7bd347bd2a7bd207bd167bd0c,
        0x7bd027bcf87bcee7bce57bcdb7bcd17bcc87bcbe7bcb57bcab7bca27bc987bc8,
        0xf7bc867bc7c7bc737bc6a7bc617bc587bc4e7bc457bc3c7bc337bc2a7bc217bc,
        0x197bc107bc077bbfe7bbf57bbed7bbe47bbdb7bbd37bbca7bbc27bbb97bbb17b,
        0xba87bba07bb987bb8f7bb877bb7f7bb777bb6f7bb677bb5e7bb567bb4e7bb467,
        0xbb3f7bb377bb2f7bb277bb1f7bb177bb107bb087bb007baf97baf17baea7bae2,
        0x7badb7bad37bacc7bac57babd7bab67baaf7baa87baa17ba9a7ba927ba8b7ba8,
        0x47ba7d7ba777ba707ba697ba627ba5b7ba547ba4e7ba477ba407ba3a7ba337ba,
        0x2d7ba267ba207ba197ba137ba0d7ba067ba007b9fa7b9f47b9ee7b9e77b9e17b,
        0x9db7b9d57b9cf7b9c97b9c37b9be7b9b87b9b27b9ac7b9a77b9a17b99b7b9967,
        0xb9907b98b7b9857b9807b97a7b9757b96f7b96a7b9657b9607b95a7b9557b950,
        0x7b94b7b9467b9417b93c7b9377b9327b92d7b9297b9247b91f7b91a7b9167b91,
        0x17b90c7b9087b9037b8ff7b8fa7b8f67b8f27b8ed7b8e97b8e57b8e17b8dc7b8,
        0xd87b8d47b8d07b8cc7b8c87b8c47b8c07b8bc7b8b87b8b57b8b17b8ad7b8a97b,
        0x8a67b8a27b89f7b89b7b8987b8947b8917b88d7b88a7b8877b8837b8807b87d7,
        0xb87a7b8777b8747b8717b86e7b86b7b8687b8657b8627b85f7b85d7b85a7b857,
        0x7b8557b8527b84f7b84d7b84a7b8487b8467b8437b8417b83f7b83c7b83a7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8267b8257b8237b8217b8,
        0x207b81e7b81c7b81b7b8197b8187b8177b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 238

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
        checkHeight grid (reachTick 206 238) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 238 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 238 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P238
