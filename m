Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466376;
	b=z521V5NFdLMkGhWWRU96sN7Hm9g1Lb/Bv9PktOdaat0KgFNrKqDG2wi9SwV8Rvyt1Uqi
	 Hhcya6w3ao0a4WP9IJh2Z+hVA+tZ1ehaYtvlE2Vwdd4CUnJU7pedkyFsWYolbd26KL14r
	 t+B54BEn95IUR8nktrEfQJDPd85p8y87XHRI6x8bADNaUefSUoFXvEi/Nxi/CE+QBTTWv
	 BcOkPgN6ocx+SYH/paE4OxvVHsKM3NDCgxyCkPhXtgXB9I6A1QCLOTE/uxAaUg3yMikj5
	 MgJGiqwPNOSTofHeex7H1Qlc3URZ48CPwzHGw61uz+84PK8jewRavAICTeWvtrx1WwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
	b=v0oLGNt6wkbT7yWKlBLGFeAKJCspePaCu+g3Dq2UUV6EWud3CuGbWE8rrvdLQHhEpSX7
	 FSXNT5Qwwug0Vtqjxq7dxhKPbosAmdrGpjqVxhJWTLTwgZPxy/Rnq0fA3Rugjd7b2tUlg
	 Y/arRIU0tabScNP4uPD38WwvaTjdJie4SZMv/XQz9l74gW6MAGYVyBrhObnpThie2zZFQ
	 PPRrrJEdnTr3Q/NEt1ofiwGaAabSHaJjOtJ3T9afsFGP4M9vSGb26Llik3JQ4VVBbUF5B
	 J4+zMZSmF67bxiSSiFJMkLA7BO06F8qZqpm9a3lat1llURZdejZLZ7/66+88nHVQCCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="SYU/53J9";
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5982C606A684
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5982C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=SYU/53J9
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4b8587b395aso152101fac.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466374; x=1798071174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
        b=SYU/53J9HxBhA/Tk910A8jZOpvYEhHFYGHybLphV3ckZa/8JViECtcmyhV+jzt0vjv
         Vt/b3vmErtRWLA3TU6YZiS8CthZvjs+1/zXTz9Rszla2eOhJqv+Vsam1U9HveoGZiAPE
         h3NEvoY+SLmh2gjVbTBm0HGJ1RDbZEJgRKtLu9vjlqWtlNr0YNJZ+8sIBpy1rvE8zSUG
         EjwoOjNvXYWf0Al6IH51i8UJ7K26yl59FL6rA8jk+WMFYmz1dh+QPtbPuaKAt4xWNFLy
         nJMsMMgH+VU5M0sFF0qmN1pTIT8kPs0p+1R5i+AVECQKLo/MobuJPUb5EHpNXLnuDWQJ
         JTng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466374; x=1798071174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
        b=fRKTHYVqshxQf0GBLnxwB1A3VbNAlbqAUjhD9E/UbdPOB+OGxfHMPrv/a8sBa19eCi
         hFIvey0xgeijsvr+pE2wO3ZZiD+bI+qHOvMXWOyZDE7p6xbO68n4l4YH8lNqfOacQNfW
         3NWowZ9A/TTNFpS1wEO2On1RoLDDRrCK/yyAOmC1KrhjA4ZfdbREKNvI9zm5Cf+s8+rW
         9huKaU7Gfmvd64KRk0x3HwjofnlbPBGj6PT2mERzHXwPdo6C6VmE1K6wil1tNc7sKe6B
         A2pJgmHoCr+BoWiZi9L/62kophb+qwNob83DIvKJN5O5Y00YOvR1G9fMjVESPKU6RGiV
         3Ubg==
X-Forwarded-Encrypted: i=1; AL+hErFJ0Ry6HQbwsf1ae61/68Jpuog2pLPnS+PQ/5o/QlFLgAlVUccQyuPSmQUXz0KfuDkd0XH9TC53/HQ3@vger.kernel.org
X-Gm-Message-State: AB4q+uG9Xtf/34fwVBMfmYL3ESiENKoQuzPus0TQ6T7+YiAi14ePhC2M
	+lNpPwwZRBG5tJsMtX4N7c+zkh+SNefYuMbUtRvF2b5fxI3ASlDSgBBNw7W0z9KfBxM=
X-Gm-Gg: AZFdTZeBSIJiHUlFYOSmrVi7iVCC9+UFlSmBL+s2DJHuYdSU1ATFEdsLhvF+HE0AUPV
	roGYSvbZ4jzymypFsVGj/myj24yz0fx5MrK0tz8YQkCsrHbyySifMjKTRPqMmC0yqvKgSwOc9WP
	Wt0R5jq/rES2/3OyzrgVk6PgcxkAETvDXiU5Ht9sd809Md48jZ1w31730C0cwmh5o89YhUTKu9n
	wHOBM51XzYYQ6XQAzYtsnFWxEBRzuQc9+o09seTpNjof8mBqzKNpnPmI164WaQUt5cD7s0OBLJa
	iYJ0UDjUEPQ/qN6nxZMPnI2EN4dDCiK/sLnJm/Dxmbb6srXh/Tz+UPBY7WomJ6CS/NdrnaqlLl9
	GL8n5BlWgT6HsLSdcDQZ1zwWf/rkTqcISoAHZX6AYk5n3HH4ELgriFRcHFahtOWnJ6mAOsHI1xl
	cMq1H41cCiBVD1N1A9JKdridPjYRfYpTuCKJTbK6fUSfvP8JMXwIjv9/Evo1lexdVyDrnA5MPeo
	E1tc5+QRSNTDxfn9kyITs7Mo3ZASAxa5DnefqMQz6CL3TxV7hjQPqpYaw3T6NvKH5rtHqQV5ch2
	aqZ+YMuiVP3bPLVNQJzQQaNI4Qx8jFP26skcjOiX1EhsXH6c1EYuM/0p/g==
X-Received: by 2002:a05:6870:ab8a:b0:4f3:4881:9d1 with SMTP id 586e51a60fabf-50c8bcc2968mr29748fac.25.1797466374373;
        Wed, 16 Dec 2026 16:12:54 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:54 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>,
	ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator management
Date: Wed, 16 Dec 2026 18:12:47 -0600
Message-ID: <20261217001248.2558159-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217001248.2558159-1-elder@riscstar.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

QCA8081 appears in embedded board designs paired with GPIO controlled
regulators for its power rails. Add logic to allow these regulators to
be turned on during a probe.

In order to avoid the complexity of tracking state for suspend with and
without WoL we take a tremendously simple "always-on" approach to
regulator management, essentially relying on BMCR_PDOWN to conserve
power when the phy device exists.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - Added Maxime's Reviewed-by tag

 drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
index 59084c03e7a95..ec05b77b99542 100644
--- a/drivers/net/phy/qcom/qca808x.c
+++ b/drivers/net/phy/qcom/qca808x.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 
 #include <linux/phy.h>
+#include <linux/regulator/consumer.h>
 #include <linux/module.h>
 
 #include "qcom.h"
@@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
 		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
 }
 
+static int qca808x_power_on(struct phy_device *phydev)
+{
+	static const char * const regulator_names[] = {
+		"avdd18", "vdd", "vdd18", "vdd125"
+	};
+	struct device *dev = &phydev->mdio.dev;
+	u32 count = 0;
+	int ret;
+
+	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
+		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
+		if (!ret)
+			count++;
+		else if (ret != -ENODEV)
+			return ret;
+	}
+
+	if (count)
+		fsleep(phydev->mdio.reset_assert_delay);
+
+	return 0;
+}
+
 static int qca808x_probe(struct phy_device *phydev)
 {
 	struct device *dev = &phydev->mdio.dev;
 	struct qca808x_priv *priv;
+	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
 		return -ENOMEM;
 
+	ret = qca808x_power_on(phydev);
+	if (ret)
+		return ret;
+
 	priv->led_polarity_mode = QCA808X_PHY_LED_UNSET;
 
 	phydev->priv = priv;
-- 
2.53.0

