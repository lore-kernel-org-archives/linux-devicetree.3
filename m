Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114393;
	b=VYbEwge5Dm1g3FKcPNWlhNN7NJELUYXbiUkk/8Sm2gjDA8UMbv6STb+q3sUHmN45n5Vt
	 cCBCjpA2qAhRdJ9u3YMWgduuzj+B0FPG9hL+BdE5oqkyYO3YQ813iQTfN+4aWBFOem6nX
	 hcStgzD6MuU7o6+452fQbdUw/0dVZGeyJoYOUbCGQhgvfCoRyx6jCXnCjiQY5uraoIFyC
	 QL1ELn9JnCBwOiJEjeMOJu5yH1qKzLfJhO8U2ojChatikzE372ytwzhrmX+1CZelQXIy0
	 PNYx+LZiNU/VU5whPHR8K9cvaO7FYeCQ4RIuEBJIEfxqvwoA30hqeA3LB49vxWaMAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
	b=O5R6307Ac0GQNm2wg3cPoPLT4ynb9QZCZZykKBifbWEaeutsyPB6QoBziur1XtTftmhC
	 xwodG0+Irk5MCkMXPO6t29+VcnoVqrxGbtOBumB5B+wYkzzxKgmftm/PBrvRso2C6TCS/
	 HqVQRAT69Lw4x2TKq41ZqtEJTkS9plczlBdlw97U6qxNTOndoYB1WALDx050cqJOGEQyB
	 +xrsIOkmMFkkRNPVTkpmtex+cGq9uxr9f9Ozt26By6Gen9prN3BI/T0JjfO/T80XHcpkw
	 ZE6uGRafDMizfxZheQGdt9MwX/8z62kZIk10kHvn8cWLNgCV+T1S1HmxG3dumF/KpcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ei6eOnUi;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C63606A69D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C63606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ei6eOnUi
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so145967355e9.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114392; x=1796719192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
        b=ei6eOnUiaPE2Ombt6QVFXYCOimKj3X5TPj/winkAnmL4EX0JJbdj/vyr3rBiY6v9o2
         xhT0A17XScC5UL3XxERPGLMmj3zGFyvEKSk5X4GdNmKY/qmBcTbvC4NxNkknox0kybDU
         gM7N64JI5d5UaL3AxVfYUzQIqVOG51r9PxAb7SxOnFULCS26GkzL7Txt+jkXY/wqPzXu
         OEZbWRfZ+aJCO+55Phq5iXpt9Pr+pe0NdLlxucPApSywzpI1qyz+Ts5onEOjQPTwnE5r
         MCV92rSmwzf8Pu8uRZqtaWJ5i6gijzJB/dM2lelvwt8ZT4ib/g6qM5851lqbR4FQ2kBu
         lXkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114392; x=1796719192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
        b=EmDMKGIq3er+7UoDnpjDNd6d/YThgGg1qpRtbZxuqgLCcfH+I8PNqaI8JmdVTHxxIN
         JDvxDjLEk7ipjm/0tw7ggAmdTNnaV/atVwdagMaaKkMsXx1D8j22YkfoVMa+OiFosuLc
         EU1D03zfYOIuhqpkjhu6ehiq0tevVVn3e2KZfnsfPGsQIst6SppOerLGr4FT1n8FBNlL
         i4S7Vbl/CbaCRcjYPt8p3THeFYUQBCcUyflVHSEuoXdshZvMQrmDHGoucBPutMKElwXq
         YfGxTRW3SRYrX9/OJH0yEYykU/4njKvLGfKGBBx6IHgE5xKhhIHC90KWma08qUTX22Oo
         cTog==
X-Forwarded-Encrypted: i=1; AL+hErHWShHrEwWm2ao9krwC1QvFI+60C5Q/uETVjQawIkg4homYAIlpM8JarU8Qs83IfccfMIue1GWFYR5x@vger.kernel.org
X-Gm-Message-State: APuU4Z8JW5TvCpuGgauF6Dyr32wyJgWqo4q69EFiOJQqUryrnQk6KCGQ
	/ETmzxYeDcHjC1h/a7XQSAXO5b2/UBBrEkQugaf9tvdnDj6ildnZmzs5iic+LKsJdKI=
X-Gm-Gg: AZFdTZcQU+8lbRWX9IRNPTqg4xWVhS0lsvIWdwUS4MVJ7Rx6VUClBk0MO6C1BkcT//T
	cpsc3FS+R/QLLNjWF0+KObRZxgUKH08hrodobmNhkmst4uHTUMOV+quS+/g0DEVfoIHPkULm00c
	yZq+ot6iJGi5gcVuoWswHLBPFipldB9hPgDN2Gy5OpWeFNPd0pNLjUu8pYSbp9moL2duXnstmpm
	u/isYVdFTvBzEdWyMwqvZRkjBwf6Sxc8jJYwMGl5UVF+EQkg3k+om7wn43KFmOG/5H6tcYkJpOP
	tNKoN10eoQwDVHyJkDQMfORfM7MQSkK6srIpNeZ0ZQkibMK+RJNReCztbyzzkeQ37KbMnM5Cffh
	ZKUr7CugnDInm7GF5G/nVVKyNzYA9USrYlDdIRKQMaxNF3Yw+iEoI9oo8h+1FTftEUWhhMSjE8b
	WP7EM8D+LEcek8ZUrhU6j4q7NtCnNIql846CKr1g25KHoO4HKxBHkhrs/beBKBqeeImk3ZupZLw
	4RtZksvV8weLLrTRAzjQn2/JeTuB8qft7uDV/SnRdUyRetgT7JBbqUD/HpaCKkw5SsDvOC3h+OD
	HrkSmQ7TrqmBMhk2w1hlPKLFqNlFHix/j7C3XgPA09d+QPicbP9vVCrf0g7eP361SOY1MG7hq+/
	5Rc8CGEH320mRQwWNdNbtqSpCAEcf8Qc5u5M6kERrMzYUP8KY4xMD3P7Suwf9W9Jcnw6we/OcWv
	bV72U0AnZsi1uxfmt3fDAGnn11Meh3Us7AQbvdLPLJJXob9WEScyDNsMjpN7a4hCE8OA==
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr715170315e9.10.1796114391646;
        Tue, 01 Dec 2026 00:39:51 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm335063725e9.4.2026.12.01.00.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:51 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 03/12] wifi: cw1200: bounce SDIO transfers that use stack buffers
Date: Tue,  1 Dec 2026 09:39:39 +0100
Message-ID: <20261201083948.2283803-4-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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
2.56.0

