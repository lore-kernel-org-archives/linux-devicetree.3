Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607257;
	b=5KdJfe0z5Qlv6YtCXKixd2WHmMNjPQannbOQDhSSqWVQUyTeBN8GfA+IplpsXTSdqPyt
	 BL5P7lzK5cohx38fca4uB1PJXCxqcypJrTnynonfxPEUYFn0oKZiPouvqzB8Vlbg6rVhs
	 kQxXt4Hif2frrEHVEUYWxHSz+YJNNm/H4tsjl52db2LvQcu4O8TOhO0rvBwkf2VDu7OSL
	 BBJBxKNpNx6QI5KsoTZE4LW+UfxSUT7YTtqgIIzCRHNjlJ1cu0dbm2zpU8HZA1rS6dHGc
	 zjKdIr7n1VtJF99iwSjg/RGjlU/HuHUNFVWePO2vi2OCUWlb842TY5Rfb7IxkNy4ELQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
	b=Cc/d+51ESamE7T4vPYUNwJamQq6f49wU4svX8bb65ch7qDRvamQlFCAbMz0gmHCernAK
	 PpZ2uSaAa/fj5mGyjflTG2/3AMKnRT1EXrky1omf7co6i1zf+KFJJmEmgiF7M4hlkU3Tf
	 m3bLWutraEo9KSrWnGDcw8FpiEpNi1Us1g9Sofp0umLkehfXWrzVu7tkL4/aQh1XeK97O
	 jHOW/UZGv6D3Dyp+tdcH8I56ATLQ/YYSjVIViqukRr2n3MQSquroERKGH4G5zmVXLMGG+
	 +UfA8g/PCp5h/h/IgJUkrUS+UZKoQR/J+QWuD11WAfu037XVu66ksMro7ZHXrZ7eYPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmMHar09;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26723606A6A9
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26723606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmMHar09
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04f61282dso10208595ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607254; x=1798212054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
        b=xmMHar09rhps6R2Gh2Ppotots6l79Uk83C9/H83Q8vfeNXDWVy/6yn62l1oXOAuwgl
         nsKWEOnKgMAQzqp7I951C+cn6JFjUoRulYbxyUNtkUPKFt3k2YaNSMZMejnMLUU10mlt
         zatJ0AVUNsRbdwAxWZ+fG6b4sDC3Ogq8vf80REB4IlBPN49ToGFFPgFHQQSxa0Nk62ev
         m1plSqkHhjl+/VL1cf1M2DopsahKs6vFlqGjesgxoJ7uNn4WHMJR7JsjbKOL2xKZDZbp
         bf/+W69SaVu4HPXF3r8viNHYnwVSYXEIw6Kv1InLdA+JbJUm5FYIc1jRags6FtDMl0ZN
         f98Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607254; x=1798212054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
        b=vwDpz6wQDzdcvppaZHQXMYfZihWaxvOxqWgso1U072hp4z8ZhsU5vVSszcoG0vt4Iq
         ZjGYo667p+BNA6yADxkeK4noOGszbTV0F3JFjWRSSfVFp7vrBv7yJgoc8Zvtgj4JK6C/
         +hcm7Q3JpwJA/K/Qo2t+eHZX7svrxQGVFSinlVd9I2ZYvG9L/UOYNdwPZndx3LXa32s2
         k0+1PoABUPGbTWH3a0Bwg8Uk5SpW4pTz/EBugCB73f2CeM0bTNw1nnDx08LtgCHA8ywA
         j6L4By8mMolbFX1enjTsxrgNOhAz07kmUrU6qyoR49Otr29nEibaSBzXMqTbmQFQ8gfr
         AZ5w==
X-Forwarded-Encrypted: i=1; AL+hErFDzPTwCCRxGquyAhFUiCeS6/D7bRCmoon39LtW31Z4Aga7WmHUbgmnvPAlShHD9varl5vdT61rb3hp@vger.kernel.org
X-Gm-Message-State: AB4q+uE/9i70t4japiXXtMoDDMc19UE22pQxNRgQPTXKG417oPhwFS+P
	A64CSEl65kYT0C5Ids1AqtLniIr6k7noClbJHNb5wggoxKhetzG71ZL6
X-Gm-Gg: AZFdTZcd/7XZ0Wn//4d0IHLUdiJEPpjohAYw+kwCE6Rpd/pMOeNYmKmZlFqIE6LJz4Z
	JdwgekN9RKPTIo7DpaujvlKBZyXf4TJeamePThz7ZsPVWD1Dha7vruOfzVnSUlNC6E6D6wNCz3x
	OhNzTgPfnL0RVEwmG0sP2Gu2vjEzVXBKD8/u27w+EfkBGb+hgWFVFjXBW96tCAYw41FPmnIheDS
	35bkyn4aV6Ufqr5w6qeH6SNlR1a7u1Has1GmmLRhkPOuiy7mBs9BUhsybtSG0K4YdSHl5Z3z8gW
	3+leu4S4H+R+EJX563VSawHGUayv9dz6bOs9sToU1ZDiaAEHFWz0p99XPCUF11m8GdH2fMZVxsn
	7laWUTe0TIy4s3nfnOd+qJjg4UOIs86Kq25kS2Wbch/jQeyhgU9ezwVIz3Sdkuh0v2V6TlVtTbB
	u3P8T8n0DHqvUNOh1XALkGszr/jdlJV/Srq+ZgcFq9PWaZL1XlopdR+0vft+hCL1sFe7Y+qYW1Z
	l9Aqx9Mnn2bpU2p25OVn7PsGM0cV3Zzlr6/GXhAs9f/pESFgAH1lnidXT0ekAW5bW077EjqTTrO
	iNgP/Z7DVTJp1DpFoIdySAMxJ46hqGS8Pa+iYQ2PPoT+o3UtpOj3QOuv7W4P0jx03olQsjujt/9
	6LrjJUb4bGlRUK73BJQVG4CMy9hjzNYzHRLFr21qjJisJERrfA5DMQbqU82CWgB9G9i0j0h0vdk
	s=
X-Received: by 2002:a17:902:e849:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f549021370mr57528495ad.38.1797607253926;
        Fri, 18 Dec 2026 07:20:53 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:53 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v4 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Fri, 18 Dec 2026 23:20:17 +0800
Message-ID: <20261218152022.13561-4-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
device types and the register field definitions shared by the MFD core,
charger and regulator drivers: the 12-bit charge and OTG voltage DACs,
the OTG range-select bit, and the manufacturer/device ID values.

The two parts differ in their manufacturer ID and OTG voltage ranges:
the SC8886 reaches 20.80 V in its high range, the SC8886S 24.00 V.
Define the common DAC mapping once and the range limits per part.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 include/linux/mfd/bq257xx.h | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..ff61897add38 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,42 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* SC8886/SC8886S OTG Voltage Control */
+#define SC8886_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886_OTG_VOLT_STEP_UV			8000
+#define SC8886_OTG_VOLT_MIN_UV			3000000
+#define SC8886_OTG_VOLT_OFFSET_UV		1280000
+
+/* SC8886/SC8886S OTG Voltage Low Range Select */
+#define SC8886_OTG_RANGE_LOW			BIT(2)
+
+/* SC8886/SC8886S Charger Voltage Control */
+#define SC8886_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886_VBATREG_STEP_UV			8000
+
+/* SC8886/SC8886S ID Information */
+/* The datasheet lists a default of 0x00, but hardware reports 0x01 */
+#define SC8886_MANUFACT_ID			0x01
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886_DEV_ID				0x66
+#define SC8886_MANUFACT_ID_MASK			GENMASK(7, 0)
+#define SC8886_DEV_ID_MASK			GENMASK(15, 8)
+
+/* SC8886 OTG Voltage Ranges */
+#define SC8886_OTG_VOLT_LOW_MAX_UV		19520000
+#define SC8886_OTG_VOLT_MAX_UV			20800000
+#define SC8886_OTG_VOLT_NUM_VOLT		2226
+
+/* SC8886S OTG Voltage Ranges */
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886,
+	SC8886S,
 };
 
 struct bq257xx_device {
