Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889899;
	b=TxYJaSJccaWQoPNoumh93AS7bU1zSQh/mKD/cpU4gSqKgsXORnzsXwxcCOXQ3pxpXAV7
	 8MjNyH5nSDp73eZr4bHuoMwZFpxkfZYY2toodByBOpbGz2/NSCWqoVjJ3EiNZBk8IjPhc
	 cv4IDXwGuTEQ/nEPq6gjGwC0U4ymRAoZLieqIyK/GBiOI36P246tSaGN5ZOEf2Ze+aqTs
	 CMgFkXmau2HG+RmTqnr042qfYtEi9g6UXIhI4ppkt0wXAo/o2uVSBEs0A5BdW8/7LpmxY
	 xSOq2Xx8H1Xkj+AL0/09sHa+GcKmqI428z0Pzzr68VSDXKpgW/kcRmg/YXO0qiWKiow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
	b=JcmzrUcRCF2qLsyHginhXdUcNbfOcf7vEKQuPoXHkSDh+wDINOuQg8nJuk0kYKin4+vu
	 huEHIVxT2kPbcv05sxEBpAgvDwBoP8U1Eouka2ttdCd1hlaPsQer6IKhGK6gb5VQa/tTP
	 gquqx3StDNyPRqSLyHazHlmDSgQdBifS1D/baB0dEdn0LX7JmWsZqZFvq2Dut38/+y3RA
	 TPayuISyhqBZ6fSi91qm5KtgGAwIeRcKrug5XuZ7CNuFBkngArnvxxqhIECqrNyKovZgn
	 p3bBufapF0v3uei4YHWYUV8Aqtw6mONSUcuKwX30H/mwxQI43ctg4X8+HNrwmHNGEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ3ybdIw;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EEC606A330
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66EEC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ3ybdIw
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso287739c88.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889898; x=1798494698; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=bZ3ybdIwpe62HYCqlgec/LXMo8MUQWdn66objm5vWFrrkeQVNtvCnHtXcnENWVWJSW
         s7jXKajLYdlVJ6nAdmX647gGaO6WixK71ohmXPx9djqO5/kXgGWCzHvfr8wQAaDCy+Ez
         pazzuzmP1fY9lQoRyuR8U08W+PjX7gr9c+LlJZ4kNNVaohm1xMOcqLkItNHSWZIay5Aa
         dmBH1EkzJ6p7dxAlvqjPTKGDqbIsTGt6JlCnQKMv5PMTuIJkUh7ZwAwL7+hLgbumol3F
         EJmKjiO/37sImuqV69JUIVdLjomEe4fn6Ki0LxMwC2327u/4bwRAdHCLRsaMU6Znmcqq
         bz7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889898; x=1798494698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=cRCW1ouoOVdUnuz6aCWj1NzxKuHKIcD6sQ3OLb8SV6XynFs9zyU7aWW6rbobrmhEM1
         P4JRPMaMQapD3PBMthFjILQi2OIwzd8Y4J4Lv7oRrrn+jIEYwfYavaoHPqa40vlE1hqJ
         tjSDSeQIRhE7wZNfPmvZdVGCeiuZE/PQD6qBbjfeLDtE0xessWzZhnCKJvoUeReOjszh
         8OHTex5EklPqYI79qCvXw9jTNv/gSK0FsEMaF9+UHdfsr4L/Kw1CYC30mgS7e5J9BOk+
         Z3XD39aGVlQaD3+zH00dVhm9YexA4cvqGRyI865OADz0wVSz5YPbOvI7BIsNmHtB6n4p
         RKEQ==
X-Forwarded-Encrypted: i=1; AL+hErEY+NVjq2wt37ckgPq3EF5LBneFL/PE7My51Qum0qsDufRDnV3soXmNaGyv7ZDyHLr10lUavQ+UwDup@vger.kernel.org
X-Gm-Message-State: AB4q+uFIYU0njdSBEwzI2tj+oCI+4JVBWcerh2ytwC+PUdvtWDJPIuzg
	DogXlcoeWnNLPDEtRqyjTJMf1nMmr+1glN3tmOQ6DEp+ufaovjv7HOu1
X-Gm-Gg: AZFdTZebPEjK5V31PZt4ToZfAI9Wy27CNAFlZUKprtlVnkA4bmBfv5+/LesY09rqklv
	cpvW/0NbENAFFS5Q3YBuqbPnbBrODYGZosrCVdKK1aRB1bpwc6BFAxOTygD9N0ZHFnpf7olVnB5
	QryoZ8LUknfsDQnxJ5ruOj2Lls12xB/+WZEidKjHA8TDm//bscHZGCsPVp/ynuSFiXG1foEXv3o
	SMQAP9dUna4ibgNsvb1AqA/1r46XfojEEI3x1bKqRyYNAny47etONNmroAWp7ddsYBT7gdW0Thq
	OsgX3uaWZ8meeBbrm8nKZ7fUyRtugzDhTbavIgGBK1fxV3a4ZetNxcfBhQLmxEi1kvzQSQpzQGj
	aP2ozLOhOU5F4J2xmuFbp0sQUJVAlnCRvW2efuRtBONDQ5sG6usfUm9SFBKOHTFfsFN9MbPfI3/
	/X3ELK+OuUcTUzz6+aeY3l59lvv8tZvnSWJq+Lo2npM2ccqMuKCirv7NOYknrHjuL0fCGLDCw/6
	lxpsdvm//NW0nOtwUwgqR2UKbZMGGl581RdY85nnLSGlGie2kTMye9ykmJYtzzQJWHskjw7awtA
	ViNWomjMCRW0MQAZoV7dNqoY32OrCbZIFmqz5xXz+oymeLeyR3xAD+W3C4k=
X-Received: by 2002:a05:7023:e5c:20b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c7592a5501mr2712734c88.23.1797889898431;
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:02 +0300
Subject: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2283;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=HgSZJqEBsRffV/BGAs7vERANn2+/pLnv1LelUvGSqn0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8cI8aas/z+f35Rb01HSBYHy43UTBSf56Ian
 z3peTVAzUWJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiKDTBAAqlpB7PSxJOkaVV9J07GU4iih3JVuHvC
 8O9vnW06KLD95OnxRmnciuVmWZg52r/RDu0fz7i0GbZVr/1nf5HTCwFlzS0P3LNOcEcgpweF5wj
 /gtfy5tAwz4KrXfKa+FEvCBIx00uFzhobHkJQbS5004sVXflXfue/UdoC9eXiKZbT56AWWVeA6J
 0cvcfBmiiAktnKV/fuUw+llIIsQOKj+2KopAW0wpgtZaKLbB8MheeoQZYTM0V6Tyn7j4nQSbK3U
 +tXyZ9qrkC6va0DurG3Qvc6VlmMJSRB0lu++V0OG3euf1ZixWNbmhVZypMwBdAIG04p9nX83Bg9
 fbMUMkStSqmDRCuohKcjjGfgVmLXeq5F9zB1GsXmIB4iaOsRmgXOeMl3ALcDVe4PCQUFIIkISN4
 J6kggJVDR0reo/g6u0PLJGIvcnkIervegoQatREyKwN5nKG+xvdB/QH/P3t1rKjnYICqsXt8gSi
 FyvNjMnJQRC++GJ2T4Zek4B+/lv/Ey2IXwGt4J7yzTKCv/XY2q/cYpOcouL93uJMY+wQ07I2R01
 MECOWhJQUSDv5aGYudhsIdedpRaOWf1Oau4QLp61M5hrPArMmDAmRFf/FRpESlcuZO8wNOXzDj0
 iTa84fLEXbbcBxmZJ/fZzG+cidGTud/zQnl8ivVsD8i+1P+PsWek=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This patch adds the parts of the zx297520v3 socsys controller, that can
be exposed via established driver APIs to the MFD host driver, so that
drivers in the respective subsystems can consume them. For now this is
only a power domain controller, which controls power for USB, GSM and
possibly a cryptographic engine.

The socsys registers also contain reset controls for the ethernet PHY
and switch. This patch does not yet add it, it will come later.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

v2: Removed the reset child for now, as no driver is submitted in this
patch series. I'll add it later when implementing ethernet support for
this SoC.
---
 drivers/mfd/zte-zx297520v3-crm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/mfd/zte-zx297520v3-crm.c b/drivers/mfd/zte-zx297520v3-crm.c
index 7c29a860be3f..2db985bc0a4a 100644
--- a/drivers/mfd/zte-zx297520v3-crm.c
+++ b/drivers/mfd/zte-zx297520v3-crm.c
@@ -23,6 +23,7 @@ enum zx_device_type {
 	TYPE_TOPCRM,
 	TYPE_MATRIXCRM,
 	TYPE_LSPCRM,
+	TYPE_SOCSYS,
 };
 
 static const struct mfd_cell zx297520v3_topcrm_cells[] = {
@@ -42,6 +43,10 @@ static const struct mfd_cell zx297520v3_lspcrm_cells[] = {
 	MFD_CELL_NAME("zx297520v3-lspreset"),
 };
 
+static const struct mfd_cell zx297520v3_socsys_cells[] = {
+	MFD_CELL_NAME("zx297520v3-socsys-power"),
+};
+
 static int zx297520v3_crm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -77,6 +82,11 @@ static int zx297520v3_crm_probe(struct platform_device *pdev)
 					     "Failed to deassert reset control\n");
 		break;
 
+	case TYPE_SOCSYS:
+		cells = zx297520v3_socsys_cells;
+		num_cells = ARRAY_SIZE(zx297520v3_socsys_cells);
+		break;
+
 	default:
 		return -ENODEV;
 	}
@@ -88,6 +98,7 @@ static const struct of_device_id of_match_zx297520v3_crm[] = {
 	{ .compatible = "zte,zx297520v3-topcrm", .data = (void *)TYPE_TOPCRM },
 	{ .compatible = "zte,zx297520v3-matrixcrm", .data = (void *)TYPE_MATRIXCRM },
 	{ .compatible = "zte,zx297520v3-lspcrm", .data = (void *)TYPE_LSPCRM },
+	{ .compatible = "zte,zx297520v3-socsys", .data = (void *)TYPE_SOCSYS },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, of_match_zx297520v3_crm);

-- 
2.56.1

