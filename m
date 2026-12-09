Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811865;
	b=NVHi/N/yoCb6Ob36yCnqtTvrD1f6QGEPji0p2v+fY2E62Bt0MuYt6PQ0I0yhjMrO4oc4
	 6jPjRMOVkNbpDEVMY6ifXSCGGM7vFkaE7WikTPpMoDabTX0VstzdZGwdjhrEFZpNGLy0p
	 LxZ+Ml18xsuPikzghuYtd4pLI/vzIO5mLj7J/70+CyJNoAv3rnD+t+/QrrKn6Qmut738J
	 Z90a6Y2Y8eubcbU3ay9INDBe0zAdap0d5VJ2jvi2RxGVG8jsNUI3h4oGRIWD/ZKDke2at
	 lullyJhADrVlsbKHdZOyvw9er+IL+yTdK+Kvawjx7eWZ8o5hs56VLyyqQ8ER6DsHdBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=L4t1kL+nrzEFBU/oH696g8EC5b6boXauscpF82w/ytY=;
	b=pwFBDzJD4rQmdAGvo1rkfEyibavJ0CHrgubnx2ni3e4zUmJFpWDsC9cdI25RhCGmZf0d
	 WcqqbMvFjfzqLPhlElh9cXKzRQRUdOKCC1a5sHfsr3n5nIYjFuIbEcrG61MqwQpypaIL4
	 1LyOj7QiVvsUpknL44kdkehark5eIl5Rp1Ucx27kjWalkpnWVabIGIK0shfbENJGc8fgw
	 jWS7aP3K1vK+0CGGBehVH6SyMjCjckiFsaNnQZjtJag+C93fflL7zcxQKSGr78uqfkm6O
	 oMRzRR3fOPqtK0B8bPseGTFebQpJJM/Wjl3GpJoiY43jl+kDZLQ/5Uf4VS0BoCaqTCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWMAo9aB;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C3B606A339
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C3B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWMAo9aB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1062092f8f.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811864; x=1797416664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4t1kL+nrzEFBU/oH696g8EC5b6boXauscpF82w/ytY=;
        b=cWMAo9aBSpuAfpcg9n+9VzN9aCPrDtNqB/qT88UtiR3CSQISTk3sfVRX1caarJlxhm
         H95cKHjL1gZ453ll7d8ysi2TMf+ZYqihYcU+coWFYGr6OnqGgtqI4RP+Rix2dL6j/gDR
         Vvsk0Z+L7iN6rq85w6o/bs+5sSeY688IEaIRJoJkMpHmPcwXwzUWJnvo3104HhXpIyJA
         BEDk2TJ374Q79GlCxjJYEPySb5UkyY3O2ICSiZ49aAKDf80cKFlOUXmRYuKlX7cqyOdj
         2I19FaEhJhcurp3Fz+d4BKfDRrnn141nUMkNPFSKZb5S0ku5Rqv8fCzZMP4zN77/oeqS
         /DyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811864; x=1797416664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L4t1kL+nrzEFBU/oH696g8EC5b6boXauscpF82w/ytY=;
        b=lenw1XaZu1K3KTx5slA2kfldYh2bYJ2BQW4Jme1AsmJWqJdPjf47qMITFPvZ+OhaDw
         Rdp728ryKvHE7b+795sEnA5hBHqzjZYjUb1DLKV4JtfisjEyIRjbjPvIdrpkGl9DTPQP
         QMDrC92wS/rFZoqbkOEeam+JQfD3d85bNfQcsnD4Aug/mffbzsylPVyKYrJAbnHj6Dew
         /JyvhRzgbU5U7ayh6tDxxGnLBMS5SNaDgppE9Z0drMDke6tCN/QTtfWyCpAeLKmmEKCh
         BlVHqmgkmLazcg2WC4RUooFeLImpyfzztQMzzJEH08UxsPv1jGALLAxhFUK7UoOZ31wX
         V60A==
X-Forwarded-Encrypted: i=1; AL+hErFGY6w+IQprm19ZSlDhTh8QVY8FEFjeLf/RVkDODb+tYsyKjIm1BM0rEXZHpx+A8ixaYmk7/0xHWFwt@vger.kernel.org
X-Gm-Message-State: AB4q+uEN/HOKSctfSI6jrX4k8C8l0ANPgQ2Gg1dKU/sI640xXpnCaLir
	AEPzZ6wI60DuWttlxZAqB9dBR7O2dfgc78OkOvjjXN+r1RBLQwxzcu/liLEeYirz
X-Gm-Gg: AZFdTZepQqATOdmhzOCQ5UbAqjSAlyLMcMhHnZgS8gBRBgLiGO9Z2GRHDfFtt1qlVdJ
	HoljH+z/u8cne4VHoMWcSBftYDabkygNmGmiNRRi4ydcKlNXBC7v6OB33Ibr2pb+oz8fFIEJh8Q
	vdYhJYhwJjG1L4tukZi/fmFTNo378cYgWg5024Sv+msGlD13Z3dTPg5XnHmAAjqWsAq+257d8KW
	0OAqwbI8zMdrDP9InUrvCOuXm6GNXiSyOw91pNsr1ovwnrw2ffuDqpGSZ/M3gjATTPa658oV4WP
	VbMXcov7U9fTR/yC7faEbjizvQqReLLwsmxQTCqDqDxfCY/fDNKJuh/Q2aKYZeouEZk0JV2HgTl
	LdNigGaQzbok6+td+0Z4JOkHfqc7ITRVSpDJqVQ6cM6KVMU1YOib1pztQl8cy8JiKLTGLZEy5PJ
	TiK/kSTCFw7OOpwlILl3gmnqLbQMNeLbw9NXfltHjMXYM2O0XyXwnEiixTyOx5rfIGmIVzYis3U
	KcMqANB0RzkAHdtNQdx2JudtFDgzB2wM3GCZkS5uNTyGPSw/+1/xv/0zV+qWLqteocZWCi/JP8Z
	0mEdOVoELRa9V5tTqkDWL+yg7YaXsbYKXsoxSAP8aHbp9C6d3ZpBjlMzXSroczO6QE6lH19Kovl
	F2u2Dq4iY4Jvyt8MKFjF3OzvFfA8I
X-Received: by 2002:a05:6000:40e1:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4dd8325a840mr11503938f8f.24.1796811863889;
        Wed, 09 Dec 2026 02:24:23 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:23 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:17 +0100
Subject: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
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
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

GPIO consumers use of_parse_phandle_with_args_map() to resolve
specifiers through gpio-map properties. fw_devlink instead parses GPIO
properties as direct phandle references, so it records the nexus node as
the supplier rather than the mapped GPIO provider.

A nexus is a translation node, not the GPIO provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for all supported GPIO property spellings. This
makes fw_devlink resolve the same provider as the GPIO consumer API.
Direct GPIO references continue to work because the map-aware parser
returns the original provider when no gpio-map property is present.

Fixes: 7f00be96f125 ("of: property: Add device link support for interrupt-parent, dmas and -gpio(s)")
Reported-by: Leonardo Costa <leonardo.costa@toradex.com>
Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
Tested-by: Leonardo Costa <leonardo.costa@toradex.com>
Cc: stable@vger.kernel.org
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Rename the helpers to DEFINE_SUFFIX_MAP_PROP() and parse_map_prop()
    (Saravana)
---
 drivers/of/property.c | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 51db25cbcd4e..3237361704d6 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct device_node *np,
 	return sup_args.np;
 }
 
+static struct device_node *parse_map_prop(struct device_node *np,
+					  const char *prop_name, int index,
+					  const char *stem_name)
+{
+	struct of_phandle_args sup_args;
+
+	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
+					   &sup_args))
+		return NULL;
+
+	return sup_args.np;
+}
+
 #define DEFINE_SIMPLE_PROP(fname, name, cells)				  \
 static struct device_node *parse_##fname(struct device_node *np,	  \
 					const char *prop_name, int index) \
@@ -1361,6 +1374,15 @@ static struct device_node *parse_##fname(struct device_node *np,	     \
 	return parse_suffix_prop_cells(np, prop_name, index, suffix, cells); \
 }
 
+#define DEFINE_SUFFIX_MAP_PROP(fname, suffix, stem)			     \
+static struct device_node *parse_##fname(struct device_node *np,	     \
+					const char *prop_name, int index)    \
+{									     \
+	if (!strends(prop_name, suffix))				     \
+		return NULL;						     \
+	return parse_map_prop(np, prop_name, index, stem);		     \
+}
+
 /**
  * struct supplier_bindings - Property parsing functions for suppliers
  *
@@ -1416,7 +1438,7 @@ DEFINE_SIMPLE_PROP(pses, "pses", "#pse-cells")
 DEFINE_SIMPLE_PROP(power_supplies, "power-supplies", NULL)
 DEFINE_SIMPLE_PROP(mmc_pwrseq, "mmc-pwrseq", NULL)
 DEFINE_SUFFIX_PROP(regulators, "-supply", NULL)
-DEFINE_SUFFIX_PROP(gpio, "-gpio", "#gpio-cells")
+DEFINE_SUFFIX_MAP_PROP(gpio, "-gpio", "gpio")
 
 static struct device_node *parse_pinctrl_n(struct device_node *np,
 					   const char *prop_name, int index)
@@ -1436,8 +1458,10 @@ static struct device_node *parse_gpios(struct device_node *np,
 	if (strends(prop_name, ",nr-gpios"))
 		return NULL;
 
-	return parse_suffix_prop_cells(np, prop_name, index, "-gpios",
-				       "#gpio-cells");
+	if (!strends(prop_name, "-gpios"))
+		return NULL;
+
+	return parse_map_prop(np, prop_name, index, "gpio");
 }
 
 static struct device_node *parse_iommu_maps(struct device_node *np,
@@ -1452,8 +1476,6 @@ static struct device_node *parse_iommu_maps(struct device_node *np,
 static struct device_node *parse_gpio_compat(struct device_node *np,
 					     const char *prop_name, int index)
 {
-	struct of_phandle_args sup_args;
-
 	if (strcmp(prop_name, "gpio") && strcmp(prop_name, "gpios"))
 		return NULL;
 
@@ -1464,11 +1486,7 @@ static struct device_node *parse_gpio_compat(struct device_node *np,
 	if (of_property_read_bool(np, "gpio-hog"))
 		return NULL;
 
-	if (of_parse_phandle_with_args(np, prop_name, "#gpio-cells", index,
-				       &sup_args))
-		return NULL;
-
-	return sup_args.np;
+	return parse_map_prop(np, prop_name, index, "gpio");
 }
 
 static struct device_node *parse_i2c_parent(struct device_node *np,

-- 
2.43.0

