Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364397;
	b=vB4tBlDX0bSFl9N0oA+0s3KlXAR86EHcrL54VGDhGgykeKFvk9llV0IeVKUvv0joLmwZ
	 yd2+F8ORvRuzS2F0T7LxmPvH9yDW9wJPmLn0D/+qNKTwBVL4ihXaWLqoZaAouXyNKjOej
	 AuLaDDdyqw+IURGmT1uHaZ+3IHLTNPTJ3yBvhhrp+omVcwlH7hVamftpKB1b1nc5Whh5a
	 wFlY9K1RBm8RV6v3nRWGQDUNuqFJ4V/UWNKkNxbfQDBob79QP1MehcPVHJvSFrHSqccv6
	 rhsBGapl0eonFPwez5/082VvoB37C94tAep5/ioJoYoCHQxwehUHPeAJ1zaQxB10Jxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
	b=iTu/rep1RCs7F5bPvZCJwI/PxQ+waM4YSuZDSV5kOIWJISlKRzD6hyEL2UdSpIMgInjS
	 mLXgDoAf2L7iNoGJoZiOKJB6QObw4IAUlRm/CEZIGeHPnk1+kkHzE9esHzdf1nC3gn1Tc
	 MQUWJoYN23JwVn95eAMEmIaxqQwHMas9kyrLN1mOEi1W+J43/ZQd7Cd2axevE0+4tQx2w
	 cfVdkDVYi9hYSQeOSE6FSgL3ZVVP3a369QKLIiSRhmY95zG8AomjyY3iaUfh/vkhymh3O
	 CzFnBVr5hhPdQgiGBBUHjb04dJw/Ko0oAiJHylv3IDVdkwq+f9tD+lt6CaQQxhsxsqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmGc51A0;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676DD606A683
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676DD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmGc51A0
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c344258d79so1512406e87.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364396; x=1796969196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
        b=jmGc51A0KOYc5BzTv65eQmwrMibYqFuCHK8V+UNwLbSKV+0R/HA6+KV3DS8O8j6FOC
         lQMTlGoeZkBYPv9DqkZFb4cN/nodyTK9rVlolyE6REH4L+9J7KYAeLJjbyeElx4tiXU5
         Mc6T/aywHgzyD9gIXBI9XO3q0MeCLngSKkfgNlg88Gd5GaBs41N9KiWClq/uGtzFaJ0j
         TQxBSn2v9vg4tH954aZOqsIqMEDiqbPKZo1l8aXiCVGqgi23MwR6qhKX8GtW20Ei9H9v
         2KsKCDmZxvAJ++QZYbSZUX/8wmEG6qKymZCnJLnxAUtQZd352JYealXzR6RIecJwdw4Z
         Ehcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364396; x=1796969196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
        b=nCkPMG0SNpgNi6J9bzP9YY0CaJNTPYMKwRzXDxOOq024rCfk4lrA57LvYKpPqmXqQV
         +lzaVaFrJKNGlJuHrE04xz8Y3C+NkJclt+li5U2gG1V1rujHQzFcofi6awSpwgsoK5qX
         R0PiJAFRENxVMZx2DVniwTgVcoIJKh+SbZcgT3DF6mO3A1soLgYhD3pYFt7vtie4cPJV
         bYqdwDKOzFKlDRr4FbIMZKW1zTk2IKINKpeq6/ASQnFPECTQuz1OVDubqzWxMlfV/0mz
         q64FGn0xvbXg2kFtAwAQdm8NnERN/tJcGagHdcHtJqQdNkm976hJXRsJ7TJdnKWV0vwz
         VfiQ==
X-Forwarded-Encrypted: i=1; AL+hErEFyBNj4tiEXUHiPGGTox3CHXVKQ2iEeliDk+G90/6qGu3ahIAkVEA5LX1jTp+4GnOj3BqOnvCNrBhe@vger.kernel.org
X-Gm-Message-State: APuU4Z/ekUk4UqicMY7wwHH2PPQD5P2j5XNJjELvDK/e9L6hEEq99DmL
	XGuFygQtzvLrhBLj2wkFOSnxDsJh8/mi3iSYRPg6DYDridZuZZeKe8EI
X-Gm-Gg: AZFdTZeKH2rNfhOm72rXVpsMI4FiRwK3XEYME9xkqvJQGncGE5rmsIkb70WCiDn7hLS
	LnNp0xqDDjvL4QCMcT1Sd5quShpF9/VXSRZZfYRhTtXtTUwpDyx4LzN2HLlBsw/M2LW+fnp7sHK
	SmPHhj9+Lj5kewHs1UUXX2w4XYx9g9mY2D8RYEM3Ws8HN6WSeOwBlK4PfISTn0al4IccLW4yAl7
	tF1SDFNDE5Yr0EdmpUabyYVJxhM56ifOv63s82yjwN6qfHrExxCmedAbN6V8OE3fwIRMYiIX9yN
	o5qKisYw9rPuEzb2e9AnwTEc8HXbiO9cuX9CDMLauzbI7xKxRR5V1XJYpwtn82NIJW7PZlLXP8L
	waohZEp7IAAJTiQNzGRxeQmfzs7VW84unbengENoa3zCORrYlMOfEYZFay5e+5/21QKK9/wGutV
	ZPRD8OXIUmWeRURjiP2+UVEKh6AFFblEFgS2OHxEZ55C1XXyRaCU85Kx5I9kxpmc42aFsaZbsqC
	MSR8yiJpF4+vDGsRe4nLa9IAH5QBZa52BI9DA7AY5mcBRZAvJ29kAGT08qPFD5yQEjDASLaoEHc
	a4PYldmfJtlFS0tgZFJujylduKOp+ehU+9ZxZDzBLK24lWx3X6EpPJ4/YR4KyGNt7dDTDL6mvlJ
	h9NYOh4JKTF+hJGqOh9Y2NaWlQLnXb+U=
X-Received: by 2002:a05:6512:693:b0:5c1:5b06:27c0 with SMTP id 2adb3069b0e04-5c385f4676emr155254e87.3.1796364395520;
        Thu, 03 Dec 2026 22:06:35 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:34 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
Date: Fri,  4 Dec 2026 08:06:05 +0200
Message-ID: <20261204060605.20688-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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

The AAT2870 supports a dedicated main power supply input alongside parent
power supply for its internal regulators.

Add support for retrieving and managing these supply regulators
(vin-supply and in-ldo-supply) using the regulator framework to ensure
proper power supply dependencies and power-up sequencing.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/aat2870-core.c            | 5 +++++
 drivers/regulator/aat2870-regulator.c | 1 +
 2 files changed, 6 insertions(+)

diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
index f5409dd91efb3..9017960ee73b1 100644
--- a/drivers/mfd/aat2870-core.c
+++ b/drivers/mfd/aat2870-core.c
@@ -14,6 +14,7 @@
 #include <linux/kernel.h>
 #include <linux/mfd/aat2870.h>
 #include <linux/of_platform.h>
+#include <linux/regulator/consumer.h>
 #include <linux/regulator/machine.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
@@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *client)
 
 	aat2870->reg_cache = aat2870_regs;
 
+	ret = devm_regulator_get_enable(&client->dev, "vin");
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "Failed to enable regulator\n");
+
 	aat2870->en_pin = devm_gpiod_get_optional(&client->dev, "enable",
 						  GPIOD_OUT_HIGH);
 	if (IS_ERR(aat2870->en_pin))
diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/aat2870-regulator.c
index c2d67f99498e5..aea9a5526a110 100644
--- a/drivers/regulator/aat2870-regulator.c
+++ b/drivers/regulator/aat2870-regulator.c
@@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] = {
 #define AAT2870_LDO(ids, match, vsel, vmask) {		\
 	.name = #ids,					\
 	.of_match = (match),				\
+	.supply_name = "in-ldo",			\
 	.id = AAT2870_ID_##ids,				\
 	.n_voltages = ARRAY_SIZE(aat2870_ldo_voltages),	\
 	.volt_table = aat2870_ldo_voltages,		\
-- 
2.53.0

