Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797503888;
	b=ammTTKB2eKxn3BIFC0y0RTqo+7lVUiO3zEsFGMZVlIgIHE8Hms9gBkp0hRpsTbs5hFpV
	 rXH5i0C+tEQyYyMCK6u0xR+PjIbXV9zsBH1vwxryiNgrdYdUecArrVsWfD81n9uJ6oyeP
	 RpW36E9r6Vy2JFnivqoLi5DV9SXNsFCfzWOo4FaKuNN5V1R/dpgMMdKO9bfuQv8oIy93c
	 uCFD64gk5d/W8IjL0nufqsE0CwRyWG8ARkMvxxGSjI0YkKfkRJ159hkKYr4A/0vq59uI3
	 NhM8ZLEj+367JNcbOxsEv2gU0EYX3ncd6/ob3p52FUlPoH95NFVLozwZ2gqUxXj1PAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503888;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SjgSxXn0OsGnd8GDgnN9H9hzGzOl9EkIUh5RF+RVO+g=;
	b=WS5DTODf1R8PPyi89DQnI3A7CQkK/p+Nrumk6ZhSruJiZjPAk7/QUnWBileSDj1tdSha
	 nKvu43Eqw8VBx2oQZ+UHyVwilpgP6uGzEl71wkgqjHEKPVyJrbKOy8I0gjrbKG5tK5xWg
	 Rv9CKoeFPd0ZeNxOnj/5NjOP4S9gTz4ubrvZyKESy5Owe+BBdZAjwvE8qnT6VdhqgijvA
	 QVFNS3GXw1vQfqFJilvyn8VRhpmJCIHVxHEeXnAVHs7dwu35naYyWy90UVYdu1HZrPfVV
	 Z15Pr53Se7fsInOHDlH9Et32yfh7lQXaIo8YPJ1GyqJKsLGDj8WbZYc3kCWKc6EiqEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZvgqOSX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A38E606A31D;
	Thu, 17 Dec 2026 10:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZvgqOSX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797503887;
	b=A2Unc+JbQaNiXG+9gTC892aP3PDd7GcZGyIDqM0CQxNdRbzqyPw3yiO6d3nEEglk4Uu9
	 1/4zMF/2EtavqrJhcYe5nK3kRsaPU+9CCfpT1JlmMjwoxXaHnlvNmVO5w3OK20Aibm2IZ
	 e4VfdqPNcKX+Em/8A6hPMGVI+o+lkxe/rDyGt1RLqYWTw0VH7FTp4qMILOG6yQA4rjFDy
	 Ud+2VmCZ1mK2OeLDF3JhX5aENCz2ZMlTGuyZB/H5c99zydSMMQBCMIpo4lIS9rZRLevFT
	 fhsjVAxvONgtZKlpG04/UTK39wauzW2bGJaSTn7d9q0PXOAVPHOLGEVSPW31p63/aiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503887;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SjgSxXn0OsGnd8GDgnN9H9hzGzOl9EkIUh5RF+RVO+g=;
	b=HPqXy87ruwcVyQZ6K9n7q6r7yPHdBqObAUx8bodVHmDEBah88vd1xM8fM1kMT3MoLmMH
	 toENah1+g52pfj4RXEGCezpHZgusu3E4QdVhpYYyX5Jk/hVO/cFJpuGyjjwcJoTB4p2v0
	 +TIzeCf4HzRVxBjWME56++R77xbK8LfYwPOnmyNAsEr6QT1wP5pBfkbUekLsEu/bq6y+l
	 IxseNPzQoYWxwmU667kAMK4nJ2Rtie5SU0IuWfSoEm2UlADuzJ4zM/qPyBgRlRCPoa7+W
	 s0zJaZwMBWSxPH1gzgAKzqoK5r3ZzPPiZnGTBH1/LGvlI0yVCd7IH7wbG3T2plNPstA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35E6E1F00936;
	Thu, 17 Dec 2026 10:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503887;
	bh=SjgSxXn0OsGnd8GDgnN9H9hzGzOl9EkIUh5RF+RVO+g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VZvgqOSXut+tRp37G67XC4JxXACp6d4YEGJG8Bf2k6Ks6F6GZtEVmwCzYQTZ50/C5
	 xXO3LpACREpuv9gau7qr/agtfgNBsFn5BS3BqlgA0AE+GYcxVP0nKqlh5LTyp19smg
	 x/AYRJixd1M7UAXCtDoDIfcBWIKZGBT3mFTMy0PpyZk9fLp+JVrCNNAgbmBPysVpaX
	 oyyBuQpFbu50SgzYcKiR/ZTthhmlZB9soqj7uDtRnTEaOM2+fqtdOrRhqeKeGMcVHd
	 b+ykph/FUcc1qjItuFXQEPaQ7l8bK97zBqd8R+b8g8NBpcojtzOSJMCrETCKr90rJQ
	 kPuN/4LCJRhCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA16654BA9;
	Thu, 17 Dec 2026 10:38:06 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Thu, 17 Dec 2026 10:38:09 +0000
Subject: [PATCH v2] arm64: dts: qcom: sm8350: Add SoundWire and LPASS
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
Message-Id: <20261217-b4-sm8350-sound-v2-1-06b464cfa067@fromdisposition.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOzQ6CMBCEX4Xs2TVtrQqcfA/DAfoDawIlXSAaw
 rtb8OzxS2a+mRXYRXIMZbZCdAsxhSGBOmVgunpoHZJNDEqom5RCY6OR+/xyFchhHiy6ulGF0Mr
 4vIDUGqPz9D6Mz+rHPDcvZ6Zdsyc64inEzzG5yD33375IFKhNflfWq0L7+uFj6C3xGJim9PUcY
 gvVtm1fVRVjrcoAAAA=
X-Change-ID: 20261104-b4-sm8350-sound-eab29042cf89
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797503896; l=8225;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=F+1edjPyXPx/GtuJyC7TlMtmro3TTUtb1nslszP3rYY=;
 b=qD2If7P8EdJwPhDFtu9LXo1lJkMkvRELAv1q8tk9MOpE2Km0wHEfFFEsHXhLwxgvj666GrKMf
 GrBCBcXGfGPCZ0d3xp8f184KjKnV96jcKQXlc9GuZCar3mI1baig88L
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Reply-To: me@fromdisposition.org
Content-Transfer-Encoding: 7bit

From: Demeter Barna <me@fromdisposition.org>

Add the LPASS RX, TX and VA macros, the RX and TX SoundWire controllers
with their audio CSR resets, and the LPI pin states for SoundWire and
the DMICs.

The port tables have one entry per port reported in SWRM_COMP_PARAMS
(RX: 6 out, 1 in; TX: 4 in). The RX values are from the downstream
SM8350 table (lahaina-port-config.h), the TX values from SM8450, which
has the same TX macro and three TX data lanes. The macros are clocked
from the TX core clock, as on SM8250.

The SoundWire pin states are on the controllers, as on SM8450 and later,
with the pin settings of SM8550 and the downstream SM8350 boards.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
Changes in v2:
- One entry per line in clock-names and interrupt-names
- Rebased on next-20261216
- The other six patches of v1 are applied; only this one is resent
- Link to v1: https://patch.msgid.link/20261104-b4-sm8350-sound-v1-0-4c872df294fa@fromdisposition.org
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 207 +++++++++++++++++++++++++++++++++++
 1 file changed, 207 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index a4ef0cd7f..cb83645fe 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -9,6 +9,7 @@
 #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
 #include <dt-bindings/clock/qcom,gcc-sm8350.h>
 #include <dt-bindings/clock/qcom,gpucc-sm8350.h>
+#include <dt-bindings/clock/qcom,lpassaudiocc-sc7280.h>
 #include <dt-bindings/clock/qcom,rpmh.h>
 #include <dt-bindings/clock/qcom,sm8350-videocc.h>
 #include <dt-bindings/dma/qcom-gpi.h>
@@ -2388,6 +2389,144 @@ compute-cb@5 {
 			};
 		};
 
+		rxmacro: codec@3200000 {
+			compatible = "qcom,sm8350-lpass-rx-macro",
+				     "qcom,sm8250-lpass-rx-macro";
+			reg = <0 0x03200000 0 0x1000>;
+
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&vamacro>;
+			clock-names = "mclk",
+				      "npl",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		swr1: soundwire@3210000 {
+			compatible = "qcom,soundwire-v1.6.0";
+			reg = <0 0x03210000 0 0x2000>;
+			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "core";
+
+			clocks = <&rxmacro>;
+			clock-names = "iface";
+			resets = <&lpass_audiocc LPASS_AUDIO_SWR_RX_CGCR>;
+			reset-names = "swr_audio_cgcr";
+			label = "RX";
+
+			pinctrl-0 = <&rx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,ports-sinterval =		/bits/ 16 <0x03 0x1f 0x1f 0x07 0x00 0x18f 0xff>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x0b 0x01 0x00 0x00 0xff>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x0b 0x00 0x00 0x00 0xff>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0x03 0xff 0xff 0xff 0x08 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0x06 0xff 0xff 0xff 0x08 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0x01 0x07 0x04 0xff 0xff 0x0f 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0x00 0x01 0xff 0xff 0x00 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff 0x00 0x00 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x00 0x00 0x00 0x00 0x00 0xff>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		txmacro: codec@3220000 {
+			compatible = "qcom,sm8350-lpass-tx-macro",
+				     "qcom,sm8450-lpass-tx-macro";
+			reg = <0 0x03220000 0 0x1000>;
+
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&vamacro>;
+			clock-names = "mclk",
+				      "npl",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		swr2: soundwire@3230000 {
+			compatible = "qcom,soundwire-v1.6.0";
+			reg = <0 0x03230000 0 0x2000>;
+			interrupts-extended = <&intc GIC_SPI 166 IRQ_TYPE_LEVEL_HIGH>,
+					      <&pdc 130 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "core",
+					  "wakeup";
+
+			clocks = <&txmacro>;
+			clock-names = "iface";
+			resets = <&lpass_audiocc LPASS_AUDIO_SWR_TX_CGCR>;
+			reset-names = "swr_audio_cgcr";
+			label = "TX";
+
+			pinctrl-0 = <&tx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x01 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x02 0x00 0x00>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		lpass_audiocc: clock-controller@32a9000 {
+			compatible = "qcom,sm8350-lpassaudiocc";
+			reg = <0 0x032a9000 0 0x1000>;
+			#clock-cells = <1>;
+			#reset-cells = <1>;
+		};
+
+		vamacro: codec@3370000 {
+			compatible = "qcom,sm8350-lpass-va-macro",
+				     "qcom,sc7280-lpass-va-macro";
+			reg = <0 0x03370000 0 0x1000>;
+
+			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec";
+
+			#clock-cells = <0>;
+			clock-output-names = "fsgen";
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
 		lpass_tlmm: pinctrl@33c0000 {
 			compatible = "qcom,sm8350-lpass-lpi-pinctrl";
 			reg = <0 0x033c0000 0 0x20000>,
@@ -2400,6 +2539,74 @@ lpass_tlmm: pinctrl@33c0000 {
 			gpio-controller;
 			#gpio-cells = <2>;
 			gpio-ranges = <&lpass_tlmm 0 0 15>;
+
+			dmic01_default: dmic01-default-state {
+				clk-pins {
+					pins = "gpio6";
+					function = "dmic1_clk";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio7";
+					function = "dmic1_data";
+					drive-strength = <8>;
+					input-enable;
+				};
+			};
+
+			dmic23_default: dmic23-default-state {
+				clk-pins {
+					pins = "gpio8";
+					function = "dmic2_clk";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio9";
+					function = "dmic2_data";
+					drive-strength = <8>;
+					input-enable;
+				};
+			};
+
+			rx_swr_active: rx-swr-active-state {
+				clk-pins {
+					pins = "gpio3";
+					function = "swr_rx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio4", "gpio5";
+					function = "swr_rx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
+
+			tx_swr_active: tx-swr-active-state {
+				clk-pins {
+					pins = "gpio0";
+					function = "swr_tx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio1", "gpio2", "gpio14";
+					function = "swr_tx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
 		};
 
 		gpu: gpu@3d00000 {

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261104-b4-sm8350-sound-eab29042cf89

Best regards,
--  
Demeter Barna <me@fromdisposition.org>


