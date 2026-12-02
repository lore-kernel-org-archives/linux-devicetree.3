Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204057;
	b=Jm2MMkZgdYCjH1geOy9OgqJTxREPS42egIXewyZJ8jiWwEa6AmIRsalB8O4TheU1zvkW
	 4VOvpBMSSmK7QBJQQ1lLCle/HqrjnYbEpXTtcs07wI3Pc/+NKe3nfVJGvFf9R4EPmT2ID
	 IwS/LNy+w7ghp5cvE/VfUuPTB6P7UYVzqim6rkfk7Q6sTQOpeaEjQ0FMTHP0/QKAzu7vJ
	 9EgFoalEcJckJYEA0l2DSWQwn28hl1+CvjMTN9a9/tV1851y2kLVx+oL/99/VLVUGKVkE
	 nIgSbhntw09FtW4GKVoilVSfpFX/ar+qKcWXv4NbvKncyOq2HLaJLWUO5bFjk+axvZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=seAq4YFFklmJ/gQT7ujiR1/6HPEF3nG2atUav5hwxmw=;
	b=aiv6DG7Wj4AUK4D0mjG+8d6aj5qVj1ktjJzVT0lLMuZ2YF6cq/1A32s5raef1+Bf+9Jg
	 nenElVx7uvjcQKw5EQdpf9Q7qvi2lCUBHBHUI6ha0kY8eNfvC8sPNDHZ12kO2i+k8xapf
	 Gc6CXDCzEQUA1qZF5uAjOuVyTSMGEk3ATiupWOwwvtWglI8T/g3wuWvNEyt+K69tVy6Yz
	 QaZ9Xlc5gTDUOVS9WP6tkbn4OuFOqRNp1N1f19v0NhpsujOwz+b11mCuGScS42Xyz5xpS
	 aUFMb313exgAAGl5N8K6T06H5yw5Dpkq1hsbqUgX2iJxrySK7BMqqeIsmXTmM+ZNDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7OJl+ng;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0472606A32D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0472606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7OJl+ng
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so8607997f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204055; x=1796808855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seAq4YFFklmJ/gQT7ujiR1/6HPEF3nG2atUav5hwxmw=;
        b=W7OJl+ng1UKcc4T1y+zKi4I/zpgPkdFFg2mo5U4uzXw+5UTqc9BbRIVGIYHY2oVPVd
         FuxuXWbLfLol4iWf1qfi8IR2TcdNU5ovoSLL2f5758kKHCAYDK2k5DVSdVjXFpIgwDtc
         EbioVqZ1QHfcgpTzyRh5S/VDiipsn3yCQiGKEVnyFGe0wiPdsvb0hZM9UncQce4UoZLi
         XJMekc4TT5jIfDH+GlHDM3w2X/xGcnaSA3Q/54xcPPC2t01Lh71GpSMIf6cTLE6rTl1t
         JbDHZdOUMFRmeYYc8kC5w9/t+7zONB97p5nu28wClM8qB8MFfbYePGqTReGlcq0GZu/+
         rkTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204055; x=1796808855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=seAq4YFFklmJ/gQT7ujiR1/6HPEF3nG2atUav5hwxmw=;
        b=cv7pAj1nJM96ZKlCTWNGEiLj6lDIPHPYjUd/2Y3QVeHqDb4nsbvzSFuN37p+zTTqM4
         UnEU37RUXUF/wUvju2k45ADRU2bYnerNVtMPTlHETqkveDGXPG1jt3npDsGt7Yo7Ycxn
         gvFP4vroD6FMCjAK+C5mIdd5d/osV0IYJfvkfUUn7dFwodUieMzdRc3Siy7IhskERHkB
         QlosaArKvEgStZmSqUGlUhUfah2kkNtrZgSKaVClQKBmhMIHhKjMUWQsK4EYaaQpDq7G
         BTPdNNh65t4KWQ65IjksVoRpqaaZC+0Yt1mpFjY/GxJqI8fUTZcqdk8Wz62y4bCKKvHx
         HtAw==
X-Forwarded-Encrypted: i=1; AL+hErEu8u9xbeWEt3l9Urz/8wV3wKDXzQFQPVHDZf+btd3J/1UM0pamL5Qx9ZW/g2JeCNfxDUXwy8UKdz3p@vger.kernel.org
X-Gm-Message-State: APuU4Z+ya03xsfFmmlX2wl1NKkR7H1CaMZDP9jmZL47UvehZX61vgyrZ
	+5VLQ7DNMvIpANIFYmV8nXIOTQjY5Gh+OCe2ThvcMITTUzRp1GYCZ2WP
X-Gm-Gg: AZFdTZfaaDMGaqBdJFMu5/gpmA7CpexsLMN2W+kDatg1U9z/KWyuOUXMywbvEncUUF1
	Kj4beakhswr7DOcFfa1WVI3+8Gg7BlfmMtbd0FDaejAocyQVC2UMwi33VlJnfkboq6/P+9ea4LS
	FNnAf2MrBPNGgBVJlQWENTnskimJ80ced58gyt0LDzbX8bBe5NpViEsL/KEuKjJp5rL+UVptJVk
	Ej3l6spBEpWpVeACPyecx4fWobngO1WCXweZmI0v32lArb01uzIrPHHpntO9Qxb07f60TpBogN4
	rPlzoYEQoHbnOIDYYuNwKZXrEeeAoLNQFut/ojvaXDbniTJ1Lfu2rd0mjn3w0U/TEs+H0+tc9TG
	YkR2NnEJF7sS4MUBWLRWht4JOZOCL2kv2iyz+12S0uLcFHMt9/N9k5GEGyAUB4JQ1Vgf0mIL2TZ
	mrIB68EqcGD+WLgN7xJEq5ikZ+DyKUvbbK9gD0z+Cd3IxaQWkxKdfhlL2+dsqbmwEuQOcE8VVoT
	WMC65SX2Y2ifKqnquBvyBqFaVhLL+qfxeJxzPqcxDw4GLTPcaZCqjiQq7XNL5R0yhbxqWz6i9bl
	gMlNeJDTfqCb4bN5cUrQvXXs+Iv9SPDPweqCbmsHRpWZBUCDF7FYu9JsZO1Z5ceTc6QQzAbVzcW
	/ruF4QyoQ7yyBTvLKTFuI02YrBmYK03m71YzFPb170ugBS65jceJv1lUSUoOhri6Ckn52Ml05uw
	g=
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bb88814405mr813294095e9.13.1796204055233;
        Wed, 02 Dec 2026 01:34:15 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:14 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 08/15] net: dsa: rzn1-a5psw: Add support for optional reset control
Date: Wed,  2 Dec 2026 09:33:49 +0000
Message-ID: <20261202093357.15693-9-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add support for an optional reset control to the RZN1 A5PSW driver.
Obtain the reset line using
devm_reset_control_get_optional_exclusive_deasserted() during probe
to ensure that the Ethernet switch (ETHSW) block is properly released
from reset before initialization.

This change prepares the driver for use on Renesas RZ/T2H and RZ/N2H
SoCs, where the ETHSW IP block is connected to a dedicated reset line
that must be controlled by software.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-13-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added RB tags
v1: https://lore.kernel.org/all/20251121113553.2955854-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/rzn1_a5psw.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index 4925d24ec2a3..038b6b963761 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -15,6 +15,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_mdio.h>
+#include <linux/reset.h>
 #include <net/dsa.h>
 
 #include "rzn1_a5psw.h"
@@ -1210,6 +1211,7 @@ static int a5psw_pcs_get(struct a5psw *a5psw)
 static int a5psw_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct reset_control *reset;
 	struct device_node *mdio;
 	struct dsa_switch *ds;
 	struct a5psw *a5psw;
@@ -1247,6 +1249,12 @@ static int a5psw_probe(struct platform_device *pdev)
 		goto free_pcs;
 	}
 
+	reset = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(reset)) {
+		ret = PTR_ERR(reset);
+		goto free_pcs;
+	}
+
 	mdio = of_get_available_child_by_name(dev->of_node, "mdio");
 	if (mdio) {
 		ret = a5psw_probe_mdio(a5psw, mdio);
-- 
2.56.1

