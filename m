Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460176;
	b=Rm39Fiw4MR31U0bUWJ8YdWXRaAuJjIIf/LXENRMIl+HLwroJNdTicHVcd39AeGeZLt5h
	 pjbz/WuFS4Wutl3zVdhcW9LBqvOPV/eCF5LfOaNViH3g+w7MTN01J07CWFNQ08lxfA96s
	 WTajX5/J0ktk5Ba7psvr4VG/2KjhGJVHihxmpC7OBTrMIv8VUM4KtHQV/V+OpUEP2FbqA
	 5HRmCdg75NOlQyDTBhE+/1SnNE7GEI1BmAzrDRRBLDGynLV0hzEh6ipTnvje0CRJIlCZ1
	 0iNEZoQVA1ZtaqGG5vJ06rP1BI2XjJYrRIBBvPARta6UhdYlTF+oSdhgEJZxkZ7Nv6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XIIaswyrrk2/kzyCKId8ReWJGR4EDJAc48KDmSKaeCQ=;
	b=jeriYUMPv074SF1FdezGQlOMJ4TNqjsUimpPFhQ1fhgm6093jSYEyjMompiBTAYuNLlg
	 j8/DoT7+X0SHhV9cATPYCLiWHs1FHNFCJDD1iwi1ryt392VQISgYp1bsClPwhdaSo33uK
	 skNay1Pcg1r3uO2PuXovFL3rJNJcNcUCI7Vz/udkKfY6dA5I0SpI912j3qzk2eOax5k0x
	 3tGpPMVJrb5YS3dBqccEF7qd+chIouQLZi2Gp2unkZ4xt9PyuXrkIL09jRtHwicXrOHI0
	 QuVxbPk1wj47IemABIhUmhABQN42F8hD1jNzSHUDdv6AGJriYSNQ2gXASf7VVrPOnBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9ReUhVt;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0258F606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0258F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9ReUhVt
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so986131a91.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460174; x=1797064974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIIaswyrrk2/kzyCKId8ReWJGR4EDJAc48KDmSKaeCQ=;
        b=K9ReUhVtHxBsjK4LubyGPKcI4OVkiAuGlWS1xNoa+/0KZIVjKoD9n0sNdBf/R0ZgDj
         aZJw8oefyEScD0xILs0wkDhRr5uyKtye9FZo/1kLTeZRvkcZR3662oz1zrzIQd7fXB38
         u3v/e6ZP74l6e2jAxT+L35IscZ3bUHd6saZPgzd3T/Fh/f55PVh6yrtVXBYZ5DNPk/0k
         FPta7yv52cMJT9o52gznSZKfLMqiF5nKq13WOMa42cc/ovgdAaor2l5y1/TMOGCCKB4b
         pWqCdaYBwpyaz3bo4asMJVDHN3OgAkv5sSVYzoNeJCQYwgDpM34UZ9/YNYnzwQPZfw9I
         oz0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460174; x=1797064974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIIaswyrrk2/kzyCKId8ReWJGR4EDJAc48KDmSKaeCQ=;
        b=L9poCnLahiA1FrMQpf0ob5knIz2RP5aaeLkuP1AKKhXK2r4zv3HISslqPu5IBuvyTb
         /vE56cpgdQXKnZPOYelk170WjF1Ky8qj1FTrO9P7BloG2LGzKtZh1UGZA9e5z+TczYxY
         CYH0W6W1Vo62WRkIm4/EBhbiUMV1s3RsYEh81QM9Mo/UkauG0xv5DEi+QuvF1JvxKmBh
         IwkKOsyQQuZ75jwi7TVuF5ZR5uas79OhC/2DqhYs7EUiFoaIC8l9SihuRHeNtxO8/ERX
         6g1nxiC/KgeioJhXVHV9mfvOXyjRHLFwmF+AkCAlBn5w4XabJnorTAIL3ycFj/1s/XMT
         1mGA==
X-Gm-Message-State: AB4q+uF6nyCR+S7aJDOpX54oyMdqor3EgllCC8bL/ML44cYfEItVytek
	dKTK2WLVfmHzN7YF1aT7gAtbc8uaz5B9b7vwebMq1CovAYrIb2OhU8wmiEXIMLcbYtE=
X-Gm-Gg: AZFdTZenRofKI2sZO/2BGQEMTde54R2mXL1+klwQE+VG7rTpEcfbw5RwxqfesHY2UV6
	OvWeAMo7YROd/guTOU87CtZ2MUdZ1wcp8EAPVeTq+ZvBvJvWMfdznEouRLUAQg7ZrqwjKh41UYz
	hdHtaw7dm1r4Rke9pLE8IkD/LkDBiGuh9Id65e2A23WrCl3Nec1TJmnad6rclkGdVcHEfb/hoXS
	nipwhGJIHStTMChn5qV0yH6SlMxLmH9IoCbjfCaKAmUnToq7QIo5UVWG/TEFrJnaHKV55Ed+I0W
	CHa+Yw8AP7EH1Hnto5guDlnYieAZssWJi8NjC8tkZI+ThVuim/QoiMv4HK2firC2MoCG5if4K5b
	+2Y4C1nOIGyG3VkNDr3k7A8RnAidrSvlBlZ1FSAiVbKNcds2QL6QmZ3f3Qqzx3V7GiOAza913I1
	3xYYG8DGPZ5sjBw9Bz5Bhj1DmTxCtAgkTbAE6Dh4bKmRdbS9lmQ/g/fWGKhfapzWP7Q5IaC3Vw8
	TqtSfjW+FqhN7orhz1eniXmZoT3VKXJf/hXOfu44Ffr6bDJjv3p3FTl2F4mA5A/r7L+fcv2x7nX
	2M47zoSmk03c7+vhMbSlXA4Ke7qCneKAOIw40e7uYOcBZgmzIdoD7YoTEsEyOHnx6GUfUtZ2Aoz
	1dxDKZ8ltQR9b3JKMvR3slTYltGX+o3v6yoVf/CflsZI=
X-Received: by 2002:a17:90b:528c:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b5e0694e15mr4405184a91.37.1796460174254;
        Sat, 05 Dec 2026 00:42:54 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:53 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 4/5] ARM: dts: bcm47622: Add ARM PL081 DMA block
Date: Sat,  5 Dec 2026 16:42:20 +0800
Message-ID: <20261205084221.1564842-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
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

The BCM47622 includes the same ARM PL081 DMA controller as the BCM63178
and BCM6855.

Add it to the BCM47622 DTSI file.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index d4da9de269..182ec9bcd3 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -208,6 +208,19 @@ i2c0: i2c@2100 {
 			status = "disabled";
 		};
 
+		pl081_dma: dma-controller@11000 {
+			compatible = "arm,pl081", "arm,primecell";
+			/* The magic B105F00D info is missing */
+			arm,primecell-periphid = <0x00041081>;
+			reg = <0x11000 0x1000>;
+			interrupts = <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH>;
+			memcpy-burst-size = <256>;
+			memcpy-bus-width = <32>;
+			clocks = <&periph_clk>;
+			clock-names = "apb_pclk";
+			#dma-cells = <2>;
+		};
+
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
-- 
2.53.0

