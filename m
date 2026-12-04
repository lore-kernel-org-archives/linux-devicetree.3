Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387309;
	b=pXqpRg1k3QVyMhy9+5mgANsdnrptMdt5qkHaRsPjx7eXGDFJqBIHVfBNgMKqHFVVAizk
	 n3+3pyzKcfcO+bDrCA6zClJyO8hgSF61T8h0LDXsHUVFESWK5anOqqo8FJvR1tj0Xs8rd
	 fjsd2UPRMqzizAErScmg6ODv2zQlTlPWqDFlULADHOdkl0g7ePATyON5VKbWmhf/pKZRr
	 cal/fCub25SKpBVkeIUqPWArcXPIFQj6iHTVPjtpJR0wijimCS3maAqi40oU4xZFZzGeg
	 r+GjO0WT0j2x/YAOjO7PBMpGx16lbVyCClt9mVwgvvF9tfpRALHuZeAjbuz18nNKz3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=3z77cflC75tH3V0GGBjQ3GBzAqM5ObkLfSeM5fyzF7E=;
	b=BDPSviH/sSCQP0y7pB7JeEuDK96To+dx29JmMTDEHpSDdSJTcDBj3gb2/mmDujVl7WrD
	 zzjQ32J9hblVY6Npi4T8MG1zQIfzmqDrSR20nPgl41vl4JZIvOGdtmaJDkeKsfF1mO3Vr
	 FpsEjRA5Nw9tvJJUbXmL+IxXjSa2VuDYKv44oKIZxfS0c7MU7skAT4/UlED+1OA09ev8p
	 z9oY12NHMtOfBiYvYO8pMT5obtpqCRwnUGezgONrmRitHmgMWQF+62COsCs3rtJZ6FYYo
	 x6j/4r/VaRDAnfTrZzcr6gRtVPnWQJSJLJkqmkAuJE28QQ1BFEsn72Ph2s6PQ875VyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9k1nXqG;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EBF606A335
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 12:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EBF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9k1nXqG
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso3259859a12.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 04:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387307; x=1796992107; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3z77cflC75tH3V0GGBjQ3GBzAqM5ObkLfSeM5fyzF7E=;
        b=t9k1nXqGo/D9qoWIeHDagdZtBwGKZVvZlIn+nVAxP6D0k3D3TmVgLpPPsyfdOSKqR+
         eYcofkWNCPYb0FfJ53ptRca2YIpQRdGCRFwdilPEJDIKIZKSsWyx0Sdg7eWMpnYgAzz8
         liFATSn6FAldxcmovm7ndq0rl1oTA+3IVwq5sarBLkdlVrkO4C0F+nZfl2mtxPJf6AU4
         jzI5++PyONviqPtbP3aOwYf5WBjVXHrLBPY4djk80da3gM2unLeDIgsjClHnlQ0uKoYI
         HjZyLt0qbCnmT7/fJ2KxENDglN7RCGYsh5+dLaIg2+tYJQOetHwq6KQvW1kPgBxijQ7V
         qfxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387307; x=1796992107;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3z77cflC75tH3V0GGBjQ3GBzAqM5ObkLfSeM5fyzF7E=;
        b=gGVaV2SB7tF1xIZCie6xK2/6X/hDdGgctCQxdzmGTZ8UqOrh89+l7BgbIc9J8+1rrK
         t8pfKY0kIpZfm5xRRmNtwyJXkWmfPptuQFW1+TyjewbWoqTKJzo5aeWdnRXv8hCjLjGu
         fiOlVFu0I3rtJ3njxRwEHs60Dped3zR8FQzJYF//lk9zorTCFAEZT68JXR8Ct+0TMhXK
         r/oHg09E86V+892Y3h5dxo54CUYiyIVENGniKZHzoYzIi6Vid0Wop77dJ/nFCgYI7KMx
         KlsZ6W+Q2Ghua7UT6J4hc53Ax7wdmAhhnWjCJoJATu0sh5mBy23X11yymtl4ODyqODzp
         F3mA==
X-Forwarded-Encrypted: i=1; AL+hErFRGIjtGPPVc1wBRqx2/15ZO/d03P75j14zXXPm6LH41ITaj1hxfnuINCAlwEZ9xox/MtZrFMGwDXxO@vger.kernel.org
X-Gm-Message-State: APuU4Z9JziA5dwq4otUe0o0+hODbAoI9kCPxpGALW51OfmO1ve5gjNc4
	+XpFpSTE7aUpVVd0l1hvi0s+ZBmzeHb1pqQ9k257FUp/YZh02E8k2lru
X-Gm-Gg: AZFdTZdAY4n5DjZdelx0piDqGQj/EsvBcB3S97KWEPYKLAIzVkdLsA/xpNWVJwgsPTT
	h+V8Y05cIx4IV98ZAH5rmQmCIfvv6Oixu+flZFGnKmw1e91tX2A3mWdplOl02ZlUW7Ypn0Mo9Bd
	o81f91eaP4NfFDVryI34wtmbC8kcIKiYoQ4YL6+CYn5Kbgz8b8M99naj0EGF4iP4JUxadUNm2q0
	x3jezm7cYhD+Rxa1I4J4DesqWg5Ve49ir2tlk7nS5eXBCzapYMRyqvgg6KHN1zOmd0tenjTFmYj
	pLZc2oCBiKSfwGmroMSh+qDJrloyFwk7QwNmj0M/65lKH74heQZvXW7TsS0dYWteZFHu2UhGkuu
	1D7B4hIhV0r/Cn1RTmQ+V0kCHqHSEqnDcP6SEj9N/mauGd5U4QKuPylSG9TEWeZcjhIfUNMUb+T
	rDjyA3MjIN0kM+j9zL9Z8yCLKSfQBLp8Q2eZuj7D9l3KuvTipIJyIBqMb3EA0FMs1+aIrV1O+/d
	aVjLnsj6F4QDZYk3juzJbRlWokb5aI8GpL+HNRANAP99+xrxANKsqBb5lJzm76sdqBh11EpXZi5
	HymS5yUYpq+bBv67v2Q7x/KSKfWmqm5CnaWY+RhFZr0=
X-Received: by 2002:a17:907:553:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c5275aa9d43mr7648566b.11.1796387307125;
        Fri, 04 Dec 2026 04:28:27 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm110905666b.59.2026.12.04.04.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:28:26 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 04 Dec 2026 14:28:25 +0200
Subject: [PATCH] arm64: dts: qcom: sm7125-samsung: add thermistors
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
Message-Id: <20261204-sm7125-samsung-thermistors-v1-1-df7032c1aed2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDMBAA0KvIrDuQxE/FqxQX0U51CokyE0UQ7
 960Xb7NO0FJmBS64gShnZWXmGFvBYyzjxMhP7PBGddYZyrUcLeuRvVBtzhhmkkCa1pEsayrlpq
 hLcl4yMEq9OLjlz/6v3Ub3jSm7wjX9QGAawhVfgAAAA==
X-Change-ID: 20261204-sm7125-samsung-thermistors-3548e6b83e0a
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>
X-Mailer: b4 0.15.2

Add board thermistors from pm6150 and their respective thermal zones to
Samsung Galaxy A52 and A72.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
Add PM6150 ADC thermistors used in Samsung Galaxy A52 and A72. The
conn_therm and chg_skin_therm labeled thermistors are used by the fuel
gauge to determine the temperature of the battery.
---
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 124 +++++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..be8ab2fd8602 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -149,6 +149,64 @@ rmtfs_mem: memory {
 		};
 	};
 
+	thermal-zones {
+		xo-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 0>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		chg-skin-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 1>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		conn-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 2>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		sdm-skin-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 3>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+	};
+
 	vibrator {
 		compatible = "gpio-vibrator";
 		enable-gpios = <&tlmm 57 GPIO_ACTIVE_HIGH>;
@@ -379,6 +437,72 @@ &dispcc {
 	status = "disabled";
 };
 
+&pm6150_adc {
+	channel@4c {
+		reg = <ADC5_XO_THERM_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "xo_therm";
+	};
+
+	channel@4d {
+		reg = <ADC5_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "chg_skin_therm";
+	};
+
+	channel@4f {
+		reg = <ADC5_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "conn_therm";
+	};
+
+	channel@53 {
+		reg = <ADC5_GPIO2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "sdm_skin_therm";
+	};
+};
+
+&pm6150_adc_tm {
+	status = "okay";
+
+	xo-therm@0 {
+		reg = <0>;
+		io-channels = <&pm6150_adc ADC5_XO_THERM_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	chg-skin-therm@1 {
+		reg = <1>;
+		io-channels = <&pm6150_adc ADC5_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	conn-therm@2 {
+		reg = <2>;
+		io-channels = <&pm6150_adc ADC5_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	sdm-skin-therm@3 {
+		reg = <3>;
+		io-channels = <&pm6150_adc ADC5_GPIO2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+};
+
 &pm6150l_gpios {
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio8";

---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261204-sm7125-samsung-thermistors-3548e6b83e0a

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

