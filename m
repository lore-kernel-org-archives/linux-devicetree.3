Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673112;
	b=PT37/+ihsOTLI96CYURB3toBIFHYQ7Nb0MJizQaabDJVEQoHhd4LnOUQOoFdGJCj41LA
	 M4boRgp+BN97i15yU+uywvy8iwKRGHkMdMgU8i6v+KEutiWI34F7haYTyf2zlrfjlFJFI
	 G9zQP0Y7oEoYjERahganEv8YrI+K2+FWVOpXYUoTbIujI0CTy+Lz2W6OhjNiaXiesOuHB
	 RUO6r+5WIpmF8nLvvXYazLaSS+VN1aflanXCbXAhpL1AmLo+ZzjtPHeCtroyVYuUggJul
	 lTxeUVo6hB1T78u5LGm93ScVJmIWmM6ZKR1HKONQM807IQz03vUMW7LdZCH7EKk0Dhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673112;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AkKSyos9BpZvoQEs5FpFrE/CpK1+D9mYYxlBRKi5NC8=;
	b=DTi5t7vAHUAlg1To7erKXH30YnhWtZoZD9An9m/ne/jXMC9f1FWJbt/lkYZ2yUpz1lvW
	 c2UT47cIT+uONsqovok8vugizETN9C65VfNYXZ6eQCrvBkWHxhtqhz4tWSd+UVSoLu9Uy
	 pPsWQl41cunpzddDTaVCfMqDWz13BPrP5CDCoxfM0xKnx2aGR5IG66jJYwYC+x1OA9eGb
	 LckKoFixgwDOLXs7B8iKQM5VBpg4E/+z4SAvQiNCbyLLFZCcnf8JD1D92vdq35bCyzay/
	 EF1sMtFZhfhgDeeOY/yzUMiIpAvo74JGmgaWprUTWyDO4WsL8mt5kqlkU0rbrYBtCig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E9B606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E9B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec860521d9so2138066f8f.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:38:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673110; x=1798277910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AkKSyos9BpZvoQEs5FpFrE/CpK1+D9mYYxlBRKi5NC8=;
        b=G21fP0n9U/8dQVsJjrfT+L/4/Wzk0kO3setz9h42yc14GdgOTHU1eUuLHXMIKeplJU
         3xpYMSJ+grF8eFzs4XibsvIGGuidCQxk1fFtI3jggKh4FlNCeHz63+WFPX19R99cmB5n
         5Era2RK8MxTwL9hP/iUheg96XbTfGObvzn2NF6KsK4wG74mABRs5rXmghr1OHF494iKP
         L+toVFE2wOT/VZcRGs8VD7XvPXyfJy00ZL69KUhRxB4ac309bD/AufQkQhcpDstt+HlG
         Umef2w6lreor4yMP2af1ZU6dQkwFD5c7C8qO6Ci/lfE/dHyQnhF522DVUVF2DtxMfmzw
         o2/w==
X-Forwarded-Encrypted: i=1; AL+hErE1H8yMk9ApTkkGgzI1nLXyG9o7s6OEKwv1JFaGunJvrHFW6ibJkGbBKzlT8e0EqHYNNwu7MSth6KJc@vger.kernel.org
X-Gm-Message-State: AB4q+uFy6GZaNFDKCpDzg/Ac6r5NLyaKAtFAHIWAQykvDKjB7EQL1VUB
	OHMr8knAbvyF8a+9/pU9a5UjIJ/Ieewngxclg+pZfkApwful8HFq0OvV
X-Gm-Gg: AZFdTZdDA6G8ue0GaoVQ8JFpAsjz2UL/Z9EXGfg5zva0Qg7bICOviJg4kfZ/q9WuvdT
	T7lERlMeG7tWMI9gOOoY3SQtXMts5j5yPm/qfFrVwluXdmuaEO7EDl0M0m+2ipW9d3PMm6CHnyF
	HoiCTzjD7j5AI1tBhl2b4zoYCl3BLcbE6qwMoVq4M7KtfwTvqeSrLdLYWosOlSQYpvpUq1ITqY+
	anj+uHALEHqq+U7zUfLrDUy8/EtBbjUXlURT36qbyGks3RWJ8wOVE6QMX1vhxCahriOIbVWmalL
	gRtpVwaOF9mcwy89aCuQphwxbDnU4XlXHZE6z56BP+h/RtPmTlqYWxxpv1Xh7nn29FfA1NHYAfA
	aap0IHWz8/RZVx9rNFyDnRbf3d8yCL0ZD5JtI6QsqcJQitLrCOaojpurFxYckRrWl604EVwQhgr
	Yx0a3LDehGmqehBgGRamSvcpNGW8A/b4ko9KPEzvKn7r36Lg8+2SRfSpx9ibMx4eKKsNho3fEKJ
	LTzrV5lQ5F1URhZ8hu1aMeJi9K9iClPUMJO5J+J4N/PGHY2CyJm/1C4hWlTXErINtsbBvltL3xA
	ggN7S3SA5Ww5u4rsjM0Q9ODHurZDdfQ3khhQvvry0hKY8oGFhO1ADXV5RB2piLO5eP/2gWAsJnx
	WxwFbPcb+gJi6ILFT1NKehkADNJgWAuhuijYrdw5o3x9R+mecHuBItbdhTDNcnOZwEU0=
X-Received: by 2002:a5d:5f84:0:b0:4ef:21d8:f24b with SMTP id ffacd0b85a97d-4ef21d8f439mr1119197f8f.3.1797673110480;
        Sat, 19 Dec 2026 01:38:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:30 -0800 (PST)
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
Subject: [PATCH v2 2/3] soc: amlogic: clk-measure: enable the bus clock
Date: Sat, 19 Dec 2026 09:38:26 +0000
Message-ID: <20261219093827.1038690-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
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

