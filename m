Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950180;
	b=5O2bseZZEjsXN73DQvCY+G/3sB3yHIVYCNaiDH9vjRCxV8D8hXjmYWB+kOD9sZsDtIL8
	 BJP7w9qZwpSuRRflDGVyX2F5sKncCPPD04LacC303k3SuXgY8qC9xhy3RXIXutMtd1aeP
	 p6Fve+izyojeVYYZ4tRZ4+wnxwx3BT7j1YAA6njcVi4xhU+3zV60HzknRePlSKuRj9TZY
	 vDNPFaXgtNx+GeaCMfJDjNgSqDudgV8stPaXCEwxr3S2+Mcvu6Dsf7Z6Fd1ttfaf5PGHb
	 h7MvA613SGRuMal8seGFiZ1QokOsF1OgfNYPui+WvDfvhHOwWufICMrCmFqPLn6T0Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Fa7T7cgVTr9WCNSpUDmKrU7eURLiQ4+YYZrLAk8g9iM=;
	b=E/u6gYHH0t6ZHOohV5D3On4/X/oNlMq7JnZwqMIiO6snQgBCeNs5CPM4zeZl24MPHXyH
	 fmjh6pfTZ+KxOSg4mcQT+qSSJKuxQR3fOHee4+jerhnNUY3M56W8EBoUD8OFGw1c3vHgE
	 wtuA3/19T+K6LzeKNkBgtbu1iAQNqx1309swYPpeS8kmdHOp1MMATVoFpyH3vQ1DYXo3v
	 JU8U3askOydvv1nSCaRlvMQwpAVdW4SEX34+mABjfLk2qATORx9P74MMjEhOjjRIDxRuz
	 UssVkteCsoNdE25nJMpVPcpYouih94/AQQxZONzIAvHbUbbgGr2SuI2M+1xQwmq67Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWvqtfJt;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35ECD606A69F
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35ECD606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWvqtfJt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4000278f8f.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950178; x=1796554978; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa7T7cgVTr9WCNSpUDmKrU7eURLiQ4+YYZrLAk8g9iM=;
        b=FWvqtfJt8Knd8qiHDvJtGYVBJqRikPLG1+UWUpmFwIqWdiNZGttTA1PnZ+Hi0fgU/C
         IVwiKB9r+NDJgwyol7YoSapOWCEJnhdXf8A+ngyOTJVCSpUnkSH8u5ycnvOk5Y5rYjJJ
         2yqwR6ufDz8QWDNbTsnytlXL2xJSU71S1UE/l3heMsI/d0ncsqrVqpWmrG5SdXjuWP58
         jVezRipAj4QUuVN5F2R4ofKqdXRT0fsucZ/30EZckQdLg6s0AagoW9alNj0ipwKWVGUg
         kPYhO1Q0tjDc1RDo7WUZ8e+6S7cm0U1s9RoAl//y71Tn/xko+sZoa6gs4dmOwASEFTKg
         SVuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950178; x=1796554978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fa7T7cgVTr9WCNSpUDmKrU7eURLiQ4+YYZrLAk8g9iM=;
        b=OXF90CHtwTC9T2MM+u+q58dunZ/Q0q0SMXhyIwaBrQR80YTA2ydFaYTi2RgwmRgENK
         YvgJC/lsZGRKkjGBTM4nUbwB76C2tOTKc1LmebWi1HXOj2VcTpfhHysMwORrnHgqPQUj
         4p0HGuwyMoD3JZaC0wX0fl8xaIuvDc6PIP1oOs2B74PTexLZlQ+FAu4411vu1tmbkEWh
         qsAAxo6qh0WvJPDD6kBBWI9IJ8JQPQ1TKeZ6EZ3x8ASsH4zD+Qf2nlE0S+j4frecRQ7e
         1ZQmXF5yJ8DEf27E8VlWQEY0CRyejvCJGlEQDwyEJU7bUXSUzoAoJptAkLsWAMCGbnzB
         FI9A==
X-Forwarded-Encrypted: i=1; AL+hErHPjKysw1oL7VAmGokhLDeNVZseoe7pLrf0vunjGa5fGV1Ojv2LuR5Ja5NvUfJQ5mBqYjallUksNFqP@vger.kernel.org
X-Gm-Message-State: APuU4Z+0nFDLXrE7OLB8PKgWvg+FPqUc8V4sY/vEsQqTpmYBCFM7nayN
	Q8RslJYao2evNB7edE50GlPGrUoaN8Yw7SN66NpqL6HasU5IPJDe/YSf
X-Gm-Gg: AZFdTZezXJrP/P0GwNglf8L2NbKtgCtyWxw8Vc/8IuB8rmniALO+sr1FIaMYQ7qCekr
	rjyNdqfBTzJuAmKMrNypXPuyA9kr8MT8dOHfCDc9WbKzadR7uFBi/pbA+p881xIGtJGMBckHtI8
	1YnHCOcgWcYQg7FdWXz5xM/vfCKzJPXXVjeHfODizWaBCi+LmC3HAlagbJ2X4oWc2zZPpTe57a3
	CqR3RRczHDiQjdblldke2jRB4QytuL+XDNNy8YbbJXq13vI7G+JwneosjI6rL7Fwv84NBTfz3cA
	CNinaAEp8hdpf6P8LiL1Okz928mWwfgVA5V0g59yFivagpA3+ZaNIZbhfZ6D3cJFrKDgnaMGDjG
	tB6gVejk0w9CtzlOfPgM8cPWTJ83zWBixlQ9EKEqrjICeMfmi6aGB5p1rhCIYw5IFYyoNOdOWo3
	mfaezu9aWq6UtGfdgescskxzZLRUKZ3FeP3z6JLmTH0hy0fouxP0JQUx0gbgwxsBqiQey4HMw52
	yuHxV0A5dKfLQKnSsFKnOppT9r1hcgdmV/iKd6moqtnkPlMhGBxfrBqDxdNYq4ymWaW0wk91RjI
	1oSX5zY6JmpCsN0J1d3ermb3jPGxXRdNfcYllM57n3I7bVLsU5GvfRGJXZdB/mCp
X-Received: by 2002:adf:e00e:0:10b0:4bb:c87d:62bd with SMTP id ffacd0b85a97d-4bbc87d6304mr17676926f8f.23.1795950178438;
        Sun, 29 Nov 2026 03:02:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 29 Nov 2026 11:02:54 +0000
Subject: [PATCH v10 4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable
 USB2.0 support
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
Message-Id: <20261129-usb_rzg3l-v10-4-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
In-Reply-To: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=2693;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=UZAYFLIgnFc6cNRyqH3MZAoBuvTmvkw9nM+mmb6O6H4=;
 b=c8X1L29d4C/bmAuxE5vAqEIiRTCTJXWo1kme1GvHK2uL/9A1ysBBCL4RFkWwz00RtlPzROevw
 Qt7Fe7XtXjhDg2AQfsoQR8iyBvhNFXfZTnBWEU8+y67nkhoWDILvk5P
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable USB2.0 Host/Function on the RZ/G3L SMARC EVK board.

Drop the explicit "disabled" overrides for the OHCI, EHCI and HSUSB
nodes, as they are disabled by default in the SoC DTSI. Enable the USB
PHY controller and both USB2 PHYs.

Port 1 has no OTG pins.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v9->v10:
 * No change.
v8->v9:
 * Restored usb1_pins to fix over-current condition during boot.
v7->v8:
 * Updated commit header.
 * Dropped redundant nodes from board dts as it is defined in common
   board dtsi
 * Dropped usb1_pins.
v6->v7:
 * Moved the patch.
 * dr_mode changed to 'host' as function is not enabled yet.
v5->v6:
 * No change.
v4->v5:
 * No change.
v3->v4:
 * No change.
v2->v3:
 * No change.
v1->v2:
 * Updated commit description.
---
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 49 +++++++++++++---------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
index abe0ae7cbc44..c96d742422b3 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
@@ -132,18 +132,6 @@ &can_transceiver {
 	status = "okay";
 };
 
-&ehci0 {
-	status = "disabled";
-};
-
-&ehci1 {
-	status = "disabled";
-};
-
-&hsusb0 {
-	status = "disabled";
-};
-
 &i2c2 {
 	pinctrl-0 = <&i2c2_pins>;
 	pinctrl-names = "default";
@@ -195,19 +183,15 @@ &keys {
 #endif
 };
 
-&ohci0 {
-	status = "disabled";
-};
-
-&ohci1 {
-	status = "disabled";
-};
-
 &pcie {
 	pinctrl-0 = <&pcie_pins>;
 	pinctrl-names = "default";
 };
 
+&phyrst {
+	status = "okay";
+};
+
 &pinctrl {
 	audio_clk_pins: audio-clock {
 		pinmux = <RZG3L_PORT_PINMUX(H, 4, 6)>, /* AUDIO_CLK_B */
@@ -352,6 +336,16 @@ ssi0_pins: ssi0 {
 			 <RZG3L_PORT_PINMUX(H, 2, 9)>, /* SSIF0_RCK */
 			 <RZG3L_PORT_PINMUX(H, 3, 9)>; /* SSIF0_TXD */
 	};
+
+	usb0_pins: usb0 {
+		pinmux = <RZG3L_PORT_PINMUX(3, 0, 12)>, /* USB20_OVRCUR */
+			 <RZG3L_PORT_PINMUX(3, 1, 12)>; /* USB20_VBUSEN */
+	};
+
+	usb1_pins: usb1 {
+		pinmux = <RZG3L_PORT_PINMUX(3, 4, 12)>, /* USB21_OVRCUR */
+			 <RZG3L_PORT_PINMUX(3, 5, 12)>; /* USB21_VBUSEN */
+	};
 };
 
 #if SW_SER0_PMOD
@@ -427,3 +421,18 @@ &ssi0 {
 	status = "okay";
 };
 #endif
+
+&usb2_phy0 {
+	pinctrl-0 = <&usb0_pins>;
+	pinctrl-names = "default";
+	vbus-supply = <&usb0_vbus_otg>;
+	status = "okay";
+};
+
+&usb2_phy1 {
+	pinctrl-0 = <&usb1_pins>;
+	pinctrl-names = "default";
+	vbus-supply = <&usb1_vbus_otg>;
+	renesas,no-otg-pins;
+	status = "okay";
+};

-- 
2.43.0

