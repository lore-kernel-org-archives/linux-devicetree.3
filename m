Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062390;
	b=GpPT07quxnGGuFlwbFPXgNz473PUlGEfbgIRwxpRixbEAVgHBt+0LDPKWPcwdvJg21lV
	 jV8HsZPkPs7pib1yHhxdJyN6/PxGUckbAQRYuhQ20Sc3tec++TBKGyK/w+NV5OlYS41JG
	 1gBIRB50DL95Vy7U9C8BgWDbIWzWKzlK4dCLNc9dNF+lWZlLRlVIs/j110mI7XfCG21Ry
	 PWLtoCBMWliXMxwEwCSLCy8JpWuN441+yYC6o+gZJNVjPwy9Q/emSEY0C22SCSY62uSRS
	 krh4MM5ZL2NPvln1bexFvGJ5yBTQITxmhA7DG2sufg3XyQt/5jiRi4JrO3QNK9osvbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
	b=gWJNiO2ovNlQ4kFJxM7aCMGwRrKfAdJpR1ZqIAjlBdOX6y8c5dcVlROIzE2xzBYNRLQ6
	 /E2WqmJz9c1P3MtMcpK/r8a+5rnWvWCr9SIXkWo8mwhgtfLJhRRJlbaSmncKwh123dRYz
	 sA9PiTouHo51tllEyF/yA15obTfHn4xEoxCJaaLbobzGDPmfoHLxox4KhuRmwt6f9bN4x
	 6ptj7apet85DNFERoQVrWE6Z+bNipFlxPzt83Sdl7Ug4pumgEHTImQmYixT2b2irBGtkt
	 +FD6x22xpjav4gVskNxH6APDee4Yz/Tm8dGfppQoJk4umpA3YB151/5kZZhYWbEIsCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AW5u6jrI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9001A606A337
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9001A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AW5u6jrI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so49045185e9.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062386; x=1796667186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=AW5u6jrIwEtv5eC+DKMh/HFnBZggP6/O6gJMdmfK/2t9RIlHKZXVzKOP3bATKL0Ulj
         CvaDS3QLMwxh8JmfgJkbwZJxOMZwQDcYgdYCewrVQuT909VYZFA0HRNT60JukrCOKOzJ
         iWn7ceuNQcudgz3Nw3lmFFl/f4CZnPn7OWjsRGMpkJ5W5ERjHtWvca23e0mSS+JXlu3m
         2l2fb3SMYXwNJIgGEntFYsMTyEiY6dFlry+Fvn8zJCHkIrCXpRuLV6Dgsq3ZSlG1FuIL
         5buFuckC8xzLtwVebRzLb2bU49GUZj3NxY1imw9eJVykkFp/eROV8OmHKbd4AyLXfKQ0
         mP1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062386; x=1796667186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=i2huZJOhtrXGe1xErAy5U/HTUAT0PK2eP5t62ajTK8rqXxb9K3piOnKhF6oCMm1Wl1
         0UcFXneBKCl0sgw/rj5xEhpt+PygnL1Czc7yufz4aK8VhCB+AAetYN7R0/9mnAvUZB8V
         B+St3hUpZ65D3YI+K8cdm9PQzS5twbbp705vlekAmcXfIC4SszCHsqgicNnbdn6qNDxa
         xAERt5F+lW4JfYUZiXsDnVFVvOrIZJAF7fC7jpgPU9vnuKlns6uUXv4BE+/WWSL4MAgH
         eWYp5Ixk2UxiHktanda2Rq/MXykE2SsvLcjH9srPHpxP3gjrj+DoT+KCZ1dglGZcfWPT
         uHAw==
X-Forwarded-Encrypted: i=1; AL+hErFDbSlbrT0ffmNva0By1Ji+A+1pVaJcnVt8zLB7Sx5ic4cSyCalhI+Z8wYWW8l3VEtvDP/L4G6sGfOB@vger.kernel.org
X-Gm-Message-State: APuU4Z/IVVvvMA7Q6gEyWJHj1OmQx65Go9ZsNlKEUokdkfe0VkWVstNB
	Bm0VO/Qj5K5cZ3pS2PfWyOOFxfq1Z+kBzEAd2ET7HixTetlJCKsqrkVw
X-Gm-Gg: AZFdTZfEHSX2Krp0VJvosJXSgfUzHJuWOMdfXzMzWmOfnli2uxuvkCUh7kZhcOZ+yIG
	7P0rGEJG4j9WnUuzxalRY3+2ZZ0VG0iqOrd3i/F5OTVrWbdNGj/HjmLxYo+RcVXikqLWrMtSZBi
	SVIy9IzKLNIBdC+CvIqQyUIDHkPO/ZagaJMWIIpLNkz5sqQt1ljUAijgyHypWv5OuuwgBy+vVbI
	StMLcgK9VvTjIiPzZiwqQHCHHLKxLQfZmIc7PS1Nfh6pdFHAJuq0qvcdelg9Zpw0fcyIn1TqpSW
	AYIi4xJjrDOsbfBGcMzdrRnrB7Oo8hEy/85q3O9e7C3QOCcZ3PIkJond5fjtadDf19RysCs793l
	VyehpfAsk41eEcmN6hgnr6glfqV+PBCkfE+HLSQ4fkd3l3KR7b0ttXUwaG7XlD080C2JbzQEDFs
	tvZVI2yxZk6UmAPzIqXkoMlltMJQepFZrfwHMRUh6Fua2Q6SlN59r7PpquFdBiFioxIWbNesN5w
	8PNN82OjXwddqtk+NlGWyQJ7cOoPrdA3tBuMTnJXV6Nw7Ztez3O2QHcSTDs2+xitV4M92xrBfsh
	TkulChf9i0ThmAo18P5V8GPagoq4A2kTsRpC8OW7TaI0OHWZ9A16nwxZKxfBljbU8+HIWRnnMdo
	t8CyR1PxYusPOp3Qy/pEZlRk01cUSuQdsj1u00Z5cV+1bNf2UVqFxrW4=
X-Received: by 2002:a05:600c:6708:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bb88940848mr615457285e9.33.1796062385822;
        Mon, 30 Nov 2026 10:13:05 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:05 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v17 2/8] clk: en7523: use devm variant for clk_hw_register and fixed clock
Date: Mon, 30 Nov 2026 19:12:47 +0100
Message-ID: <20261130181255.693022-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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

Use devm variant for clk_hw_register and clk_hw_register_fixed_rate
to correctly unregister the clocks on probe fails.

This should never happen under normal condition but it's better to
handle these cleanup.

While at it also switch to dev_err instead of pr_err for register clock
functions.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index b38d7b5dc0ac..ae34506ce211 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -651,7 +651,7 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	if (init.ops->unprepare)
 		init.ops->unprepare(&cg->hw);
 
-	if (clk_hw_register(dev, &cg->hw))
+	if (devm_clk_hw_register(dev, &cg->hw))
 		return NULL;
 
 	return &cg->hw;
@@ -707,10 +707,10 @@ static void en7523_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 		val = readl(base + reg);
 		rate /= en7523_get_div(desc, val);
 
-		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
+		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
 		if (IS_ERR(hw)) {
-			pr_err("Failed to register clk %s: %ld\n",
-			       desc->name, PTR_ERR(hw));
+			dev_err(dev, "Failed to register clk %s: %ld\n",
+				desc->name, PTR_ERR(hw));
 			continue;
 		}
 
@@ -755,24 +755,24 @@ static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 
 		err = regmap_read(map, desc->base_reg, &val);
 		if (err) {
-			pr_err("Failed reading fixed clk rate %s: %d\n",
-			       desc->name, err);
+			dev_err(dev, "Failed reading fixed clk rate %s: %d\n",
+				desc->name, err);
 			continue;
 		}
 		rate = en7523_get_base_rate(desc, val);
 
 		err = regmap_read(map, reg, &val);
 		if (err) {
-			pr_err("Failed reading fixed clk div %s: %d\n",
-			       desc->name, err);
+			dev_err(dev, "Failed reading fixed clk div %s: %d\n",
+				desc->name, err);
 			continue;
 		}
 		rate /= en7523_get_div(desc, val);
 
-		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
+		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
 		if (IS_ERR(hw)) {
-			pr_err("Failed to register clk %s: %ld\n",
-			       desc->name, PTR_ERR(hw));
+			dev_err(dev, "Failed to register clk %s: %ld\n",
+				desc->name, PTR_ERR(hw));
 			continue;
 		}
 
@@ -1103,9 +1103,9 @@ static void en751221_try_register_clk(struct device *dev, int key,
 	if (WARN_ON_ONCE(key >= EN751221_MAX_CLKS))
 		return;
 
-	hw = clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
+	hw = devm_clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
 	if (IS_ERR(hw))
-		pr_err("Failed to register clk %s: %pe\n", name, hw);
+		dev_err(dev, "Failed to register clk %s: %pe\n", name, hw);
 	else
 		clk_data->hws[key] = hw;
 }
-- 
2.55.0

