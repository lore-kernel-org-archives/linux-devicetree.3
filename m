Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161677;
	b=YyPTSA7Wb2zr6/twgXZvr83Beev2wPho78t0y9Tggu0eRY15gipkc+hrNndAln9K9C8/
	 VUtPLU1Ic1RMoZsrt92ZeRZTIMmu3BJGZTpa5Hknjkj0X09yfrkjW6aHS9FpkcF3KDfFF
	 Vc99UJkCvWJmcFdfQ96pkb048XzBXO0o6hksbs1wdIZ2K6mt3ser6NSUgQ213UfsXeBwK
	 QaPcUeNbUwl6+ccA/ID4+5AhWmWAg5o/uwZGNW2tSwNstIppJCKid1IpFr2st20exARYX
	 vkpSNjdbGI+C2ZweNzodRzChD8faxhEGDYWiS2vUux4Idh8kHy90ABQTScSaUYHTyJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
	b=tO203bLHlHqiS5udhP7/YUi7KDzbNZAmDGWqKub2qtW2lEC8nHNnL8NuTIeanQSVcrXd
	 5I7x7p//3WWV2BzX2ORxtvHnGdpzWGw1UQ89y5b9y17oc3XRJGSUBLleXWIzhWR1Izc7Z
	 p2xsknJ1wUcSE/OZmFlRtx67xJgP6AlywrlPAy1lFfS700pE313lttbFK+zGubNKYIR5t
	 IwS5xx9QIlHp0ml9FZRxiIfXgKfUY0DBb7KuUc7+wbFYlVO5qQT6GTKSP+h2kavduAIa8
	 RqO4Ng4l58VM9OI5lMn1y1TJ6yLMJRrCgcrog3A0eec8dYTA/wFlxdF4YPFPrKL/DPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw3kSK91;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B027C60A3803
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B027C60A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw3kSK91
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2672701a12.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161675; x=1797766475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=zw3kSK91NTHOKIULZxfVzCuHVtR8nTljKE3dngDhJWHG/NBjNmcybBW/pdpRKm7N70
         6pZsOhINSX3onJGTVDnoO5x2htR4WS7m05yK8q3lOlInFgXOamZkuGhoDGvQyu4uCBYb
         ayc/9aerWfzHe+BkTVfCn85FKtT6q9+bA/Xj1tpZmaSWYhWs4C4kuYLY89yIzEpYHJEO
         Qwx+mrTuRNQA9OGlJEDh49CzTB34ooZjipwp9vajcidN42Eo4ATRJtncFUcyfCBRzX10
         qPKzYVITZ/M7v6dksOZAWNR7nP8Ym/yrw2gvKr4oU+Q/gNdeArN+7zR9/1QNHwM05MX7
         r0lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161675; x=1797766475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=O9JrIZ33AXA6qBUAKwSFpdealHc7+FfKYXZwVBzMGx1o04nQUnq7a4pvCSkqpOVuwT
         BAl9RYh8d+12CfyXzAdP1SYs1BkoWbizQP0tTHiYyylvTe5j3s2HN34hbxVbzSoh/ZRD
         wXAOCWk2gt2hEIKSN3RoaeB5RmUV5tFBvXNYRi+s8roFA2oSF4zjZrRWPRtT8iCQwyKL
         Dld3fNz8Wdwwjghvua7/bLbi96Wh+Wb2saAqwqDtblsMXspW+FSFVbqzWjoqY8iUEOb1
         VFk8I/f/53wUdMnNAQve8PK6aHWsP7VZT9FP4esI8edBm+EKjMajEWB8mdcLNwqijZR2
         rxrQ==
X-Forwarded-Encrypted: i=1; AL+hErHj096lsMpLl41Y8Y+aCuWRopd4gBMe+a5RdRldInkHLgpZK2dQ0Kyjv59ACxcucmI1Z81zxqLigB02@vger.kernel.org
X-Gm-Message-State: AB4q+uFgm1Py0eQEYo8T7U4R/UdzdQLPkr43PF47hHlmT8Y46PRe77lh
	NxobHxIbHTQLNgsGPaSudSTqSaUpKqKv/KUPCwLZ3JC8vPQzykh9njOc
X-Gm-Gg: AZFdTZeJE/SCRqEWIacqGNjfiuZlsb8hZjmvFG5SU/vqWZTFIT3GoqW0sU+HGHUddKr
	gFKuRw9mY2Fhj3iZRfOhYooEbGpJnVMGDppYS5uSaZgEWu791/i96XSs3vRrJlBR8uofFEmiJux
	PHAlnExxZJpeEInZrF3QrKUrjx4sSDTD2o3CxEYDVwWkvBxvAcVIgt1OOvg2WNf+kTyXipOYwND
	MlskbM2U+E4P1aewWvPMclIqGomCC4fxCWjmjRfwJ8VZpq+FzsSkdDko1kgdEhQrM6Ugm2vvyU0
	y3Iz9oEBNo0V1LKgMlh8UuJ9B/EBKeGY6s2JnTzgA8dGD5I/wAkxaXNLRlLM3BMVR3DFOqxfOep
	836v6F8XhK0YBrECy99UiVAA05sEfwTU/gPb3EAfGfPJNMSnI4J45HCZtRQSFE+L2/M5optV+Eb
	mktSD0htUmW1m7ZouF18m45n3iGlWQHL1CVSI8obbnucj+Ul1xdmO7XcxYV5spdM81qGLciIqiY
	U8nNTUhzHAYkPdhZO1YoN3+9JW7T5cOms4/dADjrA1n1gILu4mmdH/TlY69wdvJnUrXcE3n5wKT
	XT4T2pkR1WaJo2jpx8ZY+9ISgQ==
X-Received: by 2002:a05:6402:4504:b0:6bc:ab23:6f79 with SMTP id 4fb4d7f45d1cf-6c3c3abc80dmr1455697a12.5.1797161675091;
        Sun, 13 Dec 2026 03:34:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm1031457a12.31.2026.12.13.03.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:34 -0800 (PST)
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
Subject: [RFC PATCH 11/25] bcma: Reset the second master wrapper
Date: Sun, 13 Dec 2026 12:33:46 +0100
Message-ID: <20261213113411.2139181-12-wafgo01@gmail.com>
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

The d11 core on the BCM47622 WLAN bus has two master wrappers. The
vendor driver puts both into reset and takes them out again, the
second one first. bcma only knew the first one.

Remember the second master wrapper, map it on the BCM47622 WLAN bus
and handle it in bcma_core_enable() and bcma_core_disable().

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c       | 70 +++++++++++++++++++++++++++++----------
 drivers/bcma/main.c       |  2 ++
 drivers/bcma/scan.c       | 18 ++++++++++
 include/linux/bcma/bcma.h |  2 ++
 4 files changed, 74 insertions(+), 18 deletions(-)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 37a5ffe673d5..1cda615a5a21 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -9,14 +9,30 @@
 #include <linux/export.h>
 #include <linux/bcma/bcma.h>
 
-static bool bcma_core_wait_value(struct bcma_device *core, u16 reg, u32 mask,
-				 u32 value, int timeout)
+static u32 bcma_wrap_read32(struct bcma_device *core, bool second, u16 offset)
+{
+	if (second)
+		return readl(core->io_wrap2 + offset);
+	return bcma_aread32(core, offset);
+}
+
+static void bcma_wrap_write32(struct bcma_device *core, bool second,
+			      u16 offset, u32 value)
+{
+	if (second)
+		writel(value, core->io_wrap2 + offset);
+	else
+		bcma_awrite32(core, offset, value);
+}
+
+static bool bcma_core_wait_value(struct bcma_device *core, bool second,
+				 u16 reg, u32 mask, u32 value, int timeout)
 {
 	unsigned long deadline = jiffies + timeout;
 	u32 val;
 
 	do {
-		val = bcma_aread32(core, reg);
+		val = bcma_wrap_read32(core, second, reg);
 		if ((val & mask) == value)
 			return true;
 		cpu_relax();
@@ -39,37 +55,55 @@ bool bcma_core_is_enabled(struct bcma_device *core)
 }
 EXPORT_SYMBOL_GPL(bcma_core_is_enabled);
 
-void bcma_core_disable(struct bcma_device *core, u32 flags)
+static void bcma_core_disable_wrap(struct bcma_device *core, bool second,
+				   u32 flags)
 {
-	if (bcma_aread32(core, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
+	if (bcma_wrap_read32(core, second, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
 		return;
 
-	bcma_core_wait_value(core, BCMA_RESET_ST, ~0, 0, 300);
+	bcma_core_wait_value(core, second, BCMA_RESET_ST, ~0, 0, 300);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, flags);
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(10);
 }
+
+void bcma_core_disable(struct bcma_device *core, u32 flags)
+{
+	if (core->io_wrap2)
+		bcma_core_disable_wrap(core, true, flags);
+	bcma_core_disable_wrap(core, false, flags);
+}
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
-int bcma_core_enable(struct bcma_device *core, u32 flags)
+static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
+				  u32 flags)
 {
-	bcma_core_disable(core, flags);
+	bcma_core_disable_wrap(core, second, flags);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL,
+			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, 0);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
+}
+
+int bcma_core_enable(struct bcma_device *core, u32 flags)
+{
+	/* Like the vendor code: second wrapper first */
+	if (core->io_wrap2)
+		bcma_core_enable_wrap(core, true, flags);
+	bcma_core_enable_wrap(core, false, flags);
 
 	return 0;
 }
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 4b35604260b7..9b67b3db6ae0 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -123,6 +123,8 @@ static void bcma_release_core_dev(struct device *dev)
 		iounmap(core->io_addr);
 	if (core->io_wrap)
 		iounmap(core->io_wrap);
+	if (core->io_wrap2)
+		iounmap(core->io_wrap2);
 	kfree(core);
 }
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 7c4dbac4206d..70a037addedf 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -185,6 +185,12 @@ static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
 			goto out;
 	}
 
+	if (core->wrap2) {
+		core->wrap2 = bcma_scan_xlate(bus, core->wrap2);
+		if (!core->wrap2)
+			goto out;
+	}
+
 	return 0;
 out:
 	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
@@ -446,6 +452,8 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 			} else {
 				if (i == 0 && j == 0)
 					core->wrap = tmp;
+				else if (i == 1 && j == 0)
+					core->wrap2 = tmp;
 			}
 		}
 	}
@@ -484,6 +492,16 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 				return -ENOMEM;
 			}
 		}
+		/* Only tested on the BCM47622 WLAN bus so far */
+		if (core->wrap2 && bus->embedded_wlan) {
+			core->io_wrap2 = ioremap(core->wrap2, BCMA_CORE_SIZE);
+			if (!core->io_wrap2) {
+				if (core->io_wrap)
+					iounmap(core->io_wrap);
+				iounmap(core->io_addr);
+				return -ENOMEM;
+			}
+		}
 	}
 	return 0;
 }
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 74ff88ef0bec..aa306df8a53d 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -281,9 +281,11 @@ struct bcma_device {
 	u32 addr;
 	u32 addr_s[8];
 	u32 wrap;
+	u32 wrap2;	/* second master wrapper, 0 if none */
 
 	void __iomem *io_addr;
 	void __iomem *io_wrap;
+	void __iomem *io_wrap2;
 
 	void *drvdata;
 	struct list_head list;
-- 
2.56.1

