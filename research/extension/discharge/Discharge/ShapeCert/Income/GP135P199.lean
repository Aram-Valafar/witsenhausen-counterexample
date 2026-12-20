import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079be679b9a79b1c79a6f7999679898797727962d794cc79352791c37902,
        0x678e7a78cc378b037893f78777785af783e57821b7805577e9277cd277b16779,
        0x5f777ad776007745a772b87711c76f8776df876c6f76aec7696e767f77668576,
        0x519763b376252760f675fa075e4f75d0375bbc75a7a7593d75804756d0755a07,
        0x54757534e7522b7510c74ff174eda74dc774cb774bab74aa37499e7489c7479e,
        0x746a2745aa744b5743c3742d4741e7740fe7401773f3373e5173d7273c9573bb,
        0xb73ae473a0e7393b7386a7379c736d0736057353d73477733b3732f073230731,
        0x72730b572ffa72f4172e8a72dd572d2172c6f72bbe72b0f72a62729b67290c72,
        0x863727bc7271672671725ce7252d7248c723ed72350722b3722187217e720e57,
        0x204e71fb871f2271e8e71dfc71d6a71cd971c4a71bbb71b2e71aa271a167198c,
        0x719037187a717f37176d716e771663715df7155c714da71459713d97135a712d,
        0xc7125e711e271166710eb7107070ff770f7e70f0670e8f70e1970da370d2e70c,
        0xba70c4670bd370b6170af070a7f70a0f709a070931708c370855707e87077c70,
        0x711706a67063b705d170568705007049870430703c970363702fd70298702347,
        0x01d07016c70109700a7700456ffe36ff826ff226fec26fe626fe036fda56fd47,
        0x6fce96fc8c6fc306fbd46fb786fb1d6fac26fa686fa0e6f9b46f95c6f9036f8a,
        0xb6f8536f7fc6f7a56f74e6f6f86f6a36f64e6f5f96f5a46f5506f4fc6f4a96f4,
        0x566f4046f3b26f3606f30e6f2bd6f26d6f21c6f1cc6f17d6f12d6f0de6f0906f,
        0x0426eff46efa66ef596ef0c6eebf6ee736ee276eddc6ed906ed456ecfb6ecb06,
        0xec666ec1d6ebd36eb8a6eb416eaf96eab16ea696ea216e9da6e9936e94c6e905,
        0x6e8bf6e8796e8346e7ee6e7a96e7646e7206e6db6e6976e6546e6106e5cd6e58,
        0xa6e5476e5056e4c36e4816e43f6e3fd6e3bc6e37b6e33a6e2fa6e2ba6e27a6e2,
        0x3a6e1fb6e1bb6e17c6e13d6e0ff6e0c06e0826e0446e0076dfc96df8c6df4f6d,
        0xf126ded66de996de5d6de216dde56ddaa6dd6f6dd336dcf96dcbe6dc836dc496,
        0xdc0f6dbd56db9c6db626db296daf06dab76da7e6da466da0d6d9d56d99d6d966,
        0x6d92e6d8f76d8c06d8896d8526d81b6d7e56d7af6d7796d7436d70d6d6d76d6a,
        0x26d66d6d6386d6036d5ce6d59a6d5666d5316d4fd6d4ca6d4966d4636d42f6d3,
        0xfc6d3c96d3966d3646d3316d2ff6d2cd6d29b6d2696d2376d2066d1d46d1a36d,
        0x1726d1416d1106d0e06d0af6d07f6d04f6d01f6cfef6cfbf6cf906cf606cf316,
        0xcf026ced36cea46ce756ce476ce196cdea6cdbc6cd8e6cd606cd336cd056ccd8,
        0x6ccaa6cc7d6cc506cc236cbf76cbca6cb9e6cb716cb456cb196caed6cac16ca9,
        0x56ca6a6ca3e6ca136c9e86c9bd6c9926c9676c93d6c9126c8e86c8bd6c8936c8,
        0x696c83f6c8156c7ec6c7c26c7996c76f6c7466c71d6c6f46c6cb6c6a36c67a6c,
        0x6526c6296c6016c5d96c5b16c5896c5616c5396c5126c4ea6c4c36c49c6c4756,
        0xc44e6c4276c4006c3d96c3b36c38c6c3666c3406c31a6c2f46c2ce6c2a86c282,
        0x6c25d6c2376c2126c1ec6c1c76c1a26c17d6c1586c1346c10f6c0ea6c0c66c0a,
        0x26c07d6c0596c0356c0116bfed6bfca6bfa66bf836bf5f6bf3c6bf186bef56be,
        0xd26beaf6be8c6be6a6be476be246be026bde06bdbd6bd9b6bd796bd576bd356b,
        0xd136bcf26bcd06bcae6bc8d6bc6c6bc4a6bc296bc086bbe76bbc66bba56bb856,
        0xbb646bb436bb236bb036bae26bac26baa26ba826ba626ba426ba226ba036b9e3,
        0x6b9c46b9a46b9856b9666b9476b9286b9096b8ea6b8cb6b8ac6b88e6b86f6b85,
        0x06b8326b8146b7f66b7d76b7b96b79b6b77d6b7606b7426b7246b7076b6e96b6,
        0xcc6b6ae6b6916b6746b6576b63a6b61d6b6006b5e36b5c76b5aa6b58d6b5716b,
        0x5556b5386b51c6b5006b4e46b4c86b4ac6b4906b4746b4596b43d6b4216b4066,
        0xb3eb6b3cf6b3b46b3996b37e6b3636b3486b32d6b3126b2f76b2dd6b2c26b2a8,
        0x6b28d6b2736b2596b23e6b2246b20a6b1f06b1d66b1bc6b1a36b1896b16f6b15,
        0x66b13c6b1236b1096b0f06b0d76b0be6b0a56b08c6b0736b05a6b0416b0286b0,
        0x106aff76afdf6afc66afae6af966af7d6af656af4d6af356af1d6af056aeed6a,
        0xed66aebe6aea66ae8f6ae776ae606ae486ae316ae1a6ae036adec6add46adbe6,
        0xada76ad906ad796ad626ad4c6ad356ad1f6ad086acf26acdb6acc56acaf6ac99,
        0x6ac836ac6d6ac576ac416ac2b6ac156ac006abea6abd56abbf6abaa6ab946ab7,
        0xf6ab6a6ab556ab406ab2a6ab166ab016aaec6aad76aac26aaae6aa996aa846aa,
        0x706aa5b6aa476aa336aa1f6aa0a6a9f66a9e26a9ce6a9ba6a9a66a9936a97f6a,
        0x96b6a9586a9446a9306a91d6a90a6a8f66a8e36a8d06a8bd6a8aa6a8966a8846,
        0xa8716a85e6a84b6a8386a8266a8136a8006a7ee6a7db6a7c96a7b76a7a46a792,
        0x6a7806a76e6a75c6a74a6a7386a7266a7146a7036a6f16a6df6a6ce6a6bc6a6a,
        0xb6a69a6a6886a6776a6666a6556a6436a6326a6216a6106a6006a5ef6a5de6a5,
        0xcd6a5bd6a5ac6a59c6a58b6a57b6a56a6a55a6a54a6a53a6a5296a5196a5096a,
        0x4f96a4e96a4da6a4ca6a4ba6a4aa6a49b6a48b6a47c6a46c6a45d6a44d6a43e6,
        0xa42f6a4206a4116a4026a3f36a3e46a3d56a3c66a3b76a3a86a39a6a38b6a37c,
        0x6a36e6a35f6a3516a3436a3346a3266a3186a30a6a2fc6a2ee6a2e06a2d26a2c,
        0x46a2b66a2a86a29b6a28d6a2806a2726a2656a2576a24a6a23c6a22f6a2226a2,
        0x156a2086a1fb6a1ee6a1e16a1d46a1c76a1ba6a1ae6a1a16a1946a1886a17b6a,
        0x16f6a1636a1566a14a6a13e6a1326a1256a1196a10d6a1016a0f66a0ea6a0de6,
        0xa0d26a0c76a0bb6a0af6a0a46a0986a08d6a0826a0766a06b6a0606a0556a04a,
        0x6a03f6a0346a0296a01e6a0136a00869ffe69ff369fe869fde69fd369fc969fb,
        0xf69fb469faa69fa069f9669f8c69f8169f7769f6e69f6469f5a69f5069f4669f,
        0x3d69f3369f2969f2069f1669f0d69f0469efa69ef169ee869edf69ed669ecd69,
        0xec469ebb69eb269ea969ea169e9869e8f69e8769e7e69e7669e6d69e6569e5c6,
        0x9e5469e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0c69e0569dfd69df5,
        0x69dee69de669ddf69dd869dd069dc969dc269dbb69db369dac69da569d9e69d9,
        0x869d9169d8a69d8369d7d69d7669d6f69d6969d6369d5c69d5669d5069d4969d,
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
        0x79bf379bc079b5b79ac579a027991679804796ce7957b7940d79289790f278f4,
        0xd78d9c78be078a1e7885878690784c7782fd7813577f7177daf77bf177a37778,
        0x83776d47752a77386771e87705076ebe76d3176bab76a2b768b07673c765cd76,
        0x46476300761a27604975ef675da875c5e75b1a759da7589f7576975637755097,
        0x53e0752bc7519b7507e74f6574e5074d3e74c3074b2674a207491c7481c7471f,
        0x746257452f7443b7434a7425d741727408973fa473ec173de173d0373c2873b4,
        0xf73a78739a4738d273803737357366a735a1734d9734147335173290731d0731,
        0x137305772f9e72ee572e2f72d7a72cc772c1672b6672ab872a0c72961728b772,
        0x80f72768726c3726207257d724dc7243d7239e7230172265721cb72131720997,
        0x200271f6d71ed871e4571db371d2171c9171c0271b7471ae871a5c719d171947,
        0x718be71836717b07172a716a5716217159d7151b7149a714197139a7131b7129,
        0xd71220711a471128710ad7103470fba70f4270ecb70e5470dde70d6870cf470c,
        0x8070c0d70b9a70b2870ab770a47709d770968708fa7088c7081f707b27074670,
        0x6db70670706067059d70534704cc70464703fd7039670330702cb70266702017,
        0x019e7013a700d870075700146ffb36ff526fef26fe926fe336fdd46fd766fd18,
        0x6fcbb6fc5e6fc026fba66fb4a6faef6fa956fa3b6f9e16f9886f92f6f8d76f87,
        0xf6f8276f7d06f77a6f7236f6ce6f6786f6236f5ce6f57a6f5266f4d36f4806f4,
        0x2d6f3db6f3896f3376f2e66f2956f2446f1f46f1a46f1556f1066f0b76f0696f,
        0x01b6efcd6ef7f6ef326eee66ee996ee4d6ee016edb66ed6b6ed206ecd66ec8b6,
        0xec416ebf86ebaf6eb666eb1d6ead56ea8d6ea456e9fd6e9b66e96f6e9296e8e2,
        0x6e89c6e8566e8116e7cc6e7876e7426e6fd6e6b96e6756e6326e5ee6e5ab6e56,
        0x96e5266e4e46e4a16e4606e41e6e3dd6e39c6e35b6e31a6e2da6e29a6e25a6e2,
        0x1a6e1db6e19c6e15d6e11e6e0df6e0a16e0636e0256dfe86dfaa6df6d6df306d,
        0xef46deb76de7b6de3f6de036ddc86dd8c6dd516dd166dcdb6dca16dc666dc2c6,
        0xdbf26dbb86db7f6db456db0c6dad36da9a6da626da296d9f16d9b96d9816d94a,
        0x6d9126d8db6d8a46d86d6d8376d8006d7ca6d7946d75e6d7286d6f26d6bd6d68,
        0x76d6526d61d6d5e96d5b46d5806d54c6d5176d4e46d4b06d47c6d4496d4166d3,
        0xe36d3b06d37d6d34a6d3186d2e66d2b46d2826d2506d21e6d1ed6d1bc6d18b6d,
        0x15a6d1296d0f86d0c86d0976d0676d0376d0076cfd76cfa86cf786cf496cf1a6,
        0xceea6cebc6ce8d6ce5e6ce306ce016cdd36cda56cd776cd496cd1c6ccee6ccc1,
        0x6cc946cc676cc3a6cc0d6cbe06cbb46cb876cb5b6cb2f6cb036cad76caab6ca8,
        0x06ca546ca296c9fe6c9d26c9a76c97d6c9526c9276c8fd6c8d26c8a86c87e6c8,
        0x546c82a6c8016c7d76c7ad6c7846c75b6c7326c7096c6e06c6b76c68e6c6666c,
        0x63d6c6156c5ed6c5c56c59d6c5756c54d6c5266c4fe6c4d76c4af6c4886c4616,
        0xc43a6c4136c3ed6c3c66c3a06c3796c3536c32d6c3076c2e16c2bb6c2956c26f,
        0x6c24a6c2246c1ff6c1da6c1b56c1906c16b6c1466c1216c0fd6c0d86c0b46c09,
        0x06c06b6c0476c0236bfff6bfdc6bfb86bf946bf716bf4d6bf2a6bf076bee46be,
        0xc16be9e6be7b6be586be366be136bdf16bdce6bdac6bd8a6bd686bd466bd246b,
        0xd026bce16bcbf6bc9e6bc7c6bc5b6bc3a6bc196bbf76bbd76bbb66bb956bb746,
        0xbb546bb336bb136baf26bad26bab26ba926ba726ba526ba326ba136b9f36b9d3,
        0x6b9b46b9956b9756b9566b9376b9186b8f96b8da6b8bc6b89d6b87e6b8606b84,
        0x16b8236b8056b7e66b7c86b7aa6b78c6b76f6b7516b7336b7156b6f86b6da6b6,
        0xbd6b6a06b6836b6656b6486b62b6b60f6b5f26b5d56b5b86b59c6b57f6b5636b,
        0x5466b52a6b50e6b4f26b4d66b4ba6b49e6b4826b4666b44b6b42f6b4146b3f86,
        0xb3dd6b3c26b3a66b38b6b3706b3556b33a6b3206b3056b2ea6b2cf6b2b56b29a,
        0x6b2806b2666b24c6b2316b2176b1fd6b1e36b1c96b1b06b1966b17c6b1636b14,
        0x96b1306b1166b0fd6b0e46b0ca6b0b16b0986b07f6b0666b04e6b0356b01c6b0,
        0x036afeb6afd26afba6afa26af896af716af596af416af296af116aef96aee16a,
        0xeca6aeb26ae9a6ae836ae6b6ae546ae3d6ae256ae0e6adf76ade06adc96adb26,
        0xad9b6ad846ad6e6ad576ad406ad2a6ad136acfd6ace76acd06acba6aca46ac8e,
        0x6ac786ac626ac4c6ac366ac206ac0b6abf56abdf6abca6abb46ab9f6ab8a6ab7,
        0x46ab5f6ab4a6ab356ab206ab0b6aaf66aae16aacd6aab86aaa36aa8f6aa7a6aa,
        0x666aa516aa3d6aa296aa146aa006a9ec6a9d86a9c46a9b06a99c6a9896a9756a,
        0x9616a94e6a93a6a9276a9136a9006a8ed6a8d96a8c66a8b36a8a06a88d6a87a6,
        0xa8676a8546a8426a82f6a81c6a80a6a7f76a7e56a7d26a7c06a7ae6a79b6a789,
        0x6a7776a7656a7536a7416a72f6a71d6a70c6a6fa6a6e86a6d76a6c56a6b46a6a,
        0x26a6916a6806a66e6a65d6a64c6a63b6a62a6a6196a6086a5f76a5e66a5d66a5,
        0xc56a5b46a5a46a5936a5836a5726a5626a5526a5426a5316a5216a5116a5016a,
        0x4f16a4e26a4d26a4c26a4b26a4a36a4936a4836a4746a4646a4556a4466a4376,
        0xa4276a4186a4096a3fa6a3eb6a3dc6a3cd6a3be6a3b06a3a16a3926a3846a375,
        0x6a3676a3586a34a6a33c6a32d6a31f6a3116a3036a2f56a2e76a2d96a2cb6a2b,
        0xd6a2af6a2a26a2946a2866a2796a26b6a25e6a2506a2436a2366a2296a21b6a2,
        0x0e6a2016a1f46a1e76a1da6a1ce6a1c16a1b46a1a76a19b6a18e6a1826a1756a,
        0x1696a15c6a1506a1446a1386a12c6a11f6a1136a1076a0fc6a0f06a0e46a0d86,
        0xa0cc6a0c16a0b56a0aa6a09e6a0936a0876a07c6a0716a0666a05a6a04f6a044,
        0x6a0396a02e6a0236a0196a00e6a00369ff869fee69fe369fd969fce69fc469fb,
        0x969faf69fa569f9b69f9169f8769f7c69f7369f6969f5f69f5569f4b69f4169f,
        0x3869f2e69f2569f1b69f1269f0869eff69ef669eed69ee369eda69ed169ec869,
        0xebf69eb669eae69ea569e9c69e9369e8b69e8269e7a69e7169e6969e6169e586,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0969e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc569dbe69db769db069da969da269d9b69d9,
        0x469d8d69d8769d8069d7969d7369d6c69d6669d5f69d5969d5369d4c69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0b69d0669d0069cfb69,
        0xcf669cf069ceb69ce669ce169cdb69cd669cd169ccc69cc769cc369cbe69cb96,
        0x9cb569cb069cab69ca769ca269c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6369c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 199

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
        checkHeight grid (reachTick 135 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 199 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 199 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 199 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 199 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 199 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 199 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P199
