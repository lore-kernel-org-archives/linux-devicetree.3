Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883628;
	b=SnRjgGgfSPqd+1vnO6hQs62V/GrjreYS2OM6brsBQE7vXbOSFESn6i4CD/c7BKm7Ftfs
	 wvsQ1kTwcBUbvEkoBpYsXRTNlLw7xRnfpAzxOyhv+aGt7NzR1jOrRdr5LJIv4Bh8kuIyM
	 7viyTQT1EavSXmL3gwYcGviXF8138L4eKLpLuXOjgZMILQ6+fLCdvGhY4j8xkDIhvxj1t
	 +WoPhw0BGF4h3uDJ1aHogN2spFoR87AhBMAgySBrdVh+RHvsgpBM2N5EnfbLnd9vkLIbM
	 jEsRu012aypBP0k7C9b5cOewE4wbz3bnSWcXkWA/5EscAdtx4sF7uVk8/2H+k1BKxXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
	b=gbLncI/Udtku/v+JoHQfMBRuwzaQnLVEOAPtX3l14DuDrAB9U/+64VdS3tEiR6lfm7x7
	 UOBI0pje9BdYqoLoHSMQUhLgnPF6YWPpEb7BmqCOXAajeD4L0zyYInXcxbRkeZcUd7lLI
	 7YiZzLaR6gHTTiSO0lmCrx532aHzyO02VU25zYEzk5C4wfVjqylPUtgl57Fot/OYqMfs9
	 Ox/VYTzsnekwVX+UYuAlN8K8SpI6IxslccMyUuVQ2eC7sZxvGNAy1b1YegO42TyqijOLw
	 2Mb4/O5MHm+9/riVCpcoaqWRWovpLr+T2AszX8YXgfg3cB+LghjD3DBFcKk2m7GKvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXnuia7t;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD51606A687
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD51606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXnuia7t
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efce145bdbso5611662f8f.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883626; x=1799488426; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=jXnuia7tz+WEtREMIIunDe6ihebEijueMl2IiOEXcitnJo6Bqxd3GrjoU9F5966W0R
         usGGfjGrC65jXl/cGVEcMxTtL6Lf48ZI4kpYqYsrgIICV6jAVfwNrSPgtX7zGJW+oPWJ
         CfWs9C6KxmL7B44CC7DTa9WnSdxp2TiPfN/hhKCSJySNSZfifGFXRBsLP+0BY4Dn0npl
         axcEQqWkV97xU9XJOq3n6SjUdrEhFjq6V7VL+C3mTYkb3va2BDuahJ7Ov3OKZm7MuyS5
         pCj3CV1jA9/Xg2Yi67A0OZwRqSHKAtrVfECLjafnyfxk6Zt1cNPHPyOPX/2Kw9MmOgiv
         OdZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883626; x=1799488426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=1F+gTeRay808yx3VxiViBAWSuUmpvcH8gPyXmodU2uoKv0qPKiOxM6tpPN2ETd7yrI
         GmxgKdzrBvqut8M3LO+aHdmYq0joDn7nvrLVLBs7NQXoJH6wa0lTK8BRBOnfEZKNOAky
         M/8LfC3TTEQfXrwqCKyczosJfayUBh237+o+TqBabKVICKo7ma/wrevg+i677c+2HQ1J
         orU/1VVZeOdHLNJ64JikzJq5y/UYb18u1Git5ZzGsGUSaeKvEq1ntTtdTnyBTwMvsk7v
         5yTWkHVA+z6pXPBMuwm5lSVLn5H6NQ3idUezbIZed69/5fM5PtWpW0ZFLRxuzKHIMvWK
         V7Qg==
X-Forwarded-Encrypted: i=1; AL+hErHhtlRGDYhlvysL3IvkK8FU1JPBZ8/ffnGlX9xkO1nMCkZTnkDoLqsD1tUbRAeRbW+oonchZENkdMwl@vger.kernel.org
X-Gm-Message-State: AB4q+uH0aB4Jt+UaPDRxLYBlb1iBr2oDM+wVMdrubdt0wIRkpNtX1QOO
	AU4ivhbrgMe1T1+nLP8v3MccWQuYwuyCV39sH9uABWXkC/3rjImL+hBJ
X-Gm-Gg: AZFdTZd9/1YRPT2P9F4pLs1BAzIydKKb7mpt00c810a1WbY4O1w4hCx4xiR2ScVVFOT
	+eShMc6pm4KmO1CjloseBnCz90f67hbpaRbi8EQf86VaWJJ38YdL0KBSI482GHpoHWAq4YB0bQR
	wC9uDzan17lrpv4uGDILWO5nptNmMXYCpmj/UzzX8pqYF4kVtRW69+y1yzW6SrVOOso9hzPN+jz
	AfcgMCZ8YzEiF3Tgvug4EV3Bio9FetRqPcAc5IQ5vwC5Ob3rOUptnZQr6msyENjPccYwSs5SzYi
	l3ljAwBf8yb9+aWgLxFe9Rl0n/Se33V6X0MS2iyhgyl81NMW2hy4KSoMtM58jsCpTIrRaFt1XKl
	IjEkITVqEICdr86/onnGZ/nnF1S/4jtVxFzuqNxhsUrNy2GDP5EaWlkTxwA/JO5+3+bFGiKjxRO
	EqGhJV+24R5sH7diWDaLqhT1MQ0Qmqx5XN0UzIefnhCR9WMvCcpvvccZKIyHM9QAFP/rDRxEaml
	sH5LmenUiuKoPyCTKDXRJBadX7Gofj45QxFmrbjzhlLllhVw9b3zqwlEdwFmHcfnU4Ra2rJ5sDL
	wSwFMpJqTNPL3VNSjjtaPe4zmnU05CGrBvR+cbF9fDxA2+ji36SzDeunJP+w
X-Received: by 2002:a5d:64c3:0:b0:4ed:8e9c:3788 with SMTP id ffacd0b85a97d-4f00def1e9dmr49530177f8f.53.1798883626520;
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:32 +0300
Subject: [PATCH v3 6/6] ARM: dts: zte: Declare the HSIC controller node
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-6-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2009;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=0u6DquQPYygrHCGzLJmEk0w/rf3s+ri4YoKfy8dAcP0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1sflDYJOHPyjifnlH2iAUALLJDZeMTIRVh
 jaM7GA9mSmJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiL4fg//fRRkd7sjInSoc1jLgCj6oEiKLqVzRUW
 i9p78t8ds7v/E0OdiaOWMRNHLgOhGM6/KBjxrSPtKSJca0iG8BNKQlEMeM6Lo1mXMZBpH9Ul3++
 EsI6hXMO/s2iWrItDCEVtgNLIVUzETOuXETysIH2jAcqYCHVcer2Wxvc9E0D+CSRjp0gHQh4h9o
 P3WGIgrEpycZlaoatAZ+qH8tFo+1Fy57QmvwG8lZLp0HHIIjOqHaQcjlUNU49qjwcfm1FVsN3hj
 LyR/UEsqfQAUuEgjDwFyCoZxp+lbs2Y9M/+IyHhmWAnRbXo5CbNBRiAF0UKL7sdolthJozM9nAg
 zoC1QEirOlALZNFLZO4BJkBZj4egdoSB1zdOIqs16JSV3IGjkwdK6Lo8uuDheKURgIEU5NBLQ7+
 9Fz0O6kIp2dFTEaOlhWmNQErgDPIW0ud7E++VpSjs+jtL8KVgcMbI7Zvbo6Zdq+vsSqccQHiY1q
 8c2wmgSvhVGXxqBbDx0ew/oumc+Oa4++d7sJ7IqDN9UgUElcGkRo0LBp4LbxLG7S632y4zthpvI
 cAl21pc++BIMLFr/MlJZlmqXpjEvLecSNm4Jmkh1TUUIxFEjpPt+ZoNYSnVbHGB/ucWw9piaIBp
 9/2OrJdKRcN7EFk4uotBSZMuHv2594CPfCwnjOFdhaUrSuAasYuk=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This is for documentation purposes. I have not seen any board yet that
actually connects anything to it. On newer boards it seems to be removed
entirely.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Version 3:
* Add a zte,zx297520v3-usb .compatible. I could make different
compatibles for USB and HSIC, but I have no reason to believe that the
controllers are any different.

* Update the comment explaining the possible role of HSIC based on
findings in ZTE's U-Boot dump. In U-Boot, the code is commented out, but
it roughly matches binary code in the Boot ROM.
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index 16c6e0dfb062..b7a3f978cee3 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -201,5 +201,28 @@ usb: usb@1500000 {
 
 			status = "disabled";
 		};
+
+		/* The HSIC controller exists primarily on older hardware. I haven't seen actual use
+		 * of it on any board. Commented out code in ZTE's U-Boot dump suggests that it is
+		 * used in peripheral mode like the regular USB controller. I.e. the zx297520v3
+		 * board is a daughter board of a larger device.
+		 *
+		 * Boards might also use this in host mode to talk to a peripheral connected to it.
+		 * So dr_mode isn't set here on purpose.
+		 */
+		hsic: usb@1600000 {
+			compatible = "zte,zx297520v3-usb", "snps,dwc2";
+			reg = <0x01600000 0x40000>;
+			interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_HSIC_WCLK>, <&topcrm ZX297520V3_HSIC_PCLK>;
+			clock-names = "otg", "utmi";
+			resets = <&topcrm ZX297520V3_HSIC_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_HSIC_PHY>;
+			phy-names = "usb2-phy";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1

