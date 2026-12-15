Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343986;
	b=ePBJ74uBNySzAannMBdA5a3eUqesK+FEuBUiOPRaQt5gpZfOxrBcwIMScsTsajYNZG9Q
	 rQkaGN6JfY9phlfVSaEiwONqqt24JMzsvk+aiT3EUxHfyavK4qNVnV3/BxugjS1j+pWQq
	 wglKagzi64nkdk0pomExV13d3dU29l3Nl0jUr3zig3QeT7qlfPbXw9cvFUMV1UvnSsfys
	 XuEFya/kGS4Ak3TvUldBTxuFwzyqhfDdhZCaqSrc7eadPH6TXsm+iQq8NGH5xL/YfgB1a
	 4XTU8j8qJe6/e2Nb1EdzwMAHxM+eBo1kbZm7BrKEqA9GIG9J6m1qPH23WGuq9JD6L2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
	b=Gxo01iVpQHETdcpErPT76IdzaUS9YdLPhej7vSXjJqJULXYUz4vBFNwyH0RiFQRMB8pD
	 fNRMz5kSfAa4uPzsFb/0U8nZF9QfUnFggC3nTzAR49dNmeqLAYKrfTOUNtzU9vIyN3hM9
	 UxlI3FgHKfmD4M43AWwZkwGD75usutf8MReaxikYAgLJ+qop9L+1EIXI+r70ZSQOFYBuP
	 SuEZGh8Rr4FSHN0eLhoNrP4xKB9ia2TSi+EuwcyRhZxY/jyLVvpEN+3+05J9XJV0nftad
	 OUq1F1U+Xj0Iv2Q7hVRchQlYu2NE1NbLNWg9VR1HbHufHRcsbhSNz3WRjxvT9NHRZmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3XvW+1+;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83E1606A68E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83E1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3XvW+1+
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b877050391so421427a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343985; x=1797948785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=a3XvW+1+Vzv1QVRPrTZD9mM1xdsU5b9YOAqT4BO4smsellAFYWqOogcctgZbGQKDP3
         pIYDv69YGn3WlndWEfcTpiobg4mp0cA0pFw6hqGkU5A6748iXPXiZUGDQy0ByO03MRDS
         N15jpH4BDu+23SJsTZU8UR/ElAo5vDoilLGniBWSsrAgo0oBiUQxk21++ZspzPk9Xz/B
         AANQ5guC+TFbBOIx3ZMKrmFFx98++0Ipg706NLQDvT76eQAyaWagXyoqy2aQF1/NLPJg
         ZzDV4E7N4ZUkkfeu8IWlcbOOHg/hrpXvNt8mrMxE+OytIQZ11YVmOPY836S2fqDeM2ZC
         4rJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343985; x=1797948785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=1AZRoW3f5QJtA92Jn09Kwf6aSXWZX+G9hGZerEVCPpzbO/XMlNdy0SnFunYgQaph1N
         FUGsrBaETj8OOqn0+4ZqFQ5OT/B3Ne+ltSum16wWlbgb10txzbxOmZc2DKU8KDLmETkI
         NCK4mB0ew3LSaGSYDku8GZ0hhHkbDQhEyuI9mdidcZHEU7dzsgL3ezzgad8N19eqddzB
         H+BC0amvmkFXmkgh4Tvnw+XiR1Tj4n/QLnVUM6pZtxrndaY03Nh6cz1ttXVElv9OWOD6
         xcFJDnEM8OY3pBQSQ3T7/kXpbHZz3gqz4shUB0aBIhooevogPNz6jovCk2BGHdEhPgyj
         JocA==
X-Forwarded-Encrypted: i=1; AL+hErEQKZuIpggSjGlrv/WdDPyp9HFgE95/yP7R2DXEVp70iRo7ualZzliG3vjHNSw3hwqqm1AmsiSA0a07@vger.kernel.org
X-Gm-Message-State: AB4q+uGu43lPe6x/tOGMORLtkc1dNkjB9O0nkN8xduEdJJkiNOwrFPyU
	kuX9u4EtSed41h10zv5x8HU6h5oJJQrDOQ5smbJcOLTd4VxV2ecXmooZ
X-Gm-Gg: AZFdTZeAEk/xlEtUzAJnWJBUWlCvVUYe8aqTZQAHcu0D8Vw4B6XhY4MEL/DgdYNLr2B
	u1r41AdOhN66K9EidRYUuSVcBkOeoM1RsBceyLj6OLslO8rNue6+foFDBkZLsbfjNc2rLVS6+vc
	hIyUw+O560edcz7e2ZbnrKzSidvbFwQEu5Vj7rWNuCbawo9vcIgcZzmzt1M0PbbmszsPGuBNRbk
	hSSx+VMsjeiO9ZhJZN39wEa6eliUEQiVxHlQFr9H4K9IGuOl9V3YP8uzJNDEY+oejeUnh+hi4b0
	sNorYR6ZjMebLBpdMOmVS+3RyTKzhcVr+5R4ovwBgSCHZCyjUPmHxLj54oXu7i4ZPEZZl5vqCEm
	VFXNMxfbAG3n50biQ9Ox3kJasPTtilozaGuu7OwpfOYn2h5Qpo+N9gMT9V8Skdv9Jv4+RI8s8BI
	tIllTUu5nzO3T/Jt8MyF6XujZLx/xeAopuldVbiBpb3Vz/QjmaFw9P0mQw1r6Iugbdc53pj4aR8
	6e3nCufEMRCKevLgL5tulp5f5bMF/YU6CgX62l5wuZR9RfDEQOvQINvBXsCFo3FA7xN
X-Received: by 2002:a17:90b:570b:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b931cfdff5mr1367490a91.26.1797343985226;
        Tue, 15 Dec 2026 06:13:05 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:04 -0800 (PST)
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
Subject: [PATCH v3 7/8] power: supply: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:08 +0800
Message-ID: <20261215141210.617139-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
Tested-by: Weihong Guan <weihong.guan@gmail.com>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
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
 
