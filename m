Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589493;
	b=YsgohKfCP6M4se4Swfbo0CPYGq78d1ivCXKEcGwriwDxe4ZX/B9ts/GiD6IcvKDBx7jR
	 jSAV7absBfSLHH3k+kWDLlvZH6TYGft/2NnbhhdaH7WDl8oFRTSS6MesJBtK8pq9QuzNx
	 nooQaApnBBvxoz7NPAYpYaKD70yfAzAS2QKD5qdmjQUZ2wX4O+5nzPoI0oFodvY7h0hdx
	 9o7Cuf+zfPbv0ZA0YVs3qx2dTi2n3vHUqMJCu+xZ17qQUlZ1kefHHT/9gqS7SY7qJJRnk
	 uLcOTJy+RwjgnoND5hUBa3q31RItzBb9JvoWL8ZH66yrpezH7BqvPw5lw3Ukyl1F7kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1OhQY9PQOMJqPYwbVlNukDsdOXxqa8ybWWN1/pnfG74=;
	b=2ZBLN/00NKf3Uw8Pnno2l2Gnsy2Le3K6hP7Jh894oD4c7IOjeOd7Psn0XE4kcQDe6l4b
	 ZSbLR4Y6VJoIRx1wnhSPfws1Qk0A7qSAcqXrNsQosSH5zUAg/r1PfbthqK0PUyhrt/p58
	 74TztOgnR5GLYcwY+HkPLbYaVl+j6041o1tUFKWqHabRWqqkMpMqRWLOVDyrVGTBloQve
	 WNizfmGTJDzWLm+io5PIkCNz4VfvFNS1MXoqVIYu8K1BhppBBvfiIXlNHKwjMHOoZMvie
	 QBfGcZLLYmKUzCi/onbJsQo2ama/hL9XwJTboZmvsmq6/yboGmtFMwl9c6GTTu+JB9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gdpE1HDU;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8A6606A338
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8A6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gdpE1HDU
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so9133135e9.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589492; x=1798194292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1OhQY9PQOMJqPYwbVlNukDsdOXxqa8ybWWN1/pnfG74=;
        b=gdpE1HDU+16N2L2h5pqsuNKu71K0x39NeMXU+rfY4bOtrzGkSqD/YEP1NqDH/jImMJ
         zMia/39Mng0PtxwwHcN23lb1LkZJgNZYa8M0vFfEfLaSF36ZufRpXzS8tzWftLKTNB9p
         N537v8Jj8J4IiEIhL0gV25IWJ/vZTpqnt8DN7nMVnlaK9DETLVAbT2jTgj4nU91+s88s
         ZP9lcCjVJOYIMB+n4IOf6mvFI8jURDUg+oJyFRLfhF4vIOnWRHmfwlkvPcQ6M0FOdEkF
         NG9qi+6t4h6C/8hm0bqk93ParsycO98y7VjSsBOlVhLkVd/zgIA2TpB+c7gPA2LY9vKV
         tMgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589492; x=1798194292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1OhQY9PQOMJqPYwbVlNukDsdOXxqa8ybWWN1/pnfG74=;
        b=0Qx6Mr7kLm68K+KMS8V4aZNmZSZeDJo7zNQFLTumq+MsoGl48f/YG7qnsKTHi/9v/L
         UPpgM60MAyM7wInNgEzg1/BsT5h55CaoOnlkaK6y0aPW5sx4zI34BmepgjcYznVLTCdu
         dmHVXZFMn8W47uNOuubzXMj8tZau1oMO/FSZoU2jGaqP+al7c4MW3AcjqERjnYZr9jbF
         lpJirOmFEn40LZELjpJmPu1xquQeRPQe18zdklVP8zzLtOv8q3Rt7r1Hv1p2yM45Q6PP
         UnCrwgoUU29E/G91s53HKRBgY2PlQQWKB+KUDkDLVk3+GhvgNA83uIWaQLaatEJ0S1JA
         5h6A==
X-Forwarded-Encrypted: i=1; AL+hErGlCxePIXhIvTUU+tKpvZq8snruxCV9U/8t0UqZ4Uh2gzy/pWVLoFUKPfINIcxYry8vWoDjzwJgZ7ug@vger.kernel.org
X-Gm-Message-State: AB4q+uF4GbxbIwLFNZuwMzRMMiTvuINmBJlvuSLOPajALkEYlxf/Al/Z
	Jr1/cgfPol7lzFNRRa35rJrztwYJKZ8JiKbWK3AieDOdxTYwgpUd9ysybyk1DlGTfPY=
X-Gm-Gg: AZFdTZdxQwLkLfuvXO7UXxXnjP7ZWVAjN/TqhBVlsezqmSdwSDayjiJBLjnEuMztl5r
	v3IeBxl9zfFjVtAFgJHgTbNOSBwI0y+GrfGpPUty4GJ/Rk8V4pEg9Zxj9ysv7xnMHaD/QP9IlJa
	hQkQTiVvNaGNseoqYzv7XeQlWgXu6Sd13LKJJYHI5bRexE27UgC2sblgO7x27LfEbrLLrxzRarw
	TeieVU1oLCUYC+zY/LDoi2n8ktmLFYeLp5PZs3fUTTebroljZtIQ5TMvKlDgwVOJJD1Glb3qIsy
	EbzTYckUyiAwfK/VhRBBIeFC2m9hipPvXknKvuw0JS8U6tjbcv02Ti/B7fY328wFs1hlq7Pi8y2
	BdvbqvPRFjPCFuEOtQtE9Z1r7qAEe91Smd+/RBDQssZ7/pL7m8Yg0XLjF8/BJMxcCxH03F4R+HI
	wrBiZlKLwOICNqwDuEon7EezvF9xI6FAt6VApe0N3oAKmAhSTzd2XDT1izNA1PuQENYNweOpcUK
	lpaYPgX4yA/dsR5rPCa3Uy1KE5vUSitTf3iJ5S0v9UWfsknSkS2T22PUZ7W63+vBbyKQPLaHBy8
	6UsrGuXsX9z6dLZda31B06sYvKla9qbG2ogRMnOwooB2DaeUHZMX9Esbi3InekGKSDoOP1Y=
X-Received: by 2002:a05:600c:3ba2:b0:4bd:8fea:5795 with SMTP id 5b1f17b1804b1-4bda5ee1f50mr28562975e9.4.1797589491413;
        Fri, 18 Dec 2026 02:24:51 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:51 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:24:45 +0100
Subject: [PATCH 1/5] arm64: dts: qcom: sm8650: add the LPASS audio & clock
 controllers nodes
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
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-1-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6095;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=amlkn5q49NORdIEQIyXt/ShQnIh6WO4/fafjIRYBII4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnvhW2VTMtRHoCZSjKuTl005+hpS3046FuOmBj0
 0wU0OYWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ7wAKCRB33NvayMhJ0TJwD/
 4rfSyFbYOfw/yeFJggrPK770Qz/9/qn9ARCtun+lA2tezgR9z4h2sinbTab9Q8d2Flz+lEoPH1yYwK
 z7mO/ed5gLFugHDuC/aJaCzUNhbOIOqePx6slt2g8VMed0hHeVUpflsBdc0x7kaX72g/CjGTKFYUQr
 CicHXqHTln9jaiB+fn+bAAcGOj5xQazMfZWo9vZcdUz/ogg7+Y3MQs2iU/w4r6UUoxLIiZ3psXbSx+
 UKo0qJChmjWyx/TiM72eEBL2WRCuIagP5tcmpjfJ1mW1IBIWFOhR2BAHF7VprTxfYxcNppAwhhUq4E
 W6P+q0Tx/ONtRjnXwsQ/ceD0fA87eyeljrPeDElgePgedrSz5yWm7ohsOTYeHIKzY0e4xGEgS37O/4
 i7cyx10mL6YBb6sUNiIIFgDDwk8jaMvyNf34/CNemTxJm7awkrAfTfYx55hykT9z+ON6Fxj6yFn7BM
 f5hU6XaB5TL1gJcGHn9Lt39qj0fxvEdAJb9kTAD86jCpio13AOSudfVEkF/0CWKFXgC1lXDkDcAxfT
 lWnTuRzBt8wYwLdWX7HSVCsX+1becS2N+mClX7buLSaqaYkvKIQp7ujgPaRVSDx9W9Pcwc13WlHHol
 dHlQPy6r/4R94x2n8OpmvqSqyxazb2VhTxOU1nbCTqEPSro31VUWqlj/f9Jg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the audio clock controllers and the main LPASS audio controller
node, but set them as reserved since they are usually handled by
the ADSP.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 149 +++++++++++++++++++++++++++++++++++
 1 file changed, 149 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index b886d850dda0..316c942de785 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -4,6 +4,8 @@
  */
 
 #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
+#include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
+#include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
 #include <dt-bindings/clock/qcom,rpmh.h>
 #include <dt-bindings/clock/qcom,sm8650-camcc.h>
 #include <dt-bindings/clock/qcom,sm8650-dispcc.h>
@@ -4820,6 +4822,24 @@ swr0: soundwire@6b10000 {
 			status = "disabled";
 		};
 
+		lpass_audiocc: clock-controller@6bc0000 {
+			reg = <0 0x06bc0000 0 0x38000>;
+			compatible = "qcom,sm8650-lpassaudiocc";
+
+			clocks = <&bi_tcxo_div2>,
+				 <&lpass_aon LPASS_AON_CC_MAIN_RCG_CLK_SRC>,
+				 <&lpass_aon LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC>;
+			clock-names = "bi_tcxo",
+				      "iface",
+				      "tx_mclk";
+
+			power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+
+			#clock-cells = <1>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
 		swr2: soundwire@6d30000 {
 			compatible = "qcom,soundwire-v2.0.0";
 			reg = <0 0x06d30000 0 0x10000>;
@@ -4867,6 +4887,23 @@ lpass_vamacro: codec@6d44000 {
 			#sound-dai-cells = <1>;
 		};
 
+		lpass_aon: clock-controller@6e00000 {
+			reg = <0 0x06e00000 0 0x30000>;
+			compatible = "qcom,sm8650-lpassaoncc";
+
+			clocks = <&bi_tcxo_div2>,
+				 <&lpass_core LPASS_CORE_CC_CORE_CLK>;
+			clock-names = "bi_tcxo",
+				      "iface";
+
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+
+			#clock-cells = <1>;
+			#power-domain-cells = <1>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
 		lpass_tlmm: pinctrl@6e80000 {
 			compatible = "qcom,sm8650-lpass-lpi-pinctrl";
 			reg = <0 0x06e80000 0 0x20000>;
@@ -5002,6 +5039,118 @@ lpass_lpicx_noc: interconnect@7430000 {
 			qcom,bcm-voters = <&apps_bcm_voter>;
 		};
 
+		lpass_core: clock-controller@7b00000 {
+			compatible = "qcom,sm8650-lpasscorecc";
+			reg = <0 0x07b00000 0 0x58000>;
+
+			clocks = <&bi_tcxo_div2>;
+			clock-names = "bi_tcxo";
+
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+
+			#clock-cells = <1>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
+		lpass_cpu: audio@7b87000 {
+			compatible = "qcom,sm8650-lpass-cpu";
+
+			reg = <0 0x07b87000 0 0x68000>,
+			      <0 0x07d00000 0 0x2b000>,
+			      <0 0x06c80000 0 0x10000>,
+			      <0 0x06b40000 0 0x2b000>,
+			      <0 0x06d00000 0 0x2b000>,
+			      <0 0x06d40000 0 0x3000>,
+			      <0 0x06b80000 0 0x2b000>,
+			      <0 0x06a40000 0 0x2b000>;
+			reg-names = "lpass-hdmiif",
+				    "lpass-lpaif",
+				    "lpass-rxtx-cdc-dma-lpm",
+				    "lpass-rxtx-lpaif",
+				    "lpass-va-lpaif",
+				    "lpass-va-cdc-dma-lpm",
+				    "lpass-wsa-lpaif",
+				    "lpass-aud-lpaif";
+
+			interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 268 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 176 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 180 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 179 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "lpass-irq-lpaif",
+					  "lpass-irq-hdmi",
+					  "lpass-irq-vaif",
+					  "lpass-irq-rxtxif",
+					  "lpass-irq-wsaif",
+					  "lpass-irq-audif";
+
+			clocks = <&lpass_aon LPASS_AON_CC_AUDIO_HM_H_CLK>,
+				 <&lpass_core LPASS_CORE_CC_SYSNOC_MPORT_CORE_CLK>,
+				 <&lpass_core LPASS_CORE_CC_EXT_MCLK0_CLK>,
+				 <&lpass_core LPASS_CORE_CC_EXT_IF0_IBIT_CLK>,
+				 <&lpass_core LPASS_CORE_CC_EXT_IF1_IBIT_CLK>,
+				 <&lpass_aon LPASS_AON_CC_EXT_IF1_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_EXT_IF1_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_EXT_IF2_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_EXT_IF4_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_EXT_IF5_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM0_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM1_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM2_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM3_CLK>,
+				 <&lpass_aon LPASS_AON_CC_VA_MEM0_CLK>;
+			clock-names = "aon_cc_audio_hm_h",
+				      "core_cc_sysnoc_mport_core",
+				      "core_cc_ext_mclk0",
+				      "core_cc_ext_if0_ibit",
+				      "core_cc_ext_if1_ibit",
+				      "aon_cc_ext_if1_ibit",
+				      "audio_cc_ext_if1_ibit",
+				      "audio_cc_ext_if2_ibit",
+				      "audio_cc_ext_if4_ibit",
+				      "audio_cc_ext_if5_ibit",
+				      "audio_cc_codec_mem",
+				      "audio_cc_codec_mem0",
+				      "audio_cc_codec_mem1",
+				      "audio_cc_codec_mem2",
+				      "audio_cc_codec_mem3",
+				      "aon_cc_va_mem0";
+
+			iommus = <&apps_smmu 0x1100 0>,
+				 <&apps_smmu 0x1101 0>,
+				 <&apps_smmu 0x1102 0>,
+				 <&apps_smmu 0x1105 0>;
+
+			power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+
+			dma-coherent;
+
+			#sound-dai-cells = <1>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
+		lpass_hm: clock-controller@7e00000 {
+			compatible = "qcom,sm8650-lpasshm";
+			reg = <0 0x07e00000 0 0xc000>;
+
+			clocks = <&bi_tcxo_div2>;
+			clock-names = "bi_tcxo";
+
+			power-domains = <&rpmhpd RPMHPD_LCX>;
+
+			required-opps = <&rpmhpd_opp_nom>;
+
+			#power-domain-cells = <1>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
 		lpass_ag_noc: interconnect@7e40000 {
 			compatible = "qcom,sm8650-lpass-ag-noc";
 			reg = <0 0x07e40000 0 0xe080>;

-- 
2.34.1

