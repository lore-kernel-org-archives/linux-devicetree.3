Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742131;
	b=TeRVZXIFkZU84Z8K6jAKzhkFh2hYm05rOybGuar6VwJZPf3UBbz6DKgNPgqqG2JHRx7c
	 uA4bOtUbJD/8trVs8RCkbW+ufbSk9QcuSSDy4KQd8vmCBgU7v4hQhJIw6eKYyXWqkCS7l
	 QJ5QJluy2DndMH+MV6eLeIuV2WOm3yLasNFiAFw8wjKJkyGEB1mBoDoI1lR/EB57SzW2L
	 bQvs1p6P8MuWsu1lUzjiIpid+lzS3zHGFpXWoNM2l6EleJOCqrRIPp3lvSHSeQIriH/eE
	 Qc+gqMX52TXZ3Ay+WGuEaAWzHTTjjx+ok+efC0QfY6TYkD1+rwway2W0/yKS05OSc9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
	b=sm/p/+Ceafo5S385Nyy/3E5FwOz9v/oHY9ajEQKR7WFl9J5TEqGdUG2HV+gH+nAP3AcQ
	 ovFUG9PKXxu5U4CjRTDynYWpexKumfe2x5Bs2X2R7mEbhzpTqGI/LYLYSqwzZZu+YXhM+
	 7VCIrIrNj7MkDKKeZdjW4fcJTAyNZnqJwp7Y+9w6AEHt5/WzyR1ZPa5KM0BzImuIFSjfF
	 trzUUHpJ58PaYzjczKMQJK2IMR+tIaOgvZ6MqOtpQHOIvatO5JyaCT+SiWVBJgqo2k/X5
	 3XfmaFMiOUfBS/DQIsMBhEVxDJaIq1LKtXufZit4xGN8FygvEs06ZkI2NGQnLhbhcdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cl1mcp3D;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E24606A688
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E24606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cl1mcp3D
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso582986b3a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 07:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742130; x=1797346930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=cl1mcp3DdinupenLP1OK7IcHbg/WhkS8tRu1prwcmLk0hluQkWOleLX+ELthXPjcvh
         GOug0rOu5A4mF4XW4oxLvR+4lgWVYNG7G23bNj2HuUyf8e6hWf1SWA+XkP2cbqZf9pTm
         Ch9B0t1fSRNoR0pY6qFrabdsfEhrjshqPsXdTjbILvwkHczjUowtX8y8dc9eoPDZMK1D
         9LtI6TprJ9aYMGvXXB4WWc0lIPRAK228DA8CtgONMANkbkq7R2T3/pjHLXTwVjBlnEsJ
         3nH1PTV2jEFFkz3clxWdCOk+y7kSwhxGCb3XFwxHvcZG1a8kg2X3nC07BLX6hZht5egr
         ALVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742130; x=1797346930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=nBka1MnR3NKyBW/4K3tsKgM8DA7yR2aNoCCPRgjixRX9I37i6qXSnXLXGF0nnoyJ8c
         +vXAiEFiEBrMXg/IwNKrlL51TxLwVNyaicTPJplcds13BAITtaiw2eSskeFN4LLSeK2+
         bJDKzSp/4q1rcCXZz8P+ts0A6Qwl5KcdvrqnHVQJXis7EC6nFPhuhCuk16FvnscrcnyD
         VwoCA+0VnprcnjepsPuIjpPb5Vzgfu65crA3FYgS5h2+xYKRbxXdkXTE4+SrX4QQtIgh
         VJjGQ5Dr/Sj6RJ6247EWoSKHtmhGQbaXWQADgBeEPqVCynHwb6xcZWGZ2jEmFGKoJWXP
         Lu/g==
X-Forwarded-Encrypted: i=1; AL+hErGUomRF9lEzoqgD+sFC2cQtIiL/gNjyvozr1YdB0OaOuATeiK4RR/Nga3i1+mlyKV7P8+x31N+krzyP@vger.kernel.org
X-Gm-Message-State: APuU4Z/xc45U6l9hhR36nPEbTOnKio1OeyFkWvjr8exS/oF45AdsJvrM
	9PnzCt0X2AJzEioaE/HPFNEhOcA9/lHPz8avbWpQtBqmLE6GtpNVxrn/oZszT8b/LQ8=
X-Gm-Gg: AZFdTZfGfF+ttwR4MHwkyoeb0J/floQdJBAL0kBFHj0Sxweo6VhWcDmkDOIvmAm95lF
	/H0AC3XJ3aZ9UHay3ToDNvqmpwg2Kf7cFkLRFFiEplCLOWF2hmaP8QR4YvwLzZHrREI9bL4RQHW
	nJuRH7ugfXd25XGW7MWWpLXKTA+eguIV8Ejcwj0B1qbk3SEdN9jISHFZs4omK41YhetbAwRxZ8/
	PwCHYZqB/LkLFnvshmx++ezZNf56hloku/GJuMd8xkuMTaoh+3IezGp2YM6tINeOeykCpRaET5t
	xjUFJp7/kbbUfXtKUgSv3XYQuNgc0h2r4vlRuG1B47xrSqKjRoMxbWhWOmZ9M7TKPEhBSZvntiu
	bT5Rb6PHonQY3mtPkUto8UuVT8IJXJZGsAP/yKaeWMxXLx2DH2EOOl5FGbdLkXLD9bZtBpBD38c
	+pDnA51e+OYoWbR5jz3ERhPkWlf/oW7epfWWNtlOutVON5FVOxyO/XrjeXHNRsM0U4SxQVoCBLV
	FNuxrRRK4060JSNGJ/FiupzA5/EAamOZzdTBUH4XGxGUKaIULYC5MaCrEyxS3zJW25iUSCjQuoF
	Kbq6htYTFx9Kc7a8a5jN7VLuxXkTGuCHUNWpdUcTdEGkovKThY2SDxWlupR++HWuALzitHxKseo
	/ptVrf94qfyT2uGqdYw==
X-Received: by 2002:a05:6a00:801a:b0:8e0:b727:8c04 with SMTP id d2e1a72fcca58-8e39c093c8bmr2062489b3a.18.1796742130073;
        Tue, 08 Dec 2026 07:02:10 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:06 -0800 (PST)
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
Subject: [PATCH 3/8] mfd: bq257xx: Add SC8886S register and type definitions
Date: Tue,  8 Dec 2026 23:01:41 +0800
Message-ID: <20261208150146.591931-4-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its device type and
the register field definitions shared by the MFD core, charger and
regulator drivers: the 12-bit charge and OTG voltage DACs, the OTG
range-select bit, and the manufacturer/device ID values.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 include/linux/mfd/bq257xx.h | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..3f718c5b90c9 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,32 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* OTG Voltage Control */
+#define SC8886S_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886S_OTG_VOLT_STEP_UV		8000
+#define SC8886S_OTG_VOLT_MIN_UV			3000000
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_OFFSET_UV		1280000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
+/* OTG Voltage Low Range Select */
+#define SC8886S_OTG_RANGE_LOW			BIT(2)
+
+/* Charger Voltage Control */
+#define SC8886S_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886S_VBATREG_STEP_UV			8000
+
+/* ID Information */
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886S_DEV_ID				0x66
+#define SC8886S_MANUFACT_ID_MASK		GENMASK(7, 0)
+#define SC8886S_DEV_ID_MASK			GENMASK(15, 8)
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886S,
 };
 
 struct bq257xx_device {
