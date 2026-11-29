Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916918;
	b=PY204GMnM5RDFcIlRVMWhdu8ce3foKPvU5A5qOxPxj79UBLfwCJ9bofg8vVBcqOiBpQ+
	 ePYdB7DbFvdN+vYc1gjlQh9yM3SO+hF9Hl1Yyr855U0rnmYbA9tCsYYge5sEuDZCRlp0I
	 5Uw1s1hF8eCjIfE1jSD6SnTrG19j1ihIvOgvNI70bU0NDYGEcKhFBWhJrHeqkDKSdOP//
	 6X+hq3rNCACLWh684iz1hc0OWj9BU747Tdye8fB+wjrI6zwHAFLkrUtHnw88lEssaP0C4
	 2HH8QqGhUvES62v6zgxP7yO4glQUutVhDLvcdJ7/r9ck1WNlEh/JIBPc5Ir9sRsYMdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
	b=KpRkFVEnAoZho6zF02rd7nKlgB2hpelNgF3g0cf69R8/aiA2BXpkYpV49fvfsu8RIvfE
	 EN3Avmz/+0ywoX5qkPy9muDFV2JjdOWczyGzPrW0jUZzv1Iu4CsWLeTKUXrQ9ueLi7Kmi
	 h3jPFaseE7G73Hu2AHPE345JsW/WQcba4FdDp0+QFfRK4TlMWxhW4vCOY4+zqQ0QiPqin
	 TbgiYbcEKnw7V5o72PmRCEVQ8x1xPCtaGGI8TcGeHNx3MYQOY8rA1vAUfYIvkm059Rrws
	 eXIITuHgXpDoDGCvWYt+M5ysGwX5wQiNiU8hTaNb97CIwKAZuN08iyFB6xNtrcL5upg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAjrqVfh;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45001606A331
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45001606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAjrqVfh
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38692f62b22so13294939eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916917; x=1796521717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
        b=cAjrqVfhIlTXUfoYaM842g7EB3Mzqd4zUaUwhk78eGspOVQ0qPlDaQPrm4Ra1qb9Y0
         Q7HUPnjtC1IbXfzSw7sB/0eYnzaktAf8QKDA+PNldN/DFsdzkVoYV1wMhrVgoxLVSahu
         7fSYOHrFWgMvQQZOyKGh8fZ0wKzaXopk1xZlMEtu4lU9X/QbEQatlxcxfhpKMyBTAlZV
         AgcvdedY19ZWG+RsdZlhZyfeZae+Vm3T1y4loYkjRuO7FVCDwpoK/RAYW9eFPluDRATk
         3ntd+dZ0rLkDFTxcnVNi+0ry4TK5T/UM2UtK8DsVDHiUf/sdGwF77juPcv6Pdwhbwpkw
         S7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916917; x=1796521717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
        b=hZEmaXrNyM9NGCVVu7Icf1cnboUcmTg4PtUWIaQy/LogtYziWmYexXHmdJ+BekmxHe
         L2vkswBu1C5+AWW8b2HqrzkoU8ZkY39jdyipoacLlz+hE4u8W/YasSuj4C3xai4MrVg5
         dgexS7yyJdtDl4R1i4pB2M+m5Bv9rH9GVR9K5HVp75EdTCMGJ75aJrhXDVN5dy4iPyu1
         GHEK91eyj+B8e30LCvCpJzBDOn8R76fredUmb1ggg0gvIb51kmPZH+yzVwwileY+PKXO
         S7h/C5K9WUA55vtkrG0V6cGk12DjETmMcK2xz+M8AOBmtX7ntU5bjx4hJD/+vjOwALnn
         3Zag==
X-Forwarded-Encrypted: i=1; AL+hErG/K9njxntm00y0zqS1uBvT2sAe1q3hKMXGJDHlGt/6y6GxVJSFmmtJ9tu6L6H8Lsyu843CmXlX0ACo@vger.kernel.org
X-Gm-Message-State: APuU4Z9MNX8gv/WvDaI38A+/5H9Y7OAj5nojeaEERgMu2hCpRxSaWhK+
	Zcb3gPy77o9JmeOX0X0ASU9HM0XONRN+T6cbgCP0lTz6V+MyPwj6ZYTm
X-Gm-Gg: AZFdTZcUUzXXPwujMG9sYDoRR5EQVLCLeInga7wWUZ7dxQqoYsdrK6HPHdFwnI6hIlX
	vR5EHxtBM1keAJni5K1HEmILOgqUXejjH5HP6r/VOsa46Y3GBS2fN6ea0WtuW3wUxi2TF8Z0xHY
	vJN6SbUzY8lyZ4/OLsMCfAId4ac7KjcHLsUxzH9yGwDMKCpxfbP4T1wvNmsn6kDL/LfNbXxWiJG
	KpX0ZL8g5oqMnQkwXyGGofyqHL4zJDKhjI4CbjMAX+UNLRFMJ8fB3CyEPZkQJSRhMGoM9LlpU78
	ewerVS5L+WEbcBKHKTrK0pdwsDQ524IoqPuz8cOcYlbblWUzsHetP++i8hyUtm/7+QGnp2irhNn
	mBSBq8HI5eXtFV0ISIYxWAKRq01DWrTq97A8yVWzCiwkbkmxV2BT5p5y8wFb3rXCQOWvOoWDS5g
	8P2WTmti3jrHhRYmTjnm5sukj8Kux521TlL3LPgwanotXqYdJb8Pu2GUvdMnpcNbo5iC9IMD4/O
	UNIQWeHaKPzaog0Nl2w2KJJOIHRd3n727BFNwv0ZpStX9bFFePR7Bl4GylDZKAaCNHmy0tvt5Km
	FB5CtvY3II6PH4Lu5mBFqOoFluHlh4HmhzmM5ptaBw==
X-Received: by 2002:a05:7300:6d03:b0:375:b560:a323 with SMTP id 5a478bee46e88-3856c0ce045mr40449982eec.1.1795916917428;
        Sat, 28 Nov 2026 17:48:37 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:37 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 21/33] dt-bindings: clock: mt7622: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:33 +0900
Message-ID: <20261129014745.3375923-22-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_SSUSB_NR_CLK
- CLK_PCIE_NR_CLK
- CLK_ETH_NR_CLK
- CLK_SGMII_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt7622-clk.h | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/include/dt-bindings/clock/mt7622-clk.h b/include/dt-bindings/clock/mt7622-clk.h
index a173eb132892..4756cb752a09 100644
--- a/include/dt-bindings/clock/mt7622-clk.h
+++ b/include/dt-bindings/clock/mt7622-clk.h
@@ -118,7 +118,6 @@
 #define CLK_TOP_I2S3_MCK_DIV_PD		106
 #define CLK_TOP_A1SYS_HP_DIV_PD		107
 #define CLK_TOP_A2SYS_HP_DIV_PD		108
-#define CLK_TOP_NR_CLK			109
 
 /* INFRACFG */
 
@@ -129,7 +128,6 @@
 #define CLK_INFRA_APXGPT_PD		4
 #define CLK_INFRA_PMIC_PD		5
 #define CLK_INFRA_TRNG			6
-#define CLK_INFRA_NR_CLK		7
 
 /* PERICFG */
 
@@ -163,7 +161,6 @@
 #define CLK_PERI_NFIECC_PD		27
 #define CLK_PERI_FLASH_PD		28
 #define CLK_PERI_IRTX_PD		29
-#define CLK_PERI_NR_CLK			30
 
 /* APMIXEDSYS */
 
@@ -177,7 +174,6 @@
 #define CLK_APMIXED_TRGPLL		7
 #define CLK_APMIXED_SGMIPLL		8
 #define CLK_APMIXED_MAIN_CORE_EN	9
-#define CLK_APMIXED_NR_CLK		10
 
 /* AUDIOSYS */
 
@@ -238,7 +234,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 
@@ -259,7 +254,6 @@
 #define CLK_SATA_ASIC_EN		14
 #define CLK_SATA_RBC_EN			15
 #define CLK_SATA_PM_EN			16
-#define CLK_PCIE_NR_CLK			17
 
 /* ETHSYS */
 
@@ -268,7 +262,6 @@
 #define CLK_ETH_GP2_EN			2
 #define CLK_ETH_GP1_EN			3
 #define CLK_ETH_GP0_EN			4
-#define CLK_ETH_NR_CLK			5
 
 /* SGMIISYS */
 
@@ -276,7 +269,6 @@
 #define CLK_SGMII_RX250M_EN		1
 #define CLK_SGMII_CDR_REF		2
 #define CLK_SGMII_CDR_FB		3
-#define CLK_SGMII_NR_CLK		4
 
 #endif /* _DT_BINDINGS_CLK_MT7622_H */
 
-- 
2.56.0

