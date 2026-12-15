Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374363;
	b=aLlFshCAcMGVnqZgZz0Wah1dRNnsNhExBMa9QCpRWrBhwdiGiDwQdJDPoRcmyYWv8R7O
	 IC+5J1j1i+Etaoc82rgl5orauerb6rrVbIaBJ52XY2OI5CPEAZdYG6Jk23fwJTEBYXDsA
	 MzSy2UZLJiJ4TvrgGD45LuWZ0hKZoNX4CbOoVthJwE6y1uvWLFerizdbp3mdr26I3Wvyw
	 8Xd5kc795SWu7aiIbD2MN62n2UXrdAR3jNaXgm+gdVRHxq7oQTxwEaD6H9CVrhgMd4xuB
	 PCSADYVCpz48Y8prSJ8mikrAVyewMvJzV6O6SEeCbogUS37QziEWr83Y1YSbEDezR5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+bnFGRDjhD5JF/1RyaqfUYCffh9WwCKWDKKQ5oFshHM=;
	b=yFdoEvflwRPcSkS8/R+ZQVK6zobgpwym86ufXCup7liXvqEPwnCGYueznds5U58Y0x7g
	 AAkurG8JJlqGZA5jWsTIa0q7rDdKLc1fypMwrdvE1Nf8tRVVf5K/3vztkectdNvqurRsV
	 sV+VPJsVsBGnhBZTOTYdflOreqouPVhHsgx8MgLIYnVVKJTClpjG/+vlyhhQKAej08c5t
	 4etVgGc9ksXqrEWB9I9nue7I71KDlYd5zpq15ihY779RmpulknAXUTjAzsUosFF2DXVdZ
	 GgtYw9+Czg55tByADdELbvddGAtef5444EuROiShU9AP/ZXdjiB8YF294akHjpXYwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SlEHdAE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FBF60A381C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FBF60A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SlEHdAE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso704713f8f.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374361; x=1797979161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bnFGRDjhD5JF/1RyaqfUYCffh9WwCKWDKKQ5oFshHM=;
        b=0SlEHdAEUrSvGzRiNV4RrWTUVK7cIAPBt7u2SBmsMYZLFEhMmdjWmSiWztXHVGRZcr
         HvsuDy6+8OcQwQ/o5p5jeh2wRI9IEkcB26K1e2BKdDU4tT3CIfo1qZOJM2cbWSDRQ6FI
         TyE+irerFx9YpgQCSvFZGNeV9ks43skYT0admLxgPJuVCozdb+Tmc9kF9l2g7tcZTIkX
         ObPemRQbWl7OiiiuPKSJBYvPbBlOJ1IhqDagUjBqF+3oOKacllfj7dgM7BQ/PA71LBsP
         CCobYRic2BenyFpwVedPpz2yoCfkAA+VWQBr38f/UIKi+l5ancYMGInhxP/R9H/7t7oF
         iDyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374361; x=1797979161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+bnFGRDjhD5JF/1RyaqfUYCffh9WwCKWDKKQ5oFshHM=;
        b=fDf/N0os5e2f2Y5Zv80n6axOkKQRFdKov8dqhp7+Ko4IpsJUrCpcAfOeUd3hMxjPbG
         iAM0W0X/AD5iNCt0hava/4M0T7tzPHbI/IsCWKeVtVBeFXXDHMN28etbZHfecRn5gf0r
         i+kku4KiV4qfMyH//CXkZXKRRgybDyZNs8Oc7BTKAuplfF5tGgyHuiLu9h9jrkrGsDHr
         sCTzeQqlge8DRcGs8Kg4KzW0pBA7JhI9FfqpQV5GGdUL5JgL+stbPwozoUtCdUV1jxzz
         hsTwAPebUo8EVrAEhrbRX91knpSyz18hAMX5dXXFpHrEkroBXjxJdy7CrCrLBGRodIt4
         ZYIg==
X-Forwarded-Encrypted: i=1; AL+hErHQ8G8aNR8Yq3zn4FPwWdrEdMLQlW0gJvMM5NHxClnH337xQilyoVDjH0BKgdG75nB7jz0cn0POLm0w@vger.kernel.org
X-Gm-Message-State: AB4q+uF9hTFLEmZuaJKsAF7qYkoznMkY/kBIplaIE1YdiM7xD4GwyfJq
	9j44zpBb1+AKQ57hXaM9x4/zqPVE3Sckh1ivSwm8o0WdAEO+qo2WcUDD
X-Gm-Gg: AZFdTZfdT9rm5rrEVqgEe7GJwpi6two8YuUOJKAA2P6OnY7jcE89Rzyeonhyb7W8D8d
	O6tDP9UehrNvWXcqjV1oQsGUy5dQY9NvBfHtXB4AZeBO6jT97ipj743kxcLusFhmI0tuV3cQHyo
	mr+hFEAZx3XgrqVITg6cuRZpeM/HSvyRrKq0KDvH1c+w7S4l7ZImK0MoD1GnMJlfEFLLr3Gd3LW
	dNiDEqoYkzmUGX5gk865BXU1nr92nI+5l7QGoIJusbrJ7qXb//v2QLihbWGkrTrqF/Jnu1S+od9
	yYI9pFM/1yh/t2rwpNXxvnj5nUVwVaxisTZzNolLzVK4YPmy9u23DZNDBH7ezrv2gdzQRWaoNXL
	hH6y0V444iqkeoEl+1nE2oG2SHMQ/8bkR6QddOMArkgt/sznSoBxg7OpJv2o1DB/x70lJpq252b
	L2vhCQx+aq0GDXR9ncGT4y4lIQn1jkRahA/TeCs9teInvb3JxJz4fVgCZGNhuaGE2QjEEBxUxfg
	uMroBO8roipW+TC4JhVLD/866V4uTDPWQHNCEyyPxj4DsM1xkUNG0RHceWTR1r/3q60HzuqUIQi
	D0qEiXje1SqvmvM95wi8f7F5VUQ=
X-Received: by 2002:a5d:5f82:0:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4ea5dc1e347mr1295704f8f.40.1797374361030;
        Tue, 15 Dec 2026 14:39:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm1371527f8f.13.2026.12.15.14.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 08/10] bcma: Reset the second master wrapper
Date: Tue, 15 Dec 2026 23:39:05 +0100
Message-ID: <20261215223908.177979-9-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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
 drivers/bcma/core.c       | 86 +++++++++++++++++++++++++++++----------
 drivers/bcma/main.c       |  2 +
 drivers/bcma/scan.c       | 18 ++++++++
 include/linux/bcma/bcma.h |  2 +
 4 files changed, 86 insertions(+), 22 deletions(-)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 37a5ffe673d5..a38a9fde140b 100644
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
@@ -28,48 +44,74 @@ static bool bcma_core_wait_value(struct bcma_device *core, u16 reg, u32 mask,
 	return false;
 }
 
-bool bcma_core_is_enabled(struct bcma_device *core)
+static bool bcma_core_is_enabled_wrap(struct bcma_device *core, bool second)
 {
-	if ((bcma_aread32(core, BCMA_IOCTL) & (BCMA_IOCTL_CLK | BCMA_IOCTL_FGC))
-	    != BCMA_IOCTL_CLK)
+	if ((bcma_wrap_read32(core, second, BCMA_IOCTL) &
+	     (BCMA_IOCTL_CLK | BCMA_IOCTL_FGC)) != BCMA_IOCTL_CLK)
 		return false;
-	if (bcma_aread32(core, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
+	if (bcma_wrap_read32(core, second, BCMA_RESET_CTL) &
+	    BCMA_RESET_CTL_RESET)
 		return false;
 	return true;
 }
+
+bool bcma_core_is_enabled(struct bcma_device *core)
+{
+	if (core->io_wrap2 && !bcma_core_is_enabled_wrap(core, true))
+		return false;
+	return bcma_core_is_enabled_wrap(core, false);
+}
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
index 98a3a01762ae..1b83a552606d 100644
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
index 1a771c2cc966..d51701a881ad 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -183,6 +183,12 @@ static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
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
@@ -442,6 +448,8 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 			} else {
 				if (i == 0 && j == 0)
 					core->wrap = tmp;
+				else if (i == 1 && j == 0)
+					core->wrap2 = tmp;
 			}
 		}
 	}
@@ -480,6 +488,16 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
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

