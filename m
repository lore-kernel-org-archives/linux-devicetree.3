Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097650;
	b=jbaTYU09gWwOFtuQApTub3oOOHPjmW4kD9hBDcAXQs3Y7IXum2U+R7rL8j0JuEr/pdzr
	 Z4ZxOnQ9/GoUrH8e6kVwPLhvhngE4UqQTV5O70hnQW8jJo+5/g+e3mco5uiGF44S9qH6b
	 Y0IMWCngln3xMzdHj6KiP6hTKBeM7xi311KtQHbX/D2P6y9uv51+fN7UlEOZMteBjlSxw
	 EvZ3nY5WgI7k1OVz+/LDdU/pfilF/0TuoKXFY7+UHwUDm4DirVukO0lf5If/FhUkCiw42
	 yVWC2hdYhM9hrQy8HDDEAgsOKKDRZu8EaJ5AEEoWr4HkBXdKmx/qpy1JO6YLpBY3fEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
	b=AeaYNHC5umk5OjRPuu7G6CDaEgLMFor8Cz8sTCcFh6PRfph+MeK/DYGo/hjkyX1xXT+9
	 gUTT+kClwZpgSQ68Bx7Sseli0+eVD9/+3z31nz5oY4t8NOG3M2OCiHWubbDTgLMSDeDlp
	 xtHnDFWhTB3BK+wfdub3LcLqw7DG8yD7DDvZ3BIX1Ghtnw+PTl1KIBqx6KpzmPkI/ABRQ
	 T7odhUXvur1Qd+Q+6QY7RkTfZm9ApTtrYXsETSnl5lrQ/w2r+MgVF1QQOL+/pPL5eqRfJ
	 TEvFHWBm2M/uOpOBHqOxEWx8SJVFmVRv+Hjyc54vYfg8Pp9ZJUqRqKT7iC38U/d2cuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4315606A324
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4315606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d03109f4cso30738eec.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097649; x=1798702449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=Kf6VjN0eXa11n+P2WOLx400y0qlU1wbHvo/ZMkZe66jfqRXOJbqC5xBOfh//PVgu4s
         CO7WMUT+RZZfxG2zHFZ1weHVCDGFO10+ZjuBgJmHv9knW6bX9Hi/eN5gX+Oe4p46bFbb
         KcotzJ4tLpCFAtXuSZpV1lJflKGSIqsXwBpudo8moJFAy6Xa1TGlrEsy99uGcct1SRuL
         dVKjIlZ0Su3sbtHmanFCqPpklhIhAnpjhg24XY8oi0gd3Om5PLhomxZg4k0sEqtlwTO0
         yLDil6q1eMzF7FJg//j55TXMJYhPJDdskK222q9HbkGTGd9dH6pWm4eJTWQHx9Nci+2E
         tbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097649; x=1798702449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=EkWR+f+ZhnVgRDbK8vrxicGXv/dQ90jQACxZNXGS3WPujZDYwm8VQmJLfiob32vwRH
         tbFeh/+IIswgceU9exxrsAzGgTzjs3uBnCtUL2pIz9oYGrgCZYyGVKU1ixoPcIZU/0+/
         vRTEiJY92YOW+UNwhOB8NW3S4QViYenHYty5uj9uqETUSfCUgs/qb1O866uBuOhwRn1o
         8C6qCdlWErsdMTBSt+ZqexQ1WfphRaXveYnFupCDbU/CIxuIBuR+FgHkkPydeNsvSDlH
         zsccrEWKscgzn2i31WxQlptgkGiBkwcQV9/r/pOFEXm7C9KK1y9Q4Ray/1V8qBrAk/HC
         VPIg==
X-Forwarded-Encrypted: i=1; AL+hErG7qMxBqda/L42sZfGI2TGNTmEs5aswcaf9zfz0TajhnVZwxe+eljl+jTwrZv/tmmlc5TWvZCTizjV5@vger.kernel.org
X-Gm-Message-State: AB4q+uEpg9skKT66Qw4bPw8eOlCbVNszAQPtotkXRSQSO3ILsrzqQXtp
	7IkZM4dTEKLq+uSQ4uMfeuDO+/weOCqx44PavJO9qCsZc4D70isHfoZN
X-Gm-Gg: AZFdTZcy79QyTnOXS/aFfxMUK8xCJ80VevVii4UouS4mbWagfP7PckKQ5Pb5zQRvBZX
	w8TqYH8+KNmYshw126Tt95MYMd5PZ7vLtes+eLLo0EilZk9HG9Q/BSFTPdkkqdVt7XuZ2sEBf2V
	dVzil07+ipBkakEPbiS4qi6c8qfknPUulHxiYcYueYCPP/BfF7ncYy/fCEwhFHprjRvHXXhPTzj
	5J+fZgVAAPESUy73qgdoTzJZADfkWGNHNHBEkGTFgaG0bbjRKNM6T+dGafw/JUIXeUcikOTbhDq
	yaYyChLNKvT8SAzAB6uwRHFGE4HeNPoEbSas5KfMNju9ni4R/C7wL6uce+Q4zUyCuor5P5F6nKJ
	z459yk9vdf3W0M1/sTd7YTaIyO3o0+CEv+joWQZt3A3iQxLUpsl9oB/MRlBeqwMWHdMyJZ0Rm9v
	67MI4EY/GbILZMY8z1c2KLpHMRgQVQbRH1ppcxYRmXrmdaemKZrpoMjk+/Rq99sQy4CkQKgsunV
	Rmu2csGXH8NIrCqeY6stWrNGDEQuq0IU7rgGPF2HDqC5gKvI72poyY539+pQYdhcfZotXjyGOcA
	dNzGATLiQ8RK8AhNPJXERVFMIJ1zYysjYgqNpmqkhPIVf+HZ23LOHRWwHLkTZ1dJE4XOHOmqp/X
	5or08J5Gn0dFIcy2zTi+6cp28Tl5MJRX5h2Mp35kBMA0tcgwPWyvnlujtcIL1XfLikQ==
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr10537789eec.6.1798097648923;
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:56 +0800
Message-ID: <20261224073316.285601-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

Add the PVTMON acquisition reset of the BCM47622.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/reset/reset-bcmbca-pmb.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/reset/reset-bcmbca-pmb.c b/drivers/reset/reset-bcmbca-pmb.c
index 80159b92de88..c5f64d88e03b 100644
--- a/drivers/reset/reset-bcmbca-pmb.c
+++ b/drivers/reset/reset-bcmbca-pmb.c
@@ -16,6 +16,7 @@
 #include <linux/reset-controller.h>
 #include <linux/string_choices.h>
 
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 #include <dt-bindings/reset/brcm,bcm6846-pmb.h>
 
 struct bcmbca_pmb_reset_block {
@@ -110,6 +111,28 @@ static const struct bcmbca_pmb_reset_variant bcm6846_pmb_variant = {
 	.num_groups = ARRAY_SIZE(bcm6846_pmb_reset_groups),
 };
 
+static const struct bcmbca_pmb_reset_block bcm47622_pvtmon_reset = {
+	.bus = 0,
+	.device = 2,
+	.offset = 17,
+	.mask = BIT(0),
+	.deassert_value = BIT(0),
+};
+
+static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] = {
+	[BCM47622_RESET_PVTMON] = {
+		.name = "PVTMON",
+		.blocks = &bcm47622_pvtmon_reset,
+		.num_blocks = 1,
+		.assert_hold_us = 1000,
+	},
+};
+
+static const struct bcmbca_pmb_reset_variant bcm47622_pmb_variant = {
+	.groups = bcm47622_pmb_reset_groups,
+	.num_groups = ARRAY_SIZE(bcm47622_pmb_reset_groups),
+};
+
 /* Best effort: never restart a partially reset group. */
 static void bcmbca_pmb_reset_cleanup(struct bcmbca_pmb_reset *rst,
 				     const struct bcmbca_pmb_reset_group *group)
@@ -208,6 +231,7 @@ static int bcmbca_pmb_reset_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_reset_of_match[] = {
+	{ .compatible = "brcm,bcm47622-pmb-reset", .data = &bcm47622_pmb_variant },
 	{ .compatible = "brcm,bcm6846-pmb-reset", .data = &bcm6846_pmb_variant },
 	{ }
 };
-- 
2.53.0

