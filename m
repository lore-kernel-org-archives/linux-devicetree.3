Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440475;
	b=QrjU+r8/HToNClAYZ9pcqJXwUZ75ADgB4VXAfLCdCk/KrbgMiUDASicsSW2r+V8dEKcw
	 oAOLJ32eObqVM3hzeimMVxYiw+m9kKDhMM/hW1GuGc60e4TbNnbtWpw9JeuZvcsJENqF0
	 X8feQEn1lgGcloGJCYrziSa/w2+H60nOOfb2gl8gTbhrcJN3WqEfzMPHeUXFApMmNcfFv
	 sIdGq3rONgNuUxFPSy4tqn88UvH9hkOsxPke2+tPYLnVELDjHb8YeE7j4acLtW9c57Exb
	 DnvN6OkIcpvO33GumoYDhDGhs0/N9R1F0MgfTmjwXNmsxgP7RSJEWHWZSdX+dyLfrWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440475;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ecKwxlY9tPe0Nef/5PDWQoB/cWI6YufcR995ZO4Gx50=;
	b=GtPAT/jobIEqLfxL2URF/65VfbaeFeZ7otvR00B3P68nVsjRsz4mFemB5zWTdCSvnrq9
	 /DMeetoNxo2Z/WRHk7qTpcBCxaPjlcsscamg3jXrGato5fz/o7Vlpsk1oEL6Z2an/jXzn
	 YhBV62K18JasxXnjhNjtczWPMPKnzd1WlKlTcNg096sPAbdi2NbvICR2nfR53HPG0FTS0
	 pKKJrUjGd+EaqoKmWiQUwAs/4wNj+QQErng+8c75oP4O7rzNefpRZq323kBLwAuS3TKhL
	 oQ/i31GFlQAlgmW9X62GISdjyjM4hvccd/ltOwoZusOscv47kD+WdzvjVUBeS04iGLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lgwZU4Pc;
	arc=none smtp.remote-ip=95.215.58.120
Received: from mta1.migadu.com (unknown [95.215.58.120])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF38A606A329
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF38A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lgwZU4Pc
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Wb5kodaGkPYUpKoYyagYYv000io6fyANiwzCaWTG4/0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440470; v=1; x=1798045270;
 b=lgwZU4PclLkGsmfw67F4n3soiiJRQIIwYR/WF6269xPhTrdgwqi7CkvvYkvppQwpnWjT+1gm
 4omD2B33taaYhdJeTURuKQAKl9w54Ts2drNrAhUGxjL6q092zKO4W98mRNzzWbLOdJbGWiSsUwr
 Kxa6XwQ/UVfQglg0cvEFDnTI=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8e61c88ca609ed6b;
	Wed, 16 Dec 2026 17:01:10 +0000
X-Mizu-Trace-ID: 8e61c88ca609ed6b
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:59:49 +0800
Subject: [PATCH v2 2/4] pinctrl: k230: Enable the IOMUX APB clock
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
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-2-c22810a91272@linux.dev>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
 Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=1461;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=Wb5kodaGkPYUpKoYyagYYv000io6fyANiwzCaWTG4/0=;
 b=a/fwQ5A0I9BNhS28CBvBov13WKSluK/PLOTaekjDOqF3K8B4C/0fxUM3qGx0ciQU3zKAkqBYg
 AcQYqZ9kGqECIhF3mNuZIRJj2S4XIBjfa/9v7xDAO089WQZGjFbuRij
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Keep the IOMUX APB clock enabled for register access. Allow older DTBs
to omit the clock and propagate failures for a supplied clock.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 drivers/pinctrl/pinctrl-k230.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k230.c
index 668bb3c4dfbd..aa9c57c42dba 100644
--- a/drivers/pinctrl/pinctrl-k230.c
+++ b/drivers/pinctrl/pinctrl-k230.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2024 Canaan Bright Sight Co. Ltd
  * Copyright (C) 2024 Ze Huang <18771902331@163.com>
  */
+#include <linux/clk.h>
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/of.h>
@@ -587,6 +588,7 @@ static int k230_pinctrl_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct k230_pinctrl *info;
 	struct pinctrl_desc *pctl;
+	struct clk *clk;
 	int ret;
 
 	info = devm_kzalloc_obj(dev, *info);
@@ -609,6 +611,12 @@ static int k230_pinctrl_probe(struct platform_device *pdev)
 	if (IS_ERR(info->base))
 		return PTR_ERR(info->base);
 
+	/* Older DTBs do not describe the IOMUX clock. */
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to enable IOMUX APB clock\n");
+
 	info->regmap_base = devm_regmap_init_mmio(dev, info->base,
 						  &k230_regmap_config);
 	if (IS_ERR(info->regmap_base))

-- 
2.56.1

