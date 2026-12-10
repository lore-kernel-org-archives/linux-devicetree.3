Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886747;
	b=OGvwHHnQ0QL3iB0l9FcwltQcuaEF6M1/yA2MA9zdTwDY3dm5+P8Ijw4iZ90ayIX54HWe
	 M3JtU1oooSwx4g385/au/nsEI+eBiyTF3g4K/63jeCdj5htbDJrD0dsPnT5l+wHRz4NI/
	 RW6ST24PTrvvo6w3e1LsUWM4Tks+3mbhfoS3F+AmTFb6onC7ysDBq9ta91vxdKpwbnskO
	 +b3PTp/SDTzXIiiP/lfCKrC81r03zyr6XL9z3lZcuK0Ihy4dY7KSj5PpM33/ebnJQAmtM
	 u7o76Wnh2mhEDewKvrRXMiFZnZMT2m5jCfIIfHa+s7DoMtVxhZ1emWMVLAKCM2dM3RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OswiYF0PEG1Krdo4iTsTLz/qmp7gzH8fDTlln7k59/U=;
	b=EcFUcDYb5wvZhxGq1QXfNutjZrCNk2SsBWcBZFMXCt79smtfvNrsioxSGCQgS7Yenhy2
	 JOeuywiEPO/tEgRQROatf6SUjnZJnpq08YmA9BhUx/J18eJlBs7dHQCevLNN+LWF8+yz3
	 hyvoEj/97rR8NFFwej90AiNwntl0lY9gjgAlcCuRxiX/E1GNXYUjt5PTJJVyVbuy1oadZ
	 URse2e3adUxpajc4mfTVY5OI5QexwNw6z2aF0mAFShBY5w7LHEQB+v1zNju8IEmQd9edK
	 dSjg3S5R2fBkWfGklRq87+eRihXVPADw+2RjQI6jDv7Rte2nfaMgq7OEu2Jh7Z69JTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzgAdUyo;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D2E606A335
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D2E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzgAdUyo
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so8764355e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 23:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886746; x=1797491546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OswiYF0PEG1Krdo4iTsTLz/qmp7gzH8fDTlln7k59/U=;
        b=JzgAdUyoHaJXXlb3nwWP/pQDayN9TGmD6sdOH5jXUTl5s3FBDag3Tm3aiq2hv6gEV+
         97mpaUtto+28vKxvFymcChv+FMgKhvRtxy8V2FTNSa1YJQtJXYiRcLfD1Qu0R+XYDufc
         +lXUoKGsB0GyRRmM3bA4ke01yYUxLU/BBKw4uz/kDI0YTAGCo3IDM49sFgjxZ3eqBj3H
         CFFZXYJMqxgWpWg1P06iPF09AMjp9L3iHZlc1ibJAZzWX4GVDdemgIJmJ6dDTx/fg8p0
         7JB4O86DIAzmXAyfqNNOdv7wTcHnh/NE2WlGBfHUuG8Jurb6ReoYff35AhVPl2Q5FoCu
         LSyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886746; x=1797491546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OswiYF0PEG1Krdo4iTsTLz/qmp7gzH8fDTlln7k59/U=;
        b=V6hqE8c3tYcEgWHxuRkg0VjB7yORDMpn4aE0kiBHrJZ+qHOGK31oFg+OWSnAT+7x3k
         S9kTAgPDwzK81Gg4ZVlnp1okf7FU60I79dp+TbzgMdwiirAZKwBqVhjwQxV+Zu8ABkq0
         Fs5G6ajUy7l4k/9Q/Vu85BTZ2uNs2Y0qLdomECnv3BuDvABkuecGWY1MMGI2Bcn2rVFX
         bCNpHlPdpLyoMohCWwZcjThzltMpZu2V/sIotpH7gIxnhZPMgVcWK5xVid45QdjNyuZA
         wLVjzf14HSYdc71mlj+GoM5mcwYMtJayxRSl5uS0DhIlsqkfyR+FhASlUzIz1JnRTzJ0
         YgeA==
X-Forwarded-Encrypted: i=1; AL+hErF9Xl0Q/LmlJ5LuehNwPkKeLksWL5S6Ds+s5unmHFiSdX/EeAvSKhpXdNtCzt3y9KZW09l1XpFaF8jl@vger.kernel.org
X-Gm-Message-State: APuU4Z9pM3temhjTofg+Z8dMwe2GjPux0aOpXfUNhATI22yXucMmgovE
	FHowmQLXwa0NXVm8sOfeSSbtX/6vSTeCrPTyLAUbstfIsSzW3g2gqsq8+F4CQw==
X-Gm-Gg: AZFdTZdSCh2fTReEN3j4ENcUHG5gj/dZ9jt+zED6MpP3jrbKZcsd+RpSnmS79B3gypt
	jHFf3UkwvpkH0HPf6xuc72FIbsdJaBUIaVDRq8N5hwT1O7FxzmC/ReqFIx7iz3FCyCiXy6BbYqR
	s8VA7KUd91GbZatlixAa63zMESboIe2ZRuBb9g1boEXo/RZ6qbnkKyoeC0Zj8UCyZFlvmrmYj+8
	FR8DcWswg2gu4/YY8nb2dJlgUfgLRbQs7nBrFfMuk/EEma0GVMWZl5HDLwzQAy0MatxYI4eV+/s
	lch2DWmtiqsKeH+594C3GgNbHycUAl6MPFHBBDtgoScHYYyFOD+xhGLF3kGDoXOxXGsnmTzkhq2
	X0JEa1L8HelE8yqZc4Qapx8tL92Jrq3hqcG1goBLIlO8Y8co2yXrfeAzEqrBiksVszmsiFFDe6+
	Bj14kt8EaS4iI7d3WzOZ15p9ueijevhmzHdp88yj7k64+w4/MHCzPURCCca9NlN0e3GzONCRMFq
	ab1oRD9/GJu04xQDVQy85TGcNjIbE4SUs+hLLV6r5V2n1eVRE992hHf4qeAXWi+tPFPQg04AqVD
	9vbBGdiNAU7SOdGK9BGeYzopdSSRT/gh1OSGKftS8tWD7QjQqRIiaQlB1RhAKUxb8h+gR6qDPtu
	Malfk6TgLyg==
X-Received: by 2002:a05:600c:c11c:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bc0ed1e228mr73950875e9.14.1796886745746;
        Wed, 09 Dec 2026 23:12:25 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:25 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:23 +0000
Subject: [PATCH 4/4] arm64: dts: renesas: rzt2n-evk: Enable Ethernet
 support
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
Message-Id: <20261210-eth_t2n-v1-4-9ff9eaf34098@bp.renesas.com>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
In-Reply-To: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=1125;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=sYOLTWP2+iGYcfoLkPuZdihjjbv/1Y6dzJDMsguqF7g=;
 b=Cm4tJRYB6MIhh7U0v7xF6e67VY8w9ejX1T5MBdk+hkThSU0BVRZJG/SAd0Xm3KELEvxQ63UNC
 cXyidElg7rbDI4xduk0WX6Y9247IqJKfGvIp2wpRHrR2HlzArSCweYV
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable Ethernet (GMAC1) on the RZ/T2N EVK, with the PHY connected over
RGMII (rgmii-id), for minimal boot with the bootloader settings.

The bootloader is expected to:
 - configure the MIIC converter in mode 0x0, and
 - set up the pin control settings for the GMAC1 port.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
index f786be88926f..79bfeefcb302 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -37,6 +37,20 @@ &extal {
 	clock-frequency = <25000000>;
 };
 
+&gmac1 {
+	phy-handle = <&mdio1_phy>;
+	phy-mode = "rgmii-id";
+	status = "okay";
+};
+
+&mdio1 {
+	status = "okay";
+	mdio1_phy: ethernet-phy@0 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
 &sci1 {
 	status = "okay";
 };

-- 
2.43.0

