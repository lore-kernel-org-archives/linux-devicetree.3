Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161682;
	b=1CkTm16ItaNbZBTqGYjv2tQBNpA++7T7zm3/o4zMdEvTbjVHQvTBTkF/pxsiESGIGu/e
	 O/eaMxgURs0nqZ6zIU3oRu0cS0huvsGOe09S6ud3osbO5sw7VbFHwF7P/fk3YntSI88A8
	 6Cd9Dg/awzPdnrtoFCG54CMfg6GJhXe3IypsYWCTluK25Z7qNCwBh2dDVIS6hr4K6vvix
	 HmufaX35bB6FWimVSuYB1AlrcH+Oaw+e+ZvRKc8x8mQZMexLJQuFX7bxOY71mt91nSlQ5
	 u3snAPcN1K7LdbQ+fdn1Uz3/glNmCHdlDy5kRu6Yl94SpmFQ/4942/fdIYfYCZzYpzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
	b=GChcwuIh1Zrw5VMPJL1ki2hGcERcqDLhTG7KkzAhuECIlZPtTNj2ZO8zAYUqBXvDUevg
	 aLNh0PbJh5vkz+ep9pLwuNZQGq+leHmUTcnaxV/zNztSqJKwxeU+UqWWQUpCzxJvwEVPH
	 f+q453ioELfw7zx0MUA+deH0cfHKly7klkY7HYupvSPkqDkcvK7DVJFt9CNjHcYOr0ZXu
	 BS5ymJcxBXGuwxbhVF79MU5bgUzdf5dkUAL31ZCppFoAshSRolqLbmNKcLD/nu9FUXY7U
	 JsbZYqCYIh1G0g7qsp02jeqSaUoO4t5/R/2rEgPuuIBTtpS2rmG0JnlmkvG2IB8PYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKLiO0Wo;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39E3606A685
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39E3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKLiO0Wo
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c554563b826so401558266b.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161680; x=1797766480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=kKLiO0WoEVDpegcmS9IWBVV9D42DKn4MAfH/fHp1MJSVPf6aT0UY/lP+RSljgNA+1l
         9p2H0PIBFwQEF8WL64eR6dcwytgynp6BPzAMimxUi+ErK054OJ44HXCXi/wuiQSZQoSt
         D4D+7DXy7bYPaZYuLgQ7RjtNHBEIL3CJPYSYt311+YngBvLD/Q9suWOtzDUg5V3j8t86
         K//itl5wZEIL6DGg7Zp4TEux1fVmW1Tm5Cg1Re9i0m9QfFZfMXL15OLQQKrVD1y3rIWZ
         wn4KjxN7CpJWe2ZYrxRJFwn31dQ7xx/TKd2vL9ywioHQ4zjOAq9PzvWR5Ia9pb2MLk+m
         24ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161680; x=1797766480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=PO7i8Qz6Cpik3RqwFUTyHBJ48Bq4j6+SU+Nw4iFe7ex2opupQ5VeXYKjrZ0x5i+QF4
         PfYivUCaxCd8TKonvFJYOR9agIhbCC/TH3obVm/qCw/nG04uee4uuLBdkmI7uBP5USPj
         HS6aOUKwJB25fYwuC4OMcSM5qidgRQD0gT9OvFtj85Qsa43l6a6WqQCHKRDOeF1ELiaN
         PcIlzqBs+SLkb2nKaxm85aGJbmizOAOSmUH4WdvpguK1a7b4OpzzK3mkgAUvq0Iegcto
         LxDDXqGL9tq31f/pCBE1Fg4sgctR3eZ2t97G5/lM15V4v57fO28tO7DNjC9RHYmZzZ25
         Y2oA==
X-Forwarded-Encrypted: i=1; AL+hErEs002kNXljtYAr2iMU6wlEcTf46vJbWbqFtRUNi1sd435zjwDcQ9EB44Wgzc1pHGJ10r24ihX6sOsn@vger.kernel.org
X-Gm-Message-State: AB4q+uGoSkiSBmcGZ6Y3WaBkI489BJP8+qADOGk8Gf4/m+Vb2ADDqif/
	ZsPrDivQPEueR/iaclvQN/5pvwr3q42SKYPrVH3xPOQX45HYDFTMXS7r
X-Gm-Gg: AZFdTZerjDbcRfXsot6FqkKtL4tJeTAxmQ5Yu58RpMr3HW3JU8c3jrmbxMqSWphU1V9
	6FD71FqG3lfdoK+Ao57KtDks4PcAxCDfVlsDfHgT6/0r5xDf0JImNtG3ie19Phnz5wB56dKwsA0
	jRaZDymBoF6NNkw4GvXn67e18i12ZcQGzWPEi2NzhjllzsQkFm+IrkvVu+QSDixwDawnA6drQGI
	eBIkkhomU51OJqSaTYS9J42TtHv4Vv1Od4DIwfBV6xjj/lj1iwWIuGOWRE6mJHtj9Hpo8JTmhyO
	ln2Tyyx5XAhSBRm7v7BGVYxCAC2h+zdUKdtCsyYaP98g+w3p4opAGyotbu2rpIKQWrqSFxilEHb
	QeSa8ogWJUhfFGOPknrHsc5WBjec4kgEqAI7I2mKXyh1+n3juPjlALVLpHtZH6MIW8sjv/s2UEo
	CwWZM3AMcYFi2E0X2BNq8avYKuv7p15FQHENfbuo4H2IEo3Mztbij9W0wNHfpKTmGvRRGANcRLg
	rrQ6FOFGpTDjHHL6DiLbMDPtXdVFWhcl/xxX6sGRwqnzT82epdMQ3BRWFyhYGXmrE4iQ7lmoM9w
	PLeIvXe/DETgECke4McoDwfsh3I=
X-Received: by 2002:a17:907:5c7:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c55e936c158mr301583866b.3.1797161680159;
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0ef8fsm947498a12.21.2026.12.13.03.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:39 -0800 (PST)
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
Subject: [RFC PATCH 12/25] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Sun, 13 Dec 2026 12:33:47 +0100
Message-ID: <20261213113411.2139181-13-wafgo01@gmail.com>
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

The vendor ai_core_reset() calls _ai_core_reset() for both master
wrappers. For d11 cores rev 128 to 132 it clears force gated clock
right after setting it, and pulses it again after the reset is
released. Do the same on both wrappers.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 1cda615a5a21..438a771f5bd3 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -80,19 +80,40 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
 }
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
+/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
+static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
+{
+	return core->id.id == BCMA_CORE_80211 &&
+	       core->id.rev >= 128 && core->id.rev <= 132;
+}
+
 static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
 				  u32 flags)
 {
+	bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
+
 	bcma_core_disable_wrap(core, second, flags);
 
 	bcma_wrap_write32(core, second, BCMA_IOCTL,
 			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
+	if (fgc_pulse) {
+		udelay(1);
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | flags);
+	}
 
 	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
 	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
+	if (fgc_pulse) {
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+		udelay(1);
+	}
+
 	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
-- 
2.56.1

