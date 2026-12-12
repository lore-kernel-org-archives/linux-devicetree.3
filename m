Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080001;
	b=vA99fNxe3dTcH4u7EFq5Gc7LOpJZsVXaCUSK8MGI1FB5GNgxqXehg1f1qo7T0DwA0V5X
	 xbVHg55gBthKskDz3ZXrmeGrVqtU4jc7rGuSr8b5hO4A4Q9Ms006E0rF/rnfH/8XjTfUz
	 4kTn80Umr5uQ0kKqV0QVfUO9c2dOTzG0vdM5n8lj2w0EIVqPksZP36Q9xlPO/erbYyYwx
	 Elli7rkTzLku3HjFdukas3XbcG7/KmQ+mDtsSkfjEh9ls8TFNSPyIaaq/YOWduSWDa9Ps
	 jGWk5lwKQCchRv+vaeRGnivl/Im/Yg+HIgbyQFeSeg/NKntOAy+BYVM9qfP8Gb8uvgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
	b=bX82NsLJTaZOgzTLNH6ul5MK9+3IvWOastPRZOP67tOhOLZvF6M9N2sYyLOptp8W4T+Y
	 uih+YDMQGq0foZNDrQ2skDlF/kc5wUniBKsC5aj/qKeZDOwtshOI9gofH4Xa4Yizd+9kU
	 5OTPMb2U5+Cgem6AIcZeG9uYx7oVSukYAobxhGlrDjPfZQmFxK60EZng4wSMNtiPKBqCf
	 WCZA8ES7CY2aP7Ri7shAZ4qMakyOYyQR6IV8A3BHQq5TGEcOmi2GRpintCW3xXHiUj2Cy
	 m9lGQLrSyzFl42SFWqkAz3niOfbifcCjFNX9hQuzdgTldHLMHv83qvzMYzXXED/FU7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdfeSmed;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A708606A68E
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A708606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdfeSmed
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55b2b09e44so288813666b.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080000; x=1797684800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
        b=jdfeSmediBp5WgwQ+ZtRjTSh7HtlXmfphotF9MKiZktAVeiK604fdJDpt9xzmvL36W
         JGyBDF0Fe+iP6HE3+hQxX59j6bdGCZ22CdwIufFNu3BDiUKSWQimbbDAycTnXv9pXs9S
         vOFHs3A7goFJ305W+AA2H7oLSvDj3jiElIQte3E56l73NY/3H1oH/hKwtbkS849wdf+F
         VLDDGO8HaMntlQv76SkNEu5StxxPzqohh9oO+R3Mc3KxyJ+vHhvGIQWUhk5WVT8X4nGY
         ACbM7ibncplt2nIwes926ze6PkDn3o/7vpAoKvHrh3Qcf1t4oryhqMa/gdi9gUsWsUu+
         2ISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080000; x=1797684800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
        b=M337N2mSe9zUU8qxYL833oM34aX9u/v4rzvwcc+7bgcTExInYHolnoh7PS8hzvSWKz
         Nmx/GXzBX8FdBlN7HAja2lJspw36bAosvsKAxGOlvsQL+g74/Jxp11tIvKfdaqqc5a2Y
         VEDTFIq970+x2/t7FcuqAo1wIzNrfEe8/WykRD1QHQANNgMQ/sRrHWe3MOKghC02/t0o
         AvSkO6oipHripqJBi2bmvxXRTNfNr8EGaRVB2W2EwZwahAYPEcD6iJFmldCDsoEHVILk
         xMf6zwRG71xwgRGJ4/aGeqq9W+I/DxesCypI1BZvAHDA07DzF0R0IL4CrWVG6KoMAwDD
         DvhQ==
X-Forwarded-Encrypted: i=1; AL+hErHh781tsX1DGfN4otRw+QTeSACK6MXdTEyEvikyQBGerX4BxmunqWeCo2g+gJwl3aNmnnE7r7Nk6lJ/@vger.kernel.org
X-Gm-Message-State: AB4q+uGLEfHg+xDDGaO06IyYXAh0PTpDZ4W5amoxHFCKUWbU6s+R1MZ9
	36e13xcHpZf2KWgo2WxKxLawxdIvPn5hBj/lEGnLhRlBRih9MzGh+fDC
X-Gm-Gg: AZFdTZctAUx/pczvDs83s8YWLAY5gkw/WT6OOjCBeTDHF4C2O14G3bUJvSF+hsoLGye
	xGlVjJa1cFQGCZ/+Xy9El7dt1wzYCuWsnWyAHuPoj+12CnDmJYP4vbVecvwldcfmb6zpLT06rUV
	bjbta5Be1DJpgPySC+LJh8Ex0MUfE72/Ejl/EnbX6/WuOHjgqbF/V1FcCIe/d57Tq8vguxHzaAY
	OZToRwLzOm1LndOK+x3/GrBqgjMejbO4FXW1BFVTlk751lA1nvycYK9x8tTa1PbmKkY+7qOWOvU
	5ZMCtVsoyRO+c9UWqfocH+oV3LckhstwvaxQilmH0xX3Wv3NIz6CFfC9d10I6NNUKYT2qExtcMY
	GYIO0Gdj7OmxHieepVG8h6TDiTUNJ3Gk8csc6LlP14YGZBE7Cv9/m37g1gPQxFVJntOovKxhFbM
	v1xv8FvIJlsrK75myU2uwQOJfSq+9tTLvpAwSpDvpBzQNcpTArpqZShTIB0PBisqdzckHxS+kqr
	yPqfC+wCdC/HQqOQyfzm0hTSu63+v13R37AskUKqkzZLnktOgUbdPAV4UnDX/2NL3JUpurihp8Y
	ADx9ydGqVU3TPcjP/neLBHoIkw==
X-Received: by 2002:a17:906:dc8f:b0:c50:5cd7:2901 with SMTP id a640c23a62f3a-c55f3af5c7bmr51051466b.23.1797079999605;
        Sat, 12 Dec 2026 04:53:19 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm190234966b.48.2026.12.12.04.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
Date: Sat, 12 Dec 2026 13:53:10 +0100
Message-ID: <20261212125311.1494299-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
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

Add the watchdog and the MDIO controller. The watchdog is a separate
block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..acaa19bc858d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,11 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		watchdog@480 {
+			compatible = "brcm,bcm6345-wdt";
+			reg = <0x480 0x10>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

