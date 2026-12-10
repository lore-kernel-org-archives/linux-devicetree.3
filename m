Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914832;
	b=pRoUju0IiJB0tLzLDdiDSwq7An83llZwKDovp1FpPWTar37KKkooAGUpvW+jBaEZ3d2z
	 EQRTRfAq54LC5LeFJm3SD+vREPe9hzHOzpugOURwlOyL8uFnW88YeOTiqiXBBW7aQhkCK
	 yrUETRcaGJpNusZs6PyfuVAoS9sjBFYlcwjW76zedjpu5ZMv6UA2wyMyQDeOHzKFaLDAs
	 M/pC70p09OrJJsg7ALYgkXFBJ4H6vyxezzrOWMOyKGEUMCDV7oZXZICyUgpb+HsOdplx2
	 znVSU4+ZiP4gSMXXZ/dLylg7jKO2TD6o8RjuvvU0aPiCfPylIzZt57KZu9zCen+fzhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
	b=ym9tDU58GpHxwKLTCJmxe/KsONEKkBRfCE4Ok/CI4MjlydSeHaQv94mw4w04x37JYuXv
	 UPocQ/l9K8MxWTZfstju7sTq4S4X71dOluLJTc6y0nPRETYxRPOOYrI49fn0qF+BCgQQN
	 +hiIkGlLt11FSfy0wf/IRXv/DcmUxSFNtqRuz0oyK4MoygFaVLMHgXSpKWnk/1Im0KeQS
	 lSZoVEjXdAOI7FXVZJ2rUt2RKpecX/QjG2Rwo7sKJAXg7oDn489ms5+xcXcalWJfXIBUv
	 oTBOvqHGVUfvstQcuEPwIzGdch8Ue58nFUPub8NKhnkRv0e2nB4+OtkOjsuvaThbDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sszo1g2S;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE5360A2631
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE5360A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sszo1g2S
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso669479a91.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914832; x=1797519632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=sszo1g2S/WIoTXxtOF9QT6UiHA+5zXnEhC+W1Dodi7KGB1aFxdIjCEENjzKbmfLJRB
         eu0a9fA+CKVP7/vgBwTvO9Cb+GtdRkXiv+1I4yE+E5OaK4PSasNUrU6bYYXtDggq1DfN
         pvDCpwynuNYicXQvV0kRb6LjOUB0gVSGtSHV4xhMWEYHgvbiGnsxph1LGXRrcHd5/a0w
         mEa20QQkaQd/38NIHVAG8j/yk+ZcapEHpmjYtZUC1n2QtKj+4naU01xl4L/jjrFEa51g
         2BvJNGka98PgAulW/bjH8PlWFhTeumu7lOBJzhOdGVd35jtKUEraaHIytx+3igPlvrKe
         av1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914832; x=1797519632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=V5xEk3nhJZ29foMQ8mzNmE2cBhZLIQWmPpCnCCMUbOTxH/OX5nAy7DJekKFuIUwT/u
         YHsvc/jUTqFPVXLusd6kkwzpJjFoIE0KqyaJB3Isv9MXYGESj/3SFIPWo6yfbS5PfmpV
         48yLyF8wQ2agIrHG2RN/29iBkCrIBaYxLq1dfwg5KjWTh85cApYJmDHKJPLGrO4za1EU
         bJhItFkBKoZxbWEbdeHA+6Sggbu2h2HzOm5WfHprN3VMvKcHpvCvf/7qiLKAcPrvxcLp
         GSRwkQLJAfy8yQrP8RTsJAMzR5OgNYkN7ZCOMH6c4+2sKKX52VoH1nM7ADVHhtluB+Or
         jxcg==
X-Forwarded-Encrypted: i=1; AL+hErH2ijKVzilg7Ly4LI30IEx2+yl00O2rprDNWI6UUotJyn6in2KqScYnv1+hIAw1AKuabQQDp92ewbp8@vger.kernel.org
X-Gm-Message-State: AB4q+uHXr6Z7BsVccLUIwwL0qS4YSka/HA01dNwowc9oyaAan2TT4sCr
	xx8XGLcXyZM4gczcAicDhHb3PfEAvjSqrOXHgcQRwcNSheaCTP8WE12F
X-Gm-Gg: AZFdTZfP0yyxaTExD0ddv031qGq/lOs9vff1XZzKqYSFAz5ZUG1A9bEhnvF+8JqHAQQ
	bCwBjqcOU2E81Z6LISk1wAIGOM3p1EZy0Hr5Fcki9xPc9y6q6YJ49faYiiHlMVrL+Vkmu3QwVg5
	N7eNTlrOsIo6oBGSgdXFt896TIEz6LnZpRkySELTADzq/VcAT7S1Jld/IenF8gsrRHARYVlSGEE
	hpda6JaE0dPmqxA+6AEfGqLcAMsBHKJ716nV7QvbpbLmK7M4RHLM+E/tsKN608Il4VAs5Z8CAu7
	cCFpfcP8pRAtKDeeRWMB7RWoEVC1SAUBiNMIKTCXBOv8OwwOdHX6A02DuEgvmtc5+8v3ubRiJzU
	NgGO7cAzbReCW6TPtA6vHaiTfgYz13fYbiGr6AzBH0NbotWYixw4gTrlLECnqhfKjbPDIyZLNk7
	XNTa+d4vBvM8CDETREnguXBQX/ViZ2H5TdHPsZmmLj0nRVdnAOBBEJKCw/mTNeALNesPlBjhENV
	HqsSYBf+WiVDp9ws+udRARmLUMNp3OT6DA45T0mEUaq+bNSzuu4eyoM1e22WLWXGZ7Rcqpu9Cgc
	UW1Ph+OVkruZ36MKxoSsOpmYhKHY0IlMp090PZ4+HBThtCQN+mYlIjR8zZeSUlrBUfkFGOs+XxB
	tmCz4cgY6WkUBpXOs8iMQfke+xurJW6x9r5Mu4yge
X-Received: by 2002:a17:90b:580f:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b89cf5da2fmr1930291a91.14.1796914831856;
        Thu, 10 Dec 2026 07:00:31 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:31 -0800 (PST)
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
Subject: [PATCH v2 3/8] mfd: bq257xx: Add SC8886S register and type definitions
Date: Thu, 10 Dec 2026 22:59:58 +0800
Message-ID: <20261210150003.853955-4-jerrysteve1101@gmail.com>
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
