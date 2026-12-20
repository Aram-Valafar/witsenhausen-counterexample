import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P124

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000066fff66ffc66ff666fee66fe466fd866fc966fb966fa666f9166f7a66f6,
        0x166f4666f2966f0966ee866ec466e9f66e7766e4d66e2266df566dc666d9466d,
        0x6166d2d66cf666cbe66c8466c4866c0a66bcb66b8a66b4866b0466abf66a7866,
        0xa2f669e56699a6694d668ff668b06685f6680d667ba6676566710666b9666616,
        0x6608665ae66553664f6664996643b663dc6637c6631b662ba66257661f466190,
        0x6612b660c66606065ff965f9165f2965ec065e5765ded65d8265d1765cac65c4,
        0x065bd365b6765af965a8c65a1e659af65940658d165862657f26578265712656,
        0xa165631655c06554e654dd6546b653fa6538865316652a465232651bf6514d65,
        0x0da6506864ff564f8264f1064e9d64e2a64db764d4564cd264c5f64bec64b7a6,
        0x4b0764a9564a22649b06493d648cb64859647e66477464702646916461f645ad,
        0x6453c644ca64459643e864377643066429664225641b564145640d56406563ff,
        0x663f8663f1763ea863e3963dca63d5c63ced63c7f63c1163ba463b3663ac963a,
        0x5c639ef6398263916638aa6383e637d263767636fb6369063625635bb6355063,
        0x4e66347c63413633a963340632d76326e632066319e63136630ce6306662fff6,
        0x2f9862f3162ecb62e6462dfe62d9962d3362cce62c6962c0462b9f62b3b62ad7,
        0x62a7362a0f629ac62949628e66288462821627bf6275d626fc6269a62639625d,
        0x86257862517624b762457623f86239862339622da6227c6221d621bf62161621,
        0x03620a66204961fec61f8f61f3361ed661e7a61e1f61dc361d6861d0d61cb261,
        0xc5761bfd61ba361b4961aef61a9661a3d619e46198b61933618da618826182b6,
        0x17d36177c61725616ce6167761621615ca615746151f614c9614746141f613ca,
        0x6137561321612cd6127961225611d16117e6112b610d8610856103360fe160f8,
        0xe60f3d60eeb60e9a60e4860df760da760d5660d0660cb560c6660c1660bc660b,
        0x7760b2860ad960a8a60a3b609ed6099f6095160903608b6608686081b607ce60,
        0x78260735606e96069d6065160605605b96056e60523604d86048d60442603f86,
        0x03ad603636031a602d0602866023d601f4601ab6016260119600d16008960041,
        0x5fff95ffb15ff6a5ff225fedb5fe945fe4d5fe075fdc05fd7a5fd345fcee5fca,
        0x85fc635fc1d5fbd85fb935fb4e5fb095fac55fa805fa3c5f9f85f9b45f9715f9,
        0x2d5f8ea5f8a65f8635f8205f7de5f79b5f7595f7165f6d45f6925f6515f60f5f,
        0x5ce5f58c5f54b5f50a5f4ca5f4895f4485f4085f3c85f3885f3485f3085f2c95,
        0xf2895f24a5f20b5f1cc5f18d5f14f5f1105f0d25f0945f0565f0185efda5ef9c,
        0x5ef5f5ef225eee45eea75ee6b5ee2e5edf15edb55ed795ed3c5ed005ecc55ec8,
        0x95ec4d5ec125ebd75eb9b5eb605eb265eaeb5eab05ea765ea3b5ea015e9c75e9,
        0x8d5e9545e91a5e8e15e8a75e86e5e8355e7fc5e7c35e78a5e7525e71a5e6e15e,
        0x6a95e6715e6395e6015e5ca5e5925e55b5e5245e4ed5e4b65e47f5e4485e4125,
        0xe3db5e3a55e36f5e3395e3035e2cd5e2975e2625e22c5e1f75e1c25e18d5e158,
        0x5e1235e0ee5e0ba5e0855e0515e01d5dfe95dfb55df815df4d5df1a5dee65deb,
        0x35de805de4c5de195dde75ddb45dd815dd4f5dd1c5dcea5dcb85dc865dc545dc,
        0x225dbf05dbbf5db8d5db5c5db2b5dafa5dac95da985da675da375da065d9d65d,
        0x9a55d9755d9455d9155d8e55d8b55d8865d8565d8275d7f85d7c85d7995d76a5,
        0xd73b5d70d5d6de5d6b05d6815d6535d6255d5f75d5c95d59b5d56d5d53f5d512,
        0x5d4e45d4b75d48a5d45d5d4305d4035d3d65d3a95d37d5d3505d3245d2f75d2c,
        0xb5d29f5d2735d2475d21c5d1f05d1c45d1995d16e5d1425d1175d0ec5d0c15d0,
        0x965d06c5d0415d0175cfec5cfc25cf985cf6e5cf445cf1a5cef05cec65ce9c5c,
        0xe735ce4a5ce205cdf75cdce5cda55cd7c5cd535cd2a5cd025ccd95ccb15cc895,
        0xcc605cc385cc105cbe85cbc05cb995cb715cb495cb225cafb5cad35caac5ca85,
        0x5ca5e5ca375ca115c9ea5c9c35c99d5c9765c9505c92a5c9045c8de5c8b85c89,
        0x25c86c5c8475c8215c7fc5c7d65c7b15c78c5c7675c7425c71d5c6f85c6d35c6,
        0xaf5c68a5c6665c6415c61d5c5f95c5d55c5b15c58d5c5695c5465c5225c4fe5c,
        0x4db5c4b85c4945c4715c44e5c42b5c4085c3e65c3c35c3a05c37e5c35b5c3395,
        0xc3175c2f45c2d25c2b05c28f5c26d5c24b5c2295c2085c1e65c1c55c1a45c182,
        0x5c1615c1405c11f5c0ff5c0de5c0bd5c09d5c07c5c05c5c03b5c01b5bffb5bfd,
        0xb5bfbb5bf9b5bf7b5bf5c5bf3c5bf1c5befd5bede5bebe5be9f5be805be615be,
        0x425be235be055bde65bdc75bda95bd8a5bd6c5bd4e5bd305bd125bcf45bcd65b,
        0xcb85bc9a5bc7c5bc5f5bc415bc245bc075bbe95bbcc5bbaf5bb925bb755bb595,
        0xbb3c5bb1f5bb035bae65baca5baae5ba915ba755ba595ba3d5ba215ba065b9ea,
        0x5b9ce5b9b35b9975b97c5b9615b9455b92a5b90f5b8f45b8d95b8be5b8a45b88,
        0x95b86f5b8545b83a5b81f5b8055b7eb5b7d15b7b75b79d5b7835b76a5b7505b7,
        0x365b71d5b7045b6ea5b6d15b6b85b69f5b6865b66d5b6545b63b5b6235b60a5b,
        0x5f25b5d95b5c15b5a95b5915b5795b5615b5495b5315b5195b5015b4ea5b4d25,
        0xb4bb5b4a35b48c5b4755b45e5b4475b4305b4195b4025b3ec5b3d55b3bf5b3a8,
        0x5b3925b37b5b3655b34f5b3395b3235b30d5b2f85b2e25b2cc5b2b75b2a15b28,
        0xc5b2765b2615b24c5b2375b2225b20d5b1f85b1e45b1cf5b1ba5b1a65b1925b1,
        0x7d5b1695b1555b1415b12d5b1195b1055b0f15b0dd5b0ca5b0b65b0a35b0905b,
        0x07c5b0695b0565b0435b0305b01d5b00a5aff85afe55afd35afc05afae5af9b5,
        0xaf895af775af655af535af415af2f5af1e5af0c5aefb5aee95aed85aec65aeb5,
        0x5aea45ae935ae825ae715ae605ae505ae3f5ae2e5ae1e5ae0d5adfd5aded5add,
        0xd5adcd5adbd5adad5ad9d5ad8d5ad7e5ad6e5ad5e5ad4f5ad405ad305ad215ad,
        0x125ad035acf45ace55acd75acc85acb95acab5ac9d5ac8e5ac805ac725ac645a,
        0xc565ac485ac3a5ac2c5ac1f5ac115ac035abf65abe95abdb5abce5abc15abb45,
        0xaba75ab9a5ab8e5ab815ab755ab685ab5c5ab4f5ab435ab375ab2b5ab1f5ab13,
        0x5ab075aafb5aaf05aae45aad95aacd5aac25aab75aaac5aaa15aa965aa8b5aa8,
        0x05aa755aa6b5aa605aa565aa4b5aa415aa375aa2d5aa235aa195aa0f5aa055a9,
        0xfc5a9f25a9e95a9df5a9d65a9cd5a9c45a9bb5a9b25a9a95a9a05a9975a98f5a,
        0x9865a97e5a9755a96d5a9655a95d5a9555a94d5a9455a93d5a9365a92e5a9275,
        0xa91f5a9185a9115a90a5a9035a8fc5a8f55a8ee5a8e85a8e15a8db5a8d45a8ce,
        0x5a8c85a8c25a8bc5a8b65a8b05a8aa5a8a55a89f5a89a5a8945a88f5a88a5a88,
        0x55a8805a87b5a8765a8715a86d5a8685a8645a8605a85b5a8575a8535a84f5a8,
        0x4b5a8485a8445a8405a83d5a8395a8365a8335a8305a82d5a82a5a8275a8245a,
        0x8225a81f5a81d5a81a5a8185a8165a8145a8125a8105a80f5a80d5a80b5a80a5,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x66fff66ffd66ff966ff266fe966fde66fd166fc166fb066f9c66f8666f6e66f5,
        0x466f3766f1966ef866ed666eb166e8b66e6266e3866e0b66ddd66dad66d7b66d,
        0x4766d1166cda66ca166c6666c2966beb66bab66b6966b2666ae166a9b66a5366,
        0xa0a669c06697366926668d76688766836667e36678f6673a666e46668d666346,
        0x65db6658066524664c86646a6640c663ac6634c662eb6628966226661c26615e,
        0x660f8660936602c65fc565f5d65ef465e8b65e2265db865d4d65ce265c7665c0,
        0xa65b9d65b3065ac265a54659e66597865909658996582a657ba6574a656d9656,
        0x69655f86558765516654a465432653c16534f652dd6526b651f8651866511365,
        0x0a16502e64fbc64f4964ed664e6364df164d7e64d0b64c9864c2664bb364b406,
        0x4ace64a5b649e96497664904648926481f647ad6473b646c964658645e664574,
        0x645036449264421643b06433f642ce6425d641ed6417d6410d6409d6402d63fb,
        0xe63f4e63edf63e7063e0163d9363d2463cb663c4863bda63b6d63aff63a9263a,
        0x25639b96394c638e063874638086379c63731636c66365b635f0635856351b63,
        0x4b163447633de633746330b632a36323a631d263169631026309a6303362fcb6,
        0x2f6562efe62e9762e3162dcb62d6662d0062c9b62c3662bd162b6d62b0962aa5,
        0x62a41629de6297a62917628b562852627f06278e6272c626cb6266a62609625a,
        0x862547624e76248762427623c8623696230a622ab6224c621ee6219062132620,
        0xd5620776201a61fbd61f6161f0461ea861e4c61df161d9561d3a61cdf61c8561,
        0xc2a61bd061b7661b1c61ac361a6961a10619b76195f61906618ae61856617ff6,
        0x17a761750616f9616a26164c615f56159f6154a614f46149e61449613f4613a0,
        0x6134b612f7612a36124f611fb611a86115461101610af6105c6100a60fb760f6,
        0x660f1460ec260e7160e2060dcf60d7e60d2e60cdd60c8d60c3e60bee60b9e60b,
        0x4f60b0060ab160a6360a14609c6609786092a608dd6088f60842607f5607a860,
        0x75b6070f606c3606776062b605df6059360548604fd604b2604676041d603d36,
        0x03886033e602f5602ab6026260218601cf601866013e600f5600ad600656001d,
        0x5ffd55ff8d5ff465feff5feb85fe715fe2a5fde45fd9d5fd575fd115fccb5fc8,
        0x55fc405fbfb5fbb55fb705fb2c5fae75faa35fa5e5fa1a5f9d65f9925f94f5f9,
        0x0b5f8c85f8855f8425f7ff5f7bc5f77a5f7385f6f55f6b35f6725f6305f5ee5f,
        0x5ad5f56c5f52b5f4ea5f4a95f4695f4285f3e85f3a85f3685f3285f2e95f2a95,
        0xf26a5f22b5f1ec5f1ad5f16e5f12f5f0f15f0b35f0755f0375eff95efbb5ef7e,
        0x5ef405ef035eec65ee895ee4c5ee105edd35ed975ed5a5ed1e5ece25eca75ec6,
        0xb5ec305ebf45ebb95eb7e5eb435eb085eacd5ea935ea595ea1e5e9e45e9aa5e9,
        0x705e9375e8fd5e8c45e88b5e8515e8185e7e05e7a75e76e5e7365e6fd5e6c55e,
        0x68d5e6555e61d5e5e65e5ae5e5775e53f5e5085e4d15e49a5e4645e42d5e3f65,
        0xe3c05e38a5e3545e31e5e2e85e2b25e27c5e2475e2125e1dc5e1a75e1725e13d,
        0x5e1095e0d45e09f5e06b5e0375e0035dfcf5df9b5df675df335df005decc5de9,
        0x95de665de335de005ddcd5dd9b5dd685dd365dd035dcd15dc9f5dc6d5dc3b5dc,
        0x095dbd85dba65db755db435db125dae15dab05da805da4f5da1e5d9ee5d9bd5d,
        0x98d5d95d5d92d5d8fd5d8cd5d89e5d86e5d83f5d80f5d7e05d7b15d7825d7535,
        0xd7245d6f55d6c75d6985d66a5d63c5d60e5d5e05d5b25d5845d5565d5285d4fb,
        0x5d4ce5d4a05d4735d4465d4195d3ec5d3bf5d3935d3665d33a5d30e5d2e15d2b,
        0x55d2895d25d5d2315d2065d1da5d1af5d1835d1585d12d5d1025d0d75d0ac5d0,
        0x815d0565d02c5d0015cfd75cfad5cf835cf595cf2f5cf055cedb5ceb15ce885c,
        0xe5e5ce355ce0c5cde25cdb95cd905cd685cd3f5cd165ccee5ccc55cc9d5cc745,
        0xcc4c5cc245cbfc5cbd45cbad5cb855cb5d5cb365cb0e5cae75cac05ca995ca72,
        0x5ca4b5ca245c9fd5c9d75c9b05c98a5c9635c93d5c9175c8f15c8cb5c8a55c87,
        0xf5c8595c8345c80e5c7e95c7c45c79e5c7795c7545c72f5c70a5c6e65c6c15c6,
        0x9c5c6785c6545c62f5c60b5c5e75c5c35c59f5c57b5c5575c5345c5105c4ed5c,
        0x4c95c4a65c4835c4605c43d5c41a5c3f75c3d45c3b25c38f5c36c5c34a5c3285,
        0xc3065c2e35c2c15c29f5c27e5c25c5c23a5c2195c1f75c1d65c1b45c1935c172,
        0x5c1515c1305c10f5c0ee5c0ce5c0ad5c08c5c06c5c04c5c02b5c00b5bfeb5bfc,
        0xb5bfab5bf8b5bf6b5bf4c5bf2c5bf0d5beed5bece5beaf5be905be715be525be,
        0x335be145bdf55bdd75bdb85bd9a5bd7b5bd5d5bd3f5bd215bd035bce55bcc75b,
        0xca95bc8b5bc6e5bc505bc335bc155bbf85bbdb5bbbe5bba15bb845bb675bb4a5,
        0xbb2e5bb115baf45bad85babc5ba9f5ba835ba675ba4b5ba2f5ba135b9f85b9dc,
        0x5b9c05b9a55b9895b96e5b9535b9385b91d5b9025b8e75b8cc5b8b15b8965b87,
        0xc5b8615b8475b82d5b8125b7f85b7de5b7c45b7aa5b7905b7775b75d5b7435b7,
        0x2a5b7105b6f75b6de5b6c45b6ab5b6925b6795b6615b6485b62f5b6165b5fe5b,
        0x5e65b5cd5b5b55b59d5b5855b56d5b5555b53d5b5255b50d5b4f65b4de5b4c75,
        0xb4af5b4985b4815b46a5b4525b43b5b4255b40e5b3f75b3e05b3ca5b3b35b39d,
        0x5b3875b3705b35a5b3445b32e5b3185b3025b2ed5b2d75b2c15b2ac5b2965b28,
        0x15b26c5b2575b2425b22d5b2185b2035b1ee5b1d95b1c55b1b05b19c5b1875b1,
        0x735b15f5b14b5b1375b1235b10f5b0fb5b0e75b0d45b0c05b0ad5b0995b0865b,
        0x0735b0605b04d5b03a5b0275b0145b0015afee5afdc5afc95afb75afa55af925,
        0xaf805af6e5af5c5af4a5af385af275af155af035aef25aee05aecf5aebe5aead,
        0x5ae9c5ae8a5ae7a5ae695ae585ae475ae375ae265ae165ae055adf55ade55add,
        0x55adc55adb55ada55ad955ad855ad765ad665ad575ad475ad385ad295ad1a5ad,
        0x0b5acfc5aced5acde5accf5acc15acb25aca45ac955ac875ac795ac6b5ac5d5a,
        0xc4f5ac415ac335ac255ac185ac0a5abfd5abef5abe25abd55abc85abbb5abae5,
        0xaba15ab945ab875ab7b5ab6e5ab625ab555ab495ab3d5ab315ab255ab195ab0d,
        0x5ab015aaf65aaea5aadf5aad35aac85aabc5aab15aaa65aa9b5aa905aa865aa7,
        0xb5aa705aa665aa5b5aa515aa465aa3c5aa325aa285aa1e5aa145aa0a5aa015a9,
        0xf75a9ed5a9e45a9db5a9d15a9c85a9bf5a9b65a9ad5a9a45a99c5a9935a98a5a,
        0x9825a97a5a9715a9695a9615a9595a9515a9495a9415a93a5a9325a92b5a9235,
        0xa91c5a9155a90d5a9065a8ff5a8f95a8f25a8eb5a8e55a8de5a8d85a8d15a8cb,
        0x5a8c55a8bf5a8b95a8b35a8ad5a8a85a8a25a89d5a8975a8925a88d5a8875a88,
        0x25a87d5a8795a8745a86f5a86b5a8665a8625a85d5a8595a8555a8515a84d5a8,
        0x495a8465a8425a83f5a83b5a8385a8355a8315a82e5a82b5a8285a8265a8235a,
        0x8205a81e5a81c5a8195a8175a8155a8135a8115a80f5a80e5a80c5a80b5a8095,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 124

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
        checkHeight grid (reachTick 74 124) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 124 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 124 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 124 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P124
