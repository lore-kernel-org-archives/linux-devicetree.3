Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436800;
	b=juJGJWQaYK3OfPivP3T1hXhBwkNaY4l+yyEI7sMU+xcBSE1Fj3afZ9GAhIswTB/TAI5j
	 OuMvSBVDpbIFudnl7s4gvox0Esntk5pYLAFBWVvPTJgj5bf5x9hJ53gXoqQtFStrzMT+g
	 sh7/MQx70JbrYXlIOvfFyTfYftDQ49m1zbMNo7ikQ0thdT7zlzvUWXr87KwiXtg+zmGUq
	 KVPqKRjOdbpYbWbzRp+Kg4nYyNrErZcpvqXfgZHdzQo13lexDGZz1xJtXuV8Bs28y5qhP
	 pXPnv997SMyR7kSYeXJ3YZNqukLfr9R3n+PyUQMqWSgO4cp8cglP22EktIB0d9uPPNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
	b=swxMXj5FleqMbZv6GPq+8C42sSizW92sKN3YpB4wmQe4g0+yKOCWtEeL1NqPwPH5/Tpl
	 FUFKFoFRSb8A3benWfI3XU5Weuw5PR5POiZy/6s1scKXD9ryKM0GrHCnw6sJ9jkO719AR
	 T29yxeG3GPIJy1dqn0wWkGZlSUBSl04akzbFpKHv0LjNWqhxilDETVEeap5zNMHfh60X1
	 QFDeKXHYejMH57WAhELI+kgngLXI/nvf9nPaHpk0qKmo0LsQBUYWvBglWjmrajYfS1EUu
	 NeHsK/r+3CpzMhfl6SjcBQJZR+Y8bvt9Xl8sI6fYo6PERgkYK08z2/q//qENQv5elLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PjnFN/ft";
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7BD606A32F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7BD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjnFN/ft
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so1510146e87.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436797; x=1798041597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
        b=PjnFN/ftF37kx+AE7bznD1+CwUQs0npNbc1GVtoDOf7zQ7sD4xqHe7ldERcUzWLOQj
         IXYeulJb9O0BclZkPac5QFKgk5RNj/DJYT6eR92nyIFHR/wiXYTvXmFBcBG632WJMGEM
         oe9aTwv9Qe2yRtgvNTAAJO7xqjX2IPkPfJyfp5s5M+yvLtRlParJrNACGgthdWOSFcIZ
         /zuK/HwXhvwRn61/76IpIABWBIvFfwcbZech0NbAdyGEHikvMyifW+bnN2MF1Ldy1iJk
         Rh2KJR1X5fxZU0P1oE04+E3UWkFboyWJ6ucPKre0cSXnAvbqXX9xstaqUV5QFcklF8OA
         xULw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436797; x=1798041597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
        b=pHykLOtAAzLq2umOVg0hzPL7DyNq+cIAZB4vX0i3h1mw1AgyZMTxBMds3k1uUwX16W
         JryWzJEU1u5pF1EiInmiD0t6bcmVQNtTDxBHVSjMvAM3AixDlOiZa/pue3HpvNrh/Sm5
         YYfbwvA/7IF0rNdcu2Vxy5IIEsBxpBANxXdSreH/R+W3OfQdk0wRJOOFbA38py4DYZOj
         T+o7TLT9cYCug7F28AodeQtvsQZ9apW2eUmidjD6oBM9T9MOVGPl1JnOc1M0F4ou9szp
         HuZ+hjijhp/yDoiavanlp0oOshKgBXLmdATR5qdmRL4t+M4rG6Cwd7gr47QANN2q1s+t
         nN5g==
X-Forwarded-Encrypted: i=1; AL+hErHM+awAaUD/j9vUoWBBqJtM6RyqNVlRnOP625aI8uzhjHHENBMbwbtXkXiOU/Y+vkbsfQfYYRMFbpwb@vger.kernel.org
X-Gm-Message-State: AB4q+uFOMxHXSOHk0/bGQ8n1KXZqJqbuGGpoQTU0MKu6HLlzSxW9n8hr
	NKaUF9eiiHYriZx0spoXP5oq6l2LnDCYRrweVY8pMhJ1uCnEtEwFVWEc
X-Gm-Gg: AZFdTZdNfCGIIvgA1a5ro9SAwRc9B1kCf/u763H0UtKN9T+ulWJxTYz4xNKB+wL3q0j
	UuaigCRZX6rf4UTg6NU+mkZFAKoCHuwJ97Kx9r8r+79xNSC7uHk0cnAc17pCW4bdg5UKsBVgv1I
	t11DdAqd28ZxZKwrRmM9AOjBMT6Ch2i8Nyu4+B03GnGnIxtWLUnEyMVvC/7usvxpU8G5XBMgB7h
	I1RmzIni/opuZlUHtvehkrwtbDsfVNp34wff8OFMLTVgi/kBA/Xoi4DrLHj6Gl265olJpPm3ACf
	A62FLhxDWj831B8Wt2D2XA2GP40a2MHnALLj6SY7aWDcENp8VAezBJr2nL/IzdtPtFPN7EC90jA
	GUIgGWFGWk+U29J9r+4Q9DMKOYZdC1vynqKuf7cju33aDmQg5/gUKbRjnHf/niywC11aoZ2Mfxv
	/gtM/v+tKRupgexwv9/wpPSzyEeiUKF2FTJTEwbG8SQPHi6v5OdLQlI4h2llyDqPCg1cOKG8PGC
	LnOsIyhMB6uQKSk8Rcl3FLrUq1sEiOyRaoeyUv13fkOu88sreg/DfO1yGgOZQzTBO+afTzXVw26
	3/U2Noo2/v0qahkMBuxcmDUewa/Anm9MfWqbDci0eed7py3NSq6yFanEqSCQo1/jbq8cYEx5l6j
	Fia7GNm+bKX6CIRDSnap2Tu/YErGyVpY=
X-Received: by 2002:ac2:4c50:0:b0:5c3:a0b8:a66a with SMTP id 2adb3069b0e04-5c54bfda37cmr876750e87.40.1797436796693;
        Wed, 16 Dec 2026 07:59:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:54 -0800 (PST)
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
Subject: [PATCH v9 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
Date: Wed, 16 Dec 2026 17:59:31 +0200
Message-ID: <20261216155931.420378-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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
index 0fc9e18cae85e..183115452004c 100644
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

