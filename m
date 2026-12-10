Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914860;
	b=3Pv1elDCVtx6gcmSCcOMWfyPmCMgpryxAaKYz6ZDZaURZ7cOLNAjPm8WdIhoMVxl7TGi
	 vevXPkx22eELmZHJI99AbetSq9fjHbzp4bSHsvdmbDxAkY/iLcowWCwHIvQGOAz1+2/kf
	 WJSRREie79LXABZAlyoBsMPS3wI4jHiSiP6JHxLE6AnoloBl2w2gm0pk0UKls3gnxyGnP
	 l5ZuSf9YWBzIjZXEzL7i8Mzm3GF+u5XUc47P7tT4ApGnF+mLmB0yHxPVazLIIfHEOjmCZ
	 Sq+kqRtUTTucWiKzJC8oJHVKhbZfSlV7CzBcs1nQ0MXrEB+UaYyDLvotGaL8luV0lNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
	b=qZtmzbm9dyBUnjkMDxL8504hh/FmUFY4k5A3RtDE6LiXNhItss9f2Igjjwom/VI53T2p
	 TZSjFtxggdx52jq7/AlgxrLvSSCCI6Kgi0iGS61KbuMK0MHyDKnRaYUlixgi7aeN4Eugb
	 jhW56ZN++egl/7nNzTFDSBPNn6cYqAQjcgsKapVnGdp/HziHfOnFgUaKivLY1rYqw9Fk4
	 YFWeSw0/n5hJ47k1IgH/nbg6HJQCKziYzTURmxirBc/7ETIBR5S8W6GM2wbRMmf8DXyVb
	 7+EGK/jFAUd8OANI+2CqiRJ5kCYBL+xB+abLCMGcasCVPAmkk0wgccY+h2Dy2XVahww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDIVoXRl;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1DE606A331
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1DE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDIVoXRl
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1155684a12.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914859; x=1797519659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=ZDIVoXRlOREsf3cavOYp7/sYv5ae+OeiFrq73tpSo5Wcgabcg+eQX42BQRYeK8f/mu
         3p7VxTMjCRg5kkSDzZS28pos1SobRPKM/idNxWv0XWOgcvftTljxmfPGUOtGYSnoCDU3
         Nf0Ql693eHDOVAjStG3/bsNkGyGN1FstPj2GqaB89uPuaU4gTbUA28fxL5KyUSKL9cWC
         Ndrn5WC/YR/OvlAZSlaOv98xb5kExsW+spPcVczGVvJJuF1V9wwEIuROTwed5fN6UB8F
         DFHN0LyxDCTS6eJ4w7hWy2o40Dj5UuTBNFi+Qhbws/YZN9kFP0u79MgF8YvBp/coNUc+
         sdfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914859; x=1797519659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=ARqiZDj3n9rM+EINBR4uJ4zHG5euUCazb1MoXT5y1tukl5m4PrIrtsBww+lQbyDVK7
         KKbB0MH8C8Iv3G1j4JfeLzf41NqWG41a/a+XktGl9H5xJyG6m/gKaVfGqYPJ5SnJgbPm
         ZcTItUK3+Vl1rR6coSUkXKKgOWRKAtHYdwATdsZrXIuqBRBAZbqCVAveBfC9UCKkKkfj
         Cp/cfY4JEva6jHZxR7Nz2afvxyyoFjJJro/JfoXhcSx6BRQRVbZHCKoZoCmD1HRm7UEz
         rvIe6IM9RWJOXHMKULxRkApjKu5vAlMFG1N04uZdFfFWqtYx+DID5ioZYdDaS32dXjvc
         6wfA==
X-Forwarded-Encrypted: i=1; AL+hErHysenIzdPTovho4LPHO6aCEQxV7zvhASd4wFtU3XPsRuRUg03vZ/it6/Cdi+lYADAN/QHpt7csta8b@vger.kernel.org
X-Gm-Message-State: AB4q+uFf0fKBN+Hz1H1awF74S3perqUeaPJqPDYZ+GlZDg3gNEJQ7cq3
	GTC9M8hbSC09+a6BThMb/53xLhayDjOYQH7dtuJjytTtOgFrtlQUnIGT8La8kLYdmo8=
X-Gm-Gg: AZFdTZc+Bvm3XXTgTco010VVfqxQuwI+cssbV4PqTTwUm5HH6hHds4gPs4X6ORv361k
	+y3oiAYnETcQC8dvMrn7QHoVTqqzzobiv2WYwZmaJChk7UdHOhip8ZRb4KGoF7KqJMz0qXfyFRZ
	N+TIooZS4GRA6g2ONqupHwoXCX74iF41QQzLVk/ZZKx9oXys23mo5WAyLzZjOFnzC5WeEwCdQoP
	mf1qGPVcMEFP3hgigVYi3nNxmX6tUdIyDnqMaQgQqvycrELkQ/X9pxBfwUaBhinxHZYPccF07Ek
	ZtmpgF/RmK9FsMjQx0OwElNuCyWW8L7NN77YTPW90OvEwKaxjKX3NhP15NImmK+qX0NSfVxzivM
	amg9rse/CgF7IekT3jzy6j74VXPKvkCRU97FkUhTR3HhGxNcGHr0D25AyQuxbxAh0kaHDOUw6Hh
	48bs3yFrQQj17fCxkmr+wtmDdziV8W0TbvN/Zil89ZNO+kv/dKFohDMQGUjg28eZupsVdQBdpcQ
	cUY90Y/gSuzE37Gc7EhcUEnppObOdc9url1/mR3ogvbGn9w/5l6PRuzasbZKQh6KQx2cga6S9Qa
	KxjL+0JmEv9CmmO6hiztoC80ePQ+o7IFY8PIddJJN6wE6+7fnuAf1BhqpjN60RMKKt1Cl8MEoEY
	Za4kvW4Z3pBG2w2ERndo=
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr6494920a91.65.1796914859096;
        Thu, 10 Dec 2026 07:00:59 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:58 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 8/8] regulator: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:03 +0800
Message-ID: <20261210150003.853955-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index aa5ebe3750c9..9817d861256a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -345,11 +345,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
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
