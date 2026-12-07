Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658365;
	b=EM3y3PB/aTJhuVGPEKEGvmd848uPfizpCfaluo3odAp8mQLtWAiBsNB0LbxB3uuZdkkF
	 kwF1aR51LSi5qp5c7p+aWlLtVi/HAC9NtLYZsdUY2Uj0CKTBMGJvq+dxmkUb0YicxVIpt
	 s67jn6lnI4Y4xfDAflR0tMp6Lj3x4bdY/fNY6ul3ahYZf73aEGYYmBhO88P8wgPDbGRzD
	 IluKvzRK8f1uJTU6+f6poUjlfBPM3DtJ35SqhCGfFZnIluaZxLTUoRq0eIWf4ey7bx2Ly
	 3aLmrI1b4LhTkRjhFLPdQwVvjjMuzlOit1si1UYzYHFmMie+A7tTBKnUa+v9BaIuLiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658365;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=XSduud6+LRBNdLqVCtL4+gkmJ52KmB78sKNP6LNpbaiPv4wBkuqL5j3vIBm1ItSNtDhd
	 cY/yy0ItC5QFXyipIrwRb2zDWj/JeoWbOdAovqZWlR2vqKfowKLSvjMsMf+yg7LR80zhV
	 WVF10ue/+bGTnCEdNJgnUsdM1wNqEpWDKghz6fd5Oz0wEarSi7YgjMKK3baZF5zBLEUVE
	 cat90Vo9QBxOka76BQFfaNFpdCB39sJZurtF8IwgqGY23oMqRv9GbRu+PsM535W2K/fRv
	 GOVxhhzcu2t1cNtZNYG6nOe9GBnJRF1E4LsO+UuInz7FPuSO7MQYQ0+Jqe5LAYs7ToA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GgMW8aYZ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEEB606A68E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEEB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GgMW8aYZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CA6381A19C0;
	Mon,  7 Dec 2026 15:46:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 96B4C602E2;
	Mon,  7 Dec 2026 15:46:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 42ABC11EA15F7;
	Mon, 07 Dec 2026 16:46:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796658362; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=GgMW8aYZ364GEYKTbf1oISLeVjEOtjqVH7+GeuzSbu5QTqVkncM2hHMBlXVhjO8wmS3mGC
	8wF/+UsvLWAQl5V6NQ7RAkMFndsBM7yBKZ5vm5cgY8KR0HPnf7YUrBh11UM3AL8WDQsNxc
	J+7k3OU0xYycbE7/v9VFlLaEobNRXuiBhueDxijC44/On4itqzeI8EsVGKILN5HwBp5weB
	8SrV6JKo5qOtKOOXJ06jWX7kvWnsHao53Iv6DNOnCNSp1X9x5rfb3nmOUfQcZNa7311lBn
	iPp47awLzuqaA4WPOgLXL8Rq6FIXXernxvg3W7dx4CZzwZ345wrUvcjWiOs37w==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Mon, 07 Dec 2026 16:45:10 +0100
Subject: [PATCH v7 5/5] MAINTAINERS: add EyeQ5 MSI controller entry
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
Message-Id: <20261207-eyeq5_msi-v7-5-aee08bc49c87@bootlin.com>
References: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
In-Reply-To: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Gregory CLEMENT <gregory.clement@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the EyeQ5 MSI controller binding document and driver.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065d..ca3a32790261d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18769,12 +18769,14 @@ M:	Gregory CLEMENT <gregory.clement@bootlin.com>
 M:	Théo Lebrun <theo.lebrun@bootlin.com>
 L:	linux-mips@vger.kernel.org
 S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/mobileye,eyeq5-msi.yaml
 F:	Documentation/devicetree/bindings/mips/mobileye.yaml
 F:	Documentation/devicetree/bindings/soc/mobileye/
 F:	arch/mips/boot/dts/mobileye/
 F:	arch/mips/configs/eyeq*_defconfig
 F:	arch/mips/mobileye/board-epm5.its.S
 F:	drivers/clk/clk-eyeq.c
+F:	drivers/irqchip/irq-eyeq5-msi.c
 F:	drivers/phy/phy-eyeq5-eth.c
 F:	drivers/pinctrl/pinctrl-eyeq5.c
 F:	drivers/reset/reset-eyeq.c

-- 
2.53.0

