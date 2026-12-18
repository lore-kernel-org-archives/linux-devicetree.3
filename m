Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607280;
	b=Ft70H5K3ELK09C4ir8KlybVPMY5RzimuJEu8xnfiSsYpWoX0zlm71cpWePuydJfNQXd/
	 Rf0r5HLmw2d4HAbTqH84WwL9zygkR+v6GergnUoLIWK4B1EZueJQKlRG0v3LtvP0HFZ+A
	 DIpCmmmFUsxvndo2c+a4zB43SxeUZLsdNavz4KNza2UeHUBVembJhFLYPmNG6jgDdcTwt
	 OWmhOmF+eYvkMx45ucDPN9KMJQsv1xMW93kCm2Mw+meTFHTJ2TCJBprGX1boM5mf3En+G
	 Gfk1BQInfuS4Uam5+E9HdGeAcX/S+AmBHmOu82nIXCOXCHMRTnd9AZcpXY0rYPl56Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
	b=uaOkOnJ+2jWwzPWh/11ElPmptxludikNNkoWxAspeJvHyzUV0emUKJBfYkhHYDFOmNnG
	 SoJgcr/vr7kBUAhHayYFsQvs9+exPbeqUSHmMIkt3X0CNll/rqDALT5DHUOqk0SBQRodj
	 KDcOiH92rwNZ9xz3LclN6zlefR6Wb05COVPK5ho6FCA0F3JwktE908iZuW1mzRVz8Uwew
	 q/QSMlYsG7ZfJExmhscSqp7YpP2MMcUKMe3pMzgN7G2q70KHSWekw6IZ5lylsdO6JLx29
	 q3nPf9jqTxc5tUiOAk1xrCDMMmDVohzoDTmFexfGgnZYawStXMdyhI5m3tJGtQDCdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnoBFlND;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55DE606A68B
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55DE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnoBFlND
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03f3631b2so11104135ad.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607274; x=1798212074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=WnoBFlNDOm4/sJv6FC7j9HL6KY5qo8znf7hRddrvAtaIhvmcGXSNDxR10r8NqDeHrM
         6lmZNCSMcAFfgxK5sGQAZ2avgvC/coCCvXiGIWG8CoqfQwKW0AjKNcdvu7vC6XumkAt3
         o2CANKLpTqhZDxpZCaQ4kixFl0UbFmRj823m4IvqL5TGhTtZMjG4i92X2veViRdE51m6
         6l8rF6fbhEp19Dlx1JOLsLx8AA3q8ZOoH95wmq/JnltydiNLmjeFbARo3apArnH3wtn0
         LLQXKMhmvDQsD0vs8AuHi5JN+3IwTVWDpUG+4cKwr0lWqav9BPuv00sNXJAZ5A573DB2
         rymA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607274; x=1798212074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=Si1MimFAzOynccYFVOukKGRKSkc+GO8bs2KK/Vap3LMeGZ47ZH87RwWavpzaodqbve
         ijU+waX0S1LYatyunJc4edL+N3MRTvHbZ6yn9z340kKchnvvUddyfSlVFEnUgICOd514
         /RAiVnvgHyI1fXrqZqiO+M3lDKgz8RzNncJ/MFlwZXEN4bS2SK9LkDQ0XchBEByosssJ
         B1YAjMjr9TvQFXX8mpUuPHQBOzAKW5J/L+HeSWzlQgFJbqIxujczxrQA6IJ0ixQpX9tu
         fDJlqwUCPWpNNj7zMHsBOSsSnQFsu+6PW8lO2gCsrBJcevKrD7hVH+HKnFBfb3+dxwdH
         sCQg==
X-Forwarded-Encrypted: i=1; AL+hErHDD4f+IcdkS628bYLWc10Czcohj7DhFqNY3/Wa7jMvShF3NL7T/CQQBEL3MSw0r9QiTI2kRnj3Pk2C@vger.kernel.org
X-Gm-Message-State: AB4q+uGwVsBJBhUKUBMSFWYQzUR5kSvBYXqD1WKbbXtmAzXAmzJouOe8
	C1Bct9I+NWhByKgP2Xzk31VANVbrXXxVTaWuSW4GYnnye1hHfaVahLdQ
X-Gm-Gg: AZFdTZfdRYbJGOpyywczh5j/MOsV/fWwzTxGLgQ7ZBT40IMGFGvwx7xdxVAsW+XAZUw
	LaxWzW0HglBi8absUeyW8IoBqk8h/LxcWuGdMz6hKXlXJ4Y6Ntg+K/RUviQElucdWBOjj7HV3fh
	1HpW1DTdPMNSvTp/kNEzsE2cLESnydzux8F093rIbC1gr37T3ls6auPpAhLi0N5e9VO0sd4oUFl
	G97OdFpT0OR95DeovtukoLPL0t9fkb45locfT0K/XRNnDyqvhc9wml+B69LsW7SSQHuRX5p4HhZ
	l5XpYYAE99dWnLEFiVic6/If5DeXFCdaRNg2G5so7my1KFlnw30xhlVqDE186QudRiSxgdcYkZd
	Pl3O1HEk8V1QeUSFXWSHRgt2MYefloI+q0tqSuhOLQKQ2BM+VPsfxEmsYq0Dsl6EzfzX/MEl8WX
	LtLhoZaJVVlfv6V62hRz2UWu58Aw2dhaelv3FY9mTYlsFBzRPV/4uM4cC6Ytp255gT1JrK7xinQ
	Vc/0wWIpdzWyg2Wzib3fT81Ua8b+wgmEfgezWm8ioQjYSYf9EB1HqfsXTQMyncUUjmrHFJkkUkS
	NQrwNO1KrPLy8sJpx8B+VBgWs1XdgGaoHAz2dvhTTB6mSAyzmVxZKjhDUhbhyV0dOcmKy5Bzm+c
	PRL7IKOBLQ5bBbjvbndLQzseVy4PePueAOU88fuGV+S4wR3BfrlBXgVxQ97v3TzXcgo7Ab2mxrU
	w=
X-Received: by 2002:a17:903:1a0c:b0:2f5:6772:bd8b with SMTP id d9443c01a7336-2f56b683e07mr23473225ad.43.1797607274165;
        Fri, 18 Dec 2026 07:21:14 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:13 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 7/8] power: supply: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:21 +0800
Message-ID: <20261218152022.13561-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 0876886a0b10..1fc44802b488 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1352,12 +1352,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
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
 
