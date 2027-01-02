Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898745;
	b=CeyPHyeF80FP8rOSLHSjFkF/lpFQaxU4WuBJdC+pm8pf5XOjYczPSMnU3DBzswWQ20be
	 p6TU/k9sMY355imllUKe58odV43v3JcspIQDeN/wJsfrw80Dq7f7b1W/NShENBYlsBCC8
	 9PjV8014fTJScU30K3R1RUuCwfbuLvcV8L/KUPFvroaGmTBdOcXw6P4USAzY7w6GdQd0K
	 gqKRplxtN9hAtOXMoY4/3v/2i1aaB2b2Ruy1VcvdhLOjGzNlSAun3t0RBXkU48fz84GQ5
	 Hfwfz6UrLvQ4trkhZjhVgESYS7Woyj6FThyPS2HfMi7H9HlC6Hf2te6FfRQA27+/1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
	b=tfVpEMlIK1SNdu5KQ8zK84BkY8d6IipU1jQRG7B4ZDiNst3jmudfY8TBvhZmoJUf7X0B
	 MAxHS5L2l6e4T73CemyaNrm2YueNBZjGlRsNOgKAU5cf8Wl5R5ip6k4n+u+Roa+jOTM8i
	 D3cWaSNfynyjtH9MMIyHSoPn6xJAwQw96L8YEITmFLYg+xaz2kmespX8ng1P7UiZayblF
	 zdKGJVZ5Iv0232R/uaeEIsWZQRvlHrun6pOvEfkntP3T4ELFNPitqvYO70eyq/Znmlxpl
	 Wly1pSqmmee5VvyWa9gSpzyMcb4P89NOJ3wXMLSssAuYhufA3yxY00PMUVIJ1RdpPXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzYWrm1P;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB37606A689
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB37606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzYWrm1P
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7a7d28898so64275595ad.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898744; x=1799503544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=FzYWrm1PfuqRQ2CE9MtRDbRHYwo3wAokHrI1z1j1qPnhuCCETxSL6A455e+AxMq+jq
         jqu3P2/ixhCv8Cz8GQpXo6fVQMkDkJ9H+7jQJISy/Km21QtomEiQLfdWqtOkhr7OnH0o
         eYgA1jRuX1EfopIuC956tlQ+Eoy46s1I06ODDYJCUdIRCi8VF3fr5tNfIbo8Mq82UWxp
         HhNwSWRCGl+iSKR5YytxKB28J7lj3neQGB6RXMhXXdRvXAMyQIy8MeWiFlJfOWhWWad/
         EZlHbtrC96Wdb1N0H+65PsnGklgAte+z9huQmz/nkwlKfGU1SHivjdvuRtuCw+fhYMA8
         +WEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898744; x=1799503544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=0xjimVbPTjxOJ92rLtpl2j4MiO6WcrHrXNJQpmL/iUYpoNnL8iNlgRthy4QQUf+pVs
         TG3q8Me7W4+O4rXHAED5fTZ79w+RYpvdrWbqNKGT0UdYnhZQUNKlEZiIzyH/5olucuYa
         LQlLnU6TlvHZq69KZGBJ0Lmo/eSm3o1vVC2/aixWLDR0aoSslxeLP1e0K/YatrYVmhNe
         OHsP6WpZeyds6ri8AL28BA1YHttOKm06yqvRYwKll9ry89BNgGCdUX0nxgFkRTHWes3C
         TrDF5f5cXQHdNC017rqLmfwM306Y5M7rFdLKU67kjqbvU2jnZDj4wSeFERaB/0mcgRre
         RQRQ==
X-Forwarded-Encrypted: i=1; AL+hErG78dRtI8qbFuw4/Dv/tn9Oez2v/EXxk0RrpzhIiysP1yhEohciKvYCCZIwREUhyIh+0czdofixO7lB@vger.kernel.org
X-Gm-Message-State: AB4q+uE30Y0UtLIKGAvHtxFdtQ46eq+2kqMn8Jgn5PW5epc1skknKMJR
	eVm3TV/lTRCRJXGe7RVmEnkfp0A04yZrHDPYyUZfWkautZVUbvbCCnuS
X-Gm-Gg: AZFdTZd1NO0Ryo6xO8SmN4JrfwZ02FMt0ZDRm2bLFzSNBp4L4FLEH193Ty3zTIN9sq7
	9f8cTTSoMERcYcku+OhgFnupgKlkpXTkH1uljH/ZlMld8zchurUpy7Ns9Yh5SW+QcRW7rq4YfIW
	cebhs12HJpbNzmoreWoNNTVVRDysXJijsmqgsrc/xjY7gROe4XDi3aPGcQchkP3bv9fS3JtoFgd
	WhLLrL5sMl2PDKQamb1wogtl/fJ4TXhHGzkpZA2EL3FhKQZQLAjGCWh8ljHdSBU7G59YcKH0LQ3
	kCzvOPdoinOC2dxhvRAN+pl0Ops9CH67Z9/WJKV602qvAqTXquCLOG+9w8j4vFR036MFR27zZuZ
	DCYmgKaqL/XheykpZYPzYIKSd72kbb0wJo/FiubqUobzqPPPysDBBetnsMbCrYDHe+JewbMEtm8
	aWk4hcxON5Y/Qvj/1pJpU0jFCtsE40ujwJcIFYZbFuVuyKACJkaYCY+dBYHRCCK+eYxr5A1J+/l
	+hdSFxF1CSbpGwTl68HtBBG6ernqkNPFM2LqZvVAwjhxFyA6LAg79fjwzPXLMdYyDTxD2CHiODt
	pL/Rfx/rLEk3Sa4R3NViFfpgVO2ILtVWKpp9lMRDbOEigGdN0MensOIhYzSKIHgMB/Mxv4UiLvm
	5AlFpt5hAmJiz9da36Fmhk0VmLITrxXezVJm2AmqV243j89ZB
X-Received: by 2002:a17:902:fc86:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f77210e8f7mr278465355ad.14.1798898744403;
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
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
Subject: [PATCH v2 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:59 +0800
Message-ID: <20270102140417.1204477-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.98.0

