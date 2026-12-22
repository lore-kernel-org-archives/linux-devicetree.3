Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938938;
	b=xIx63ZXAXt/ZJs92NjaJTWaxnNQf4gjmx4YWSlraLf2fT5I9duhNk+wJvMkLiyRIPR7D
	 WcFPbdj0DpINm7tlPtfm/GlAZeRCkaMgz8orCmksiBX+ZzfkDkJ+I362Xbbv9v/ihcuSC
	 rarZMgoqa8EZ0JiJp6BQBPHLcD4FGsbENJMkMKltnwN3ij/c3X1p66xmWfVhaUnmXxZZu
	 p4bd5ob/m88TiaB6gN+SkI+EBZM7qsrbOV+JkJb4K10KhRUE2evqkca2f6BDELuWRCd5F
	 UtP7Omn0lFHTaYHNefTWx3IYZ1E0XZsB7m9jdqnU2xZDrmGJxtqDWNZsxsItquj84TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KAkqiAuMZhrRER40NPPRU1NNH5x76zvnFN0h2uXjQf8=;
	b=XxcCNBPG5+ycKk2LqGzLh4BRyfZbhLNFzp6XIzsuqj1sq7FiH5nM49pgawpn790zuaG/
	 dyNURWb/7yzu74Zt85oqBftQ45AGn9SeHwxaFE3WzE6ut1b/k141P0vfVnPh4txW0i/zk
	 3y2azdW3DLHUFiKqB3d9CVoVX892YztPzdolGGiyP3sTV9SjfUw3hFsaZmrEFWbIQJt9b
	 3xRpjvqWLrzHIRZfd2qGpWSqwlAFfVQkHQRyKITD2H/aApofqB9VXEXh7zzE5IHFRKte/
	 UqkoDviGKr/mF1qWoSXlvRvXQmYb5+mSQAEBtLAoI49SQULsIdgc97n3V5u9Uhp5FCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vetv3U2h;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC92F60A260A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC92F60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vetv3U2h
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso384029f8f.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 03:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938936; x=1798543736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KAkqiAuMZhrRER40NPPRU1NNH5x76zvnFN0h2uXjQf8=;
        b=vetv3U2hE0gea3VKh6CEOQu4JQwgrcCPZMMcoGYv07hmNR7xCx3Q9lxTk7RSK/wXZH
         BeQ8/+2AIV3kYyQ8XwE18t7iTFrV7/2HQP3tQS11fJ6BLi+XNnzq+dDUgYaxo9/DtpAN
         bqH/6TPmblHDEZsCvSGct1PirXLL7iYqdQrTPQRuUERtFFgKF93oK2eULoYZ9Pb/reIb
         rOjR41Lwit2FThNLa6xTSby1YaoFhXh/v45titP/IpneM2h5giq5yTskNRRahVHtqxla
         0AzZuDHpo0FaRH6RpyCOJ9ZIMMOKL/RpP+iM1aFr/M226s/XUCAuK/UCKe+6BnxzM4QD
         UBVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938936; x=1798543736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KAkqiAuMZhrRER40NPPRU1NNH5x76zvnFN0h2uXjQf8=;
        b=0sSHzaGJSqCU1JdQulycmFxDIWzJ/I+Q83yga5OEiYbP8griLHxw6vKadqMpv4mjyY
         +qESprcWL8tnzS3Cq8I/hc9NvWlr14MhTbwR0v6mdViq1I0GU0hVFeiKJ9ytxQESv+rT
         Muv3QxGcGBevSiJsPd08KAqZvryibXFN1yfPJWkKBzLRhNhTvZo9BuTHGGgK+VEqDAvW
         5a87yKiKgZ7IXZaNjczxztVct6zt4a7G09/DMy/wqQD4LHjJxSEQ/ELoRrjnRgWdqVHC
         CLONGpSdtEbXxMi01jCishEXChN4AERI7OMg81xIFGbJ1O3sEKm/RXD2ez20Wih5VZaz
         YPjg==
X-Forwarded-Encrypted: i=1; AL+hErHjY5Kf2x4P+hZbYQyak5NOo2RJOY8QUI4l47tEa6uBaTO3r+t3l1Frri9B4UGwduPi2whvK/+EKyah@vger.kernel.org
X-Gm-Message-State: AB4q+uFNW+/gATRKbBFGBTtbsza1boR4TZV32yelFB46SzBoiqMyQxRR
	xTn0ZQ3YKRptlTKt0yD3JOcAZkHDxwYIM6uaI40J3DjhuABH4XhnewJS
X-Gm-Gg: AZFdTZd46D0lKljoqu9HUs0l5hAFNP+F2p9QjFwLaXveuij3YwltUb9ab6lF1XxQJAG
	6p7b+onpmiUhc68IN75E+htJX6NB21t8Lpv38UFCDTMnONXTELSFcB9n+lw8pPnu/kDxdi/ifBs
	6Mkfq1/wRugKqaE+XgU+3cmCYII6MMULHyvzakbR2aId80+BnMH3O1lwEbZKa33DdDmq3Jrb6o2
	8SYHilSplEXj692mReOsAsWOUfiRQC5ckLsbyrH6a5RvBjrtigxkXCrLpWtmc2UucMGq5sZJf8j
	VXHKD31x9imGj1CPrqgA8CZ7RZSkuVO+M4YAAp4ckFAzhqa6IZ0Nt1OV5RKwBuIGpIvV2Ym44uU
	fSftqfu0BSe8CHyoRoGURATw86SzjLCNrswtTqT7vUMIf7CpIJkDA/nbvJf+JVBD33W8dhm0vpt
	RN4My54pmAc3GYR59BT7bTNuIIDW1yOxravI21CuzlqpYtqB2Fj+QnTn+cpRGMOLak2xqa97k43
	o8qrGyW1rH7s045w6AwSAYFeDluPuPqiRK7IIAuQnWJH2SBEPd7HDNe7wjBZue2Cn/6dqNJ0Tf8
	c6otGvDuyFtLakxNgPE1FD3CgHLd0/ZjPVtVL/D7pDSGG1iy+oBJGXrWBhd2AbRCX9QlDPE3g7W
	aTNIomFLWXoLkjQ==
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id ffacd0b85a97d-4f13630f810mr2067962f8f.47.1797938936392;
        Tue, 22 Dec 2026 03:28:56 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:56 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:55 +0000
Subject: [PATCH 5/6] arm64: dts: renesas: r9a08g046: Add XSPI node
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
Message-Id: <20261222-xspi_rzg3l-v1-5-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=1673;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=/yLxvmMEEQAqCT1KqmvwwU4G0q+yBWdYWtEgB0pkaB0=;
 b=KSO23sdQZrHWqcGYGt/gvUiBdkm8VgQB5M+6wSB55Etskum7Kr4aRy5Ism8DRHm9gJdA2UgcS
 sEP1glmA+NlCsWwr7c2eln7y90mYqSyKkLFNyBJwPSxYS8DJZEp87iQ
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the XSPI controller node to the RZ/G3L SoC dtsi.

The block is compatible with the one on RZ/G3E, so use the RZ/G3E
compatible as the fallback. Unlike RZ/G3E, the interrupts on RZ/G3L
are level-triggered.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index d31e238e8909..4f00d3912063 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -385,6 +385,28 @@ scif5: serial@1004e000 {
 			status = "disabled";
 		};
 
+		xspi: spi@10060000 {
+			compatible = "renesas,r9a08g046-xspi", "renesas,r9a09g047-xspi";
+			reg = <0 0x10060000 0 0x10000>,
+			      <0 0x20000000 0 0x10000000>;
+			reg-names = "regs", "dirmap";
+			interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 43 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "level", "err_level";
+			clocks = <&cpg CPG_MOD R9A08G046_XSPI_HCLK>,
+				 <&cpg CPG_MOD R9A08G046_XSPI_ACLK>,
+				 <&cpg CPG_MOD R9A08G046_XSPI_CLK>,
+				 <&cpg CPG_MOD R9A08G046_XSPI_CLKX2>;
+			clock-names = "ahb", "axi", "spi", "spix2";
+			resets = <&cpg R9A08G046_XSPI_HRESETN>,
+				 <&cpg R9A08G046_XSPI_ARESETN>;
+			reset-names = "hresetn", "aresetn";
+			power-domains = <&cpg>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		i2c0: i2c@100ae000 {
 			compatible = "renesas,riic-r9a08g046", "renesas,riic-r9a09g057";
 			reg = <0 0x100ae000 0 0x400>;

-- 
2.43.0

