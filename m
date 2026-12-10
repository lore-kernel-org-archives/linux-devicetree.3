Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919307;
	b=yT+NcBjmexyjmCZoy3mjW3PCFV1+WglIp5geBPgvuSeGqJBHH0YpqwkThV74zcLPbFh6
	 SZugt44w9nOC8Zs2xmhb24CyF6ebcoyk/+GIBgAEediq2Aa+y1/gWdzBwpLBMN1I2fn30
	 zUXYCJqK+JEK8zjwl9m4zrKBflMeTwU7AZK0EHj2T2THDll4SBkX75eCKDSB+vWMC8ZS6
	 vS6hGiWDyvpCJ87wjDyqcv2E1q6ZNV9Dbtbb7x8Od8qJ7unoDh3F8OC7mO8EI13cOo8q8
	 1NW8TZF15GOhGuaW9uu/3QsOIpRG00+yOptF4bUfbW0hTxYgD+ihSeORGUXXu4oqANg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
	b=dlV+bv9rpIybIM0uX58FyRub4Kc0XM/TcpqTJpOH6YKl0OtTLuw/jYaSv0w/QpKmaUIm
	 TuLbT7P/bF7oXipth3Ly3zKUESN9VUVlQgX00reYPnbYzSp8w3QrRqfblQ0fkorgkhAOA
	 +4VWFEbFir4SieB/WEvF/kc5OsR8uejppNIrddeeFwsYNRTNXAs2gc0DzUxt+guLaVeZl
	 Yu2ap6/bATegVTyISkywoiXFCKynNXRDXUc/Z6LSJ2gHcNODT7uPC587m7HprFz1upp7c
	 rVN6nMqZ9+fa/qd89mUSTrc2LNY9LfdFMHZ46CnF0+8eVozyFjmCHd1bcFBlr1nRvLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VzxIg7wS;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1387606A68D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1387606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VzxIg7wS
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so6204035e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919305; x=1797524105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
        b=VzxIg7wSF0Hvwkd4euOZjz9NxDP19AavAprzfHDcKDAgq+pD0iPpOUEZ0AYCHr/Yd8
         jqyFPPsxKEhzpirWrMaV0tNOAGF80iH8CxHQGZc/ghP3gG9M4Y5cUdGi55r/OwWkAx7y
         bgq/m29VR3Qkf0piqQUCioau7YemmdKp27f9Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919305; x=1797524105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
        b=nsFcSLq+WoEjJU7HCZ3wr5zM5I0+w/2eKpso3Yrhl3b4jXkwe8tc9xfQgLUWhaHC44
         KIT7P3OmYsBREopcF5LIH7DRXOtShHA0i0MIt0H0tF6txs2Fp6UPOQ4G5Le+PSRw5X0a
         Wr1M2gDa29KbcTyX9jFLQmvIFlYiGx0Gj/Aqa5HQHACn4JndrtQmraLoV2p0PTcrWfT4
         L6zknqnR4SaG3ZEEhfPTC9vQWaKPgD6xsvcxI5X0bV8ff5C1HLZTf3TE1MrqyiHGMOKl
         o75y02xLIh+6u44Pob7R5wDftLmqDufmnk8ddAGwEmXSR9fzuqddfQJ0MSsiX1xPRI+a
         PHFQ==
X-Forwarded-Encrypted: i=1; AL+hErFrcg5imD70WkjDvbNpzytGc5F2osPkr1Az4zhDBeRtpX0/jxA7o+N4amStw0WybKvUWyjCskl29SFj@vger.kernel.org
X-Gm-Message-State: APuU4Z9RUBsfWCazsGp9LUgevYyFxu8P7E0TQs7EP5sS9hPS1uYEAw3w
	mDa5ddRiGmJv0kibelT2Hm8OOu8s4tS6xnN8eKePbf2Yh0BO4ud4A/p7DGptn0n8SjM=
X-Gm-Gg: AZFdTZd5p266WzL1DHNZwU3NY9e99YmBJuj9T9v/sJgLuxD1k4CuWdZ7iaIxhT/w2JB
	PmpF0KedbLfZ/lf+AlNfgqLbliQ9JBhpGXxBOD31eEk41uiz+46OauKKx1V1vP/13DsoVzU7k7q
	AWv/wQqyfXBla4/mK8L7i8vmKCYj7JmY/V4WhKuNNWQa1UywNPROJdBgZGK6UUCclESBwGSVWWD
	WiyZ4Qf5/WAjQ3P1bLFmwrtUQe9F80ln0FjJHTHV91GMywk8yWEbE4+in0srI4oAXKTMfWbthYM
	DDd/M+UBgoCBK4cSH0ADgmQNnjMLQEO9Hw6edOnpqR2c5yu7H5PaaJpOGWzfetgqK2xFuAjAhrv
	uA8+O0mBUmqbxHCNBMOCtaVTc64tNLfyrU2lkTlV30XHTxsNcRAatwuUiKFVNaOte79p3+hqhQ2
	f5nEU1iGw7kgq0WZkPqyoj7QPmhOcphJ/ySFV2b0tBDGF1IFRmJhVD74vO+cjsyjOSHz3jDCTCM
	1FtKWj3RvLVGAEQnBKsdOwvg9INH0kju4/IDSB2x1LgWHrslzC3+59kQjU8dubIVMutnTbTJioS
	YYs+XepKOZDsDzmJhWsVNYXju/JTz5JJ4GXbReWJmou2rQhvTfOgL91x02dv3g==
X-Received: by 2002:a05:600c:3e8c:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc0ed35848mr119276565e9.34.1796919305176;
        Thu, 10 Dec 2026 08:15:05 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:04 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback
Date: Thu, 10 Dec 2026 17:14:57 +0100
Message-ID: <20261210161459.642000-4-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Riccardo Mereu <r.mereu@arduino.cc>

The UNO Q drives DisplayPort over its USB-C port through an ANX7625
bridge. The bridge takes audio on an I2S input wired to the LPASS
Secondary MI2S interface, data on SD0.

Describe that path: make the ANX7625 a DAI provider, give Secondary
MI2S its data line, select the LPI I2S2 pins, and add a DP playback
link to the sound card.

The ANX7625 takes standard I2S with its channel length fixed to 32
bits, so the link sets a 32-bit cpu slot width. The link name matches
the one used on RB1, and a MultiMedia4 frontend is added because the
qcm2290 UCM configuration plays HDMI/DP audio on it.

The DSI lanes also go to a panel connector. A panel there takes DSI0
away from the ANX7625, which then does not register its DAI, and the
whole sound card fails to probe. Label the DP link and build the DTB
with symbols, so that a panel overlay can disable the link.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..201b77e58a35 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -289,6 +289,7 @@ qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qdu1000-idp.dtb
+DTC_FLAGS_qrb2210-arduino-imola := -@
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-arduino-imola.dtb
 
 qrb2210-arduino-imola-el2-dtbs	:= qrb2210-arduino-imola.dtb agatti-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
index cc0afb63bb6d..518e21323e1d 100644
--- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
+++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
@@ -111,6 +111,8 @@ multi-led {
 
 	sound {
 		compatible = "qcom,qrb2210-sndcard";
+		pinctrl-0 = <&lpi_i2s2_active>;
+		pinctrl-names = "default";
 		model = "Arduino-Imola-HPH-LOUT";
 		audio-routing =	"IN1_HPHL", "HPHL_OUT",
 				"IN2_HPHR", "HPHR_OUT",
@@ -132,6 +134,23 @@ platform {
 			};
 		};
 
+		dp_audio_link: hdmi-i2s-dai-link {
+			link-name = "HDMI/I2S Playback";
+
+			codec {
+				sound-dai = <&anx7625 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6afedai SECONDARY_MI2S_RX>;
+				dai-tdm-slot-width = <32>;
+			};
+
+			platform {
+				sound-dai = <&q6routing>;
+			};
+		};
+
 		hph-capture-dai-link {
 			link-name = "Headphones Capture";
 
@@ -203,6 +222,14 @@ cpu {
 				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA3>;
 			};
 		};
+
+		mm4-dai-link {
+			link-name = "MultiMedia4";
+
+			cpu {
+				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA4>;
+			};
+		};
 	};
 
 	vreg_anx_30: regulator-anx-30 {
@@ -259,6 +286,7 @@ anx7625: encoder@58 {
 		vdd10-supply = <&pm4125_l11>;
 		vdd18-supply = <&pm4125_l15>;
 		vdd33-supply = <&vreg_anx_30>;
+		#sound-dai-cells = <1>;
 		analogix,audio-enable;
 		analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
 		analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
@@ -340,6 +368,21 @@ &pm4125_vbus {
 	status = "okay";
 };
 
+/* Secondary MI2S uses SD0 for audio on the ANX7625 DP bridge */
+&q6afedai {
+	dai@18 {
+		reg = <SECONDARY_MI2S_RX>;
+		qcom,sd-lines = <0>;
+	};
+};
+
+/* The qcm2290 UCM plays DP audio on MultiMedia4 */
+&q6asmdai {
+	dai@3 {
+		reg = <MSM_FRONTEND_DAI_MULTIMEDIA4>;
+	};
+};
+
 &qupv3_id_0 {
 	firmware-name = "qcom/qcm2290/qupv3fw.elf";
 
-- 
2.56.1

