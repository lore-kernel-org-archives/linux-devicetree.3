Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712364;
	b=y7nciBPZtiCH+hPFV9hk8aJTGxNCAPR2jsQO7Vwa6zOI30uent4CePQ4dOsZG9X+hgPx
	 8ofppS5NUjbNWL9cEHg9Lvk1ckcbum/3mjxAZjxBymzpMVSI/L84gQPeOkVMWUkpuRFix
	 rMZAeTiCJj+xpoIhPHV4BU6SbMbrA1ViKYOvxLD19zzVoDoZJGwfL2PW8oc699f74aipN
	 1JfhMQ+gvvz+sEyr0uH9FJPHd0Yweux37cUpXX4RIVCJCFO6TtH0Ct84nY9rA4BJCTjtP
	 VP71h9m4WjPAmFMN64ry3EOEniYM0AcGERi7hD0VgJhj9xZuRFO4QNBsRNRmXjoOKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
	b=quDVLtNjDn/0HvY6jK8Sa4tfsfmv6BwB8GA3zKLevb4r8fZqM4iLqewPeJeoOwibtd5x
	 cNrLpoUKuQwr6hjb8GbM17kOmsZLNpTRRd2xtGpt5yxRxwtz2S/S/mBEr3gvwHzg0Rqa7
	 wG8lD47rHxQ8mlrSRkJz0J8NeG8sQWyMPat6XUfRfBJEdjirdmnjpR1G6q8bUmvnPFgH1
	 Su6VfewcPTGcpdq8YJZOLtGId/raKlCkrKeQFGjbGPwArT8AWmPpAY2R2xhdIg+eGXG1S
	 wVdLy8SA810pJWJlxys2RUqfaMYVN++N3vu+W9iJUGMJYtAogG2xq6twIxDnOHCLBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhImXaNH;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984BD606A685
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984BD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhImXaNH
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so27496835e9.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 12:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712362; x=1798317162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
        b=OhImXaNHxBSpWafQfVAtu/azwrhNhuvTudea3iokRfhjwnlR4WBRzo+0sNK/QVxNh7
         Rys7zrz3GnCgmEq4aDUEJ/v/qLIu7il/Nx24fO4Z1lkXOjuZJeINCRVTr/QptIbbGId6
         MyVmSpMSE9JnESRQ+4Hc97YPPI+9vxwUIXTPpif5OZW7dKcDPEVxG3EG/9mFEP1YUaSq
         JdDBU4hZcFjKTJlwkSyqfp0i7daAXcFu5wcTDyo7ttgcgoQOY5h4Sd+3xq5XOWws0wAk
         P8ab9QsBFQcZw92WVh6v/yt/joM5Ys/1tELIt+Bw+Qmo9EyGlxi9e2zOkxZd9hRupCOP
         qEbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712362; x=1798317162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
        b=Nb5JAm3HqD4qhYzHR918daKRQopxNUED/pru1l105tS1csQkBI/4dX3g1qrzC+jYJK
         8lgDLfxA3y0c+lUM0IrLfNIGnycs+7O5OTLzUerp27itkqlTOSNHicxuR4gy0fIH2obN
         BqeAKACKDg9ivivz+3QFw4GjhitX4UFVbOtY95dDXrMwPYjt3ubMZ7FqYRjIHT2Fwc9L
         XP9lr18uj7J/tGTrGvdeeDCG2bXv1sQIBZ7rbpGlf0S4u5rH3vqsDkzf2KulsTojmjX7
         vpLOt0VYSP/O5b/TwTHR2V5jkHkAu2QSgW4+7qQBesoBzrdjiMPz043KoK6Uy4ZlMIIy
         eJyQ==
X-Forwarded-Encrypted: i=1; AL+hErGQEfu1P3SzGrIKOno0JLENzb5prTFmHK1m50AQlkWAjZ2ABCGyqiIgKSn5HVPgY6ef4tz+03XF/NaM@vger.kernel.org
X-Gm-Message-State: AB4q+uFA8hOYoAbt9hBFMPeImQAxPRAulkTrIwxVlkPYKwqBU4UJBGU3
	v/IBFIWgIXKrZ6Hf++6L7zGyk5Yr62qZHK71+o/CM++U5hauKr+vuVEF
X-Gm-Gg: AZFdTZfzAV7NTuUt4502W+5XghebPbSuchOd3umRn4gQt23xYT7t6Wr1pLchpkhHNpt
	/VKBrklljiKaY1vRbYicIUNN53O78r7nTC8N67B5U1fKjsqEqZlKQ1WspOCZRfIP49SLBGOgeUv
	jjLsyErkuwwmN3hQ46FXy4ET6PWkL+66vgoDs3Ydy71OrDfy+lZSFV3wXgG/XxhBopDTn/odGz1
	SKxtmSmlWUdszzzsMOMsR7GVQJTDJhhiUMtApCLLcOvoLKXF0W0yNEvXG2ZtmlEayBvS4fuwa3n
	i/uZPVoGhqVMZUuadflkc+2HlYmDlGGLwVJgK/Q6BJOkw6vi7nFQbRY/9C5ix2Gk74Wh7SPo1+r
	xPG7Unqru1xuYUulUqdlPIKsstNc3dgK2hrDzY5lzbhRnEVSChBQRlEEkRO/wZ+oZBRafXgBF6I
	LRIQCF3E1IfUo5tto203FZQrL0UHcSTJkvlkR8fG38L5CeW0GpHNKSPsFr4FXZuVspAYHWcBk+0
	2opqLpCKYV6YDxI0HbdrLTElLtnTd+XOqf2ZCPLl5/KwYvKvwkfE9z9eUJrvrX4Wete90q3WzCM
	mvk0zmFbgHN6QATY3vlqkVXfPsabUc9In28Yo59NmZqXbMZSkOd1uuzUMdFgzLx7qyMKffFtP7R
	eO/2pyjnRoIIqYwOmHBrJKMVF4/q7GjnQOzoZNkKJll64LEcfqyGJQHziZowc4rol
X-Received: by 2002:a05:600c:3f0d:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdb254e0c3mr42628115e9.13.1797712361985;
        Sat, 19 Dec 2026 12:32:41 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:40 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/6] arm64: dts: allwinner: a133: helperboard: Enable audio
Date: Sat, 19 Dec 2026 21:32:08 +0100
Message-ID: <20261219203215.343285-6-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The core module supplies the codec AVCC from ALDO1 and CPVIN from ELDO1.

The carrier board has a headphone jack on HPOUTL/HPOUTR with the headset
microphone on MIC2 biased by HBIAS, an onboard microphone on MIC1 biased
by MBIAS, and an LPA4890 speaker amplifier driven by the line output.
The amplifier sums LINEOUTLP and LINEOUTLN at its inverting input, so
the line output must stay single-ended. Route both amplifier channels,
as unrouted pins would keep the amplifier enabled while idle.

In single-ended mode the line out volume and mute controls act on
LINEOUTLP only, while LINEOUTLN keeps carrying the unattenuated,
inverted signal. With both pins summed, the line out volume works
backwards, so the speaker volume has to be set with the DAC volume,
keeping the line output muted.

Give the sound card the board name. Jack detection through HP-DET is not
yet supported by the driver.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../sun50i-a133-helperboard-core.dtsi         |  5 +++
 .../dts/allwinner/sun50i-a133-helperboard.dts | 31 +++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
index 545972d2324a9..240a33775d331 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
@@ -19,6 +19,11 @@ aliases {
 	};
 };
 
+&codec {
+	avcc-supply = <&reg_aldo1>;
+	cpvin-supply = <&reg_eldo1>;
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc2>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
index 694c0cacf9064..d93dcb408f4ca 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
@@ -26,6 +26,13 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	speaker_amp: audio-amplifier {
+		compatible = "simple-audio-amplifier";
+		enable-gpios = <&pio 1 7 GPIO_ACTIVE_HIGH>;	/* PB7 */
+		VCC-supply = <&reg_vdd5v>;
+		sound-name-prefix = "Speaker Amp";
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -50,6 +57,10 @@ &ehci1 {
 	status = "okay";
 };
 
+&codec {
+	status = "okay";
+};
+
 &emac0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&rgmii0_pins>;
@@ -127,6 +138,26 @@ &rgmii0_pins {
 	drive-strength = <30>;
 };
 
+&sound {
+	simple-audio-card,name = "HelperBoard A133";
+	simple-audio-card,aux-devs = <&speaker_amp>;
+	simple-audio-card,widgets = "Headphone", "Headphone Jack",
+				    "Microphone", "Headset Microphone",
+				    "Microphone", "Internal Microphone",
+				    "Speaker", "Internal Speaker";
+	simple-audio-card,routing = "Headphone Jack", "HPOUTL",
+				    "Headphone Jack", "HPOUTR",
+				    "Speaker Amp INL", "LINEOUT",
+				    "Speaker Amp INR", "LINEOUT",
+				    "Internal Speaker", "Speaker Amp OUTL",
+				    "Internal Speaker", "Speaker Amp OUTR",
+				    "Internal Microphone", "MBIAS",
+				    "MIC1", "Internal Microphone",
+				    "Headset Microphone", "HBIAS",
+				    "MIC2", "Headset Microphone";
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.56.1

