Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436172;
	b=1R0KZCuF0sq+W7bAWmloLSX3h0WsIWXhJFqoMvz0/NgZ/HDp+X00IljpEMZc+jg1wT4v
	 gZsYQMbdUM3yON0KysHTT2NWqPMk9QgWL4ejf5tKDdsXZAVHzhMxTC5ZoST+FgabW6afg
	 74Xl3oUrUOuOOPp2ugFGkbO31F8GM8R68O5XmjK5q3YS6T58DaNhWmcK2W36VJIQYrMDU
	 AHr4O5oDUO2Ts67pLcaPlhBylLoAFW0psOQFkSWAvV6tysY+w3F6gfMxXIb2gJfPkpCu2
	 12XKoqq7MCOVbb7pTM1pI7agcuq3HkGoKQerFpBCXvDBxRWwuGKtMky0Xj8Q5JLCupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436172;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=WaOOyYZbICQD4RDz1vtm8f8hBXJ8pDxP0uHCvwt/Si6PaD5wjkp3YoTsXXFMvIhLG0iJ
	 j1SHEhLi0cSp/z4+kg5aPMzc8Q+EzavaN7RNtbvR8Ivq5OVDs08hBV10IM9v0ojCYRUao
	 PS/IR81NBD/+0v4Ecp9K6GPBnEdzKPSz1cn/OkIjw282JhjLgr7idniC7pZPMgj+N+y5M
	 nAYStjRCEPlDCG+a8AZgdN/tANe4aJAqCBkm78iHiNy0gSSd6ZN7C2zNpbcHtGPZGX37y
	 DlGutN3rAVtS9kH74OCt28qWnHHalTA0yLphwhGKvjklF+2I3s+1pr+UyWjUrDkgW0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fjAectsJ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF184606A333
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF184606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fjAectsJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6B5E81A1AE1;
	Wed, 16 Dec 2026 15:49:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 41C9060887;
	Wed, 16 Dec 2026 15:49:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EE964103C1F7B;
	Wed, 16 Dec 2026 16:49:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797436168; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=fjAectsJxapYPvBvYl5Xtgfm2ekpr+sKEBPSglNdtuz0y76p+GlGZvQh+Qjsmosd+C31bp
	4vJgEufz9WJM81tf8U96q2NElUn+qc+/7tIwvURTS3PNj/fivXPaDl2EqXgpoXpbooFd1F
	/zoY0qGRs4fjFwr9tpdrKJtOLlA5vOwi5jLiM+1f90UWRMxOP7WoKQTtyBiyzaiEjtHB27
	sDcr7hIYa/X21lTXGbXz7HEMUaIy+GsPAO5gI03B4m7CmKLAmxqoVVNYfHwVxow0vf/qPV
	+7fksQ1XYYVl/xfJULXYhJldzNSOG7pwtpHSOlWmYGYdng7BRMQkdus4QNGFEw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Wed, 16 Dec 2026 16:46:28 +0100
Subject: [PATCH v8 5/5] MAINTAINERS: add EyeQ5 MSI controller entry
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
Message-Id: <20261216-eyeq5_msi-v8-5-16d09bfd72e9@bootlin.com>
References: <20261216-eyeq5_msi-v8-0-16d09bfd72e9@bootlin.com>
In-Reply-To: <20261216-eyeq5_msi-v8-0-16d09bfd72e9@bootlin.com>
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

