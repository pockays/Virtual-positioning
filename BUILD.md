# Reloc 鏋勫缓涓庡畨瑁呰鏄?
## 缁撹

涓嶉渶瑕?Mac銆傜紪璇戞斁鍒?GitHub 鐨?macOS runner 涓婂仛锛屼骇鐗╂槸涓€涓湭绛惧悕 `.ipa`锛屽啀鐢?Sideloadly 瑁呭埌鎵嬫満銆?
## 鏈湴宸插畬鎴愮殑閮ㄥ垎

- 鍩轰簬 `https://github.com/Reukix/Reloc`锛坢ain锛宍0c96a84`锛夛紝淇濈暀瀹屾暣涓婃父鍘嗗彶
- 鍑瘉鍦?`Reloc/Resources/MFi/{certificate.p7b, identity.pk8}`锛屼笖琚?`.gitignore` 蹇界暐锛?*涓嶄細杩涗粨搴?*
- 鎵撳寘閾捐矾宸叉牳瀵癸細宸ョ▼鎶婅鐩綍鎸?folder 鍨嬭祫婧愭暣浣撴嫹杩?bundle 鏍癸紝`CredentialStore.swift:618-620` 鐢?`subdirectory: "MFi"` 璇诲彇锛屼笌浣犲師鍖?`Reloc.app/MFi/` 甯冨眬涓€鑷?- 鏂板骞跺凡鎻愪氦锛歚build-ipa.sh`銆乣.github/workflows/build-ipa.yml`銆乣BUILD.md`

## 璺嚎 B锛欸itHub Actions 鍑?ipa锛堝綋鍓嶈蛋杩欐潯锛?
### 1. 寤轰竴涓┖浠撳簱

GitHub 鈫?New repository 鈫?鍚嶅瓧闅忔剰锛堝 `Reloc`锛夆啋 **涓嶈**鍕鹃€?README / .gitignore / license锛屼繚鎸佸畬鍏ㄧ┖鐧姐€?
> 閫?Public 鐨勮瘽 Actions 鏃堕暱瀹屽叏鍏嶈垂锛汸rivate 涔熻兘鐢紝浣?macOS runner 鎸?**10 鍊?*璁″垎閽燂紙鍏嶈垂棰濆害 2000 鍒嗛挓/鏈?鈮?200 鍒嗛挓 macOS锛夛紝涓€娆℃瀯寤轰竴鑸?5鈥?0 鍒嗛挓銆?
### 2. 鎺ㄤ唬鐮?
鍦ㄦ湰鏈烘墦寮€ PowerShell锛?
```powershell
cd C:\Users\IT\Documents\deepseek-harness\default-workspace\Reloc-src
git remote rename origin upstream
git remote add origin https://github.com/<浣犵殑鐢ㄦ埛鍚?/Reloc.git
git push -u origin main
```

鎺ㄩ€佹椂浼氬脊娴忚鍣ㄨ浣犵櫥褰?GitHub锛圙it Credential Manager锛夛紝鎺堟潈涓€娆″嵆鍙€?
### 3. 閰嶄袱涓?Secret

浠撳簱 鈫?**Settings 鈫?Secrets and variables 鈫?Actions 鈫?New repository secret**锛岄€愭潯鏂板缓锛堝悕瀛楀繀椤诲畬鍏ㄤ竴鑷达紝鍊煎彧绮橀偅娈?base64銆佸崟琛岋級锛?
| Name | Value |
| --- | --- |
| `MFI_CERT_B64` | `Reloc-MFi\MFi-credentials-base64.txt` 閲?`MFI_CERT_B64` 涓嬮潰閭ｈ |
| `MFI_KEY_B64` | 鍚屼竴鏂囦欢閲?`MFI_KEY_B64` 涓嬮潰閭ｈ |

閭ｄ釜 base64 鏂囦欢鏀惧湪**浠撳簱澶栭潰**锛坄..\Reloc-MFi\`锛夛紝灏辨槸涓轰簡涓嶄細琚鎻愪氦銆傜閽ュ埆璐磋繘浠讳綍 issue銆佽亰澶╂垨浠ｇ爜閲屻€?
### 4. 璺戞瀯寤?
浠撳簱 鈫?**Actions** 鈫?宸︿晶 `Build Unsigned IPA` 鈫?**Run workflow** 鈫?Run銆?
娴佺▼锛氳繕鍘熷嚟璇?鈫?`xcodegen generate` 鈫?`xcodebuild -scheme Reloc -configuration Release -sdk iphoneos CODE_SIGNING_ALLOWED=NO` 鈫?鎵撳寘 鈫?涓婁紶 artifact銆傚ぇ绾?5鈥?0 鍒嗛挓銆?
### 5. 涓嬭浇骞惰鍒版墜鏈?
1. 杩涜繖娆?run 鐨勯〉闈㈠簳閮紝涓嬭浇 artifact `Reloc-unsigned-ipa`锛堟槸涓?zip锛岃В鍘嬪緱鍒?`Reloc-unsigned.ipa`锛夈€?2. 鎸変笂涓€鏉℃秷鎭殑 Sideloadly 娴佺▼瑁咃細杩?USB 鈫?鎷?ipa 杩涘幓 鈫?濉?Apple ID 鈫?Start 鈫?鎵嬫満涓婁俊浠昏瘉涔?鈫?寮€寮€鍙戣€呮ā寮忋€?
鍏嶈垂 Apple ID 渚濇棫鏄?7 澶╂湁鏁堟湡锛屽埌鏈熼噸绛句竴娆″嵆鍙€?
## 璺嚎 A锛氭湁 Mac 鏃舵湰鍦版瀯寤?
```bash
cd Reloc-src
bash build-ipa.sh
# 浜х墿锛歜uild/Reloc-unsigned.ipa
```

鑴氭湰琛屼负锛氭鏌ュ嚟璇?鈫?鏈?xcodegen 灏?`xcodegen generate` 鈫?xcodebuild锛堜笉绛惧悕锛夆啋 ditto + zip 鎵撳寘銆?
## 娉ㄦ剰

- **涓嶈**鎶?`Reloc/Resources/MFi/` 閲岀殑涓や釜鏂囦欢鎻愪氦涓婂幓锛沗.gitignore` 宸茬粡鍦ㄦ尅锛屽埆鍒犻偅鍑犺銆?- 宸ヤ綔娴佹敞鍏ュ嚟璇佹椂鍙墦鍗版枃浠跺ぇ灏忥紝涓嶄細鍥炴樉鍐呭锛涘嚟璇佸彧瀛樺湪浜庡綋娆?runner 涓娿€?- 鎴戣繖鍙版満鍣ㄦ槸 Windows锛屾病鏈?Xcode锛?*娌℃硶棰勬紨缂栬瘧**銆傜涓€娆¤窇鑻ユ姤閿欙紝鎶婂け璐ユ楠ょ殑鏃ュ織璐寸粰鎴戯紝鎴戞寜鎶ラ敊鏀广€?- 浠撳簱 README 鍐欐槑椤圭洰宸插仠姝㈢淮鎶わ紱Releases 閲屾湁浣滆€呰嚜宸辩鐨勭幇鎴?ipa锛屼絾閭ｅ鍑瘉涓嶆槸浣犵殑銆?