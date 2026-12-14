Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259284;
	b=z0QxGwO3I4obkS96APa/NHQ9/Fqo1DIlSbwqJuol2r/OnQWfD51Yug7G/1iEJhvbrlYH
	 RHL14Vt0++jz8PuYkWUzKHWvIskQFUy5W/70f3k5MeipKI04YI5fGeOqcGybma+8CKARW
	 AjinUDT/aoOnRYMTKYUj1ALT/J2LZMWPS5Evo+eDIZ+V3vEytEvMnD9TPcRMZ5krRQRrD
	 IXTZpCs9x9eVS7uuvF2zcmeq/d3JUE/mLupo2hEizrFMpNzv+GfIGYojkB1eIJzNi8Ac7
	 wktGCQM2TUD0XCgxQtMSjYRNQ09iOQbnNJRSVxe1ZvOm4ZhtnF2ODazEzHImHrKjrIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
	b=Xfsoadr9YIqNht+bhW7PwSVUK9nWbTXcecMQggsftSFeuuxqN0MnkUMa939X50R75kh1
	 yRF7uJsppkwfABFN6ghKy4EHdtMRgad87CCe31DuRYDFm+Gdm2t6Vt+pTocGW0iL3yu3n
	 6YR1ZHLnbZSoJd3Tg3Bh8Pj1ic9i5T+R0QXzh+ai6KH8hV5I+L+fofa244mLZygo4Njp5
	 gghi0xzavYfpiQ2sx/vSieCAzwlYDOebKF6OsQgMny9Cv312vtgCOYI9VJJSCVMuoqogK
	 vb3erzWc2NPinQFv24GdZ+LXFQ1pXktJWwToE2MKn5cwZwg0G71jqYNWSn3h25UESiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fWFocWja;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF91606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF91606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fWFocWja
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso31227575e9.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259282; x=1797864082; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
        b=fWFocWjaNWUyI2cdNF0GNiPbRrtowtu0apCJ7X1UK6LAPE3D4S+Tvd+pcu9CfX8CBs
         32NVsiV990Uww17Lgd+hi1hqhQXUDxxa+qe3RcU1pNqPkMQc6Y8HEPGwNO1VrPdiTJXQ
         x5CAJ7RIZaR/5pn5v+BspOiYcyZX4Bv7cU2u3RsTqF6BeMNbTqpbhjdLtE2+jAzvvvoH
         wGd+iXhuQxQySYcT1wVeDVi+nrF40wfFWY/prbd0yQmssknDF9aojMNWOOU8iyulnaM9
         UQ0mAdCTtTmjpynmmqtqeLvwoprVVmLHlSzJVbYBSxKRMtrN0Cu7ZBNg7eSSJIxINCC3
         6ivg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259282; x=1797864082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
        b=MhPvJL/hCtfw1TWpAmref7jvUSBWW4pFADsNkOgz2EKCWqZ4gE1KeA/LbY76XbQybF
         vfaukH2DI8VaJvPA3iMoMWPncejflPHg/nVBjnDg9yY/1x8uM7eN+lp3BYrJgd/y70vi
         h9+L1eYaroRzaxTuSrOJL3JFd2JkyN0ozdZkrMrkkSir458kLuDkG2z9WlXZVQvS8nVB
         a9zRdLsS0Ll+CB0ew7rfaMm4aDNszDhNY82Vp7/nwCV1S0JWGJng7nW/vv2q+SnCXpxC
         zwie06WpOl5H+DHdOkptfKlcxj8AdfeqoV7N0j9aMlIwaCSbQiWPKg34CwbxpXj3a5u1
         z8fQ==
X-Forwarded-Encrypted: i=1; AL+hErHAdGZsnLepoeXRVKQE6p452ERuAYdcrXIPJWaCTBidOZHudErFnaJy3ICQEySsznj0GOcffPT8eT43@vger.kernel.org
X-Gm-Message-State: APuU4Z8o77fBk78QQbPyALZZuQROcH457jphfx14o2TPCaFs08DZFP4O
	ng40kqH2OOPCMJr8sJpxyFFky/GKhHpizYN+LUOMkdCkI8bJoR45TzguHl+X72J/0GY=
X-Gm-Gg: AZFdTZfwEjcvcfMBCEMyQknxtpI6mZzqaesg4zTW85BXl2QG0UiK8i+HuBMIOkNoFwx
	nK7gBEPOuRBK8blqGi7kPh9zK/xO7nAW8kBsU5U+QyVQFUlzCA0SwOOGLsznknH30veXMWKTgGD
	Ke13D/5ScWVozZiHQp9v7XUMVZ2kVglNWy6ts7c6MHJwDT1rjgNcdX4K7WL9Rh2cP/4NzyrPfIJ
	5EIaqHE9xayZ0vKn8d9ZDb25EYqnqz20PZdE52XKTEEIiGIxJQgfshe6ov/hqI7gTtH+dtsHvge
	Zz4I38cDB5HCSYgZG2HIFoW0FZzI5oJPC+BMiBQ31m+6FEvBCkvb8UFDUJKiFU1upsgi8Vset+g
	4CW05u+aK7/GsmWYs+SsIn3EHGjQZVBRrkqKEwng2QWjLJ81Pw7+VmZfingv8u8mesjJpxjUJgE
	MXR6gyXIOUDt/HxV6bcmX9Clx4srkqa5Egpzr+1GcRNxtacvzEapR3Qt7iLuUyb7Kk3/Fpd5V3v
	lUqQkaEXvjMHUNii5+QodE+wg94I9yL57+CAyYBz28zsRj/cqQnCUmOMJu/JT4T4khQrRY7hidL
	M5jzuTTU8xYCfAScWsnXWa3WcoydgtP4Du+/gC/l7Zd8w5xJryxtHLhR6je2E35jX9MYzKyy+aa
	zQQBApkLs7YA5QPxlpMqHOIWRMQ8YINPDDRaQwbvqrTi5nHUYeK1NiCCDFRc=
X-Received: by 2002:a05:600d:110:b0:4bc:39f8:eaf4 with SMTP id 5b1f17b1804b1-4bc39f8ec8fmr73019255e9.4.1797259282144;
        Mon, 14 Dec 2026 06:41:22 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:21 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:59 +0100
Subject: [PATCH 04/10] hwmon: (pmbus) Add virtual register for the VMON
 average value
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
Message-Id: <20261214-lm5066h-support-v1-4-d8d49ec150d3@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=1603;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=F7UCYUU/YbmL9fuSulx9cfAETnuolAxaRFQ2BQg0DRA=;
 b=6ilNwJzRly5PeTgR94D8sP/5LCePOojKVuky4pc5RvT7Sqec59BJGcjSCeKsPji27jogN6oWC
 XW/g/Z/gtxfD/XaNQ6RKEeq7SgVOfZESptg2IPfZUek7PuDIcfEeTGZ
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The vmon channel is the only voltage channel without an average
attribute, even though chips that provide an auxiliary voltage input
commonly average it the same way they average VIN and VOUT.

Add PMBUS_VIRT_READ_VMON_AVG and the matching in*_average attribute so
chip drivers can map it to their manufacturer specific register. Chips
which do not implement the virtual register are unaffected, the
attribute is only created if the chip driver returns a value for it.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/pmbus.h      | 1 +
 drivers/hwmon/pmbus/pmbus_core.c | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/drivers/hwmon/pmbus/pmbus.h b/drivers/hwmon/pmbus/pmbus.h
index 5525c048a810..120d324809d4 100644
--- a/drivers/hwmon/pmbus/pmbus.h
+++ b/drivers/hwmon/pmbus/pmbus.h
@@ -191,6 +191,7 @@ enum pmbus_regs {
 	PMBUS_VIRT_RESET_TEMP2_HISTORY,
 
 	PMBUS_VIRT_READ_VMON,
+	PMBUS_VIRT_READ_VMON_AVG,
 	PMBUS_VIRT_VMON_UV_WARN_LIMIT,
 	PMBUS_VIRT_VMON_OV_WARN_LIMIT,
 	PMBUS_VIRT_VMON_UV_FAULT_LIMIT,
diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index 82dac2c6c579..34c65132aa46 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -1904,6 +1904,11 @@ static const struct pmbus_limit_attr vmon_limit_attrs[] = {
 		.attr = "crit",
 		.alarm = "crit_alarm",
 		.sbit = PB_VOLTAGE_OV_FAULT,
+	}, {
+		.reg = PMBUS_VIRT_READ_VMON_AVG,
+		.update = true,
+		.readonly = true,
+		.attr = "average",
 	}
 };
 

-- 
2.43.0

