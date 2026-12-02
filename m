Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207676;
	b=2qAe+WKe7zgYqF8KbBgO3Kv7/J1blRg6N/O7vd1p8qzMOI+1XbXpNzDjS0fZKtnzsFzE
	 x46nJdKs0eT9ljOTgpX4pBALUGHDc+qzswHgKeWqNptYfDEheao1mGa0iPONqScGIsxHg
	 Y75Ij3TWbXOsliINu2OVZ7eUOg85XGDk8ipKis6j8I4zkoyau5BhVMAIySYwCKOoA4o/0
	 1jXsLm30oc1YL7+yZRZ/DhTxb3uVyJHHo7+bCWjgxw23+XdjwN40ARHTg/Ict+YGlSSjH
	 x7YhseYA/06P4slQK/3WsCQjhTTr/1WBSIfMWBmJiDBz22oGkf3FUq21sf0FbNyIq3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
	b=wuGkkD91YQOtE7zVNBYIfTpC+YufNZ+1pY7INiHkRSEdWAmoMSflaZ2hXvJiGmXtH7RZ
	 FBv3PY8sD5CTen+HM0LVllt8fZ0EkHjMPmSqQ/8G82QOhMHpqC26x5ABQOEIb+zPqwJM+
	 SbRsiClL+j/+aeBQR79kVLSQUhSItQpMFZcR9MyTkWVud2HF3GIvI4iNKVDzhVBdof9Kx
	 rMwRaPkr7bCoHdu5zT4FqYM16JSUz0KaoVhCsFUHbfQe9Q8vqEv4rdH7I4MyJGXAdyzjY
	 sYYx+iwfJJhuBzQleQsz8nvC2oFuZSCpGBoyxzk3WxLhjCj69iCf54ie9sLUhXT/RHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1FNIF7s;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135F7606A6A9
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135F7606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1FNIF7s
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9848001f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207674; x=1796812474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
        b=f1FNIF7sj3dbpR4qoVKGHEVpi9mViOuJaqfLeREGBfkitwocLbB4zDu44CxB1QdY2T
         2KKkCNruXxz8uZCDQHUPKkvHywiTWZoO8cEGUseBvmEkGpq/oi1KyG3ikn3EmHZ8IheC
         1aFd17FsuI9q3FALoSeIlPG5dUiNp5oHxtasTIoaRuBFpSrY9iqTGTYFbxYlmdiWpTTq
         +RoGWOzNTSCyI6KUbH5bLkAc3vf9LeQC5xGtkKRRa+gRvKYaQlrJTZ8B0f9FZoRlUh1m
         OUFigunT/W9N/CTvEPsoVB/LmpjEn/NzyMNTk3SUx18YSv1jUcrq1+MdNNWGGWgXbxim
         EFGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207674; x=1796812474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
        b=CkpqOh+up/dDL5AQQ/rIxiv1i568+VWgsziGMHmcilRasN0Rq5h5AzP+q5oA/ZYzWH
         7p13lcwwpAaoeOUcidARuCcHkv61cCU1TpdHvjo50vm/bAB5BQceaFMfyoStAMeMjJ2z
         SUZJ+ZA8fr1THVKEZR/CjzP3ut9mwpmPCfkCFywqGqomxuqwbxy1M9hO9SuKeomp52Pg
         mqkhIphuiPddEQsMC8pSilTTDbNnJXPnWhVk+ronIzbaqjF6agobIuPfrN/HuOM6xEVi
         HAkasNrPPqV3yBQgrDOxjpaB2B2wkJ44ColkFjaks2Ebs752ATAyR6+CH9OOoiUV7QeA
         s4Ng==
X-Forwarded-Encrypted: i=1; AL+hErE5sqJhemvYb/TntHIBkRC1R4vSlrJG6qOzlpX2egSYiQ1V3+OdIbDSo1DCkk1FjZSv7chZyHf4ZC7j@vger.kernel.org
X-Gm-Message-State: APuU4Z/Sbo8Oa6aJrY3TYxiRht85MFoNsJmS70ZlAIpq1B3+xUtQ4As3
	WAbLZk8i5KjClq+4q8zhmrkVYdTjzqELh8NO6fASSpX+0yy5oQhy1DERC0zv6cslGDs=
X-Gm-Gg: AZFdTZd+QiTzSK1ph0G+W5Omo1AUKEpKsScfILgwKIofSp7B6t0+lTi4J11CCX4PiGU
	x2t2WDtighztnrDfrhlW1fVVArF0yebkiX6T63kD7DF/UYXKFDoIOMfCpnww0Nc2ZhP+h8J0pge
	e7aRTx3+rgU/6AiDHVwwWY7HzPj6JUeOEvZ35DqgsOUUqiqfX1ZDPH0O4D2Pq+sV70rid9CxPpT
	Bjmxx5Z8cPl6VJA0vDSsPst4VeKOzEmzybBwuXAn370MXdLWELyDtQ+p0HXeZHtxidw1ylnTxQv
	3PSzA6VebJuvFnpeo8MzvTU/Z8Y8qaTmtMBPevr2LLSgxdII298JBr9fxqzdARi4PHO8lFjnMzN
	YhUcnKkU2r4HyJlyCuBpjUA0IVXvqXdWWrZ94zgSPYVjRP0/ncI+gQ3r3lLidhNonhZdxEN5BEv
	ELUGWnXuw4BFH/dNbdacpkSD6O6HPBVAGvy/E5wLDndoiVsK052CH/OpF05dRDCOQqUwFvOKbwS
	wz4u0OcFb57PylocXVJ0mo9qEfv5WTnDEL5s80+5LNF1TqA2AAy7Tub8SEsA0cx9XDVxqyE0OCC
	OPK+Vi3b5ukDPS8yLTsN7A2BqeZTDcNBN0k61GOLwRQXGYXJ1A7j0mSqBk+yc/MqHML4ykAHxzX
	hxR3/yaPPvOkS87F7T0GwApJKZrjNoJkSI/RGiKX3xWtIo6E8NC9v4fmXv7NCto1MRH+n9nUYtg
	8MqZG2keHoqzQgBsw6YxfOKnq8Tdb3fj+0ru6UcI+Wo34ogqLr/ZVxgsclrgX78tS/ng==
X-Received: by 2002:a5d:6f1b:0:b0:4b9:15d1:46c9 with SMTP id ffacd0b85a97d-4b915d146fbmr46820663f8f.5.1796207674351;
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm72763697f8f.47.2026.12.02.02.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 03/12] wifi: cw1200: bounce SDIO transfers that use stack buffers
Date: Wed,  2 Dec 2026 11:34:22 +0100
Message-ID: <20261202103431.3727508-4-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Register accesses pass stack words to sdio_memcpy_fromio() and
sdio_memcpy_toio(). Use a heap buffer for stack and non-linear
addresses; keep the direct path for ordinary packet buffers.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 35 ++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2b6afe221268..1894359ee9b4 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -10,6 +10,9 @@
 #include <linux/interrupt.h>
 #include <linux/gpio/consumer.h>
 #include <linux/delay.h>
+#include <linux/mm.h>
+#include <linux/slab.h>
+#include <linux/sched/task_stack.h>
 #include <linux/mmc/host.h>
 #include <linux/mmc/sdio_func.h>
 #include <linux/mmc/card.h>
@@ -61,14 +64,42 @@ static int cw1200_sdio_memcpy_fromio(struct hwbus_priv *self,
 				     unsigned int addr,
 				     void *dst, int count)
 {
-	return sdio_memcpy_fromio(self->func, dst, addr, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(dst) && !object_is_on_stack(dst))
+		return sdio_memcpy_fromio(self->func, dst, addr, count);
+
+	bounce = kmalloc(count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_fromio(self->func, bounce, addr, count);
+	if (!ret)
+		memcpy(dst, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static int cw1200_sdio_memcpy_toio(struct hwbus_priv *self,
 				   unsigned int addr,
 				   const void *src, int count)
 {
-	return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(src) && !object_is_on_stack(src))
+		return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+
+	bounce = kmemdup(src, count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_toio(self->func, addr, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static void cw1200_sdio_lock(struct hwbus_priv *self)
-- 
2.56.1

