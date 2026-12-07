Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633289;
	b=fjklB66b5h9PQRjZzTjJd7PKOq7xE5OO/6ixQJsEIJegak1YaJPUglrHN+Yz4ij7T7s3
	 /u6o5QsOdjl0/cOmxmZZ5TwfLV0YIoz3siyWWg8FRB/NBGsj8lzcArS9jfttWlXMbNuWs
	 z8VEnKYOW1mr1Vh3WKQpguhCJINUe6gy4C9Mm0THMbkBqY6KFBjgHYzxcwZybFS/pnxgx
	 XlXjbNFFTTLk+LyjVlGceagqQoZyzs1jfqJDTGqXAaBwV9lX19l7dGySmdiIJZN/LOwHH
	 oWbHOHFiV/0QiBGUb9rb1uILaOnq7bRK3CsbHB0lrFW67OeRNtdSIxM482M30D2Zzpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hoiMpkpAdrWzxwHrTboi/HenTwVwZGF2Y/iCGTrZZ9g=;
	b=5OZJ1pZ6n1ClFLR1FHhxqXdXBa13xm6WgMhBdP2o4OLsXZfgMuH6mXjqmIG/iWRlF58d
	 fq3R1KkgM9QUUk272dGX0sHzPyxO3EYUngE6FfxF9wL9rmer3kg6FXVg8SsP74vAP2Zmu
	 qMjzHom4cjof55KXk81XWGbtT7VJkJhX/Nz1VpheL/1RUY2y4O2RFbtB9YecUun0mKCQj
	 XOSFTSv/WIvI3j8p6Xa46XrHgMCrw5k4YmiL3U1PW/jrwYpV6XNUDYz/mrazLFBJKPkLg
	 12DQtUGz2WEHoNxkaIot8sHk5JAs8C/qzuuC+7IX7ifBk/8X/pcT4fbMvtgNKmyGjSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=af3EDdSc;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97F6606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=af3EDdSc
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c52748f6330so312171066b.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796633286; x=1797238086; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hoiMpkpAdrWzxwHrTboi/HenTwVwZGF2Y/iCGTrZZ9g=;
        b=af3EDdScy171PJA+AX7z4xbDR/wK521VqTFxlHBUD9BKTXJ+XaKUGPzERX8fzkkFWv
         ci6Y5oM8kmEVMl7TJnowsGRl3RydILUJ5RGRG9kRzKRgN39Z1qEyz+wM50LAF1sdlDjN
         K0/ZFJoDe/Mqh+gkCPRMkAUb9/EfA0/wPzpI1nzWBcZcV1bTwioBb2qp1FoKyVVA549I
         zxyL09/hVwJWBIvT8t6WSTOdkwC2E+DMhKf5gW0E0Lj5ETCKyFtuZlsnbIexxValUPSR
         C0E6/pD55HpPV0SDa3B91RSTPcMDDHp+MgTzVBEjU8MUQEoVJ/ZHv8al76/F23mI/Ys1
         R+kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633286; x=1797238086;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hoiMpkpAdrWzxwHrTboi/HenTwVwZGF2Y/iCGTrZZ9g=;
        b=WmBcODmH61XOVVXhJENTmDd0vcpCCL+N4k55XIQe/Xjt6aKs9x4EfSMkGE9Tm9A6te
         l85UOHg4ehAx5gvBSXIbIXju/WHJipDJ2SCBKeOnVrS3ycAMWDW7E4UtiJPxHXZ7fFVK
         dm+U0j+ebrzc4ewtgdvoiJshJHKsq+LJfvUI5J/A5rtQpVbRg7pzmVVot7aE6Y67QENX
         494wJIL74hKE5MJW/5sAptL1bF0KuxYlp3C5kWSFdmsN0uzsFiE+SwQp1IareCanNJJh
         /J4WkSGWqv2bUyJ/gEJk5mzL3My7+WvJ5QXSWU7f28x1d9dfzf508k0YHbLFnDTF5Qvb
         X3Iw==
X-Forwarded-Encrypted: i=1; AL+hErElXMnMnIeoHl+h6M3WVEa4P5lrF6/ftR3ePW3nZ4QNbhlr95BB42xbIX5XAjoPr1ZsSySmKtOynE/5@vger.kernel.org
X-Gm-Message-State: APuU4Z9NCDv2tby4okPv7mY0VtTRZKZ1ZD7oJrxG/mG4mtQTYev5oiZk
	ibAmD6aGT86iNpgqRKMzBv40B9ZS+Q4x72HZpoyM6zOztIFZ2CENlzpLHOwFfOvSo68=
X-Gm-Gg: AZFdTZfxoRANQBnUmP3kE0DMiYla6cQ+3RZJ+D7zNxcW9UMgN2t2BNridHHoVZKMdyk
	+qAAoJgfSHqmEmERPYWKc7jaaJukkPkG5V7O+PZBVnJpE9J1o54L7P0Ezj42RwploxhZtWXHIQy
	UDsYp5mb6GJKCpkL5NV66o/q/EHO1OlVqni23nzSUOXpFN8CXFhIPd6uQAELk/M5zxF8f/NSi7x
	aMUY3aqJuQVeKgaE0N+W6borRYlTQEbYaYbVuWU4U4xIffoJKZ9JghEnUcpNfTjmipYm3XvP94j
	FtZRfb/aNjiVAfZlMtJu6JmzEEbrcPp6Cdy0tJryYmydMggIvbMLyQdbwZCeXTTpjo31/0FLkjY
	Ly1vxl3Nqg0YBQdrl7YlxRijULJHG0XlOagdRePkjMvg4WNl4xnbkufn1xuf50C14OG5MrtyKAm
	2oz/Ck//RxxxIyG8qi3A3pYRZ946yIxD8epQVs/dccUKMeenbXYU4RqTiXS/e9078gncCxFTvC7
	Ht+U0qH6/yHml7HsKX5suSahzRm6K1IDdmfJXU/erDiQisUqZtO3tHbBpDlqT5zY70SS4dA02kN
	hKQbJ3KaUazAHqMtd5kEvMensLddfJkNEuortgTbd6zOO3xVXmXc+0G8RVPytYOqIHLzdM6sTQC
	yPz9h9kU=
X-Received: by 2002:a17:906:9f87:b0:c49:cdc8:10cf with SMTP id a640c23a62f3a-c52624bf94bmr556351066b.40.1796633286148;
        Mon, 07 Dec 2026 00:48:06 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42fe31sm402940666b.60.2026.12.07.00.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:48:05 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Mon, 07 Dec 2026 09:48:02 +0100
Subject: [PATCH v2] arm64: dts: qcom: kodiak: Elite-ify LPASS macros
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kodiak-elite-macros-v2-1-88f61106b11c@fairphone.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OwQ6CMBBEf4Xs2TVtBTSe/A/joZStrArFthIM4
 d8t6NnjJDPvzQSBPFOAYzaBp4EDuy4FtcnANLq7EnKdMiihSlEohXdXs74jPTgSttp4F9DmVBh
 5KGy505CWvSfL40o9X745vKobmbigfg1Pz1fSxW8NKh0IjWtbjsesozHiopRK5LAgGg7R+ff6c
 5Dr4u+lQaLE/LAvS6mNVHtxspp937iOtskCl3meP3/H8nX9AAAA
X-Change-ID: 20260522-kodiak-elite-macros-f4e5c185f63a
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633285; l=8020;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=kU01QVW722+eql2W8FKUUW4qomu7YpkS3WCrsC3+pOA=;
 b=GyMJbB0BwDuy+Xf31NJNq5GjnqYK64QX+yJjhMLkzEuMyqX+ARP/OisG1FrKunDPe3ZFTwLY+
 ipwii+ju7uWD6zxE6Y4yDhDOQnIuJle6mcMf0ejKF0i+jXl2fCE1qwv
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Due to initial kodiak/sc7280 bringup being done for Chrome platforms,
some Chrome-specific bits still remain in kodiak.dtsi, like the clocks
and power-domains for the LPASS RX/TX/WSA/VA macros.

Move them to sc7280-chrome-common.dtsi and put Elite (q6afecc)
equivalents in its place. The qcs6490-audioreach.dtsi file can also drop
deletion of power-domains properties then.

This follows previous commits moving Chrome-specific configuration to
the correct file, leaving kodiak.dtsi for Elite and
qcs6490-audioreach.dtsi for AudioReach.

No functional change intended. The clock-output-names property will now
exist for both Chrome and AudioReach devices but this shouldn't have any
relevant effect. And WSA macro clocks weren't added to Chrome because I
don't believe this would've ever worked given it already referenced
q6afecc and the nodes were originally added during AudioReach bringup.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Changes in v2:
- Rebase on linux-next
- Link to v1: https://patch.msgid.link/20260522-kodiak-elite-macros-v1-1-487661ac1270@fairphone.com
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi               | 48 +++++++++++++---------
 arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi   |  6 ---
 arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi | 38 +++++++++++++++++
 3 files changed, 67 insertions(+), 25 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..0372e65d3481 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -2712,14 +2712,18 @@ lpass_rx_macro: codec@3200000 {
 			pinctrl-names = "default";
 			pinctrl-0 = <&lpass_rx_swr_clk>, <&lpass_rx_swr_data>;
 
-			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
-				 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&lpass_va_macro>;
-			clock-names = "mclk", "npl", "fsgen";
+			clock-names = "mclk",
+				      "npl",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
 
-			power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
-					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
-			power-domain-names = "macro", "dcodec";
+			clock-output-names = "mclk";
 
 			#clock-cells = <0>;
 			#sound-dai-cells = <1>;
@@ -2765,14 +2769,18 @@ lpass_tx_macro: codec@3220000 {
 			pinctrl-names = "default";
 			pinctrl-0 = <&lpass_tx_swr_clk>, <&lpass_tx_swr_data>;
 
-			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
-				 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&lpass_va_macro>;
-			clock-names = "mclk", "npl", "fsgen";
+			clock-names = "mclk",
+				      "npl",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
 
-			power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
-					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
-			power-domain-names = "macro", "dcodec";
+			clock-output-names = "mclk";
 
 			#clock-cells = <0>;
 			#sound-dai-cells = <1>;
@@ -2816,8 +2824,8 @@ lpass_wsa_macro: codec@3240000 {
 			compatible = "qcom,sc7280-lpass-wsa-macro";
 			reg = <0x0 0x03240000 0x0 0x1000>;
 
-			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
-				 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 				 <&lpass_va_macro>;
@@ -2889,12 +2897,14 @@ lpass_va_macro: codec@3370000 {
 			compatible = "qcom,sc7280-lpass-va-macro";
 			reg = <0 0x03370000 0 0x1000>;
 
-			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>;
-			clock-names = "mclk";
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec";
 
-			power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
-					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
-			power-domain-names = "macro", "dcodec";
+			clock-output-names = "fsgen";
 
 			#clock-cells = <0>;
 			#sound-dai-cells = <1>;
diff --git a/arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi b/arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi
index c1867711298b..037a5f6c030a 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi
+++ b/arch/arm64/boot/dts/qcom/qcs6490-audioreach.dtsi
@@ -11,8 +11,6 @@
 #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
 
 &lpass_rx_macro {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
 	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK  LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
@@ -33,8 +31,6 @@ &lpass_tlmm {
 };
 
 &lpass_tx_macro {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
 	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_CLK_ID_TX_CORE_NPL_MCLK  LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
@@ -48,8 +44,6 @@ &lpass_tx_macro {
 };
 
 &lpass_va_macro {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
 	clocks = <&q6prmcc LPASS_CLK_ID_VA_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 		 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
diff --git a/arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi b/arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi
index debf62baec9b..5b25501484fa 100644
--- a/arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7280-chrome-common.dtsi
@@ -67,11 +67,49 @@ &lpass_hm {
 	status = "okay";
 };
 
+&lpass_rx_macro {
+	power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
+			<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+	power-domain-names = "macro",
+			     "dcodec";
+
+	clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
+		 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+		 <&lpass_va_macro>;
+	clock-names = "mclk",
+		      "npl",
+		      "fsgen";
+};
+
 &lpass_tlmm {
 	/delete-property/ clocks;
 	/delete-property/ clock-names;
 };
 
+&lpass_tx_macro {
+	clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
+		 <&lpass_aon LPASS_AON_CC_TX_MCLK_2X_CLK>,
+		 <&lpass_va_macro>;
+	clock-names = "mclk",
+		      "npl",
+		      "fsgen";
+
+	power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
+			<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+	power-domain-names = "macro",
+			     "dcodec";
+};
+
+&lpass_va_macro {
+	clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>;
+	clock-names = "mclk";
+
+	power-domains = <&lpass_hm LPASS_CORE_CC_LPASS_CORE_HM_GDSC>,
+			<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+	power-domain-names = "macro",
+			     "dcodec";
+};
+
 &lpasscc {
 	status = "okay";
 };

---
base-commit: 43e43ba26bd6085bf63c91fb6ea07fb4195b43ce
change-id: 20260522-kodiak-elite-macros-f4e5c185f63a

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

