import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P140

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006affc6afef6afd96afbc6af956af676af316aef26aeac6ae5e6ae086ada,
        0xb6ad476acdc6ac6a6abf16ab736aaee6aa636a9d36a93d6a8a36a8036a75e6a6,
        0xb66a6096a5586a4a36a3ea6a32f6a2706a1ae6a0ea6a02369f5969e8e69dc169,
        0xcf169c2069b4e69a7a699a4698ce697f76971e696456956c69492693b7692dc6,
        0x9201691256904a68f6e68e9268db768cdc68c0168b2668a4c6897268898687bf,
        0x686e66860e685366846068389682b4681df6810b6803767f6567e9367dc267cf,
        0x267c2267b5467a86679ba678ee67823677596768f675c7675006743967374672,
        0xaf671ec671296706766fa766ee766e2866d6a66cad66bf166b3566a7b669c266,
        0x909668526679b666e5666316657d664ca6641866367662b66620766158660ab6,
        0x5ffe65f5265ea765dfd65d5465cab65c0365b5d65ab765a126596d658ca65827,
        0x65785656e465644655a46550565467653ca6532e65292651f76515d650c36502,
        0xb64f9364efb64e6564dcf64d3a64ca564c1164b7e64aec64a5a649c964939648,
        0xa96481a6478c646fe64671645e564559644ce64443643b964330642a76421f64,
        0x197641116408a6400563f7f63efb63e7763df363d7163cee63c6d63beb63b6b6,
        0x3aeb63a6b639ec6396e638f063872637f663779636fd63682636076358d63513,
        0x6349a63421633a863330632b963242631cc63156630e06306b62ff762f8262f0,
        0xf62e9c62e2962db662d4562cd362c6262bf262b8162b1262aa262a34629c5629,
        0x57628e96287c6280f627a362737626cb62660625f56258b62521624b76244e62,
        0x3e56237d62315622ad62245621de6217862111620ac6204661fe161f7c61f176,
        0x1eb361e5061dec61d8961d2661cc461c6261c0061b9f61b3e61add61a7c61a1c,
        0x619bd6195d618fe6189f61841617e26178561727616ca6166d61610615b46155,
        0x8614fc614a161446613eb6139061336612dc6128361229611d0611776111f610,
        0xc76106f6101760fc060f6860f1260ebb60e6560e0f60db960d6360d0e60cb960,
        0xc6460c1060bbc60b6860b1460ac160a6e60a1b609c86097660923608d1608806,
        0x082e607dd6078c6073c606eb6069b6064b605fb605ac6055c6050d604bf60470,
        0x60422603d46038660338602eb6029d6025060204601b76016b6011f600d36008,
        0x76003c5fff05ffa55ff5b5ff105fec65fe7b5fe315fde85fd9e5fd555fd0c5fc,
        0xc35fc7a5fc325fbe95fba15fb595fb115faca5fa835fa3c5f9f55f9ae5f9675f,
        0x9215f8db5f8955f84f5f80a5f7c45f77f5f73a5f6f55f6b15f66c5f6285f5e45,
        0xf5a05f55c5f5195f4d55f4925f44f5f40c5f3ca5f3875f3455f3035f2c15f27f,
        0x5f23e5f1fc5f1bb5f17a5f1395f0f95f0b85f0785f0375eff75efb85ef785ef3,
        0x85eef95eeba5ee7b5ee3c5edfd5edbf5ed805ed425ed045ecc65ec895ec4b5ec,
        0x0e5ebd05eb935eb565eb1a5eadd5eaa15ea645ea285e9ec5e9b05e9755e9395e,
        0x8fe5e8c25e8875e84c5e8125e7d75e79d5e7625e7285e6ee5e6b45e67a5e6415,
        0xe6075e5ce5e5955e55c5e5235e4ea5e4b25e4795e4415e4095e3d15e3995e361,
        0x5e32a5e2f25e2bb5e2845e24d5e2165e1df5e1a85e1725e13b5e1055e0cf5e09,
        0x95e0635e02e5dff85dfc35df8d5df585df235deee5deba5de855de515de1c5dd,
        0xe85ddb45dd805dd4c5dd185dce55dcb15dc7e5dc4b5dc185dbe55dbb25db7f5d,
        0xb4d5db1a5dae85dab65da845da525da205d9ee5d9bd5d98b5d95a5d9295d8f75,
        0xd8c75d8965d8655d8345d8045d7d45d7a35d7735d7435d7135d6e35d6b45d684,
        0x5d6555d6265d5f65d5c75d5985d56a5d53b5d50c5d4de5d4af5d4815d4535d42,
        0x55d3f75d3c95d39b5d36e5d3405d3135d2e65d2b95d28c5d25f5d2325d2055d1,
        0xd95d1ac5d1805d1545d1285d0fc5d0d05d0a45d0785d04d5d0215cff65cfca5c,
        0xf9f5cf745cf495cf1f5cef45cec95ce9f5ce745ce4a5ce205cdf65cdcc5cda25,
        0xcd785cd4e5cd255ccfb5ccd25cca95cc805cc575cc2e5cc055cbdc5cbb45cb8b,
        0x5cb635cb3a5cb125caea5cac25ca9a5ca725ca4b5ca235c9fb5c9d45c9ad5c98,
        0x65c95e5c9375c9115c8ea5c8c35c89c5c8765c8505c8295c8035c7dd5c7b75c7,
        0x915c76b5c7465c7205c6fa5c6d55c6b05c68a5c6655c6405c61b5c5f65c5d25c,
        0x5ad5c5895c5645c5405c51b5c4f75c4d35c4af5c48b5c4685c4445c4205c3fd5,
        0xc3d95c3b65c3935c3705c34d5c32a5c3075c2e45c2c25c29f5c27d5c25a5c238,
        0x5c2165c1f45c1d25c1b05c18e5c16c5c14b5c1295c1085c0e65c0c55c0a45c08,
        0x35c0625c0415c0205bfff5bfdf5bfbe5bf9e5bf7d5bf5d5bf3d5bf1d5befd5be,
        0xdd5bebd5be9d5be7e5be5e5be3f5be1f5be005bde15bdc25bda35bd845bd655b,
        0xd465bd285bd095bceb5bccc5bcae5bc905bc725bc545bc365bc185bbfa5bbdc5,
        0xbbbf5bba15bb845bb675bb495bb2c5bb0f5baf25bad55bab95ba9c5ba7f5ba63,
        0x5ba465ba2a5ba0e5b9f15b9d55b9b95b99d5b9825b9665b94a5b92f5b9135b8f,
        0x85b8dc5b8c15b8a65b88b5b8705b8555b83a5b8205b8055b7ea5b7d05b7b65b7,
        0x9b5b7815b7675b74d5b7335b7195b6ff5b6e65b6cc5b6b35b6995b6805b6675b,
        0x64d5b6345b61b5b6025b5ea5b5d15b5b85b5a05b5875b56f5b5565b53e5b5265,
        0xb50e5b4f65b4de5b4c65b4ae5b4975b47f5b4685b4505b4395b4225b40b5b3f4,
        0x5b3dd5b3c65b3af5b3985b3825b36b5b3555b33e5b3285b3125b2fc5b2e65b2d,
        0x05b2ba5b2a45b28e5b2795b2635b24e5b2385b2235b20e5b1f95b1e45b1cf5b1,
        0xba5b1a55b1905b17c5b1675b1535b13e5b12a5b1165b1025b0ee5b0da5b0c65b,
        0x0b25b09f5b08b5b0775b0645b0515b03d5b02a5b0175b0045aff15afde5afcc5,
        0xafb95afa65af945af815af6f5af5d5af4b5af395af265af155af035aef15aedf,
        0x5aece5aebc5aeab5ae9a5ae885ae775ae665ae555ae445ae335ae235ae125ae0,
        0x15adf15ade15add05adc05adb05ada05ad905ad805ad705ad605ad515ad415ad,
        0x325ad225ad135ad045acf55ace65acd75acc85acb95acaa5ac9c5ac8d5ac7f5a,
        0xc715ac625ac545ac465ac385ac2a5ac1c5ac0f5ac015abf35abe65abd85abcb5,
        0xabbe5abb15aba45ab975ab8a5ab7d5ab705ab645ab575ab4b5ab3e5ab325ab26,
        0x5ab1a5ab0e5ab025aaf65aaea5aadf5aad35aac85aabc5aab15aaa65aa9a5aa8,
        0xf5aa845aa7a5aa6f5aa645aa5a5aa4f5aa455aa3a5aa305aa265aa1c5aa125aa,
        0x085a9fe5a9f45a9eb5a9e15a9d85a9ce5a9c55a9bc5a9b35a9aa5a9a15a9985a,
        0x98f5a9875a97e5a9765a96d5a9655a95d5a9555a94d5a9455a93d5a9355a92e5,
        0xa9265a91f5a9185a9105a9095a9025a8fb5a8f45a8ed5a8e75a8e05a8d95a8d3,
        0x5a8cd5a8c65a8c05a8ba5a8b45a8ae5a8a95a8a35a89d5a8985a8935a88d5a88,
        0x85a8835a87e5a8795a8745a86f5a86b5a8665a8625a85d5a8595a8555a8515a8,
        0x4d5a8495a8455a8425a83e5a83b5a8375a8345a8315a82e5a82b5a8285a8255a,
        0x8235a8205a81d5a81b5a8195a8175a8155a8135a8115a80f5a80d5a80c5a80a5,
        0xa8095a8075a8065a8055a8045a8035a8035a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6affe6aff56afe46afcb6afa86af7e6af4c6af116aecf6ae856ae336add96ad7,
        0x96ad116aca36ac2d6abb26ab306aaa86aa1b6a9886a8f06a8536a7b06a70a6a6,
        0x5f6a5b06a4fd6a4466a38c6a2cf6a20f6a14c6a08669fbe69ef369e2769d5969,
        0xc8869bb769ae369a0e69939698626978a696b1695d8694fe69424693496926e6,
        0x9192690b768fdb68f0068e2468d4968c6e68b9368ab8689de689046882b68752,
        0x6867a685a2684cb683f46831e6824968174680a167fce67efc67e2a67d5a67c8,
        0xa67bbb67aed67a206795367888677bd676f46762b675636749c673d667311672,
        0x4d6718a670c86700766f4666e8766dc866d0b66c4e66b9366ad866a1e6696566,
        0x8ad667f6667406668b665d66652366471663bf6630e6625e661af66101660546,
        0x5fa865efc65e5265da865cff65c5765bb065b0965a64659bf6591b65878657d6,
        0x6573465694655f465554654b6654196537c652e065244651aa651106507764fd,
        0xe64f4764eb064e1a64d8464cef64c5b64bc864b3564aa364a1264981648f1648,
        0x62647d364745646b76462b6459e6451364488643fe64374642eb64263641db64,
        0x154640cd6404763fc263f3d63eb963e3563db263d2f63cad63c2c63bab63b2b6,
        0x3aab63a2c639ad6392f638b163834637b76373b636bf63644635ca63550634d6,
        0x6345d633e46336c632f56327d63207631916311b630a66303162fbc62f4962ed,
        0x562e6262df062d7d62d0c62c9b62c2a62bb962b4962ada62a6b629fc6298e629,
        0x20628b362846627d96276d62701626966262b625c062556624ec624836241962,
        0x3b162348622e16227962212621ab62145620de620796201361fae61f4a61ee56,
        0x1e8161e1e61dba61d5861cf561c9361c3161bcf61b6e61b0d61aad61a4c619ec,
        0x6198d6192d618cf6187061812617b461756616f86169b6163f615e2615866152,
        0xa614cf6147361418613be6136361309612af61256611fd611a46114b610f3610,
        0x9b6104360feb60f9460f3d60ee660e9060e3a60de460d8e60d3960ce460c8f60,
        0xc3a60be660b9260b3e60aea60a9760a44609f16099f6094c608fa608a9608576,
        0x0806607b56076460713606c36067360623605d36058460535604e66049760449,
        0x603fb603ad6035f60311602c4602776022a601dd6019160145600f9600ad6006,
        0x1600165ffcb5ff805ff355feeb5fea05fe565fe0d5fdc35fd795fd305fce75fc,
        0x9e5fc565fc0d5fbc55fb7d5fb355faee5faa65fa5f5fa185f9d15f98b5f9445f,
        0x8fe5f8b85f8725f82c5f7e75f7a25f75c5f7185f6d35f68e5f64a5f6065f5c25,
        0xf57e5f53a5f4f75f4b45f4715f42e5f3eb5f3a95f3665f3245f2e25f2a05f25f,
        0x5f21d5f1dc5f19b5f15a5f1195f0d85f0985f0585f0175efd85ef985ef585ef1,
        0x95eed95ee9a5ee5b5ee1d5edde5eda05ed615ed235ece55eca75ec6a5ec2c5eb,
        0xef5ebb25eb755eb385eafb5eabf5ea825ea465ea0a5e9ce5e9925e9575e91b5e,
        0x8e05e8a55e86a5e82f5e7f45e7ba5e77f5e7455e70b5e6d15e6975e65e5e6245,
        0xe5eb5e5b15e5785e53f5e5075e4ce5e4955e45d5e4255e3ed5e3b55e37d5e345,
        0x5e30e5e2d65e29f5e2685e2315e1fa5e1c45e18d5e1575e1205e0ea5e0b45e07,
        0xe5e0485e0135dfdd5dfa85df735df3e5df095ded45de9f5de6b5de365de025dd,
        0xce5dd9a5dd665dd325dcff5dccb5dc985dc645dc315dbfe5dbcb5db995db665d,
        0xb335db015dacf5da9d5da6b5da395da075d9d55d9a45d9725d9415d9105d8df5,
        0xd8ae5d87d5d84d5d81c5d7ec5d7bb5d78b5d75b5d72b5d6fb5d6cc5d69c5d66d,
        0x5d63d5d60e5d5df5d5b05d5815d5525d5235d4f55d4c65d4985d46a5d43c5d40,
        0xe5d3e05d3b25d3855d3575d32a5d2fc5d2cf5d2a25d2755d2485d21c5d1ef5d1,
        0xc35d1965d16a5d13e5d1125d0e65d0ba5d08e5d0625d0375d00b5cfe05cfb55c,
        0xf8a5cf5f5cf345cf095cedf5ceb45ce895ce5f5ce355ce0b5cde15cdb75cd8d5,
        0xcd635cd3a5cd105cce75ccbd5cc945cc6b5cc425cc195cbf15cbc85cb9f5cb77,
        0x5cb4e5cb265cafe5cad65caae5ca865ca5e5ca375ca0f5c9e85c9c05c9995c97,
        0x25c94b5c9245c8fd5c8d65c8b05c8895c8635c83c5c8165c7f05c7ca5c7a45c7,
        0x7e5c7585c7335c70d5c6e85c6c25c69d5c6785c6535c62e5c6095c5e45c5bf5c,
        0x59b5c5765c5525c52e5c5095c4e55c4c15c49d5c4795c4565c4325c40f5c3eb5,
        0xc3c85c3a45c3815c35e5c33b5c3185c2f65c2d35c2b05c28e5c26b5c2495c227,
        0x5c2055c1e35c1c15c19f5c17d5c15b5c13a5c1185c0f75c0d65c0b45c0935c07,
        0x25c0515c0305c0105bfef5bfce5bfae5bf8d5bf6d5bf4d5bf2d5bf0d5beed5be,
        0xcd5bead5be8e5be6e5be4e5be2f5be105bdf15bdd15bdb25bd935bd755bd565b,
        0xd375bd185bcfa5bcdc5bcbd5bc9f5bc815bc635bc455bc275bc095bbeb5bbce5,
        0xbbb05bb935bb755bb585bb3b5bb1e5bb015bae45bac75baaa5ba8e5ba715ba55,
        0x5ba385ba1c5ba005b9e35b9c75b9ab5b9905b9745b9585b93c5b9215b9055b8e,
        0xa5b8cf5b8b45b8995b87e5b8635b8485b82d5b8125b7f85b7dd5b7c35b7a85b7,
        0x8e5b7745b75a5b7405b7265b70c5b6f35b6d95b6bf5b6a65b68d5b6735b65a5b,
        0x6415b6285b60f5b5f65b5dd5b5c55b5ac5b5935b57b5b5635b54a5b5325b51a5,
        0xb5025b4ea5b4d25b4ba5b4a35b48b5b4745b45c5b4455b42d5b4165b3ff5b3e8,
        0x5b3d15b3ba5b3a45b38d5b3765b3605b3495b3335b31d5b3075b2f15b2db5b2c,
        0x55b2af5b2995b2835b26e5b2585b2435b22e5b2185b2035b1ee5b1d95b1c45b1,
        0xaf5b19b5b1865b1715b15d5b1495b1345b1205b10c5b0f85b0e45b0d05b0bc5b,
        0x0a85b0955b0815b06e5b05a5b0475b0345b0215b00e5affb5afe85afd55afc25,
        0xafb05af9d5af8b5af785af665af545af425af2f5af1e5af0c5aefa5aee85aed7,
        0x5aec55aeb45aea25ae915ae805ae6f5ae5e5ae4d5ae3c5ae2b5ae1a5ae0a5adf,
        0x95ade95add85adc85adb85ada85ad985ad885ad785ad685ad595ad495ad395ad,
        0x2a5ad1b5ad0b5acfc5aced5acde5accf5acc15acb25aca35ac955ac865ac785a,
        0xc695ac5b5ac4d5ac3f5ac315ac235ac155ac085abfa5abed5abdf5abd25abc45,
        0xabb75abaa5ab9d5ab905ab835ab775ab6a5ab5d5ab515ab455ab385ab2c5ab20,
        0x5ab145ab085aafc5aaf05aae45aad95aacd5aac25aab65aaab5aaa05aa955aa8,
        0xa5aa7f5aa745aa695aa5f5aa545aa4a5aa3f5aa355aa2b5aa215aa175aa0d5aa,
        0x035a9f95a9f05a9e65a9dc5a9d35a9ca5a9c15a9b75a9ae5a9a55a99d5a9945a,
        0x98b5a9835a97a5a9725a9695a9615a9595a9515a9495a9415a9395a9325a92a5,
        0xa9235a91b5a9145a90d5a9065a8ff5a8f85a8f15a8ea5a8e35a8dd5a8d65a8d0,
        0x5a8ca5a8c35a8bd5a8b75a8b15a8ac5a8a65a8a05a89b5a8955a8905a88b5a88,
        0x55a8805a87b5a8775a8725a86d5a8695a8645a8605a85b5a8575a8535a84f5a8,
        0x4b5a8475a8445a8405a83c5a8395a8365a8335a82f5a82c5a8295a8275a8245a,
        0x8215a81f5a81c5a81a5a8185a8165a8145a8125a8105a80e5a80c5a80b5a8095,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 140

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
        checkHeight grid (reachTick 74 140) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 140 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 140 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 140 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P140
