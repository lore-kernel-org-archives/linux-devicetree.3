Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374370;
	b=e7Rm+QeYPXA6QpJNmxkL3LnurNnFEEGDOWuFq1DVaUaXUgjK+vmu/2HfIR6yLw+ioxBt
	 X9fVPB2ye2Vsl1vNZzcx8/Why9MwyTDKOssflkeoIPOltuT88ZdKNYHoaVIbZL9rRMuVD
	 PrSZuCZX2tjNjfdKDxDmDZ5ojKeb/s4SyHlYAn1bO8nkCAnCrvky/a/o7eRhhEVtH7XDa
	 49NIm1qTnfJ5aI8NsPAs3oCeZK5WczktTpOnD8tHeBFeqke3fa0B4TkS6UZvJ15Fmfn2l
	 VAH0R+F7O0WI4Yjt6r6rBishafkaLs0wl7bWyRtmfXCAF3komvyUHH3jUnauIURIxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iu3M1A7No0N+j18QBmkyvjQcyVFpb1uCzam/iGpGwK4=;
	b=eTe/Bpq9HXjprjcZh7U/jEHI1bhQ5r3rb9rAniYPGM9pI+Px7nqwti9jaO/ZHIY4W23p
	 0VC3vGSn+8UzwrwI7rbAnV3mgmGoy2O0QXeAwE2qBVga3ApKwmfboFYc3R5DJawD4l88T
	 McW08LwBbAK1A4/99vJZua9vJCBFnd3Q1uPTYL+05krJsLjp+ehOTwDZ2aFj0zSe0suyk
	 5higGhfBMJjjLlHfJ5zLRbKPD/QLW9EvbS3kK1h2mPAk6ZoBJq4if2cBzCUtwX1KLG8XK
	 mwEYrALOh0Uw0Zt+x9wNrnFrKPaSSAFzM8DSJWqRGA6ChGNHqqJuQQRF7go+Y9dJfXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycvrEM3c;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2119960A2602
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2119960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycvrEM3c
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11641435e9.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374368; x=1797979168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iu3M1A7No0N+j18QBmkyvjQcyVFpb1uCzam/iGpGwK4=;
        b=ycvrEM3cT9HY39bxsamVbkB+eVuAviELTFI5x+Zn31OPpfH3JNosNUQYKEJVUVKzQh
         3Tk9jePgHxJ3q8Tpfomw+cWfxKuayHWkr7SZQ+Pp5Gpz0Rg4ZpmZVDmN1uteGk2vcGOa
         cRRm3UeNfdoGLO7QjBhJr7D9vGI9bmzuw/y5PaYLgUZC9mWHVkDmPfR4+IGH1rFa3J3X
         870vmwSlZuO5gU7XatlFiQlOMmaq7PoISae79B80OqZDATcWI6zGxTZ1Y90BZOa+Mo9C
         RpssxNH1rEJQ8oLWGZMouRvETPIB/u6HCVaiOjFO6Qx/gxCBtrrQ6a8Bit3Eq2cxhmC2
         hvUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374368; x=1797979168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iu3M1A7No0N+j18QBmkyvjQcyVFpb1uCzam/iGpGwK4=;
        b=WIyHpNUQpVj67smqOL224WP2rwrHeld40rAfetZWLQ4H0UdgLMwUJjVLfJQlILmY3D
         avJBDrgZJyQySjzMKpkvcBRpXoTTNeR0jLdQvpLtEwWM7dZJjJLfdONNm0dlo4Kh5DcO
         OVP0qh+ix+7E/w1cng2H4IvQxg8DA8tWT7R1dsEED0rvCFGNXhVHjNGbsAdHAVaKv2Cs
         fgOHDuwqwLqj6iCHQWL0gJN2Qh5aXvPVl2c6WtQxh9YCd+zkiH9nQeDJT+qn7HBdmQaV
         GGuqLEHLqWiPcxO+JmbrjFbHb4Y/9zLIWQfl0lbhHYO07BYtLTjae6o+W2TGQLcNo35L
         4KGw==
X-Forwarded-Encrypted: i=1; AL+hErHcrslcA8JnOESfmF+2+hyZ9ONPaYcHiitr98W06quxIQ2dMuPy/nlPrb1G3fbcHqqCdFOPI/Rl7VSw@vger.kernel.org
X-Gm-Message-State: AB4q+uFaTc9bggF2h486xR/bfaabIFG8hDS5Bgh1hO2H22vVwBe6f7f2
	kuN0V/xT5Ps1NtNpA+/0VY5XCRRg/svMS979ZjRNF5+zN+bMq/8ea9AT
X-Gm-Gg: AZFdTZdMqg06iCZnldujhyDc1tlKqIQQVEskoPE2s0rB1W1iatx8mc0cgOccYfd6AK0
	uNREu8QnKpCkP13gAuFJA8/XieGi7Q6G1M+JKpx1pMdzARXP9hqZlcML14CeSJrc7dkm4mNtWNh
	gGsMiw2JdEi0gX+JWS6qZn5bAbf5tKLX9oON6QMrW8W2o21I3z5F61GrC/PVZWYawfqckcCArBK
	+MC9eprqKD1mgFWv8Rmo0I4RM7HDD+hwKlgxeZqYEfb8issHrPZH/jVv9x9kTmAuldJRxFe97qa
	IO0zgH2mFu+7OUSzv/bvYwXV6fTvl+8IiFLxXW0SpcGs7LAVCMlahrxf9T8EOLxUtrDuSPWitqN
	48ShyypT0I+bbinCQCRD5FH9cwDLoU8yEL21pw2aKT7XwFtvTrVIjEjNOB13WiZv21IrgUGUmPW
	FJ734FIfdK4XVCflQrOUml7gM8g4FA4A14Mdd+xJQ/5mJBP3ajDwqlGcv9SVNW6Ke8Z3vaQCCf1
	ghe5BjrWPoS4rbqHz7Qmh9kCyYrQ6XnLvz588+pnrxsQoSQoBmov80XAnSJZj8ImHAlCZI4ohE7
	DTmQgf4Ra4LpqU3bJkqUoBf8fTs=
X-Received: by 2002:a05:600c:8883:b0:4bd:8709:6e8d with SMTP id 5b1f17b1804b1-4bd92d1b9d7mr10356225e9.17.1797374368398;
        Tue, 15 Dec 2026 14:39:28 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm134159155e9.4.2026.12.15.14.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:28 -0800 (PST)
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
Subject: [PATCH wireless-next v2 10/10] bcma: host_soc: Add BCM47622 WLAN bus
Date: Tue, 15 Dec 2026 23:39:07 +0100
Message-ID: <20261215223908.177979-11-wafgo01@gmail.com>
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

Add the brcm,bcm47622-wlan-axi compatible. It needs the ranges
translation, the fixes for the core revision and the zero address, the
chip ID and the reset changes from the earlier patches. Without them the
scan of the bus fails or reads the wrong addresses, so this patch comes
last.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index bfa533305588..49c0bbaeab96 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -166,10 +166,6 @@ static const struct bcma_host_ops bcma_host_soc_ops = {
 	.awrite32	= bcma_host_soc_awrite32,
 };
 
-struct bcma_host_soc_data {
-	bool embedded_wlan;
-};
-
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -205,6 +201,14 @@ int __init bcma_host_soc_init(struct bcma_soc *soc)
 }
 
 #ifdef CONFIG_OF
+struct bcma_host_soc_data {
+	bool embedded_wlan;
+};
+
+static const struct bcma_host_soc_data bcma_host_soc_bcm47622_wlan = {
+	.embedded_wlan = true,
+};
+
 static int bcma_host_soc_parse_ranges(struct bcma_bus *bus,
 				      struct device_node *np)
 {
@@ -297,6 +301,7 @@ static void bcma_host_soc_remove(struct platform_device *pdev)
 
 static const struct of_device_id bcma_host_soc_of_match[] = {
 	{ .compatible = "brcm,bus-axi", },
+	{ .compatible = "brcm,bcm47622-wlan-axi", .data = &bcma_host_soc_bcm47622_wlan, },
 	{},
 };
 MODULE_DEVICE_TABLE(of, bcma_host_soc_of_match);
-- 
2.56.1

