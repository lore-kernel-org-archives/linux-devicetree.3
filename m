Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589495;
	b=SDcyG4XW5mLGbWJFNjXRiVng+GRzXPkkpuQWP/iiYO/GzPEeJAhxBP+/35ZCshoGNL/4
	 UAMiNzDni9Ws57gHAeAPLcpsJno7X1H4I4R+5gSnLhjS1vO+rCALpqpApETg72IsgwWNE
	 39nAQ9A43KKtm/pa7N41LQgfGq8OAIM7ndxUw2JfMb9C1QYXs1crmpVxgmRUvGszpFt/h
	 ru9Bm/cu1dzEb/rmI7WmtxVMQeEV7J9C7G92+1eqeCT0koZqnbfpacQIzkXlP0TlNqLFS
	 gOO7GZY760Z27ToQEy1c0KymwyHVKBVVCwFm2r3eY/LHLGPNlZIl0mjn9nFQpDB8AvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TuvJ8veXHhXQa9WHdpIjWW+ZWkeWJFTOAWmn0pQu9Pg=;
	b=yLMiHqdnLtNxQjaZ3ZZ14R8oCVOsDnjKRSCN9PIXGwx6NxZjYCN3llEKxq0pcHB2WvAz
	 Hn0mAy6H5jId+qr7efGMELkFUzIrp9o5Ju4I7cVtaWcXlr98FvlIZyMB5Xeec1VJwKyFn
	 wzr7KBKhbDtwOLWOsxuJPQmzbWe0L2IP2kHct/R6XR45Fw4QBYD47DXpopk68USrqcRFv
	 uKh/frENIkEwsSkl7fxdgGFLqd47tIptnMchFIEAwhxsSykRH81tXeCKTvJ4Xy6gem+MQ
	 HnVTvat9EWP5d025OgoLg9tUZAxnyWDZhg83/aLqf15LMjAPVBvldLBgC8ntoNOVWmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDku4OrA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A037606A69A
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A037606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDku4OrA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1336773f8f.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589494; x=1798194294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TuvJ8veXHhXQa9WHdpIjWW+ZWkeWJFTOAWmn0pQu9Pg=;
        b=KDku4OrAWOas0aKXCBJrYERZrxGY4j0TiyzywJAYErOXFmin/iVCe0P5amH02fdkeb
         cPNoZi9nb6gadxEsJdC9uYyZ+A98QRcFpIV4Suy0ZWjzwZuu90J1B0cUKnfIL4Y1aC2O
         afcQPyY7+P38UQD0ZxyMoAyuZ3tTaaQFG3Z1OWAnUqX2kMvQrxJ3TkD6Vgqb1RvsKNO0
         UlWzohBSuctonszt7uGIVf9gnKtQzOJDvs1B9wTiYFFCVw6Hjf8ilcTDX7b7g7YC64K5
         Ty06hGxGJdHQR1uppVBpIqb3E2LTfdDbjYBxbTtPDY2mgE7V+lON78z5Qy/4JRNyGHXf
         HG3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589494; x=1798194294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TuvJ8veXHhXQa9WHdpIjWW+ZWkeWJFTOAWmn0pQu9Pg=;
        b=KQ3IuurAlglgYiOONKdOOys4lJH+OtTfiaat+8MIShbOw/ktUizOwFF/1WRprh1vOq
         wwgsAye5FNG1cG8orRQaODZWasHRnVCEe/FfAIWstUpZNnqS+UlJXP9R02pbA0VWwUOZ
         orejk0d2tzCNtVDWxnb6xj/3tFUwS7DDhZ2tRv9Xc3FKzzbWyiETc3LwS12dUNk4e1tF
         S4ypW9YPWKNHBvmnZyFj5iZEGqP0CKz7kkUDQwlN4R/3hP8dx3YiYOu+x5pwHXK3LVOf
         kp8J3jRCYjzDP7yzAz281QWRAgReL+e/kbYH6VGUtVDhI7rgZi7ruQaw4v0FruX3pp7r
         3qaw==
X-Forwarded-Encrypted: i=1; AL+hErHs3Fmaiinm1tOoJAk6KBtGGHLpYlMiPmJFQYj8I8yU3V5mjlY//LP0umlHK38ZyJlLgzEjRmeHl6ON@vger.kernel.org
X-Gm-Message-State: AB4q+uFuq9C83SDcmMzhJafBgG9fiz8GVAA+dpNR99te6pLNN4V+PkR2
	5ZFfHyKgP8N5v9Raqwm4ui9Ow99OvqS3YkANBxePZ7gGauGG6cFI7oJ43EV6+9ClieA=
X-Gm-Gg: AZFdTZf3a1iJZCHSfRkduOiwcDAACtWrOYz/szCX4xYzg2MCSxWbusR4rB8AFVk77/V
	VMZ7SRLAYtRAzkoACdqPuNRdzaG+hOfbLRrRDZ0J6lwk16q5kQxkDDpfSQOfvIRu8jNsltKCT4G
	Ib9RHWlr1ybPhv8lfts6EVzVM3Fx8JxiYQP/VqANIzuXh0i3gK53WXLmBEbGhl9qfqBFaW94KHD
	xEeR5JjmqiFNalK/yKGXjv+lpHxb1B7j837JgQld8D5L9OSTEAFQKUq7QUKne+dEJGLlG390LZH
	VsrCA0oWKQgyZI24x2VUEmpzeRR7AKr4eb4h8mb9GY5QmXnECM6/+3YBuPMdQzBia0kA9qQXO0c
	OiDFxfr4xOpinCxMSe3IGZcyY4FiKvadjC6ZLQLWPUBAB+Lezf817ujPPq8jss0DCEyG0PNNJ6Y
	uk5y9rsZv7i3p6JbRhOG1Cn5spG17tFRAaRxPm+U/RY1FzvdqYBsFnX0h+HkWG/XlLK8Z4s/Exp
	OsK3aQzLeH6WOdQtLjCpUi0qyWXlYMxBj8N/6IrsJvAeHwzOjcXIi8aw9+hlgkldANP2oLFhlYE
	4lQNro4Vbgyv7Y1Q0nIBLPFD97tZM1IByfYs4t5J1Q7UF1A9j9Xj5KRG2Rs/V+ZTogsNo0g=
X-Received: by 2002:a5d:6f0b:0:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4ed710a2cfbmr2537144f8f.27.1797589493673;
        Fri, 18 Dec 2026 02:24:53 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:53 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:24:48 +0100
Subject: [PATCH 4/5] arm64: dts: qcom: sm8650-valve-deckard: enable audio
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
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-4-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2575;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=cXJXYETKXxhVBLGX0IF79AgV/FV/3STjSKMe3dCripg=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnxd/EusRELX2rHX35ISg3fWGt3gapwGJuP3k8c
 TbCVVG+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ8QAKCRB33NvayMhJ0SghEA
 CZq92kUMVBlJqePxFbRY2VFTVwbJyMBK1gjRWMR65uEhclgaxzidi/u6TgKFHQ5TIIjNBA1YXjE5Zl
 RVGdB3C/mIbeRQegZTzY79zQBLlDzrSa18bPXoEBsBo85pojsob8t8kaazrRi3mtklN2LEN7/r0umX
 ICMvFvWedouJBczf48auek0aq25pX9mLqHXd1o99BHjUyl0fi3Ut5h1Qw6ljpXGT0JhUBFvO5VMLOt
 jWce3piLsbyxTfcz/8NySc3oieybKJ2/V+HoRZZOMhUTna0kDdROi54W3zXlBIjqGnJ/LIEiO3Fww0
 c0hwWNixeNmsl4EbjzmeZUa6BsOa+tcZJcBzVtBvuIeJFNzg0tPk3YppxQKY3ll0+ptNJrArXkFJsy
 OPnTZ83qiLzx6cXAnNj3Ccpy75boeRQSnhqmtcsa48Kq6QlGS8kx+SC1vxlNxSubZOnQsl//YuRUKu
 xZnKEYN2hdHuwAkLq3BuD1GagpYcNYMJFTk3iwNrQ7raR6n88nplkbri32D5OsL7MhKVMbIJh/Nyqr
 ochADdNjEf49TjJYD7dTHUU5LM6H6Y/k/aAb1+zWpo+qr3L75cmFCKMLMsE/N/aToahRtvv09m1D0c
 N3kJXoZ8aUSNpX27Fjg4xcTSZ4RXXFAny71MbGTdcHjD92WXXlvEvgavqwhA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Deckard boots Linux at EL2 without the ADSP audio firmware, its speakers
and DMICs need to be driven through lpass-cpu.

Include sm8650-lpass-cpu.dtsi and add the SM8650 sound card with the
speakers amplifiers on Senary MI2S and the DMICs on the VA macro.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 81 +++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index af434a9d0c64..d6cc2c73ca25 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -8,6 +8,7 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include <dt-bindings/phy/phy.h>
+#include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/usb/pd.h>
 #include "sm8650.dtsi"
 #include "pm8010.dtsi"
@@ -221,6 +222,38 @@ framebuffer_mem: framebuffer-region@af400000 {
 		};
 	};
 
+	sound: sound {
+		compatible = "qcom,sm8650-sndcard", "qcom,sm8450-sndcard";
+		model = "VALVE-DECKARD";
+
+		audio-routing = "VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb";
+
+		speaker-dai-link {
+			link-name = "SPKR Playback";
+
+			cpu {
+				sound-dai = <&lpass_cpu MI2S_SENARY>;
+			};
+
+			codec {
+				sound-dai = <&left_spkr_i2s>, <&right_spkr_i2s>;
+			};
+		};
+
+		va-dai-link {
+			link-name = "VA Capture";
+
+			cpu {
+				sound-dai = <&lpass_cpu LPASS_CDC_DMA_VA_TX0>;
+			};
+
+			codec {
+				sound-dai = <&lpass_vamacro 0>;
+			};
+		};
+	};
+
 	wcn7850-pmu {
 		compatible = "qcom,wcn7850-pmu";
 
@@ -988,6 +1021,54 @@ eeprom@50 {
 	};
 };
 
+&lpass_aon {
+	status = "okay";
+};
+
+&lpass_audiocc {
+	status = "okay";
+};
+
+&lpass_core {
+	status = "okay";
+};
+
+&lpass_cpu {
+	status = "okay";
+
+	pinctrl-0 = <&i2s2_active>;
+	pinctrl-names = "default";
+
+	dai-link@22 {
+		reg = <MI2S_SENARY>;
+		qcom,playback-sd-lines = <0>;
+	};
+
+	dai-link@19 {
+		reg = <LPASS_CDC_DMA_VA_TX0>;
+	};
+
+};
+
+&lpass_hm {
+	status = "okay";
+};
+
+&lpass_tlmm {
+	status = "okay";
+};
+
+&lpass_vamacro {
+	pinctrl-0 = <&dmic01_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&vreg_l10b_1p8>;
+
+	qcom,dmic-sample-rate = <2400000>;
+
+	status = "okay";
+};
+
 &pcie0 {
 	wake-gpios = <&tlmm 96 GPIO_ACTIVE_HIGH>;
 	perst-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;

-- 
2.34.1

