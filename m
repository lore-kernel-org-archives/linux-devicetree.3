Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607283;
	b=2AjFXFwDIMXC8twKupTZYAzN5nX9BiVwgpbujFRwXoc3Wy9FEpu5nZSBHGEiI9EdFTt5
	 5uv9KtNRjPrJRF/4vrPlOjxTgKGFfqFU58ZmLB+1m9d0yvJBAujznvfrv5Q1R/GtEyxR+
	 OfOX+bnDmMU4YsPbipFdCeqWsdKy5Qf2+3L0kW4VTWKgvSTOfcoxJGDYPz6vfzdPdQFT9
	 yC0anaKlov5sd5C1thhGhMwub7O5PgLs6XJkWBEuBx2OUiKvveln+CQU2Ed0u9muneCPj
	 ETJNSqgvZa3RZkGIuAly7BOiHPvnxH2IEVgGNgqGJSeYW1u3q2oSntD0yeP9Zr6Nd+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
	b=44p45gRad34Pa+xZFLI548zgHVgzWybbblo81XbUAryTF+oOrbsbGnn0J4qUAizm8MbW
	 Q+7mPw6UmSmQkYD3c/o6sRcdICKElIlwjFmRXlAHytLzSy6R2MFVhw6NLHo0qVdlx4WZC
	 011zNz8XBbOmUHZ4Zd7UBsyKeLWp8Zw2KENvbNHJXNRIrbFwXptb0Qa5P4p3wvdl4zJau
	 d/lfFFpLmJFRTDn6HkkaUmn5Bj3Y0zsvSwwkZKm8VSm/xJM5ttGPbT+EqA9VjPGS+nRQp
	 Y5Xr8xz45M27d3K6inwJUSbjIevTnyYwAtJX/5rVaj3p65NUAT9uRLdlOJp/eU3jqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ATP1lGl;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0493F606A6B7
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0493F606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ATP1lGl
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso11509265ad.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607279; x=1798212079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=0ATP1lGllnekEis2Vk+DUSneZbi5t854wZQxhjLmg25ipsKkZcvFcz0viCOUun4KPV
         uRF7kBXB0Y5hyOZHwaSTnfVUwvSnzeKl2vOQkGbyBC8RaMlm+QmO+k8tg3eiJZ+e2LOw
         A9AQpCD7eOeFx6iJHF1Ygiv00Ve5AWTZrBIWVwfDJhGzA2MowLJppHlWCNYyjRbyDshN
         xFAjzd3Ix8nv9vkAScNW/k5GUuYbcrH90arOIdT5i+OqYLZ5mgopuA85rwki5pyVHrpP
         1ms3kMUTwVSKf/plRC7KcPh6CFdGpMXptvPvbX6J3QeRPlwj3Ex7qlO94Y12/nDijNHz
         i2sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607279; x=1798212079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=XkfqlZQzILjZS6S0iOUwt0khGdoOeNVeqiUYb4vRyqRbqSTHaugjhDBIPGKdG0SRVO
         OeDLLvvPHmMmrF+BUWd15/2opGGlVohLxBoe3uhnr1eJbqOIv4601xd5hrJ6V9sXo/ox
         Nih3WUVtN30qvOWkie2mzaZT4CJfPUSBJyivr3ojxea039opAP5KM6OemjkVsjlD8tPa
         ozfyqYlTNvwzaTEN0aV4QuovG9iNW4vvFz/cx7sTGFiTkOcmwoB0VotO4ZI/dIIA6q6I
         zTrQ8x4FC2cBNcZvWEHi2zgqMw0iJqsZS9FRcar3Hr62AKgwdcQvZJEKocbkNfxWLODv
         ilXw==
X-Forwarded-Encrypted: i=1; AL+hErFogDv+pm3e5e1GVoC6W1aE4SoAVI0mENrfaWoYfKtQwtghSLfs/9vnX4+FQsnf4kL1qQaP0p+cRrfn@vger.kernel.org
X-Gm-Message-State: AB4q+uF6rgTmpHetjDyDrFjQHcXny6axAZmdJ2GVsjlaLYDEt0e/glD8
	L/gpsFuZhZsUb+8YDcaLls3ZyjxWieh5jhRdcMmMmfjxA3J6HEyhHOvG
X-Gm-Gg: AZFdTZciNNGS40Q37ytWK0rkxwR6U6G9YBSHTQVcZKmaH0jRjZmxpmBYauvDz5iPXAe
	gWt0gpn/i2wh+39OaJguRATl5ZyiItxYqYh4BFw+0oWmztjaFZ+LbDU0PXnm2lyBUHlM8Ik4mPa
	eZ6GiF7Q+U4FxnOzs/59zo8B2qv7EQ6Zs54QtcAYzwx1hV19+uZyhwSRv8uJi0XlpA+Z3bpBgj7
	OzzJCUXJeHduByHpW05u2BWPLMZMKvEvt8hOY0RvLM8jhG+VlwkqsEk8j9IP7Dn6UlIFxFy5TS4
	jQDZlzdQ4WCJ8wEmCsF24TmbweaavIMi2PcniprFH5DtHt2Z/9CD8tlgDJaJ8vjhLGrC2c6bBZb
	GBsMMY3GxMtfjVH7XHlYCP03BYFdY9jSSKwqNCX8kD8EQ8RqwqbMSx2iQtuKbtrFmLfFrXG3bFC
	yFmEWU+6nUAMaKpB0tsGi0nRPFuhQf/GJ5RLaK1D9XDeKaF3NFTpc1C/qEQ5X4j2ozkRP0BJnxO
	XgxMk7uj4Fvmu4vA7JkGtPRm3D1cZ799+beLWnincrCSB/drMRE19DAXs9mnjctNtqr30yg75Fq
	UhQguhpGxsegGuLZ31/FG24crWaEM9lc70AkSFZ9EOaHCqK7SEaS+2r/yhSGvsYyxZ14//Y7o8z
	JRbtIOXJj7PHL/8CGWf677TZtOrRVAvGTvnp6bSs6C0Q2JzdSkg5yLMQvvv/KDt5kMLXCdvqo8z
	11RIabd+27AZfh+INvhC76
X-Received: by 2002:a17:903:2301:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f548881cf3mr58494755ad.5.1797607279239;
        Fri, 18 Dec 2026 07:21:19 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:18 -0800 (PST)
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
Subject: [PATCH v4 8/8] regulator: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:22 +0800
Message-ID: <20261218152022.13561-9-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index a1876a355aa6..0e07e7ed106a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -383,11 +383,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
