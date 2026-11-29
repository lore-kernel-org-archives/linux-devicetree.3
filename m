Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950178;
	b=5s9CZSwtjZDmOzggUVFc9uI5Xc6s2/UCqgtHrwfpAuJbQWsrMdg6hPU+RQ+ouwssmagU
	 xlwEdJ/oCptCbqJScNp95eVlfdYzX05VJdPUWkybA2YHEM3aQY10MnLzAaWn5lRdePg+w
	 tO4towxIUjTRQNx6qJerGj7gbCobAEzoqDEJR2Ea+fsrYxDlffLXXE+dLLdFK5ov0t7zq
	 Mf3Bb0lG0Mr1cBI5ahkn32o+glsMCn5kl2fY3vDFppDZ8tFbKzKv85fregh7hj6HPfn5v
	 jMs9/ppz654e0aPO+9YBc95cvXB+iMFElLfyGR9jmIBM63RqXfyBpcCJnZey58MEK6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IJK9wQQhmMaK1M2I+82/MQy8J0WviVNcI06zwltMTgs=;
	b=cKUVFzVPbtUVDOXFWfxUgh7o8GoRPdCQoEbcdy8QEejRq+hPDINS7aeqNNK5KllzAdvY
	 bFdDpsIG5adTa+YueKNm7xLlidfdDrLEjfZ/QoQYoh3Uzwo0j4VudzurllvPIkKUnZjek
	 E3adtFSWjQ4+2HB8/vFX6cRP8x++xhpmygRbnWBkwwIQ63jzaDG/2JFGdxDAIaog9n3XP
	 591SJ9PdJ1DaapTpeG0YKi+a7r+F2Q+smdq1Fc/QDrzLXOxU22SF/y2URmBNBZEANn2lz
	 /r4QCrlJ4azAwP0Nr7OyEmPAzT/Ixkg86Oulz6KP67c2XyDhE6fRkTVQj2kMURgLGFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeoofJFK;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3529A606A690
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3529A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeoofJFK
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5164039f8f.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950177; x=1796554977; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJK9wQQhmMaK1M2I+82/MQy8J0WviVNcI06zwltMTgs=;
        b=ZeoofJFKXcEV6uMAI4qYyY0roxpu/YSnaIgutUeDJD6T11wlycUK3X2w5yRyy073mX
         SLxB8DEtQARzfT2GIXHzAIEanPfQTdA1hz3CMkviEyvc61S251oDQAxngh5xAA12pU81
         3A/FmwpSHtI+YSuq51i7DcR7U/0pYLCnua/gKDaFda3ObwcEg9qc1SSFNsP7mqFWNTPZ
         igPX2G3lysS7Z1SXzPHaFojFs8mHWJra/sZ/ZEYEeVW5twpVvvaXhrxJbAHZX40h5Imi
         GNQMY6y5TuIBVeGLlOpmGtpfvXH3bepSH/MDoHp/AyN7Y6wvoD9hvF9VT+fO3ENeZmUf
         SH0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950177; x=1796554977;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJK9wQQhmMaK1M2I+82/MQy8J0WviVNcI06zwltMTgs=;
        b=MlGbLkGvc6pN8bFf585iOB3sVlmg/AzJsZVcl/x5dpwL1BaDWngU0a7jdIFVyLySS3
         OclJRVDQ5PVJrrg8JSsIBk2gKQIXQwbp9ZSibfeQh1GVaQtUro+sH3lbRy8bjsV/cdFQ
         9LMUQ0oN2g1grySrlLJPtPSyOK7bRc48X82RDXRQbpIuN8A1FKnvBvXObkh3lRQtljTv
         myGiJF4QCqt4dsoUXhUA1Xcoe7sY8RSenPawFkSFsSQwj14x2FBT5SNymoRUNF0qQEL6
         1PXw4R01zbL1mmWJXMpgBPz7PHmnGoyaoayV+6zYzKwfYMzR84qwb8olTgzf8kULpUgx
         VUfQ==
X-Forwarded-Encrypted: i=1; AL+hErHl5bRM4wxOC/fjDNvhA3Db4X1ZLKuqYaTnPqJzFLHwnY/Z+HwJeKDAd98PwSqYJGeeDHVWCniDBPnf@vger.kernel.org
X-Gm-Message-State: APuU4Z8h3v4R4AZhh5wC3ROgdx4E1lEHPeX3XKu2rn0wroJloDBbCsZ+
	6v2ZRGp2im/9FxS1AUlaPcJXxSKeAIFAKlEuU7pMCg9Z29CGjTYstbYf
X-Gm-Gg: AZFdTZcs9qSf1OUMJ43cBqNTpanC7XBsCd9843YTWaLla0/odmGGFoxPFZ3Sp0zoFia
	FOx3VA7VBIf4kt+JdkzzAgBdWhNzkBBDhVXYxHPOub6pIbWzJucYOA7/+nVyedwXcyA3yBw8X/5
	MbOs93nlyxoUlrmixiF/ox4kRG0+q5WcXnbfiZ5QbdDglRMmHyDCilLl6ASISznH5RxjnJHG4z4
	qJX38uDYtzfOs+F0NONqx8NwjbSWOSIFojerfPiPs1n02XkjrPwFtQtLAPQ+BAV0CeoK3sbz0nr
	2ms8l7gBfbPS61L38T+XXmJLIMPZ65UO37FpYEG1OPx4U2rKeFskTrB6OAfG3xIY6nSDg7rXY/9
	ba/tw5Ku8u4jgARe5ES/4GVlPF7f5RTg03J+CyRkP33GYJwzeAT1Qd4wTSNBvGvy1YumV2DzxPS
	wdX1bnZzf//O4w8ggFqDCFlxgm1M7tftAtkjxpYo9Ce/rPchL4DkGL4HHUJ7hUV1FxiM8TkUiNM
	HgpISmnQ7f8fcEcNoC/CNJuRSMc3FdbYD1AnE9YG9fUtazdZQiux7CKSfZaUne0L4m/mKAopZIN
	lLrihqc9gKNwYCy46B/dGED7anyKBfFLpsXe1RjhvzOZJ+1/N1x57XSZAe7hhQWM
X-Received: by 2002:a05:6000:40e0:b0:4b8:5ccc:eed7 with SMTP id ffacd0b85a97d-4b85cccefccmr31282824f8f.51.1795950176519;
        Sun, 29 Nov 2026 03:02:56 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:56 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 29 Nov 2026 11:02:53 +0000
Subject: [PATCH v10 3/4] arm64: dts: renesas: r9a08g046: Add USB2.0
 function device nodes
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
Message-Id: <20261129-usb_rzg3l-v10-3-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
In-Reply-To: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=2210;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=lcU66GOE927dzo2DuszZoSjBAOcBvQrFim3nfRQ+uXU=;
 b=b0mjtSdBAQDbbrZMDw0+lBEnGlVs9R2NNjUV0vkiyF4oagG4/IE85CNJ1mh9Cjz5fbhzeoc6s
 V600DBfJlIACaVNwH7Py3J7mVSZXWBlfNZPFSqwkevV28e9RRead4/u
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add USB2.0 function device nodes to the RZ/G3L (r9a08g046) SoC DTSI.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v8->v9:
 * No change.
v7->v8:
 * Replaced place holders.
v7:
 * Moved the patch from [1]
 * Collected the tag.
[1] https://lore.kernel.org/all/20260707145135.247565-3-biju.das.jz@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 35 +++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index e78243a23e2a..95f940cf61ae 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -1518,8 +1518,41 @@ usb2_phy1: usb-phy@11e90200 {
 		};
 
 		hsusb0: usb@11e30000 {
+			compatible = "renesas,usbhs-r9a08g046",
+				     "renesas,rzg2l-usbhs";
 			reg = <0 0x11e30000 0 0x10000>;
-			/* placeholder */
+			interrupts = <GIC_SPI 123 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 124 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 125 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 122 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2P0_EXR_CPUCLK>;
+			resets = <&phyrst 0>,
+				 <&cpg R9A08G046_USB_U2P0_EXL_SYSRST>;
+			renesas,buswait = <7>;
+			phys = <&usb2_phy0 3>;
+			phy-names = "usb";
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		hsusb1: usb@11eb0000 {
+			compatible = "renesas,usbhs-r9a08g046",
+				     "renesas,rzg2l-usbhs";
+			reg = <0 0x11eb0000 0 0x10000>;
+			interrupts = <GIC_SPI 127 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_USB_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_USB_U2P1_EXR_CPUCLK>;
+			resets = <&phyrst 1>,
+				 <&cpg R9A08G046_USB_U2P1_EXL_SYSRST>;
+			renesas,buswait = <7>;
+			phys = <&usb2_phy1 3>;
+			phy-names = "usb";
+			power-domains = <&cpg>;
+			status = "disabled";
 		};
 
 		pcie: pcie@11e40000 {

-- 
2.43.0

