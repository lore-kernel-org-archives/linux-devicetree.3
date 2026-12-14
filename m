Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259281;
	b=siNIBWiNm9ntD03nsILjnXeSsPdmojSp2O0KT7XHLsyUK3OL/Yy0hN9kCLMGwyAB41mN
	 GZjGfxyeVkJACRT/72PqHMWxIZzdcGHxZVxFE9MeBfYlrcyjdmz/BCjmWvLuxdvSLbaMu
	 AhdK3rauHwOPwN53mwF3ambyd1quMF1IluM+MjMEVGhPrvuK7Br8oLaHfgMKwfGqfaCI4
	 npYt3JXCXpAGV/5e/lUK9nBAyss3ls2ONDNU1jiCN6MDXNojsPsxSng2pdYfMCEVM19nb
	 jhhC63GM/tWJB1RdyBsipQk/m2HclABpwqNZlRlVHs4FyJNf8yiL1cIaKmep69pfliA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nY2f2I2ukQN94DcWXoseeCPb08Rfrt78s/BMJgaIx7c=;
	b=G2ln3nyAItTMnqUuNvsxijS4IXFZN9+WEKiFO3dOFn97/9p995BsdyM3JaLDA53S/MrW
	 QcJzjaCBbgzSuAQgB98Au9F9BcOR85dSxdArJGy81iR5xqoez/FCrY9g1KxWvC19sTekR
	 Iu9UmuVmXn1b06S2jTOU7hPiBN5Nq7kpAKhNUXqaw3Yi6LE3IHkZGnYZ0CPD3z44Jg80t
	 gWMRgQ9shafMvZepIboSEvUQxKMbsM29cxvmca94UABP9MijSCq00YXWuLXNzciRCn/a9
	 CsMrXuaNLHG4DsCWICaFNIqiqI26bSPM0ged0chby6wFXKnFhVy/ZrvvsNr0LgRJ3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fKcLrZDD;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D34606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fKcLrZDD
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490d59c3edaso66066f8f.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259279; x=1797864079; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nY2f2I2ukQN94DcWXoseeCPb08Rfrt78s/BMJgaIx7c=;
        b=fKcLrZDDG5JhLpHH5rTv1aolI67M2E2F5iYzHq/NSrSe8fxOszT6hl71Ca0uvG4n+S
         lNY9vSqcrIRRB+9+o6r/6YunxobSf9iMMUJziQW02LrwsolQ++27V5DCm2a1HlRvcGKL
         OqgpT9kG9m3P83nKCxzh/DN8dgrscqsLeEGLMJcdaxNi8tL9F2X8BiJT5AH4tQTm9gwg
         wRV9+h/RMrj8AShgsnhmasbYXiggTq6EOn4Cvst0aLoVY5AALlRbPF9OY1JPWuneZYbQ
         eMLQ4wUR0R64JtDw/5RNYxKVM2ZTlUMsOYKknxK4QSUxQLDQSzYMMw0/r3q7o6HvrKfm
         RI1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259279; x=1797864079;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nY2f2I2ukQN94DcWXoseeCPb08Rfrt78s/BMJgaIx7c=;
        b=zW2bkhzR20CnyaPJAWu3fih0ggY7XCMndh0QQHKOVzM8HA5BkYxGOFoKzBbPS6Sgy9
         mM2bxA9ZY3sa2R0OJ71S/XURjYAZP7LfInq8HCkzJyMvyXQ7c4HB1f+vskO3LHZZ1S6h
         E81G3RYx4CSOB2dQci1PEttM1Sp8LcK3jE4vDSbyUqKuOGRicDp0tx3gVP66h1yVUklY
         frqulxMOv28FOAvSRnlSAl73tEuRIiyYi0PyLNxPhnOwgdgzr0rnuHFVAykIqePeSWG9
         7ni5TmU5MGhp67HmR7OltGjtZeE8yEajsKUZmnYhfhmxnF9D9gdjWbbXYzfGwlhJz9Sa
         Huuw==
X-Forwarded-Encrypted: i=1; AL+hErEmnUzIp+xS1CU+fQVLkGAstWmVdUw0QTyRArWkdd/JoLiXQEg8iANChQvU4pBcryQth56RX0n5395I@vger.kernel.org
X-Gm-Message-State: AB4q+uGDPPKiFG1Rj51Ke16jIXlgqqNFZJ9kmnQN0jj5wtRiR4jfpYGe
	ufYiV0cq1oK+09qB/bCTzWLTmWyfsAKIX+lHOAOVab9sSuMT8Y3H/8U2uNxZXBv7mAc=
X-Gm-Gg: AZFdTZfrQNxRqYuvr3uaHvxGqsqkXM0Lw1J9Ybgrm0aZlxYDvqPmwB8SX5tV/RcamhS
	qC9WoImTPNT14rv2PTFgPb2R1zdaDXXpN+IEYt8oY1hivkYkBgfuPNv+sxhIATgaJWwIfRIhS2m
	3rBKQ12x937TQ1jcEJeaxCtNJYfwA39GOucP3Zp6b6ubP9G40EKvVvHlhPr0zrnEGCk598OLgva
	HMql31SI91aBWN31sdqHRERQtXYV0EdQX4Li4Gge7Zidq7VGe5I8rPFIYwwNx5Xm2OH+MvQURWv
	dknHtshpxxvXNqd487SnPLPqF9yI+pTvCpai1IOR4qHj9KxAANjuuRwCsnDUwBUM+3CJV0al1HI
	7xStMmP7asncYOmYBWjZ123KBWMvD6Ape7TqPfBMtylukVnQ3cDc+i15HnL9jw1YRu6Ll8fad5H
	e5xvp3Qmzn6alkxfgK8fDlu/nqY7XC+IwiIDGDZt9MHNdjfgl2W/YSShuL9BmpAHpwkv/zP5NL/
	ChJNdqKXchAe501QuJxQ2n0qdcE4YsGKV54mb4/7uflNZaB1HY3Rd/JSHGqEb52w4kxySiC7dFB
	tdKPC5v/yTw5Z6+uRrLldek8/lKHUjV0PE/OzCkReSIbUsgfHV1XMBYOKXiGXB52cg2+amytx+o
	lCkkx97sm1nDjP0ztFRVurTn6axsMrwMd3BgbGA==
X-Received: by 2002:a05:6000:220c:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4e8a4a10a73mr486228f8f.4.1797259279511;
        Mon, 14 Dec 2026 06:41:19 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:18 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:57 +0100
Subject: [PATCH 02/10] hwmon: (pmbus/lm25066) Do not scale telemetry with a
 don't care bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lm5066h-support-v1-2-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=4439;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=icAshvnzZdGm+SRLPkIQXMRqXZ8UK9KjIxbmev2YTb8=;
 b=IVb9BgNemZEKcCkahIfOglCi0LWptn7s91d8PsHqPFyGIXa5SS/jKLb+s+Dm4HK3k+lchlTnm
 SCN2+TrsNrqDvXT57kF7y3S9Hbd/5OmLyefEg3OsLfGsxQuTLomJ7tA
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The current and power conversion coefficients are picked from bit 4 of
DEVICE_SETUP (the current limit setting). That bit is only in effect
when bit 2 (the current limit configuration) puts the register in charge
of the current limit. When bit 2 is clear the CL pin selects the current
limit instead, and bit 4 simply reads back whatever it was last
programmed with - on the LM5064/LM5066/LM5066i that value even survives
a reset because DEVICE_SETUP is backed by EEPROM.

A board that leaves the current limit to the CL pin therefore ends up
with the coefficients of the other setting as soon as bit 4 happens to
be set, which scales the reported current and power by roughly a factor
of two.

Only trust bit 4 when bit 2 selects register control, and otherwise
assume the default state of the CL pin, which matches a cleared bit 4 on
all affected chips. The 'ti,current-range' property enables register
control, so boards that describe their current limit setting keep
working as before.

The LM25056 is not affected: it has no current limit configuration bit
and its bit 4 is a plain current sense gain select which is always in
effect.

Move the decision into a helper and document there that bit 4 does not
stand for the same thing on every chip: it selects the wider sense voltage
range on the LM25056 and the LM25066, and the narrower one on the LM5064,
LM5066 and LM5066i. Only its mapping onto the PSC_CURRENT_IN_L and
PSC_POWER_L slots is common to all of them, which is all the _L suffix
really means.

Fixes: a86e9ca4eda2 ("hwmon: (pmbus/lm25066) add current limit configuration support")
Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 742244b86570..89c4b6e39e80 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -51,6 +51,11 @@ struct __coeff {
 	short m, b, R;
 };
 
+/*
+ * Alternate coefficient slots, selected by bit 4 of DEVICE_SETUP. The _L
+ * suffix is historical and does not stand for a low range, see the comment
+ * on lm25066_alt_coeff().
+ */
 #define PSC_CURRENT_IN_L	(PSC_NUM_CLASSES)
 #define PSC_POWER_L		(PSC_NUM_CLASSES + 1)
 
@@ -463,6 +468,34 @@ static const struct of_device_id __maybe_unused lm25066_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, lm25066_of_match);
 
+/*
+ * Returns true if the alternate current and power coefficients, the ones in
+ * the PSC_CURRENT_IN_L and PSC_POWER_L slots, are in effect. That is the case
+ * whenever bit 4 of DEVICE_SETUP applies.
+ *
+ * Beware that bit 4 does not describe the same thing on every chip: it selects
+ * the wider sense voltage range on the LM25056 and the LM25066, and the
+ * narrower one on the LM5064, LM5066, LM5066i and LM5066Hx. Only the mapping
+ * onto the coefficient slots is common to all of them, so key off the bit and
+ * not off the range it stands for.
+ *
+ * On the LM25056 bit 4 is a plain current sense gain select which always
+ * applies. On all other chips it only applies if the current limit
+ * configuration bit (bit 2) puts DEVICE_SETUP in charge of the current limit.
+ * Otherwise the CL pin selects the current limit and bit 4 is a don't care
+ * that reads back whatever it was last programmed with, so assume the default
+ * state of the CL pin, which selects the same setting as a cleared bit 4 on
+ * all affected chips.
+ */
+static bool lm25066_alt_coeff(int id, int config)
+{
+	/* Every chip but the LM25056 needs bit 2 to put bit 4 in effect */
+	if (id != lm25056 && !(config & LM25066_DEV_SETUP_CL_CFG))
+		return false;
+
+	return config & LM25066_DEV_SETUP_CL;
+}
+
 static int lm25066_probe(struct i2c_client *client)
 {
 	int config;
@@ -556,7 +589,7 @@ static int lm25066_probe(struct i2c_client *client)
 	info->m[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].m;
 	info->b[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].b;
 	info->R[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].R;
-	if (config & LM25066_DEV_SETUP_CL) {
+	if (lm25066_alt_coeff(data->id, config)) {
 		info->m[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].m;
 		info->b[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].b;
 		info->R[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].R;

-- 
2.43.0

