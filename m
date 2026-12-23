Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030555;
	b=rDWs8fun0PNNtpSNzcyjVvCb9aQz4uNVHAPKYOSuaFWKRZgni1HthxKej3OPaTBKH5pk
	 8YUd0wk4ZzkS7QWeqmyuG29fHyvvuPzY9tJeHTlAoWNr/0N2aEkjQyhda0XRK1TQ6Dklu
	 QQo107WzrqojXydWa55qV1p5B3NiIZZt3q4OcDqLHfsXKtpVqIQ7FyCAZtxuTE3OdQNS4
	 RvCrrpFuuebj5e9BhMM1ttQY70Mr2Oh2zshBZw0aLSX8IfYsgP6Yo9WzFri6Cwpuxwc/i
	 raoU9gMS++Xauga7RJF6xagvKymySJ2Ga4zd+VnNqrZ+TY+79q3butF3QAM42FbNaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
	b=tv5tB8gLVC4/ecclUkVXG7Nu4pAMxjUSd3FPHkja8a4kFG3Gf9KnRB7vAWrV1meLpYzs
	 UFjnJXPXckWX/YEXNlmqRimCaH5lV3rmhohOi4oVlLj50sQpdAzRJlRMc61cNm5l++Bnv
	 Udw7FRr89DNo/NjPsredLXk+YJpBYgDpFOG1WMwbZgDpE1udRLwkbahwWGQYGOHMzCeaM
	 p37A51dgJZ4smXuNvOlVmn8dJr/oLPG7FAKGrWH2sVSWDN4hNWxBZ6VUbHzZh7i57N0rY
	 fnUeBsXy95uJIo5+wNaFN+cqAj4ep/YWP36PEBB6VkeZuVgeKvL0iXFSKSJxcml4Bxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l75KFAEp;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FB9606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FB9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l75KFAEp
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f71d900664so15621705ad.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 04:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030554; x=1798635354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
        b=l75KFAEp+etMUq6gZHiUmhhQUektzswPGXUdVHCqQQGfzUNYfz5thLD1Y4nmvbnmnd
         5ZDBBFx6Ipk0QZDgw11p16qMX42mbhYGZ7QRsdHM0PaQYqxOGijZ6jQmKYWOMLwdudnC
         6EjbbhR3trHSnDjGD/D/vC4EbGkHESMfp+9IPJy4oLYbhjrrUkkTKGOqh2X19vz02sdi
         63BMRzscjsy/LvKoXMFdpT7I2KEMmJ2oxPoRkPBTrXsB2tl5iLY34wlwBlZ8eHRhdC/L
         KyF5vfsuIWJm0v+Eq2OsOTI5kvMQoS00aD5eXz3+j2ONT4Ycx8M9ePs2X9Ke/kOhf/yw
         HgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030554; x=1798635354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
        b=QvSKLiCAIKKUkA+zGCo1u+B5gawC2LTbLMhoSYBFAhcin9IL2XvjNgp3hVDFaznguQ
         3DBS2fX2JCZn5ywyzFQwZ2VsYflUQ2VIYchd+LTOwynAhDtwBETBLWqfjvQSPsTw0Lw/
         0wM0PsOQMDWnzXORpjBjOhwPZgqgArw1dYMIKTZo5EcKRQu3uMIYeqexPhR+5v+Ejxuo
         sUGF83KYLzuy1KvR9uLA480UvwpeF0MPonPohl+DvKdjJdA7YmA6HICCGCBLlU4TGH+K
         CEfp4vITNPUmP4tW+t+KcxYWD9+SuLM2Z7/AIiAkpR/kHwF74fQ6f4oC/TtE7LIYgmZ9
         /K6w==
X-Forwarded-Encrypted: i=1; AL+hErEg+huw2rWwU1xYsbAtvrHfytq9qfDAdgGvhcXL8lZTREsOK1F5a++DgL/gBk1D37y8KDoGxpxQOJ5K@vger.kernel.org
X-Gm-Message-State: AB4q+uElelJmMvcTShuoIlsYXo1GDOjDPJbTwJE4zUBJkBAC4KEhLTPB
	w6aCi1SgcPFtTxCVv8IhOc7NfD9WwVWDIEB2VJ7gSsyxrOYlPmjvyK1WPvIQNA==
X-Gm-Gg: AZFdTZdu3Jrb1j8zxB0IrSuhvTr720ksvyqZgqG9JiDMDrsssZyRyLVzQiSVb2TIEo2
	1TVy4MEaO1gtr6mGuWsfC/7QvBJhUq8h2TIEkkp6ppOqfbdY8SoZp/EstZxITTVXLiPiEvsaVIz
	9Qs56Uc2yejPXqriRdwDYTN6CHnnbtPEIvh2PKBHS9zkv69orO8l75qlFarqYZnpWVz/m5/H5nv
	AT+diG0imLQrleiiAK+rr/rRSlD1o5mPCbmF97RW5Y5BlRex/un/wEraIORgk4U9uMo6bZyPUgO
	JqlmvPipB58OxzSdDgEYkE2IXmlMg/Jq6Gk2hf6AaWRZV5p1zAPR8jmeaVcqdlvLoWpPIYRITFL
	YEF8Kv7FgkA7RdnoxhxjgWvTRO9/yazXySEWfA9m2JyGc+x6JeivA00+GikVYbZkKFvAlILBLWE
	Q0xZz5DxF1jJTnYUNkrPGERZ+bdBWdZFhzvb1xWj5aE8zi0MLebRrw+reh0+Kuei/JTBJC+NrUJ
	71vBFZb06c48k918Yu56kkhqlUmTJixvRLhLt2GlC3/XblWTbPw4oyXBifLH+N8qn7qPVpm0HIA
	7gXHMdXkFxZDX6e09EluLujKmq+ejzpm4B/FTgkkod8l230Yvk+9uEbwxCmhgwbGxPPTDKiy4F5
	iW0sHzUJrguPsiJoP6xGkPg==
X-Received: by 2002:a17:902:fc85:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f772356d9amr45959095ad.36.1798030553821;
        Wed, 23 Dec 2026 04:55:53 -0800 (PST)
Received: from cosmo-ubuntu-2404.. (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm62820715ad.35.2026.12.23.04.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:55:53 -0800 (PST)
From: Cosmo Chou <chou.cosmo@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	tan.siewert@9elements.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	cosmo.chou@quantatw.com,
	Cosmo Chou <chou.cosmo@gmail.com>
Subject: [PATCH] ARM: dts: aspeed: bletchley: enable PWM and TACH support
Date: Wed, 23 Dec 2026 20:55:27 +0800
Message-ID: <20261223125527.1800305-1-chou.cosmo@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Enable the PWM/TACH controller for the four dual-rotor fan modules and
add the corresponding pwm-fan nodes (PWM0-PWM3 at 25 kHz). Each fan
module is driven by one PWM output and reports its two rotors on a pair
of tach channels (TACH0-TACH7).

PWM8 to PWM13 are not fan outputs; they provide the step clock to each
of the six sleds' stepper motor drivers, so only their pins are muxed.

Signed-off-by: Cosmo Chou <chou.cosmo@gmail.com>
---
 .../aspeed/aspeed-bmc-facebook-bletchley.dts  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
index aaf7450f57ed..a394fac10df6 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
@@ -205,6 +205,26 @@ iio-hwmon {
 			      <&adc1 4>, <&adc1 5>, <&adc1 6>, <&adc1 7>;
 	};
 
+	pwm-fan0 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 0 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan1 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 1 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan2 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 2 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan3 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 3 40000 0>;	/* 25 kHz */
+	};
+
 	sled1_gpio_leds {
 		compatible = "gpio-leds";
 
@@ -1582,3 +1602,34 @@ &wdt1 {
 
 	status = "okay";
 };
+
+&pwm_tach {
+	pinctrl-0 = <&pinctrl_pwm0_default &pinctrl_pwm1_default
+		     &pinctrl_pwm2_default &pinctrl_pwm3_default
+		     &pinctrl_pwm8g0_default &pinctrl_pwm9g0_default
+		     &pinctrl_pwm10g0_default &pinctrl_pwm11g0_default
+		     &pinctrl_pwm12g0_default &pinctrl_pwm13g0_default
+		     &pinctrl_tach0_default &pinctrl_tach1_default
+		     &pinctrl_tach2_default &pinctrl_tach3_default
+		     &pinctrl_tach4_default &pinctrl_tach5_default
+		     &pinctrl_tach6_default &pinctrl_tach7_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	fan-0 {
+		tach-ch = /bits/ 8 <0x00 0x01>;
+	};
+
+	fan-1 {
+		tach-ch = /bits/ 8 <0x02 0x03>;
+	};
+
+	fan-2 {
+		tach-ch = /bits/ 8 <0x04 0x05>;
+	};
+
+	fan-3 {
+		tach-ch = /bits/ 8 <0x06 0x07>;
+	};
+};
-- 
2.43.0

