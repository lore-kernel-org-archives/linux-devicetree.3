Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811869;
	b=YvQJjG/g0HmToN/a95ODOxzPV8CtV0v7o1TqWUE2iIzpAyZ6CBEGW4mR354ymF3VtfuW
	 k/xN8BD8ZwBrADwGz7C+773u4RHDuO8qEgZN6Xb3nxlaJPcITP/KD9ABmHdRXHOJC0CRF
	 c8wDM4I1eiMmo6BHJWqvbgVAoMgVlNHFyGsWykpLJiSGbqbFpBVtyNHrsAI6n7Dchn5pb
	 Us2AxGd7rzoLEBUpM3MlyL051rLTJJ4zWw5WMWrJY7YK5I7basbU3dtzbKZ0Py2jhGVoM
	 FEk80MigeKeCTcfMk5FSLUkdPQ83WheMDNaS4tMmW2ihpg1W7mlWfEwFn3dxP25XQDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XZPJ1cfyWKtd1vaQEqXpqFBAPB2SsuQy7/W7/JNxysc=;
	b=dOIQoXUnJnXdc1pZ2tnZmvcskmOGqMzcAySIK4M/5V3EmfYIqtOpc7XimHTQz919Gj70
	 pDwHuxFRhqlFQOzaZEuZNWM0zOFNxeJUsZiNGi+sNZOykJrvbfo7G42rAN5yTExm0C6YW
	 IbB1hMO48Ikb7MgkbvxVsYEr6iN3C0ticDS/T3a4VJaJiCyS+zJvKvVEthHrRNxGbRGT2
	 B9feA71VYMKNH6UIftKQz38tRF8/ox/RIieE5Xa7N/xhIbMPmGm1CVEmvJksNhie1ox0f
	 NWLljDNxsMwi8hZ4ss8HV64pZWQJNjIrChIcM1W4YhyckutayBuIAkj+OVVoEWfF80g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzEpUNBQ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978C360A2601
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978C360A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzEpUNBQ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso5931275e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811867; x=1797416667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZPJ1cfyWKtd1vaQEqXpqFBAPB2SsuQy7/W7/JNxysc=;
        b=EzEpUNBQ+JA1MJacbmDdoMeHuU2cYm1l3FCgsh0JZIgrMiAPfHNrfCQk6evUVspaxs
         IzATLG016ceBMur8Ze55NhGOepbE/rofIpzwedEGE8I9jaAeRARANghO2K/FzSaNtXkt
         Y8XYW8LVSdv9x6+tr5C6jQFrjBEupWh3F+IA+S8OF5me7yQQiHvxjGNlnkNYuE4Dc3cb
         w+84UbhBQbWfweUWEUkDVW/4hxS3jL8M4mhC7+hnVuAWX7uEb3MdRSWPtSt/cohdvFQK
         hn3WqqP/KpBIiLaleWvTgPbiPbRgFQ2J8CDozXPmKXE7+LVFFFDgc0X7lbYcSCVs5dzr
         ONiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811867; x=1797416667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZPJ1cfyWKtd1vaQEqXpqFBAPB2SsuQy7/W7/JNxysc=;
        b=hbZHm8WDEByt5d/zPy6bh0smw6bj8gkSweYlf1ShuCEATGxvtAXMaHXVvZ706XaY3K
         MBHAakryCZmepFfmJqDOpiBiH8TDsF1N6lq3hWvVDqIVUBFoKLyAznTOrDl66cgOTTXw
         0ErhFxOCU8yH5eYpCD90s0Ybd6S0wTL+eXl2Pcv7tJt1BQe2yEy4vNlFa4IcCICyWxou
         q4rAfXPSTS7fRSUSh6lb07Ei51M19+aYPXxFGcPYXFowZp+pgNjJ1s2AAOXJfrxPpnUR
         MjCvZdI7XNSfxZCXp7meTOMPRkh6agzm6bWwGh0Ep15WkKESh0p9e8NhqGigN0poGjkM
         8OPg==
X-Forwarded-Encrypted: i=1; AL+hErG5M0jqH8BjEomB+FV9d0jotjaMEk/VwqnSZkMilJgncZr/xouS+ysQnPuUftAvmfORM9yPzg8lznFp@vger.kernel.org
X-Gm-Message-State: APuU4Z86+cfkk9l/Wn4XFfnOYLbGCm51+6eQbyFBRi2VHWojPXAij8y1
	gbAX+xC9Oi5WuX6CQv5JTjnDUBf6S3NRU/jGrDw2+veO+9lr6kjJ/WJRTCCSQ2IV
X-Gm-Gg: AZFdTZcJRODnEeMaS/mbI9mIGq3P2Mfd/dXiMDVw9cbCjbM1IZ+hjQNKiI4eunEMFet
	dxzcxteeWfbia21SePcMMQ5ykeGe60OBd1Ivg+CGPDvrNvdhz5NfSKhjQjqj0/cC/1DE3H+ejmP
	241wh7VEPxQUbp7Ni6tg78N073ClcwOPgla1LbWXvhm/KZvZICkFIzfS0gXO4LPpMbmWzaC16nm
	tpRrw0ts8vxWnh/QChSUpP4FtTJQkyNBunziTexYZSZD5Hb1TPac7iFK116hN1YWvBUHCyPlJ4h
	SkBnzdzEVM+sKrvcD0pIu3WEqk1PIvVtIn8Ci1htpG213p8Ma52/PCWvh7XH7DlcB4PXHuPhnJH
	0EkveMiz3QCAD9PMNp1AJ9HkWNAe744t1apD4n+Mf2FbCMcfL1uM5Qd2pyFH947IQap8OXrOkEs
	Zf+aPENH+bNAhQTvW7jCHD+O1V4NS3Dud67YZIU6WiRCERZFz+4/1/kMD/n6UrnTvpbdCwSzqbx
	grjnPDTqk7IEW6QCPG/XgpwSuo9fl/LMK4233OIo5UReB5y89iXc2MWxiqhFE1J/1tD59umteVW
	ULWLpmv7aV7GNqyo6RFN6TsukQzMUo2Q9eYO6gYMXMXc3RY9jysB36zO5Oyeh6TUgq2Y1D49JV9
	flUEOa37E36Sx98GO3H0KPO7Ms7B2
X-Received: by 2002:a05:600c:4e4e:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bc0ed2950cmr43080145e9.18.1796811867070;
        Wed, 09 Dec 2026 02:24:27 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:26 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:20 +0100
Subject: [PATCH v4 5/8] of: property: fw_devlink: Follow PWM nexus maps
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-5-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

PWM consumers use of_parse_phandle_with_args_map() to resolve specifiers
through pwm-map properties. fw_devlink instead parses the pwms property
as a direct phandle reference, so it records the nexus node as the
supplier rather than the mapped PWM provider.

A nexus is a translation node, not the PWM provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for pwms so fw_devlink resolves the same
provider as the PWM consumer API. Direct PWM references continue to work
because the map-aware parser returns the original provider when no
pwm-map property is present.

Fixes: e71e46a6f19c ("pwm: Add support for pwm nexus dt bindings")
Reported-by: Leonardo Costa <leonardo.costa@toradex.com>
Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
Tested-by: Leonardo Costa <leonardo.costa@toradex.com>
Cc: stable@vger.kernel.org
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Acked-by: Uwe Kleine-König <ukleinek@kernel.org>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Rename DEFINE_SIMPLE_NEXUS_PROP() to DEFINE_SIMPLE_MAP_PROP()
    (Saravana)
---
 drivers/of/property.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 34609b8339a4..7b1bbc04ec1c 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1331,6 +1331,15 @@ static struct device_node *parse_##fname(struct device_node *np,	  \
 	return parse_prop_cells(np, prop_name, index, name, cells);	  \
 }
 
+#define DEFINE_SIMPLE_MAP_PROP(fname, name, stem)			  \
+static struct device_node *parse_##fname(struct device_node *np,	  \
+					const char *prop_name, int index) \
+{									  \
+	if (strcmp(prop_name, name))					  \
+		return NULL;						  \
+	return parse_map_prop(np, prop_name, index, stem);		  \
+}
+
 /**
  * parse_suffix_prop_cells - Suffix property parsing function for suppliers
  *
@@ -1426,7 +1435,7 @@ DEFINE_SIMPLE_PROP(extcon, "extcon", NULL)
 DEFINE_SIMPLE_PROP(nvmem_cells, "nvmem-cells", "#nvmem-cell-cells")
 DEFINE_SIMPLE_PROP(phys, "phys", "#phy-cells")
 DEFINE_SIMPLE_PROP(wakeup_parent, "wakeup-parent", NULL)
-DEFINE_SIMPLE_PROP(pwms, "pwms", "#pwm-cells")
+DEFINE_SIMPLE_MAP_PROP(pwms, "pwms", "pwm")
 DEFINE_SIMPLE_PROP(resets, "resets", "#reset-cells")
 DEFINE_SIMPLE_PROP(leds, "leds", NULL)
 DEFINE_SIMPLE_PROP(backlight, "backlight", NULL)

-- 
2.43.0

