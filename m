Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130758;
	b=ZUOxJ7Bfc6zViw6bMM7PQoM0Z6ZYSFCbPYALn10i10Zy6etvmCEdX6QyErd2Bv3aR6Wy
	 YMZQuBcvMgtFhxjmocrAc2seTkBg6uVD6sv0m8LzyJ2HYjsXbChD8diD1J3pIlNwyujJ9
	 fIVSf0ijKDQUhYCs9fuzy4o4/0mfOFmnwRs0O2Ids0OX6bLx2/VVV/oMdsnxxPzRAhkqc
	 Ag58iKWOTo84IVkyifx9H6Auam10I5qQ1b9fbAOOcxyVfSqN6iWsZb06uawSfaR2EW0o9
	 dUelQQFJTbCP6kHkMZqRjHjjXqE9wYPzWPBvKuE62UqZO8SvJP/yBG10SzIct0hgzJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=886zc6Hyw36LqYZmwNICWoXDOL2SJ+Hf6uUcI+fzHf0=;
	b=1fliYgZAsA7Up8QEx9HmuOI+s8k6r2Nlyog1XD0OuquBDvpW7WY7vHvvVdbzrhI4xwv8
	 vWRvcZxFaxfztL6NekcFvpkQW9A8tVdmJYfczYlECdgdEXq+I6hcG53wcc5l7vM3u/rFh
	 KuAo9xNsIzkIKnucQo7p4935+O3G7j7cnvVea5lOD/avRp/C0TNvEKfvXFIaK7SiDVaiA
	 UUlpeQqOm26xDOdEYFCBdih1kvPicSEsBx04UhvDIJqXnsMXjqEAzGRnf1yudF9sRGdoY
	 DUpTbC/OYeHNlcRbsMMV8OPbZLG5vvAHDilf2DbnMzZo4+kZczRGcuLC0cg0Zcgcwgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Ni+VvWGG;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8CD606A691
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8CD606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Ni+VvWGG
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6411940f8f.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130756; x=1796735556; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=886zc6Hyw36LqYZmwNICWoXDOL2SJ+Hf6uUcI+fzHf0=;
        b=Ni+VvWGGcI6Pd/71hfJVPwXxMCKmuDYQ4SsoUpCdWQI+Q5TyzezrjNSaVytUvqBeSg
         MJHs7MqibFBnKXzSi56iHIYKK2eGSD1ehHPoDck0nOroQZQda5GHqAGoQRRmYRM4O2y5
         Cpd128WxArAiX/MlgzPVSrkrOhlGFWuYVJjlY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130756; x=1796735556;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=886zc6Hyw36LqYZmwNICWoXDOL2SJ+Hf6uUcI+fzHf0=;
        b=Zd587GsbSs/61TM42/JQ/YOcjegUgqmXl19+DAB+tParlXuQcG6EVzU47jOCCPBKCf
         AuJawM/QsvuFjDAvbrzNQ8Rqm0hGiCyzEfpD+hC1p+t6DvMBTdKeSP/d0nCw6rVJ+jpg
         nvGb0jdTpqd5VF1adL1amW5UIoICPINbhq2fVNi7aeozfr3mNMrTavH7gevz8sCkNMMQ
         agvZ4o2eWbVbgyqKTWyIrje1JZk9HkaKvxz+cm5tyIU+zS97tBFww+F3JcJaNEclRuHS
         dIRoGWV9xBCj70z67XLhvZRrSABHI69dVse+qQHZsBKsqvX+St0tpATANthzGwvsM0lF
         pYPQ==
X-Forwarded-Encrypted: i=1; AL+hErHVWsQwKC6nqb2l0ezCdZ1cSNRhjjkopRaEG0Rds0nNA5mo/CvQ0v6obHeHnNlFglTJb2NUQ9MNKdvV@vger.kernel.org
X-Gm-Message-State: APuU4Z/X71SBaG0QiLSpW4tC8DS9E9YmhZ+c4lh/LX+iRpoZwA9SXYGj
	lQlSRu5PIVjH6qb3fpH6PJmHTuejP7xl0CbUfso4BUq+i7YP++dHQwh+KZ2ZAtBpvw0oULKkSmk
	nP5WWtUI0DeLE5KaFaW3n6fY/dAOnRN/yNt0314ay58nQYV7umzyYoUOM
X-Gm-Gg: AZFdTZcjWGyLEAFRSD3y7Ja5U2dQgYvtG6hrA5EbFxiuAkOI1CeqLZDw5XLTahnBHzb
	i3XclFxX1U9WXfDenZSRe40Eg/W731pv0BCU0wCIsodkTUcNzfZWbNyXqhFZnJG9lfxnz7l2JA0
	A1NEjt9r15BqP8pQkJnMUHl/uonjvpNNfLhNJwnMe0Kw8TsGo3Gp8j5kCp9GThzw1WqwcCTSFGc
	xUsfBiBL+d5k8svmzoi+8Me0Fbbely6WI9mtxTto1ZYVNYhHQABXguqEnPlscD1ukEQ/VTvjaWK
	2NhIMP8rAYlQNgwLEPqOW/lvhUoC7vGjKZZenjkNIcxjZCQHfb37gDaaq+plWzK4ZWE/OYagXwA
	4cLLxoXw911JoPn619DIgUWox8md15hY5Mw4cq2kxiY6yKOxgBYPzPJE3l5RRRvSpSIBJLkv4/e
	Y+CXHAl9FoiKhD+iseApD+jgyvgkI5/JTjB8wjk6YTQ8oj0QXxy1LWXx31+CLIJzbhBXsqR58h6
	Sk7gUtBUNL3S0i0nb/dLG0we8jfilj3gkR67EpGZYbK0AElNO5JCE9hNFvs1p8fVqQypnxr5G4Y
	lUuD5n8XwVZp5KazZz3ssyPlHdR1VHuFxebLCFKikKj2mVXwh7cfJBXukSJ6sQ==
X-Received: by 2002:adf:e010:0:20b0:492:b221:ac38 with SMTP id ffacd0b85a97d-4abb2ce4bb5mr54483631f8f.26.1796130756317;
        Tue, 01 Dec 2026 05:12:36 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:36 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 6/6] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback
Date: Tue,  1 Dec 2026 14:12:09 +0100
Message-ID: <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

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
---
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..21248c7525c9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -277,6 +277,7 @@ qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qdu1000-idp.dtb
+DTC_FLAGS_qrb2210-arduino-imola := -@
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-arduino-imola.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-rb1.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
index e99d2a56dc28..0754f3271496 100644
--- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
+++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
@@ -112,6 +112,8 @@ multi-led {
 
 	sound {
 		compatible = "qcom,qrb2210-sndcard";
+		pinctrl-0 = <&lpi_i2s2_active>;
+		pinctrl-names = "default";
 		model = "Arduino-Imola-HPH-LOUT";
 		audio-routing =	"IN1_HPHL", "HPHL_OUT",
 				"IN2_HPHR", "HPHR_OUT",
@@ -133,6 +135,23 @@ platform {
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
 
@@ -204,6 +223,14 @@ cpu {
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
@@ -256,6 +283,7 @@ anx7625: encoder@58 {
 		vdd10-supply = <&pm4125_l11>;
 		vdd18-supply = <&pm4125_l15>;
 		vdd33-supply = <&vreg_anx_30>;
+		#sound-dai-cells = <1>;
 		analogix,audio-enable;
 		analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
 		analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
@@ -337,6 +365,21 @@ &pm4125_vbus {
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
 	status = "okay";
 };
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
