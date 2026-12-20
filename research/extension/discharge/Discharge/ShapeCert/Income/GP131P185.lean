import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763f9763e5763c376393763577630f762b976258761eb76173760ef7606,
        0x375fcc75f2d75e8475dd475d1c75c5e75b9975ace759fd759297584f75772756,
        0x91755ad754c6753dc752f175203751157502574f3474e4374d5174c5f74b6d74,
        0xa7b7498974898747a7746b6745c7744d9743eb742fe74213741297404073f587,
        0x3e7273d8d73ca973bc773ae673a07739297384d737737369a735c3734ed73419,
        0x7334673275731a6730d87300b72f4172e7872db072cea72c2572b6272aa1729e,
        0x17292272865727aa726f07263772580724ca7241572362722b17220072152720,
        0xa471ff871f4d71ea371dfa71d5371cad71c0871b6571ac271a2171981718e271,
        0x845717a87170d71672715d971541714aa714147137f712eb71258711c6711357,
        0x10a57101670f8870efb70e6f70de470d5a70cd070c4870bc070b3970ab470a2e,
        0x709aa70927708a570823707a270722706a370624705a77052a704ae70432703b,
        0x77033e702c47024c701d47015d700e7700716fffc6ff886ff146fea16fe2e6fd,
        0xbd6fd4c6fcdb6fc6b6fbfc6fb8e6fb206fab26fa466f9d96f96e6f9036f8986f,
        0x82e6f7c56f75c6f6f46f68c6f6256f5bf6f5596f4f36f48e6f42a6f3c66f3626,
        0xf2ff6f29d6f23b6f1d96f1786f1186f0b86f0586eff96ef9b6ef3c6eedf6ee81,
        0x6ee256edc86ed6c6ed116ecb66ec5b6ec016eba76eb4e6eaf56ea9c6ea446e9e,
        0xc6e9956e93e6e8e76e8916e83b6e7e66e7916e73c6e6e86e6946e6416e5ed6e5,
        0x9b6e5486e4f66e4a46e4536e4026e3b16e3616e3116e2c16e2726e2236e1d46e,
        0x1866e1386e0ea6e09d6e0506e0036dfb76df6b6df1f6ded46de886de3e6ddf36,
        0xdda96dd5f6dd156dccc6dc836dc3a6dbf26dba96db616db1a6dad26da8b6da44,
        0x6d9fe6d9b86d9726d92c6d8e66d8a16d85c6d8186d7d36d78f6d74b6d7086d6c,
        0x46d6816d63e6d5fb6d5b96d5776d5356d4f36d4b26d4716d4306d3ef6d3af6d3,
        0x6e6d32e6d2ef6d2af6d2706d2316d1f26d1b36d1756d1366d0f86d0bb6d07d6d,
        0x0406d0036cfc66cf896cf4d6cf106ced46ce986ce5d6ce216cde66cdab6cd706,
        0xcd356ccfb6ccc16cc876cc4d6cc136cbda6cba06cb676cb2f6caf66cabd6ca85,
        0x6ca4d6ca156c9dd6c9a66c96e6c9376c9006c8c96c8926c85c6c8256c7ef6c7b,
        0x96c7846c74e6c7186c6e36c6ae6c6796c6446c6106c5db6c5a76c5736c53f6c5,
        0x0b6c4d86c4a46c4716c43e6c40b6c3d86c3a56c3736c3406c30e6c2dc6c2aa6c,
        0x2796c2476c2166c1e46c1b36c1826c1526c1216c0f06c0c06c0906c0606c0306,
        0xc0006bfd06bfa16bf726bf426bf136bee46beb66be876be586be2a6bdfc6bdce,
        0x6bda06bd726bd446bd176bce96bcbc6bc8f6bc626bc356bc086bbdc6bbaf6bb8,
        0x36bb576bb2b6baff6bad36baa76ba7c6ba506ba256b9fa6b9cf6b9a46b9796b9,
        0x4e6b9236b8f96b8cf6b8a46b87a6b8506b8276b7fd6b7d36b7aa6b7806b7576b,
        0x72e6b7056b6dc6b6b36b68a6b6626b6396b6116b5e96b5c16b5996b5716b5496,
        0xb5226b4fa6b4d36b4ab6b4846b45d6b4366b40f6b3e86b3c26b39b6b3756b34e,
        0x6b3286b3026b2dc6b2b66b2906b26a6b2456b21f6b1fa6b1d56b1af6b18a6b16,
        0x56b1416b11c6b0f76b0d26b0ae6b08a6b0656b0416b01d6aff96afd56afb16af,
        0x8e6af6a6af476af236af006aedd6aeba6ae976ae746ae516ae2e6ae0c6ade96a,
        0xdc76ada46ad826ad606ad3e6ad1c6acfa6acd86acb76ac956ac736ac526ac316,
        0xac0f6abee6abcd6abac6ab8b6ab6b6ab4a6ab296ab096aae86aac86aaa86aa87,
        0x6aa676aa476aa276aa086a9e86a9c86a9a96a9896a96a6a94b6a92b6a90c6a8e,
        0xd6a8ce6a8af6a8906a8726a8536a8346a8166a7f86a7d96a7bb6a79d6a77f6a7,
        0x616a7436a7256a7076a6ea6a6cc6a6af6a6916a6746a6576a6396a61c6a5ff6a,
        0x5e26a5c56a5a96a58c6a56f6a5536a5366a51a6a4fe6a4e16a4c56a4a96a48d6,
        0xa4716a4556a4396a41e6a4026a3e76a3cb6a3b06a3946a3796a35e6a3436a328,
        0x6a30d6a2f26a2d76a2bc6a2a26a2876a26d6a2526a2386a21d6a2036a1e96a1c,
        0xf6a1b56a19b6a1816a1676a14e6a1346a11a6a1016a0e76a0ce6a0b56a09b6a0,
        0x826a0696a0506a0376a01e6a00569fed69fd469fbb69fa369f8a69f7269f5a69,
        0xf4169f2969f1169ef969ee169ec969eb169e9969e8269e6a69e5369e3b69e246,
        0x9e0c69df569dde69dc669daf69d9869d8169d6a69d5369d3d69d2669d0f69cf9,
        0x69ce269ccc69cb569c9f69c8969c7269c5c69c4669c3069c1a69c0469bef69bd,
        0x969bc369bae69b9869b8369b6d69b5869b4269b2d69b1869b0369aee69ad969a,
        0xc469aaf69a9a69a8569a7169a5c69a4869a3369a1f69a0a699f6699e2699ce69,
        0x9b9699a5699916997d6996a69956699426992e6991b69907698f4698e0698cd6,
        0x98b9698a669893698806986d6985a6984769834698216980e697fb697e9697d6,
        0x697c4697b16979f6978c6977a697686975669744697316971f6970d696fc696e,
        0xa696d8696c6696b5696a369691696806966f6965d6964c6963b6962969618696,
        0x07695f6695e5695d4695c3695b3695a2695916958169570695606954f6953f69,
        0x52e6951e6950e694fe694ee694de694ce694be694ae6949e6948e6947f6946f6,
        0x945f694506944069431694226941269403693f4693e5693d6693c7693b8693a9,
        0x6939a6938b6937d6936e6935f693516934269334693256931769309692fb692e,
        0xc692de692d0692c2692b4692a6692986928b6927d6926f692626925469247692,
        0x396922c6921e6921169204691f7691ea691dd691d0691c3691b6691a96919c69,
        0x19069183691766916a6915d6915169144691386912c691206911369107690fb6,
        0x90ef690e3690d7690cc690c0690b4690a86909d69091690866907a6906f69063,
        0x690586904d69042690376902c69021690166900b6900068ff568fea68fe068fd,
        0x568fcb68fc068fb668fab68fa168f9768f8c68f8268f7868f6e68f6468f5a68f,
        0x5068f4668f3d68f3368f2968f1f68f1668f0c68f0368efa68ef068ee768ede68,
        0xed568ecb68ec268eb968eb068ea768e9f68e9668e8d68e8468e7c68e7368e6b6,
        0x8e6268e5a68e5268e4968e4168e3968e3168e2968e2168e1968e1168e0968e01,
        0x68dfa68df268dea68de368ddb68dd468dcc68dc568dbe68db768daf68da868da,
        0x168d9a68d9368d8c68d8668d7f68d7868d7268d6b68d6468d5e68d5868d5168d,
        0x4b68d4568d3e68d3868d3268d2c68d2668d2068d1a68d1568d0f68d0968d0468,
        0xcfe68cf968cf368cee68ce868ce368cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbb68cb668cb268cad68ca968ca468ca068c9b68c9768c9368c8e68c8a68c86,
        0x68c8268c7e68c7a68c7668c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x668c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763fd763ef763d4763ab7637576333762e47628876221761ae76131760a97601,
        0x775f7c75ed875e2b75d7775cbc75bfb75b3375a6575992758bb757e075700756,
        0x1e755387545075366752797518b7509c74fac74ebb74dc974cd774be574af374,
        0xa01749107481e7472e7463e7454f7446174374742887419d740b473fcb73ee47,
        0x3dfe73d1a73c3773b5673a7673998738bb737e0737067362e7355773482733af,
        0x732dd7320d7313e7307172fa672edc72e1372d4c72c8772bc372b0172a407298,
        0x1728c3728077274c72693725db725257246f723bc7230972258721a9720fa720,
        0x4d71fa271ef771e4e71da671d0071c5a71bb671b1371a71719d1719317189371,
        0x7f67175a716bf716257158d714f57145f713c971335712a17120f7117d710ed7,
        0x105d70fcf70f4170eb570e2970d9e70d1570c8c70c0470b7c70af670a71709ec,
        0x70969708e670864707e270762706e270663705e570568704eb70470703f57037,
        0xa7030170288702107019870122700ac700366ffc16ff4e6feda6fe676fdf56fd,
        0x846fd136fca36fc346fbc56fb566fae96fa7c6fa0f6f9a36f9386f8cd6f8636f,
        0x7fa6f7916f7286f6c06f6596f5f26f58c6f5266f4c16f45c6f3f86f3946f3316,
        0xf2ce6f26c6f20a6f1a96f1486f0e86f0886f0296efca6ef6b6ef0d6eeb06ee53,
        0x6edf66ed9a6ed3e6ece36ec886ec2e6ebd46eb7a6eb216eac86ea706ea186e9c,
        0x06e9696e9126e8bc6e8666e8106e7bb6e7666e7126e6be6e66a6e6176e5c46e5,
        0x716e51f6e4cd6e47c6e42a6e3da6e3896e3396e2e96e29a6e24a6e1fc6e1ad6e,
        0x15f6e1116e0c46e0766e02a6dfdd6df916df456def96deae6de636de186ddce6,
        0xdd846dd3a6dcf06dca76dc5e6dc166dbcd6db856db3e6daf66daaf6da686da21,
        0x6d9db6d9956d94f6d9096d8c46d87f6d83a6d7f56d7b16d76d6d7296d6e66d6a,
        0x36d6606d61d6d5da6d5986d5566d5146d4d36d4916d4506d40f6d3cf6d38e6d3,
        0x4e6d30e6d2cf6d28f6d2506d2116d1d26d1946d1566d1176d0da6d09c6d05e6d,
        0x0216cfe46cfa76cf6b6cf2e6cef26ceb66ce7a6ce3f6ce046cdc86cd8d6cd536,
        0xcd186ccde6cca46cc6a6cc306cbf66cbbd6cb846cb4b6cb126cada6caa16ca69,
        0x6ca316c9f96c9c16c98a6c9526c91b6c8e46c8ae6c8776c8416c80a6c7d46c79,
        0xe6c7696c7336c6fe6c6c96c6946c65f6c62a6c5f56c5c16c58d6c5596c5256c4,
        0xf16c4be6c48a6c4576c4246c3f16c3bf6c38c6c35a6c3276c2f56c2c36c2916c,
        0x2606c22e6c1fd6c1cc6c19b6c16a6c1396c1096c0d86c0a86c0786c0486c0186,
        0xbfe86bfb96bf896bf5a6bf2b6befc6becd6be9e6be706be416be136bde56bdb7,
        0x6bd896bd5b6bd2e6bd006bcd36bca66bc786bc4c6bc1f6bbf26bbc66bb996bb6,
        0xd6bb416bb156bae96babd6ba916ba666ba3a6ba0f6b9e46b9b96b98e6b9636b9,
        0x396b90e6b8e46b8ba6b88f6b8656b83b6b8126b7e86b7be6b7956b76c6b7426b,
        0x7196b6f06b6c86b69f6b6766b64e6b6256b5fd6b5d56b5ad6b5856b55d6b5356,
        0xb50e6b4e66b4bf6b4986b4706b4496b4226b3fc6b3d56b3ae6b3886b3616b33b,
        0x6b3156b2ef6b2c96b2a36b27d6b2586b2326b20d6b1e76b1c26b19d6b1786b15,
        0x36b12e6b1096b0e56b0c06b09c6b0776b0536b02f6b00b6afe76afc36afa06af,
        0x7c6af586af356af126aeee6aecb6aea86ae856ae626ae406ae1d6adfa6add86a,
        0xdb56ad936ad716ad4f6ad2d6ad0b6ace96acc76aca66ac846ac636ac416ac206,
        0xabff6abde6abbd6ab9c6ab7b6ab5a6ab3a6ab196aaf86aad86aab86aa986aa77,
        0x6aa576aa376aa186a9f86a9d86a9b86a9996a97a6a95a6a93b6a91c6a8fd6a8d,
        0xe6a8bf6a8a06a8816a8626a8446a8256a8076a7e86a7ca6a7ac6a78e6a7706a7,
        0x526a7346a7166a6f96a6db6a6bd6a6a06a6836a6656a6486a62b6a60e6a5f16a,
        0x5d46a5b76a59a6a57e6a5616a5456a5286a50c6a4ef6a4d36a4b76a49b6a47f6,
        0xa4636a4476a42c6a4106a3f46a3d96a3bd6a3a26a3876a36b6a3506a3356a31a,
        0x6a2ff6a2e46a2ca6a2af6a2946a27a6a25f6a2456a22b6a2106a1f66a1dc6a1c,
        0x26a1a86a18e6a1746a15a6a1416a1276a10e6a0f46a0db6a0c16a0a86a08f6a0,
        0x766a05d6a0446a02b6a01269ff969fe069fc869faf69f9769f7e69f6669f4e69,
        0xf3569f1d69f0569eed69ed569ebd69ea569e8e69e7669e5e69e4769e2f69e186,
        0x9e0069de969dd269dbb69da469d8d69d7669d5f69d4869d3169d1b69d0469ced,
        0x69cd769cc069caa69c9469c7e69c6769c5169c3b69c2569c0f69bfa69be469bc,
        0xe69bb869ba369b8d69b7869b6269b4d69b3869b2369b0d69af869ae369ace69a,
        0xb969aa569a9069a7b69a6669a5269a3d69a2969a1469a00699ec699d8699c469,
        0x9af6999b6998769974699606994c699386992569911698fd698ea698d6698c36,
        0x98b06989d698896987669863698506983d6982a6981869805697f2697e0697cd,
        0x697ba697a86979669783697716975f6974d6973a697286971669705696f3696e,
        0x1696cf696bd696ac6969a6968969677696666965569643696326962169610695,
        0xff695ee695dd695cc695bb695aa6959a69589695786956869557695476953769,
        0x5266951669506694f6694e6694d6694c6694b6694a6694966948769477694676,
        0x94586944869439694296941a6940b693fc693ec693dd693ce693bf693b0693a2,
        0x6939369384693756936769358693496933b6932d6931e6931069302692f3692e,
        0x5692d7692c9692bb692ad6929f692926928469276692696925b6924d69240692,
        0x3369225692186920b691fd691f0691e3691d6691c9691bc691af691a36919669,
        0x1896917d6917069163691576914b6913e6913269126691196910d69101690f56,
        0x90e9690dd690d1690c6690ba690ae690a3690976908b6908069075690696905e,
        0x69053690476903c69031690266901b690106900568ffb68ff068fe568fda68fd,
        0x068fc568fbb68fb068fa668f9c68f9168f8768f7d68f7368f6968f5f68f5568f,
        0x4b68f4168f3868f2e68f2468f1b68f1168f0868efe68ef568eec68ee268ed968,
        0xed068ec768ebe68eb568eac68ea368e9a68e9168e8968e8068e7868e6f68e676,
        0x8e5e68e5668e4d68e4568e3d68e3568e2d68e2568e1d68e1568e0d68e0568dfd,
        0x68df668dee68de668ddf68dd768dd068dc968dc168dba68db368dac68da568d9,
        0xe68d9768d9068d8968d8268d7c68d7568d6e68d6868d6168d5b68d5468d4e68d,
        0x4868d4268d3b68d3568d2f68d2968d2368d1d68d1868d1268d0c68d0668d0168,
        0xcfb68cf668cf068ceb68ce668ce168cdb68cd668cd168ccc68cc768cc268cbe6,
        0x8cb968cb468caf68cab68ca668ca268c9d68c9968c9568c9168c8c68c8868c84,
        0x68c8068c7c68c7868c7568c7168c6d68c6968c6668c6268c5f68c5b68c5868c5,
        0x568c5268c4e68c4b68c4868c4568c4268c4068c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 185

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
        checkHeight grid (reachTick 131 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 185 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 185 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 185 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 185 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 185 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 185 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P185
