Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914855;
	b=d5sU5qdiwFGnWFpoO+3oQQPWyIGdBd3kTE4CdBiDkAizxWh99EdyVgo+dvoPV64OGMmy
	 iBDyWjSzFl6lhd14w4cGsknOucaODbwZSAhRkWgXCZe9UDbtrYxVRhew7uST1CWh/QGMi
	 DO2PEsKHttE2Tq2PesADuMJiPTSNMCgb79214hls6csdsOnz9zeptRDtvXyD0DVQGG01A
	 16bkJ4K+0CeknU5vVA5S4z2UnNHMX40hQJsq3RH+Anq0U+wvfbp141IMXTdpvxIfyoMeZ
	 qctGaEO057Qcm/g/JYfZ1Oakww3yTrFYlYhAnuivLk5kJ8bAW5FE2a9ayYX2s6Nkkeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
	b=I6GlPN/BKUbfu1gh0K1jcKl87mOzE+tTTXB/f7Ng+WzmveeKwzmuKVpuRsbWK/6fiYHu
	 NkOeNyVfC2RFy5PUTVzae4RH3O/ZeHN6kn5DitdRd1h0UF7raJL6JLkBjJmqjY8QJ4hOH
	 iap8lH8sq6F55H1tQHBfo+ywSKGQaJ2Eg4S93lgUw8VcpLAJ+2Vb2MFRoSNZWHlFDHD88
	 T3HOMuxY4H+UpyvdEJs3jM/dbXf7QwrQ3wo/w5QxvQsRv7I3UZmHAROY1lyEdxUCPI/7t
	 UlQHturXujcmA2+MLKR+ETwkDZhy0vN5+XQvThiFgQw/9yrvmUo3YTCPA5AhdoVSVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHIE8kSe;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9FA60A2601
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9FA60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHIE8kSe
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1155628a12.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914854; x=1797519654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=mHIE8kSe7y45lIp0hauFSxaPz2joqp4yJ+rsHWV9Nm3dKQDD/1k7p+Vd6Jelcc6dMo
         N18l5hDN4eHtyjLeR0fWcmO4hiTT6IpKFeb0Ur202B1GPPSeuIYbcF+KLgDpcybomJ9z
         SHCAZmFxffkDqy27o0UhRWpZnH04NZ/83zhDoRl6VAicP09ID1o7rBhIsHmOtJ6+eSpT
         1ohCv2QO/WA1JthAYghTEfGXsCD9bG7muaA65BYH3W2ZaA9SnUUoa3afCSLrB7ClH5OP
         1N73J0b4XgmBuNK+OF1e0lrdnLlLJeOEDLhDmNd+jdpY1RmKpyQ7vsBLjJ5H/kuU4y3K
         JJnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914854; x=1797519654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=z4TtwAcIqIPkhBndOEbJC1XiZzOV6HJPRWXtlPBdXb1TofDs6SfmEVUehnZz6yG14n
         QrVUPQAFLWDI0M6KWPref2LdwxzrHM1SDhw/muG4pSD40WnQkR0ytIYIIDOkVITiyBRT
         HIhZGi+QIhJ6d1gpPDg09fl34uzZOSTid4+mLGANvE26lSPmCWoy3EpEG8DjQKGt5VJc
         I7BdTNgdc7c78cuKguzMq3Cr8330h2giioaHSbxYA2WqeDpaB+W0n6aZiDaGqhWUK+Xk
         yDyMpGmCK95qUV5E1HABxmMkZt7htYHA1vntNFaEDr6kLPRO/Yv3ziDSx26aCLX1Yi4B
         wWdw==
X-Forwarded-Encrypted: i=1; AL+hErFHc9359ElwQX5bSB+CxVGuJIKIJHO28TbaTCgE50sQLsIle009LUk+av8mxXIWXdXd0ptz02DNfLoB@vger.kernel.org
X-Gm-Message-State: AB4q+uGOqrv5rrEAQLDH3ZMEusD4M/qPBkvrvy7B36hIGPmh+HWuzdWD
	GljsbLPJYaQba1IN+XjRSNBNoTz90psssyrMNdGmbeEuAhdMYNNsliJa
X-Gm-Gg: AZFdTZcLjqF19O82CFfCqyD5uH5iRbeTA0QlLuSJL38zOZkAY36Tv+z03FKGu6yRkTi
	5GRUV8B6F1qih2iTGo0zW6eDHCwq/5Vwc6XK4OurQvl2mJPTrAvbmxanbuILgmY2Cg6CqPCpit9
	oae+fAjcyM5jf0EtvAYn96hRkeiAUhYOxmeiuYyTupLH+Ny0s7ZoY2Sxbl4l1ogFu0Sdi2xSOw3
	O7c1aWhhHdleVrRQ/WI4PUTNUqBkQVPd47b3+x8L9p/021ZUg216WUT+Z3+ymxwlHHCzx3cvYqV
	/+OtUDHXzQIH1CKUXsAb5A1l390rGnmPAqNCLcR6PoL6VU2plpc4lLaOZ2MNgVWhy2z0L3WcZXa
	sUWrVTd+8CXpYTiWH04qALXEZ4AiuHSJQ8UvOlHKyinbZaHKHOTElm+hGvmTXGHUEnHvgQof+VX
	NY4leq5bAP8hZRfkSStniaKcaJ6/vuhuT1U8G8gX/E+zZcdGT8DXlQ77RbfGTGVuiNwjNMEa94/
	GGn7TSVi4pZvJSSp7+jg2uy/8/VESGg+1oUSWRKIa+eaqByOKhwAHL6SM7i7FN3pnK3fLz6AS8C
	xeW9vl8zWQsPZUsgmKS6vIhsHLOLKpnFDaGVz1WK8ium7Og/bOMaEIGLOzKoi6sBQQ3f5y7V+Uq
	Q/p95XXogmgOZR9DKI2uX5GJ55vYUMAHhVmL/VW7X
X-Received: by 2002:a17:90b:2b4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b86f7331d9mr6587815a91.50.1796914854118;
        Thu, 10 Dec 2026 07:00:54 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:53 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:02 +0800
Message-ID: <20261210150003.853955-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the charger sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 1cc017b7f9c7 ("power: supply: bq257xx: Add support for BQ257XX charger")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 373e1c8dccb1..81448b565a1b 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1351,12 +1351,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
 	pdata->chip->bq257xx_hw_shutdown(pdata);
 }
 
+static const struct platform_device_id bq257xx_chg_id[] = {
+	{ .name = "bq257xx-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_chg_id);
+
 static struct platform_driver bq257xx_chg_driver = {
 	.driver = {
 		.name = "bq257xx-charger",
 	},
 	.probe = bq257xx_charger_probe,
 	.shutdown = bq257xx_charger_shutdown,
+	.id_table = bq257xx_chg_id,
 };
 module_platform_driver(bq257xx_chg_driver);
 
