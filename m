Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977924;
	b=bKIkutrPtmNec7qNevPShcwdc5E6GbZomsG47HV9M7r0QS+3O8YjYbpB9cGvahTvy1wR
	 Jk6AKVpEfuPvR3Zam1294AUejWnqMY1ZgHS4ls2yFzCP4nk4/DndZZROv+m4BArTrbbrm
	 mfDhL8gC077/6z3dd1Ef9cPdG0vsnN+0+446lcoeCkb/ggvtjRjM1zrHKppsinBZyD+s2
	 xEbisQtDDEv2NoMtHnRxjUDv9lCD9fafAg7Vv27L4Ab3o9RIStIaE4w7eal/L+CZuZoBT
	 55vzbqCfHdFZwgN/5nmmgxmdM+Ka7YIvlHvlUtgzIPZaaxsUZQmk5K5ucqhVHFqdTtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YHoUwj9lV8ywpBo5dl82J/T1B/WICq7DNP+hXSjMF7E=;
	b=yQIBAk9t9ZyMyYu4Oov4wMWYhCUzg0wyc2FibuRzmfWI+Qhqiks7InvIiyQExzkJL8u1
	 LGqGw4wjp0Q2cQVc9xWRw2UNOBDgF9i8OIqalOtp38LJteMcppmnJdph+KMtTG0mAxKaC
	 wdcWRh7hEyRtbnsl3GWFXUvO9hxAyFKj9AFyv+3Llr3uQN2SdoH510F9F16vpPzBEolt7
	 hPrJlr7yAJj4KEkpkKHE3XdvTy6X/xCo/oztRsfXGkKLd8XfRi4DfYY2EoZsMKPWCaP3q
	 va0KJsD+LaK0GeZ5Z+xB+N+9laggvFR1YzdMUBug8DvGvMmtGI4+qQLuJrvBcgjT1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSW4G1RT;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F1A606A325
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 18:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F1A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cSW4G1RT
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso698862266b.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 10:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795977922; x=1796582722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHoUwj9lV8ywpBo5dl82J/T1B/WICq7DNP+hXSjMF7E=;
        b=cSW4G1RTy1r1L3B2DE8eYCranyAI2rxk5YxEr02aIiXQ+HlRoF8DKVaoneZ0v3Yd08
         SIkzTbvE/LbXyXLYa8aB6p7hNwhmU+SKwYzh2HenESkKqpoLlmlKAWlGOJcufjeb1T+m
         NFwk+XDgafJZhL5y003+LyTGChXZIE4jmgTURfWIpHDP8ZwoXsO+/YdUaiPZj+Pc/oee
         3n+OgyG6zvaYPXhElBGi/gNSCVJ9RwJt4TBLsV4ZYmh3eu6Cv2fxMTD9+yQk7YMWsI1L
         UIup6/C6mRu7hp9tdZIW+jh1v8VTUybwdIQHhx/HYlac/GqqGArxE1OKJwQ8w7OfhE4C
         DSdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977922; x=1796582722;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YHoUwj9lV8ywpBo5dl82J/T1B/WICq7DNP+hXSjMF7E=;
        b=ZFiB/641ig71ha4J2/M+LllEg4tg3/CqZFzenrt2gn4pFZ+EUT2tRcoBZyKH5Sb2x2
         +PAqJLHWY05wDxdVbPMe1LdeDbuQLtOv4mkAc1KZtFRuAWQ8iVuDPwRg30djtij9g57T
         ChwWBU/Rtx8w0KKJg9LYhKaqnp5pP8DBxrHi6AHSsBSIJrbcoA4M2oCUPAWakZNf5vPB
         5Z2ouTReoB9x/ldienu3unkBfgmc3MfDgfd7VVhGaPP1zp6JWPl/U75DTiuU71AUVucW
         ctbQloI8dA9LaUqyp3eItF6rw9jhydmg69WkXlLun1leS3crMixGYwC3ut6iECAOUH3L
         qmMQ==
X-Gm-Message-State: APuU4Z9nf14SEKJBRzO4FEEeM3MGnqMv9DoVTjT8WEtxAkhKVvCSnohs
	qqv9RiQ+aJHBu416eDODi6o/Q2hEkHU0vjNKvhyrjb7tzKxWZH+owyQt
X-Gm-Gg: AZFdTZdP4vN3xUM60tM2zFap+usIn+Jq0InKombUIlh+qBQed1t+cj77pLVe8z2M9kp
	wXtdPlVwppIP4IPwx50QYDChRXn3KrccTlPiUJg347VHA8zBWeHeI34CH9yVedOzGq3ovnTLsrd
	EC+u10KQ5ISA+Co4F263enRIwDbChJbkQx/J4cXtyX+Yj3Lwv6SbkmiBDZiSQfS71VpVQOXG8b/
	vMgrA2Wfq3FaGablpKvE112uqF893yab/wonNXBYNEXnTqUgUsodgpaWfYT10S6BY0tM6NaAipr
	eqYjQDK45ZRvL9VJlJFcq0PmkCZcNxtFE7EVwrkn0hfZR0/+CzQZZ32jIXBODNKeLbiOgNQAig1
	g9N6ISLuodkk18isYdy/axJcJAx9LU3K16Au6+yTmCdOHkIg5mzawZgiiAP8Yto74GMypNFRJBP
	nv9CeVWX12YWPOzuhn+w/Zb0s4hvpCN/eBFVUowIuWom0gVA64c44wNN0DKweFcB2/Yo8G0pcu8
	zH5Qt515eqHDEGccFd/N+PGWp1kf1V9xKoQqAsFvYWPJ1jYcClDATxHIuZzVud6tTtvLI6YEOeV
	+bI+ZV9HkLtfCpinMmQWx+s7XaAreidMGHMZt/MKCDIdRIytSc8ErcMbTdEG2K0SkfzwJNmpgor
	Rz/vKT8RrzQ==
X-Received: by 2002:a17:907:7295:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c51c6e14021mr953097166b.6.1795977921670;
        Sun, 29 Nov 2026 10:45:21 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1093595266b.7.2026.11.29.10.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:45:21 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v1 2/3] mfd: asus-transformer-ec: Add separate configuration for TF701T
Date: Sun, 29 Nov 2026 20:44:53 +0200
Message-ID: <20261129184454.183355-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129184454.183355-1-clamor95@gmail.com>
References: <20261129184454.183355-1-clamor95@gmail.com>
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

The TF701T has multimedia keys (the asus-transformer-ec-keys cell) handled
by the pad controller, so it needs a dedicated programming model. Add a
separate programming model for TF701T.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/asus-transformer-ec.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/mfd/asus-transformer-ec.c b/drivers/mfd/asus-transformer-ec.c
index 2f575ecb4f58b..e74c617e97668 100644
--- a/drivers/mfd/asus-transformer-ec.c
+++ b/drivers/mfd/asus-transformer-ec.c
@@ -31,6 +31,7 @@ enum asusec_variant {
 	ASUSEC_TF101_DOCK,
 	ASUSEC_TF201_PAD,
 	ASUSEC_TF600T_PAD,
+	ASUSEC_TF701T_PAD,
 	ASUSEC_MAX
 };
 
@@ -400,6 +401,13 @@ static const struct mfd_cell asus_ec_tf600t_pad_mfd_devices[] = {
 	MFD_CELL_NAME("asus-transformer-ec-led"),
 };
 
+static const struct mfd_cell asus_ec_tf701t_pad_mfd_devices[] = {
+	MFD_CELL_NAME("asus-transformer-ec-battery"),
+	MFD_CELL_NAME("asus-transformer-ec-charger"),
+	MFD_CELL_NAME("asus-transformer-ec-led"),
+	MFD_CELL_NAME("asus-transformer-ec-keys"),
+};
+
 static int asus_ec_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
@@ -438,6 +446,10 @@ static int asus_ec_probe(struct i2c_client *client)
 		cells = asus_ec_tf600t_pad_mfd_devices;
 		num_cells = ARRAY_SIZE(asus_ec_tf600t_pad_mfd_devices);
 		break;
+	case ASUSEC_TF701T_PAD:
+		cells = asus_ec_tf701t_pad_mfd_devices;
+		num_cells = ARRAY_SIZE(asus_ec_tf701t_pad_mfd_devices);
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown device variant %d\n",
 				     ddata->info->variant);
@@ -518,6 +530,14 @@ static const struct asus_ec_chip_info asus_ec_tf600t_pad_data = {
 	.keyboard_mask = ASUSEC_KBC_MASK | ASUSEC_KEY_MASK,
 };
 
+static const struct asus_ec_chip_info asus_ec_tf701t_pad_data = {
+	.name = "pad",
+	.variant = ASUSEC_TF701T_PAD,
+	.fmode = ASUSEC_MODE_NORMAL,
+	.read_size = ASUSEC_ENTRY_SIZE,
+	.keyboard_mask = ASUSEC_KBC_MASK | ASUSEC_KEY_MASK,
+};
+
 static const struct of_device_id asus_ec_match[] = {
 	{
 		.compatible = "asus,sl101-ec-dock",
@@ -531,6 +551,9 @@ static const struct of_device_id asus_ec_match[] = {
 	}, {
 		.compatible = "asus,tf600t-ec-pad",
 		.data = &asus_ec_tf600t_pad_data,
+	}, {
+		.compatible = "asus,tf701t-ec-pad",
+		.data = &asus_ec_tf701t_pad_data,
 	},
 	{ /* sentinel */ }
 };
-- 
2.53.0

