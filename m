Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742151;
	b=XQt4/rL/HIpdIubpIOrLJMCtJYBSQWkAMxIf+VF9pZAbnxtkMRYwrQbln8GXDYLAdb7e
	 6lG/3XTYZ31bEffwlnBhgaTFifvue6CQUIo13FptAsCuR0CGRiAyuy7eww9qktG7cn633
	 3Dyg3vCCINQDMdGnTOo0Df2fRIFR4v6x0TytOq52sRD+BWoKVNbtXwkcP1fz0kICi2W5W
	 0VMS7dxoGt/ovQl4HptjCdEWKdJZRp31AmRsMqUxbFEO1mrUQhRHvUqA2APg+hfzqNmoE
	 9G5EOjjHDw3J7RAUpKoEskWtTW4ArG1QhGuCMiBtyR6llza+hhnJlrD9YqjZczhz5HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
	b=CD5ez72qqN5Zx4fEt9yvtzq/LmwFta1IqLOwRAeY16IQ9JAfsYyNthod4Nw0qcp3rKsq
	 PMNWkqcDTw+YMKU1wPjEF5Ow6ctQVfJZDDeibxJWKRH1ths42TR8w/d0Tu5O0L4DeYswf
	 1n4+GuGjpNWILQQOSUy9fNySq5k1DDlj8QHXy30XrUpBbmNodT9t7ZRt0QD/qdhIiUFjo
	 G5d24FkZYzF+rL4ZDwPe1/BkQSN+B/nr9GJynooyW+BwczXEcEjAApDCof4cthnbiR1pl
	 Yw78fdLMhm8QqTkknb1Y6LnXA8tDpTvn0xHq61xf55CbbPdgX8CLgdmGO2e5SnlSjkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXfPhXMv;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31781606A6B5
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31781606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXfPhXMv
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-89d6bd67045so641634b3a.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 07:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742151; x=1797346951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
        b=tXfPhXMvZCw9/xiPMjMdt6us7MLY/xONrxG3hwLG5POF4ZeEkX6AmNY4MLKchUqpxC
         EY7iX/Lr9NYx5ObYw2bmf3ebGwE++203qviQlo5maRwkzBfc9ZwTfu47q/7jeSaKSXYr
         7H95tQPATqH3+nMsH3o8LldJl4Dl6PKooxsWNUa/ZZifwLkhGRoRtyd0UFxSAUUU1Qi+
         bBLFMwYdS1CFHKJ5IU3Nig9czHqKoRtOO9wF1uLiSpaAlZDcZdCACOeFzZ2nESuuR18I
         6Js+u5sLEHc+KDK1YO7/QvjojQxtqFSmSTPH5MGdmdMoJnilStLpWl23bYuhM9MeiZFa
         Gsuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742151; x=1797346951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
        b=N34/3Ovw/rO4tW3qXxc8I3n/ODKpV7BlW5RGrqsWq5Ek9VVFzWw0MnxrunsNsf7MBj
         UfRg2JBLFtvu7m339qJ/Dx6yo77GBZuHTx0i8c2TOUGCRbNKSmFE+UelBfb5AeszRfyn
         XHb4AsHYpILFYJMCt8RvefLecxUxQXsQR5QquJm5YbN1d1PTbvNbX7rN9XCGwbM2OgJd
         SR+nZNhqvdl52kgH57ScAzBhxr0K8b8iiqGoBNT7dLxLIwrPBfCmUP9Z83E0RQB5/5Nz
         8GOnVHOtOFSl29i3gzCzzuDpBfMPAm/pgLClWby+CP2eciIdv0NJa3vQFXXzptEqu3WA
         kXsg==
X-Forwarded-Encrypted: i=1; AL+hErGIGzJzHYyAHOi4EXQkatbxjclk85cz+bgsCl/Xqh69uoAWSEUc2cN0VUQSndZcIBIi1kvkP9C4nefl@vger.kernel.org
X-Gm-Message-State: APuU4Z+lM08XFFa56OVonwfJY6hTHc5LPYOX7h2dUe4l8vYJXdL6VMMB
	bQNxCjQ5afZGYm7V281196rKqndRzbWRTtDGOTBcVJfhKqM1p4nflyj8
X-Gm-Gg: AZFdTZfRCNQ3juPJA+sEJgzjUgoXXXYseZCURnjHnC6TvkZcsul7mDVvY6hcKAbKxiL
	dbpXbiXcydhgnySAJsmZ0HIBQhj56OLWllZ+vFtW8WlbtnJbsR0hfYG7k/gpDDrGBNUvprwFf9q
	XAsWEtvoituJm1AJyoCFRshq8K2eci7LLnHEW9F2l55YuPa8PiGE3hr3OPoj2tEb4m0nJWMXnPX
	yWrJMoFzzTBS+Yug2uTG8Mkgv7fSUWtf+M1Xw6Mr6gWU+R04GEa2vDUhYtHa/nbVESSlm8RjmqC
	gSq2dBhm0O8oypO7zOjRxD8KOdAzl6okpvBdSLZBgJA6xs2qnzG8IPYdJephgQzcj+etCLCCUi2
	TrPzn2H4zcBpr88TYNu/q/0D15njvEPI4x7/WO/ir5pLgDnXpgmXl1x6c8oN7k/IvIZVR8Obszq
	bFMSHSjxwP+UBybMfJ3EmXM7/rickmuz9jUCynp5lJ3eoB7w45bAaV8Ky9wQcJnOJjN3gRQwshY
	T/SLG4blMDVc4Q079X+18bLgX+7hYmvZWNqkv2Cvep40xY12P4DHDCj+0JUwZXnp/kVxqRFTH2b
	djNX9/X1L8NSBpCFdSXM+G3nw9kTR3ZWiUau3zeaknTohjrNxSDTUO5CX7mfhlpCXDRL0yy2szM
	I2uEwB6cgHdQmy3qzIQ==
X-Received: by 2002:a05:6a00:2355:b0:8e2:6a6:74b8 with SMTP id d2e1a72fcca58-8e39b6cff08mr2363878b3a.6.1796742150660;
        Tue, 08 Dec 2026 07:02:30 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:30 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue,  8 Dec 2026 23:01:46 +0800
Message-ID: <20261208150146.591931-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 2c3ffd3024f9..92471332526e 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -276,11 +276,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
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
