Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437586;
	b=wkFMaX+erPtn/7KtW0cJgDocYU5yZCeo1GHRFO3um7TALL8j6KvgaYlx4LpBPoIKeEbF
	 8v3EHa033K0vMsGUmZy4SGp38/b4cAvjtCj1wilPgZctGyZduA3d1BWtZgAcBlXflppqa
	 gtB+1ivmEzF8c70OXlGLwjYc+6fMUQCViCmEpDMDoNnu301m+yxeCK5VGIRqSYpviNtOd
	 BOG6Up3AAQiO3Hh6j/qG07iHvkn8NlEEPqMp3qE7AVBGonL5oDSOCxQHz3gt66eQj/0Jk
	 geobFRWOBp84iY5DTKF7Kz5aU3drkF1bkTvoQgIjex2OMp+jwywM4bnc6811f6hEo+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437586;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=calJTzrri0pUYM8/syHBvgCc2f88VpiOzmBybcNRxKs=;
	b=cAisI7XcpJmGIcBkbeAyRyxIMN5V7NF4YwRMzIsWJzcICCOTjtiBLyd60ttbkV8+mNLT
	 X4zLrF0nQqjJOegfh8LsXtCZz2VEynhhwmZdzBnpqyFb1OcRQZVoQyBaWSdrSQdPdqmE8
	 O+gX6hA5tWqPuys85y1AEWK0auwey9qPC3u5sk4sHcGsJr6ohZ0WSnWcLik8lcDn3wrQT
	 SwLxxVB32b940j+IQzqURy6Tc8OxbeFIwuFHtGz0qaCBupasIRdum+EhezEXLd0zhWkKL
	 RU0126m6B6/E+gGWQ8C6PEGut08w7+HsDrOi9wX8VusytmS3Z7zMJgjR0/vEHxkk2IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C96606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C96606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc36889656so15846275e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:13:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437584; x=1798042384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=calJTzrri0pUYM8/syHBvgCc2f88VpiOzmBybcNRxKs=;
        b=ViOhk263VLavfB8vV2iyCaBj8wOoZJWaT457WtrBuEzZ+6583hkB0G9UGqaqiWZr6Q
         9RnCK1jpKBrexURY65oW8OYuJn+IOZWp7U3Vv2tMk4nvSpqvQdqEn8r1EsV9OxIqDn/z
         9PqaYJtq2I2Dq64M5flWIw92ErwxBwSgSDyoXIFuHQdnJAx+6WufTPg7VMDlYaIKs707
         qvogOn7uNDuBaIfI2kVZJzWjoonhRLwuO96WrgsK1wGsk/9cP7d2kXMkR21EE2SVcxsY
         CCPS4uJX1cysjm1mJxvWKuFVPuW9fcKB+uTdKKSU6mTxG2cIzpp3Hzl+Ahdiv1plwICa
         pKNw==
X-Forwarded-Encrypted: i=1; AL+hErHgmuKYFlihA4olOy2Kp1gRdsDk62KmtzjUTlZjeaKJ5wSmuBC1UaT3TGAVu13j/GtdQY7CgkUvmuSv@vger.kernel.org
X-Gm-Message-State: AB4q+uHUrhmPpe0pFvjs77pAg/bCbEv5g1ffWu2dby6+xcbNfgAVehG1
	fUyay5tKLhlFzxprLe62Di7iEJjsqOdVhKYpw8sn8rGZMhZARXuBocri
X-Gm-Gg: AZFdTZeLT9hfYG4P5dUBXhZ5lCvv3gsrg1Z9N82R0NJULmLV1IQt+iDnUF0ArO9WO4m
	f2DSzOYTA20bnDU8qyQkEq8UUW5wjnkjM16co1RbwlPjjzDoP4ir6sqvoj8F2RbjBQDhHOxwSP6
	6lJl2ye8TYi35qtXnrCHxoxZSBajXW+yOS8sGc0JCItY/etuNjrebZGqz1f5pgMFqE+SgGsaMXP
	LMEkBrY21LAqf5qqRkRGmkglhQBlmtwL7vrnF15Rtr3iCQWW4hnYFyyscZNjYESKKCYfjZ48g6+
	LCOam49b1UZuHDQVKOaIhT+cGnLsBW7c5hYxk/dLw8dgremLC02/QaIcPGfeM0TToHpeR6WpC6Q
	W9QLXiOz5toVNjhFf0IH17GXdpRV4v8xs0DXqxAKb+QeFjkmEyXqlhsDvn8XGWogmRlQmIHl0R/
	xTpHiRWHv2eakLHy9Vq9xCSpv30FcujxnFaxMxFxsopdqNBuz2tJjQFe24MgB4nfiZeHvNvPQS2
	5/PBa5jTQr25j2BO1hhuUB4/5gtVWDztT3y4dMCw2RqLTjmS9JMGx728xwl3ZlPk91n8gwrnL/C
	UnxSoNO1Z1tiH7xVeE6D1PCrNZkdtR/pzanTip0V7+jYYtNbQqFchW8pFwcCKGZudpY34MKwIRf
	M0ZtefhGO2TUSG4Rn/jDQw98Deh5JdOQSYpzaJsBv5bU42Q0drN1U4PKKpeYoVaIF2lI=
X-Received: by 2002:a05:600c:4e50:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bd936b1cf3mr54540845e9.22.1797437583673;
        Wed, 16 Dec 2026 08:13:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:02 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/3] soc: amlogic: clk-measure: enable the bus clock
Date: Wed, 16 Dec 2026 16:12:57 +0000
Message-ID: <20261216161258.1715473-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161258.1715473-1-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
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

On the T7, nothing enables the clock measurer bus clock, so it is
turned off at the end of boot as an unused clock. After that, every
clock in debugfs reads 0 Hz. Enable the clock when the device tree
gives one.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/soc/amlogic/meson-clk-measure.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/amlogic/meson-clk-measure.c b/drivers/soc/amlogic/meson-clk-measure.c
index 645da75f3675..78d73006564b 100644
--- a/drivers/soc/amlogic/meson-clk-measure.c
+++ b/drivers/soc/amlogic/meson-clk-measure.c
@@ -7,6 +7,7 @@
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/bitfield.h>
+#include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/seq_file.h>
 #include <linux/debugfs.h>
@@ -2000,6 +2001,7 @@ static int meson_msr_probe(struct platform_device *pdev)
 	struct dentry *root, *clks;
 	struct resource *res;
 	void __iomem *base;
+	struct clk *clk;
 	int i;
 
 	priv = devm_kzalloc_obj(&pdev->dev, struct meson_msr);
@@ -2026,6 +2028,11 @@ static int meson_msr_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
+	clk = devm_clk_get_optional_enabled(&pdev->dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(clk),
+				     "failed to get clock\n");
+
 	meson_clk_msr_regmap_config.max_register = resource_size(res) - 4;
 	priv->regmap = devm_regmap_init_mmio(&pdev->dev, base,
 					     &meson_clk_msr_regmap_config);
-- 
2.56.1

