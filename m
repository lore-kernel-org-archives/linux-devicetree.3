Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161675;
	b=VVIHwbm8rzZlI56lb1OwaGxe1rT0fNOXJ3pZOyEZ4nMsKddw3DFFqkHjquA7oK3NXVz6
	 JKNr8Prjr4x9WCvF7v5y33pIQyytgwXjjDRCyMVfsCqqk188hgcn56uyr3Gsca4YmRFtF
	 GUNGPbomofRyZ4P5j+xgTIKs77y/Ac97KsBN/A30jwAHnx4jluhG+TTNyz0MANriw2YZw
	 mC6AMHj8pZCXA/J7jf+U41O0TJaYTgngmYQSpYuGv67zrg+onM3WXk09uEXRS66Ga4RbY
	 0StvhY1Q6TKcti1zpPeyiHGA9Pi2vn11HxRxaNL8iz4cestJq/BvYgMeeHUdFeW91jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
	b=QM+0ZSfAIlrYVNMWV9OIBgxl8rdPcSBXBP5CWX0uT+jQj7WpeU7TMjwz69I8ojNZYvCp
	 yKTraG/G8TZJ7gst6vbudW6Ae5hrWTEMVvF+ToKvP81pkx+WswhNiW/dfptIu2hDgUIe3
	 Kr2GIY2eG9JeHubasSrNST4KP6Xd9x2t+UgCIh+is/xDkfZ/lp/yYerkvwKWBmEc/ZOs7
	 q6yF84jUFdHHs56aXCOoHzWxEBYN5PKBMwquw2/82DRJebxTLOLwMcrxYSIIbUrY+NP8p
	 9WKROBSCzYTkbLJ9tYwHJXzD5nmdtMKBngLEj8e7066oSY7Z1bhuhgM8fRRZmWobG4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuNtbYjF;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8304260A3816
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8304260A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuNtbYjF
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ceef2408so339767766b.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161674; x=1797766474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=zuNtbYjF1BtfkFTkg1dXNh0dtS9SLgTkvCwA1os7Z3iMKaDsbZobb87cCLyyy9hlkx
         tJAJ0JsJrHPyEyqqFoxBwMdVqtuSx4XeukLrfJryDpT6AIM7lZZLEwgYH2OScEQYzkxY
         QDlyBHFRpYsD22PnXGo7ILZtXuFwFBhR9nTqLBbEFiMglUb+r/tH89VEyfbc68jeTSBg
         gOJeD3zYP2/cgQCZKU2z3VB6FhHjEGyXxESQFxbwEVphPLtOwVCitHtPZdKIMZzo4YOj
         qX3Kbc7FdWXRCXFqOnSHRi9o61jljUb5xwgeqPC3AP2LbMHrAp2HoPSY/Vz4tJfW7KUy
         ymug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161674; x=1797766474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=UO1PbOGMoNEeJMpQ18j2kt4hcwIHCF0ZltQVrms2pJjKUca5T90V3XSTE+kRj8rAoc
         V0MqTWm8ZSkHbomH/NNGxl4yeExhMd0PMrTe8XElfg5usdlOrR5pKcdB5j3L4moHHXE5
         Zeguc664KRjBIZw0qHEtbFbmooBqgbF/xfNyuxsyDJwhw0+gjt1+k6sy6FuZjd98bjTd
         ezhpDcIJYEk7AVzupTMgBtrb4DJBS5FzwrMrVmt4Vwmj9lBcZY9YMQ0v18t88JHesHNG
         9AC2f1E3nhzs+yIvLrPqEpGEq8n9SLNBBWxP81Zk8xrl9ftIwFC5aNyPsj5GZ5eEVL31
         ZOpA==
X-Forwarded-Encrypted: i=1; AL+hErHqKdT7bBARIrTqcIFbn2jH7k3pghSrWJDdpYJkes+2QCA2TInwJ59mjn0DtPxhaoqjS0lNkX3LZgxM@vger.kernel.org
X-Gm-Message-State: AB4q+uHAuJBwcdpZYd8Vet2Wjw5a5Nn9a0o0uph6hqTxxScweILXf0MC
	czgespZkQNGeFJ25XwN0h67N14/9rXiTIpH8KCHA7sLVMuC2KCLN5M5U
X-Gm-Gg: AZFdTZf0Ax+VE0NLIGUNIvcLvVJDNB0n2IfCwyuIUhyIEISDME5ztOPzopD8wAdJwB1
	4S6q6rfqWr+44HmIqZcR+TSCdKgBvJuDjVsp4bsdzQw7fqMkCP7YCgKJui3iWv3+f/QSeSUEuO7
	v5Xa/2HTs+MtY7q9AN8mvYrDD7lMyPsXVM57n/NQxCwPI1En56iD5vqqbpfzJrwzkEMdXIgs90W
	i6QbNn4avHjUcGmRakethVANK6Fq8N1oq0yKX8g+WLJpgyFAEuzdG+8Q1PhxMF884AEoFXhEMXd
	pfdk2n4NoEPshGl+u66dvUcb0hHAM3zAIpOT0HsrZrA+okV1grn6GIcR+biuOVTXTgFvI2CYs+6
	UhzAY9tyTkd9CgxqZtieQry2IITa4F3+Z225xpPcPxouiqeI58gk6xQ6mmHBiVr/YVIw/bIz1A+
	1+6+30Bwa1OwSrfeTLhjPUbwVoxGP1gbGMg7Zzk+gveGpnQbqv5USIgeS6JQ3smMaIh2QpEcsUa
	HS9NrlEfqGNns8BDhPd2RhT4AfDWf3KuzSoZcq/2fpCySevphKT/4tmFRyxTOTI5GpJxcH4aVPB
	Y6KNYoSEItiq67MOHO+0DXZtaN6oJXdvkXivwSxP9u0FzyM=
X-Received: by 2002:a17:907:519a:b0:c52:3373:80bb with SMTP id a640c23a62f3a-c55f3841e88mr193809066b.6.1797161673623;
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f56sm58094366b.22.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 10/25] bcma: Add BCM63178 chip ID
Date: Sun, 13 Dec 2026 12:33:45 +0100
Message-ID: <20261213113411.2139181-11-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The WLAN slices of the BCM47622 report chip ID 63178 (0xf6ca). The
vendor driver uses a fixed 50 MHz ALP clock for them
(CASE_EMBEDDED_2x2AX_CORE). I did not use this clock yet.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/driver_chipcommon_pmu.c | 3 +++
 include/linux/bcma/bcma.h            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
index 263ef6fa1d0f..9100783dca20 100644
--- a/drivers/bcma/driver_chipcommon_pmu.c
+++ b/drivers/bcma/driver_chipcommon_pmu.c
@@ -340,6 +340,9 @@ u32 bcma_pmu_get_alp_clock(struct bcma_drv_cc *cc)
 			return 40000 * 1000;
 		else
 			return 20000 * 1000;
+	case BCMA_CHIP_ID_BCM63178:
+		/* always 50Mhz */
+		return 50000 * 1000;
 	default:
 		bcma_warn(bus, "No ALP clock specified for %04X device, pmu rev. %d, using default %d Hz\n",
 			  bus->chipinfo.id, cc->pmu.rev, BCMA_CC_PMU_ALP_CLOCK);
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index b7e79176dd3b..74ff88ef0bec 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -209,6 +209,7 @@ struct bcma_host_ops {
 #define BCMA_CHIP_ID_BCM53573	53573
 #define  BCMA_PKG_ID_BCM53573	0
 #define  BCMA_PKG_ID_BCM47189	1
+#define BCMA_CHIP_ID_BCM63178	63178	/* also the WLAN slices of BCM47622 */
 
 /* Board types (on PCI usually equals to the subsystem dev id) */
 /* BCM4313 */
-- 
2.56.1

