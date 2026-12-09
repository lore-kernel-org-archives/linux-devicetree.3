Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789824;
	b=PEqeA94YiCesuE250Iivr7uYn0JEZNaL4i+eE70B5+TlQmLYgRG20Z5UDFkxW171iA/W
	 V9yt+iOZuWcpBsBpF2lbPcH2urvMVSxq0KyKkI6YAbWNQRb+Y5OXP4cHl2KObh3tAqxXO
	 TX0CPEP3GolGcBQkvQpTa4QavdAQr90W2ZfhE1sZZ1SxQdTOt8JdkkjX8ffuebMhKAnAI
	 XpdNEVfXqxpLOf5Uw11YXdi81bFLKZlN8ZYSHwCpGCwYz8hmA/B/k6y0AnkZkpz7DzUji
	 Nc2cA1I0VpJI2aMVCONvoMZFaSw3kysOG2FkSdbAHAveSCCTwHMOzvdMGRn57HxQFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lAMwJ/JnzHuD4nSzqOnG6ZllgQxSdVmJnU4Hc4648GY=;
	b=VjeR1y9tv4ASjLuJxMIPVN+4TxNKmH1Bmu+okLH/pi4omm09s7vXpL+VXLYPxtUqfXO+
	 k716G9gPASB3VLjJq50Y+CafvAUvNiPff7D+8z2jSwXB7iDaXdFpTWjmG5z18UOf0lmt6
	 raaAKAinVOpkJhWhLOQ35nbhY0xMxKye3YRMTuPoW4MB66AhW9uwGhRJhQrKq0IoXJ6HG
	 ueh/nxHPuJi8EBRfWL09DSQOeSSwTkwkWjxfmGNQWV3lKbRtapBHW+A7UCulE7+t/pKFN
	 tJtwOgfkcZHAHxfIhDJtPslv46IwryvoYdWmL8bRqbo5NmtsrHmxNr8ooeW2UJauWqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W3U/k0Cr";
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DEE606A320
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 04:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DEE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3U/k0Cr
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1b345449fcbso18064c88.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 20:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796789823; x=1797394623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lAMwJ/JnzHuD4nSzqOnG6ZllgQxSdVmJnU4Hc4648GY=;
        b=W3U/k0CrVJ6xtK+TSdQjaay0nAQg+msr/QKC10Uu/lazqphhZaaYfGANONC3JggZU8
         QC/JJDRbDPb4CTehjCAAYCQCyOwt17EIuPiIuZJfeC/EI8+x+fq2l5pb0Bw2R03dhAtR
         3XNQYigZAMSMU01sGq2jbzL+WIZmLFhbu4npN+3aiQI7QUrUPdhiohvDNqDB45yTF7wK
         3ykrsfq2Hd72ziaTUw+7q0PAIoheDizJY5OR1cG1K08F3w/wzzTR3JWJ+f594HX1ImZ2
         l9D458AgCN6Xghv0q0TEG0IhPEEfQvON8lMT711+ak3txgnmncrsRsnQJKqehYcZ+r6I
         JrJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789823; x=1797394623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAMwJ/JnzHuD4nSzqOnG6ZllgQxSdVmJnU4Hc4648GY=;
        b=t1B95MXL70zLN95NorEGFsr4aOlYqsgN8ypoVfNXWxR82dKfnxNEcFkvGTaTvhjrTt
         +BzP+lBc8BaJiLePnlKCMd5cLVMj8oWCUDsLVj9DcBfal69NaPXiyi0FYd3itXg7GOA+
         Wb3YbyCRwDZzSWDINeOCVnylr5n6v+dbTxOQiIVBw9pRl3bxotaQuzFO/8x0Vb+JLVWQ
         AVWSlg0ZpwaG8WclxEZKQa98aueAAQQgfoQMo4pCFBPv6fSNAAW52VhOalvE/ZodG1zm
         bRhcO2bQRSXT0BmGw6IOPH5FnV6a9MO15ZpfiRG2rT3Hd5YlQh8ZsZF/D/RwHtNxP8i+
         dnmg==
X-Gm-Message-State: APuU4Z8/lRsI4YQuKQkvRkYWOjQ7BFpaqUsocx4POuLJw5Jqy1Es3Syk
	l8jkbtnFsSyxtllzXs2K4YJ3V+eGHjgdxOCgru7ZKRVaGgThlgBBNUVRdCI4Vt95ULQ=
X-Gm-Gg: AZFdTZcYs1DtC916cKIqQMd3SUp4w8MozibAxxPA13YO4dKfJbo3v6Ip+8CNefMgAxe
	OVXBLm6SSx+McM3iiQS8wGdP8eS8Wj4OlpyX2/uHdEcztBd7G8PWJfARaUylJsBGZ9ZFxq0hnRj
	39p/5l9ysBpL3RDsHdxy2z/Kr9VWeEyJ0eAK1luuyLMJRka/Y2blsSRnCiYzwKFcAEKnRTNX5Sb
	SQLyNe1T6KEZoDSLhQVeQ6uNzGL4l48mHCahJZzb4o1nZBYd1yIokmsrD4K89nfvv8z0axLp8D1
	bXkKwIKyQwJrMeD9CSJizyHri0D7Ixx5Sguprf2z7HLxF1t5/DXP/rwnQQeKUzGfiDg0+Ihiour
	QjBOIyBFM3u+d3Aejj024llusRKhqKCB3ARVYcWcW2O7yuIY6xGzWUMXJpFNKBaYOX0O8axO1Ep
	FlNLfscxJ0Zwm/Eh6J1p9SLrUjKJ2hqPqNdsK6E+wSXfSVKrGp+8+G+ooyIeaOwjRiVHIw+MdGa
	4WP/KRhC9a1/RtF/Gswf4EDbYAS0o4xUs4nJ6QGwyIGxTTQHjwzbkkgwj8sqHZdKDdJhdGvlOpw
	6tIQLZJBf9/c3bKdfgIPy1x634RtO7dqvpWl4q4HNklT3+0JbKmAVE2rS0vEX11VW84DOb0YyTj
	1nXZZHGlL99z0vDu/S0ADRSpBUeIZjfViMidoxXShER401Pc5TNY/GflC2NmXqQxUKPcGwqBohg
	d/3GQhXApeHrfkABOx2ZM=
X-Received: by 2002:a05:7022:f902:20b0:1b2:32e1:3bb4 with SMTP id a92af1059eb24-1b5fe82e53fmr1159736c88.18.1796789823223;
        Tue, 08 Dec 2026 20:17:03 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm4665508c88.10.2026.12.08.20.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:17:02 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: devicetree@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH] dt-bindings: reset: remove unused Baikal T1 CCU binding header
Date: Tue,  8 Dec 2026 20:16:56 -0800
Message-ID: <20261209041659.31110-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Baikal-T1 CCU driver was removed in commit 5d6c477687ae ("clk:
baikal-t1: Remove not-going-to-be-supported code for Baikal SoC"), but
its binding header, include/dt-bindings/reset/bt1-ccu.h, remained.
Remove it.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 include/dt-bindings/reset/bt1-ccu.h | 34 -----------------------------
 1 file changed, 34 deletions(-)
 delete mode 100644 include/dt-bindings/reset/bt1-ccu.h

diff --git a/include/dt-bindings/reset/bt1-ccu.h b/include/dt-bindings/reset/bt1-ccu.h
deleted file mode 100644
index c691efaa678f..000000000000
--- a/include/dt-bindings/reset/bt1-ccu.h
+++ /dev/null
@@ -1,34 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * Copyright (C) 2020 BAIKAL ELECTRONICS, JSC
- *
- * Baikal-T1 CCU reset indices
- */
-#ifndef __DT_BINDINGS_RESET_BT1_CCU_H
-#define __DT_BINDINGS_RESET_BT1_CCU_H
-
-#define CCU_AXI_MAIN_RST		0
-#define CCU_AXI_DDR_RST			1
-#define CCU_AXI_SATA_RST		2
-#define CCU_AXI_GMAC0_RST		3
-#define CCU_AXI_GMAC1_RST		4
-#define CCU_AXI_XGMAC_RST		5
-#define CCU_AXI_PCIE_M_RST		6
-#define CCU_AXI_PCIE_S_RST		7
-#define CCU_AXI_USB_RST			8
-#define CCU_AXI_HWA_RST			9
-#define CCU_AXI_SRAM_RST		10
-
-#define CCU_SYS_SATA_REF_RST		0
-#define CCU_SYS_APB_RST			1
-#define CCU_SYS_DDR_FULL_RST		2
-#define CCU_SYS_DDR_INIT_RST		3
-#define CCU_SYS_PCIE_PCS_PHY_RST	4
-#define CCU_SYS_PCIE_PIPE0_RST		5
-#define CCU_SYS_PCIE_CORE_RST		6
-#define CCU_SYS_PCIE_PWR_RST		7
-#define CCU_SYS_PCIE_STICKY_RST		8
-#define CCU_SYS_PCIE_NSTICKY_RST	9
-#define CCU_SYS_PCIE_HOT_RST		10
-
-#endif /* __DT_BINDINGS_RESET_BT1_CCU_H */
-- 
2.43.0

