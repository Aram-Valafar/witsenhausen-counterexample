import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3df7a37d7a2dd7a2017a0ef79fb179e4379cb479b067993e797617957,
        0x8793827918478f8078d7c78b7778975787767857a783847819577fac77dc977b,
        0xee77a1b7784f7768b774ce773197716c76fc776e2876c9276b0176978767f776,
        0x67b76507763987622f760cd75f7175e1a75cc975b7d75a37758f5757b9756817,
        0x554f75420752f7751d2750b174f9474e7a74d6674c5474b4774a3d7493774834,
        0x7473574639745407444a74357742677417b7409173fa973ec573de373d0473c2,
        0x773b4d73a75739a0738cd737fc7372d7366173597734cf734097334573283731,
        0xc3731057304872f8e72ed572e1e72d6972cb572c0372b5372aa5729f87294c72,
        0x8a2727fa72753726ad7260972566724c57242572386722e97224d721b2721197,
        0x208071fe971f5371ebf71e2b71d9971d0771c7771be871b5a71acd71a41719b6,
        0x7192c718a37181b717947170e716897160571582714ff7147e713fd7137e712f,
        0xf7128171204711877110c710917101770f9e70f2670eae70e3770dc170d4c70c,
        0xd770c6370bf070b7e70b0c70a9b70a2b709bb7094c708dd7086f708027079670,
        0x72a706bf70654705ea7058070518704af70448703e17037a70314702af7024a7,
        0x01e6701827011e700bc7005a6fff86ff976ff366fed66fe766fe176fdb86fd5a,
        0x6fcfd6fc9f6fc436fbe66fb8a6fb2f6fad46fa7a6fa206f9c66f96d6f9146f8b,
        0xc6f8646f80d6f7b66f75f6f7096f6b36f65e6f6096f5b46f5606f50c6f4b86f4,
        0x656f4136f3c06f36e6f31d6f2cc6f27b6f22a6f1da6f18b6f13b6f0ec6f09d6f,
        0x04f6f0016efb36ef666ef196eecc6ee806ee346ede86ed9d6ed526ed076ecbd6,
        0xec726ec296ebdf6eb966eb4d6eb046eabc6ea746ea2c6e9e56e99e6e9576e910,
        0x6e8ca6e8846e83e6e7f96e7b46e76f6e72a6e6e66e6a26e65e6e61a6e5d76e59,
        0x46e5516e50f6e4cc6e48a6e4486e4076e3c66e3856e3446e3036e2c36e2836e2,
        0x436e2036e1c46e1856e1466e1076e0c96e08b6e04d6e00f6dfd26df946df576d,
        0xf1a6dede6dea16de656de296dded6ddb26dd766dd3b6dd006dcc56dc8b6dc516,
        0xdc176dbdd6dba36db696db306daf76dabe6da856da4d6da146d9dc6d9a46d96d,
        0x6d9356d8fe6d8c66d88f6d8586d8226d7eb6d7b56d77f6d7496d7136d6de6d6a,
        0x86d6736d63e6d6096d5d56d5a06d56c6d5386d5036d4d06d49c6d4686d4356d4,
        0x026d3cf6d39c6d3696d3376d3056d2d26d2a06d26e6d23d6d20b6d1da6d1a86d,
        0x1776d1466d1166d0e56d0b56d0846d0546d0246cff46cfc46cf956cf656cf366,
        0xcf076ced86cea96ce7a6ce4c6ce1d6cdef6cdc16cd936cd656cd376cd0a6ccdc,
        0x6ccaf6cc826cc556cc286cbfb6cbce6cba26cb766cb496cb1d6caf16cac56ca9,
        0xa6ca6e6ca436ca176c9ec6c9c16c9966c96b6c9416c9166c8ec6c8c16c8976c8,
        0x6d6c8436c8196c7f06c7c66c79d6c7736c74a6c7216c6f86c6cf6c6a66c67e6c,
        0x6556c62d6c6056c5dc6c5b46c58c6c5656c53d6c5156c4ee6c4c76c49f6c4786,
        0xc4516c42a6c4036c3dd6c3b66c3906c3696c3436c31d6c2f76c2d16c2ab6c285,
        0x6c2606c23a6c2156c1f06c1ca6c1a56c1806c15b6c1376c1126c0ed6c0c96c0a,
        0x56c0806c05c6c0386c0146bff06bfcd6bfa96bf856bf626bf3e6bf1b6bef86be,
        0xd56beb26be8f6be6c6be4a6be276be056bde26bdc06bd9e6bd7c6bd596bd386b,
        0xd166bcf46bcd26bcb16bc8f6bc6e6bc4d6bc2b6bc0a6bbe96bbc86bba86bb876,
        0xbb666bb466bb256bb056bae56bac46baa46ba846ba646ba446ba256ba056b9e5,
        0x6b9c66b9a66b9876b9686b9496b92a6b90b6b8ec6b8cd6b8ae6b8906b8716b85,
        0x36b8346b8166b7f86b7d96b7bb6b79d6b77f6b7626b7446b7266b7096b6eb6b6,
        0xce6b6b06b6936b6766b6596b63c6b61f6b6026b5e56b5c86b5ac6b58f6b5736b,
        0x5566b53a6b51e6b5026b4e66b4ca6b4ae6b4926b4766b45a6b43f6b4236b4086,
        0xb3ec6b3d16b3b66b39a6b37f6b3646b3496b32e6b3146b2f96b2de6b2c46b2a9,
        0x6b28f6b2746b25a6b2406b2266b20c6b1f26b1d86b1be6b1a46b18a6b1716b15,
        0x76b13e6b1246b10b6b0f26b0d86b0bf6b0a66b08d6b0746b05b6b0426b02a6b0,
        0x116aff96afe06afc86afaf6af976af7f6af666af4e6af366af1e6af066aeee6a,
        0xed76aebf6aea76ae906ae786ae616ae496ae326ae1b6ae046aded6add66adbf6,
        0xada86ad916ad7a6ad636ad4d6ad366ad206ad096acf36acdc6acc66acb06ac9a,
        0x6ac846ac6e6ac586ac426ac2c6ac166ac016abeb6abd66abc06abab6ab956ab8,
        0x06ab6b6ab566ab406ab2b6ab166ab026aaed6aad86aac36aaae6aa9a6aa856aa,
        0x716aa5c6aa486aa346aa1f6aa0b6a9f76a9e36a9cf6a9bb6a9a76a9936a9806a,
        0x96c6a9586a9456a9316a91e6a90a6a8f76a8e46a8d16a8bd6a8aa6a8976a8846,
        0xa8716a85e6a84c6a8396a8266a8146a8016a7ef6a7dc6a7ca6a7b76a7a56a793,
        0x6a7816a76f6a75d6a74b6a7396a7276a7156a7036a6f26a6e06a6ce6a6bd6a6a,
        0xc6a69a6a6896a6786a6666a6556a6446a6336a6226a6116a6006a5ef6a5df6a5,
        0xce6a5bd6a5ad6a59c6a58c6a57b6a56b6a55b6a54a6a53a6a52a6a51a6a50a6a,
        0x4fa6a4ea6a4da6a4ca6a4bb6a4ab6a49b6a48c6a47c6a46d6a45d6a44e6a43f6,
        0xa42f6a4206a4116a4026a3f36a3e46a3d56a3c66a3b76a3a96a39a6a38b6a37d,
        0x6a36e6a3606a3516a3436a3356a3276a3186a30a6a2fc6a2ee6a2e06a2d26a2c,
        0x46a2b76a2a96a29b6a28d6a2806a2726a2656a2576a24a6a23d6a2306a2226a2,
        0x156a2086a1fb6a1ee6a1e16a1d46a1c76a1bb6a1ae6a1a16a1956a1886a17c6a,
        0x16f6a1636a1576a14a6a13e6a1326a1266a11a6a10e6a1026a0f66a0ea6a0de6,
        0xa0d36a0c76a0bb6a0b06a0a46a0996a08d6a0826a0776a06b6a0606a0556a04a,
        0x6a03f6a0346a0296a01e6a0136a00969ffe69ff369fe969fde69fd469fc969fb,
        0xf69fb469faa69fa069f9669f8c69f8269f7869f6e69f6469f5a69f5069f4669f,
        0x3d69f3369f2a69f2069f1769f0d69f0469efb69ef169ee869edf69ed669ecd69,
        0xec469ebb69eb269ea969ea169e9869e8f69e8769e7e69e7669e6d69e6569e5d6,
        0x9e5469e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0c69e0569dfd69df5,
        0x69dee69de669ddf69dd869dd069dc969dc269dbb69db469dad69da669d9f69d9,
        0x869d9169d8a69d8369d7d69d7669d7069d6969d6369d5c69d5669d5069d4969d,
        0x4369d3d69d3769d3169d2b69d2569d1f69d1a69d1469d0e69d0969d0369cfe69,
        0xcf869cf369cee69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbc6,
        0x9cb769cb269cae69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x469c5169c4e69c4b69c4869c4569c4269c4069c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3f07a3ae7a32d7a26e7a1777a04f79ef879d7979bdb79a1f7984c796697947,
        0x97927f7907e78e7a78c7678a7278872786747847b782897809d77eb777cd877b,
        0x01779327776a775aa773f1772407709776ef576d5b76bc776a3b768b57673776,
        0x5bf7644d762e27617c7601d75ec475d7075c2175ad975995758567571c755e77,
        0x54b67538b75263751407502174f0674def74cdc74bcd74ac1749b9748b5747b4,
        0x746b6745bb744c4743d0742de741f0741057401c73f3673e5373d7373c9573bb,
        0x973ae073a0a739367386473794736c7735fb735327346b733a6732e373222731,
        0x63730a672fea72f3172e7972dc372d0f72c5c72bab72afc72a4e729a1728f772,
        0x84d727a6727007265b725b77251572475723d5723377229b721ff72165720cc7,
        0x203571f9e71f0971e7571de271d5071cbf71c2f71ba171b1371a87719fb71971,
        0x718e77185f717d771751716cb71647715c371540714be7143d713bd7133e712c,
        0x071242711c571149710ce7105470fdb70f6270eea70e7370dfc70d8670d1270c,
        0x9d70c2a70bb770b4570ad370a63709f27098370914708a670839707cc7076070,
        0x6f4706897061f705b57054c704e37047b70414703ad70347702e17027c702187,
        0x01b470150700ed7008b700296ffc76ff666ff066fea66fe476fde86fd896fd2b,
        0x6fcce6fc716fc146fbb86fb5d6fb026faa76fa4d6f9f36f9996f9406f8e86f89,
        0x06f8386f7e16f78a6f7346f6de6f6886f6336f5de6f58a6f5366f4e26f48f6f4,
        0x3c6f3e96f3976f3466f2f46f2a36f2536f2026f1b26f1636f1146f0c56f0766f,
        0x0286efda6ef8d6ef3f6eef36eea66ee5a6ee0e6edc26ed776ed2c6ece26ec976,
        0xec4d6ec046ebba6eb716eb296eae06ea986ea506ea096e9c16e97a6e9346e8ed,
        0x6e8a76e8616e81b6e7d66e7916e74c6e7086e6c46e6806e63c6e5f86e5b56e57,
        0x26e5306e4ed6e4ab6e4696e4286e3e66e3a56e3646e3236e2e36e2a36e2636e2,
        0x236e1e46e1a46e1656e1276e0e86e0aa6e06c6e02e6dff06dfb36df766df396d,
        0xefc6debf6de836de476de0b6ddcf6dd946dd596dd1e6dce36dca86dc6e6dc346,
        0xdbfa6dbc06db866db4d6db136dada6daa26da696da316d9f86d9c06d9886d951,
        0x6d9196d8e26d8ab6d8746d83d6d8076d7d06d79a6d7646d72e6d6f96d6c36d68,
        0xe6d6596d6246d5ef6d5ba6d5866d5526d51d6d4ea6d4b66d4826d44f6d41c6d3,
        0xe86d3b66d3836d3506d31e6d2eb6d2b96d2876d2566d2246d1f26d1c16d1906d,
        0x15f6d12e6d0fd6d0cd6d09c6d06c6d03c6d00c6cfdc6cfad6cf7d6cf4e6cf1e6,
        0xceef6cec06ce926ce636ce356ce066cdd86cdaa6cd7c6cd4e6cd206ccf36ccc6,
        0x6cc986cc6b6cc3e6cc116cbe56cbb86cb8c6cb5f6cb336cb076cadb6cab06ca8,
        0x46ca586ca2d6ca026c9d76c9ac6c9816c9566c92b6c9016c8d66c8ac6c8826c8,
        0x586c82e6c8046c7db6c7b16c7886c75f6c7356c70c6c6e36c6bb6c6926c6696c,
        0x6416c6196c5f06c5c86c5a06c5796c5516c5296c5026c4da6c4b36c48c6c4656,
        0xc43e6c4176c3f06c3c96c3a36c37c6c3566c3306c30a6c2e46c2be6c2986c273,
        0x6c24d6c2286c2026c1dd6c1b86c1936c16e6c1496c1246c1006c0db6c0b76c09,
        0x26c06e6c04a6c0266c0026bfde6bfbb6bf976bf746bf506bf2d6bf0a6bee66be,
        0xc36bea16be7e6be5b6be386be166bdf36bdd16bdaf6bd8d6bd6b6bd496bd276b,
        0xd056bce36bcc26bca06bc7f6bc5d6bc3c6bc1b6bbfa6bbd96bbb86bb976bb776,
        0xbb566bb356bb156baf56bad46bab46ba946ba746ba546ba356ba156b9f56b9d6,
        0x6b9b66b9976b9786b9586b9396b91a6b8fb6b8dc6b8be6b89f6b8806b8626b84,
        0x36b8256b8076b7e86b7ca6b7ac6b78e6b7706b7536b7356b7176b6fa6b6dc6b6,
        0xbf6b6a26b6846b6676b64a6b62d6b6106b5f46b5d76b5ba6b59e6b5816b5656b,
        0x5486b52c6b5106b4f46b4d86b4bc6b4a06b4846b4686b44c6b4316b4156b3fa6,
        0xb3df6b3c36b3a86b38d6b3726b3576b33c6b3216b3066b2ec6b2d16b2b66b29c,
        0x6b2826b2676b24d6b2336b2196b1ff6b1e56b1cb6b1b16b1976b17e6b1646b14,
        0xa6b1316b1186b0fe6b0e56b0cc6b0b36b09a6b0816b0686b04f6b0366b01d6b0,
        0x056afec6afd46afbb6afa36af8b6af726af5a6af426af2a6af126aefa6aee36a,
        0xecb6aeb36ae9c6ae846ae6d6ae556ae3e6ae276ae0f6adf86ade16adca6adb36,
        0xad9c6ad856ad6f6ad586ad416ad2b6ad146acfe6ace86acd16acbb6aca56ac8f,
        0x6ac796ac636ac4d6ac376ac216ac0c6abf66abe06abcb6abb56aba06ab8b6ab7,
        0x56ab606ab4b6ab366ab216ab0c6aaf76aae26aacd6aab96aaa46aa906aa7b6aa,
        0x676aa526aa3e6aa2a6aa156aa016a9ed6a9d96a9c56a9b16a99d6a98a6a9766a,
        0x9626a94f6a93b6a9276a9146a9016a8ed6a8da6a8c76a8b46a8a16a88e6a87b6,
        0xa8686a8556a8426a8306a81d6a80a6a7f86a7e56a7d36a7c16a7ae6a79c6a78a,
        0x6a7786a7666a7546a7426a7306a71e6a70c6a6fb6a6e96a6d76a6c66a6b46a6a,
        0x36a6916a6806a66f6a65e6a64d6a63b6a62a6a61a6a6096a5f86a5e76a5d66a5,
        0xc66a5b56a5a46a5946a5836a5736a5636a5526a5426a5326a5226a5126a5026a,
        0x4f26a4e26a4d26a4c26a4b36a4a36a4936a4846a4746a4656a4566a4466a4376,
        0xa4286a4196a40a6a3fa6a3eb6a3dd6a3ce6a3bf6a3b06a3a16a3936a3846a376,
        0x6a3676a3596a34a6a33c6a32e6a31f6a3116a3036a2f56a2e76a2d96a2cb6a2b,
        0xd6a2b06a2a26a2946a2876a2796a26c6a25e6a2516a2436a2366a2296a21c6a2,
        0x0f6a2026a1f56a1e86a1db6a1ce6a1c16a1b46a1a86a19b6a18e6a1826a1756a,
        0x1696a15d6a1506a1446a1386a12c6a1206a1146a1086a0fc6a0f06a0e46a0d86,
        0xa0cd6a0c16a0b56a0aa6a09e6a0936a0886a07c6a0716a0666a05b6a04f6a044,
        0x6a0396a02e6a0246a0196a00e6a00369ff969fee69fe369fd969fce69fc469fb,
        0xa69faf69fa569f9b69f9169f8769f7d69f7369f6969f5f69f5569f4b69f4269f,
        0x3869f2e69f2569f1b69f1269f0969eff69ef669eed69ee469edb69ed169ec869,
        0xec069eb769eae69ea569e9c69e9469e8b69e8269e7a69e7269e6969e6169e586,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0969e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc569dbe69db769db069da969da269d9b69d9,
        0x469d8d69d8769d8069d7969d7369d6c69d6669d5f69d5969d5369d4d69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0c69d0669d0069cfb69,
        0xcf669cf069ceb69ce669ce169cdb69cd669cd169ccc69cc869cc369cbe69cb96,
        0x9cb569cb069cab69ca769ca269c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6469c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 201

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
        checkHeight grid (reachTick 135 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 201 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 201 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 201 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 201 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 201 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 201 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P201
