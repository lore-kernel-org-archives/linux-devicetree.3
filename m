Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524257;
	b=PoHCKImgd/V4Y/fAxtYOdpG/61j0rlVbOKWzhaClxyI9L9V6HnPlUsFEjsP92CfuSMuB
	 YUG5YVre1wrxAAmffJXqniMG/VlMWleiCBbmmVyXWi0SQ6BUSdMCi4jUkAWcAoNNgZ8Rc
	 C/Xdp6ix4ZNWjOEdqj3JN2MgT+QRGgkKQBKMWHI1WCLismqdAFKg2axDuvZilJGK2x0cV
	 ObkAWUTS5BlTYCL9uqNDqWTRGdpksAW65MhymCYppsGDsDr02Fx7qwM4lwyuTYfcnukNL
	 ML2QSi5l4lNI9/00v1s/hgpGRNrDl2hIZaqKmtjvMfNhH1+G5XIqPEfFYAlwf0BJBgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
	b=qZtoWXp1jq/wiSrs48a+6k6w5hnI5AiEpMx+D3B1QhTBcJg7g9OEFt4TaSDjZ8DHzvWJ
	 Q5rb7zZAn+ghkrxVNxvo5muS3mNMBYT1DiMSj8S0RHe57UGg5aGjQKB+byZ/hTszI8+D8
	 6BnccX9NZGLuiDT24QJB2mPUiiSaycVb2d2k7PQrAehKi3jlYI+GMbCLFz07l5zHva+Hs
	 xg4sqO58I7fZBfrXddgp64zWr0hCpRAtZPSjdEWTTKkqFIlNp3Q7PCGEINx2/LnJ538MQ
	 So5pfj1S4ZhYKAqIvFs4TrNmXzOad7oaUzXnR03ZCzwRiCm40avrc6DqQPKtGRM189g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbWTRcyE;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BD5606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 02:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BD5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbWTRcyE
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2efddf749e5so15066905ad.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 18:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524256; x=1797129056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
        b=IbWTRcyEMTm8NslhC5u9EvdxNitSgVIjjVSCemmo0kHkUlpo50RqMhZg3l6NCWLRsb
         +PEfi2mPMpewwmibhSc1vrLtL8hIIbrZ0Wa9FiolCuAZ4iPQICYjSuynp6tMNaG27Xza
         G82VmekZ5IuWyuAQ+GrG1wTwoTrzj5xeLSndKocAcDvXljzA8SpsFsPk5tbCTvZPdVCJ
         Amm/mFPJoGc5tV+bHp6PuccNbd9rNn8lXeLP5aKLczp3Z//IRlZPdRTmSeLB2nQuIn0b
         eJycnLtF2e3vg1gwJRC4ZbcPE9JISAtb8wFB660uSBgJ5Rc3zej+mfa6wxZwDkqvLkmG
         anRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524256; x=1797129056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
        b=NOZkRzJlHKFmMT2Ku3mGRYoY5Ckw7vNZJE62x5vugM/MxCtkzF42dcLVUtAxGi8v7c
         SPo4YB0A5fFmUq2V83cmsm6XvV/oDDDf826box+o2Yzs+nHrtWHBMj/yWA5ncgTJu6pp
         FFPM5EsvKe1uBZUhkPCGyDKr4E7+U1PoPFIVw65Uibz3qGDrPDH7FHOvP1xItISpOUOe
         PF+jC4Ql0hxw5D1uAJRlaKVIsv5pSmpO8knQWfUFv2ji4Ok+rRYu1U1usE77YCr4JNT9
         FFwCRwAyWcum3MUcAy3hYckC5BpROzsgbfn7O34Xc4WFGNLYxpvYsDW31fbZJJxyXx+l
         FisQ==
X-Forwarded-Encrypted: i=1; AL+hErHpSem+Npf3CNYb5wtljvEeC9uBseqE3D1UagZv+m5NjG5P33rhTqrutGtRK69R4tc92TJplZbDVapA@vger.kernel.org
X-Gm-Message-State: AB4q+uFeA0pYDa3LCMtMEJmbzUF52ryni8G463u5I5PrB6SZus11LDAN
	zZwbetshokMIMqZUE1vB7yp0otx1t1A2+qERXzeJ7Fi/nrK70JGqqFpj
X-Gm-Gg: AZFdTZcaVy2t+MBY59JEHfZeE4R3NrY92gd6JS6XiPBp0FmzO9eOdbgA95WoRnUV3wg
	9o8Aj45KTwBwxV/rhb/nh/lNxMPygN0YO6+J6iJK3/+D/GniRvw9oIu2aME9Pc6EeHVNxvgyrw7
	EzysC9xrtVWkB/m1Vme62nki9H95asFPuOtWSWlFJF5NUdD4pl59DUqv4+V6xBVXwvTCTSaOHoY
	MVj+aBPTcmMj/BCTLTva+dtyViMw91+bdGbGJToexc2JfPpRwaLbSXnSYIt+0v1Iy2SqVUEWp1l
	pHBh85bf6nZ/uYQd0rkpSYnjlAMnDgP9Ml43WF9KYx1QVT9sXuM5gyVi40KPQIKECgFiS8PJVYw
	NaTc5ATzWfWQmc3uthFLQ8fcyaDpQZKSdFyChHCTJ2nu/EfKlVyFuvvYK1Zz1z8B20H0CHdiBuQ
	XKEe1keBeKRIRP1mTtsYXV1ZZbwq9IklauExiXmnggRQRXkGr/EZcNUudPnTDtbbL+NRIp5ZBhy
	Qpy10lQhpmEzjIuL1TgB8o4p1AdqCMCTCiCx7Yn6resqIbt0pKpMe9/q/D0FWXjfO/0A7hOJ8ZL
	5i2b5yPJCjMsZkbersYpIqHwhIDJGuoGQFmVfQLXC12vdLAzbbmw6fgCCelgS9oHTzVAUMig+qY
	16A==
X-Received: by 2002:a17:90b:4a86:b0:3ad:dc36:c3d7 with SMTP id 98e67ed59e1d1-3b5cbb98acdmr7307153a91.24.1796524255954;
        Sat, 05 Dec 2026 18:30:55 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm3911247b3a.23.2026.12.05.18.30.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:30:54 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
Date: Sun,  6 Dec 2026 10:30:35 +0800
Message-ID: <20261206023035.36598-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206023035.36598-1-zhiqizhangg@gmail.com>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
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

The JH7100 binding allows each pin group to specify either "pinmux"
or "pins", but not both. starfive_dt_node_to_map() used
of_property_count_u32_elems() to decide which property is present, so a
negative parser error was handled the same way as an absent property.

A group that contains a malformed "pinmux" property and a valid "pins"
property is therefore accepted as a "pins" group. Similarly, a malformed
"pins" property can be ignored when a valid "pinmux" property is present.

Use a helper to check property presence separately from array length.
Reject groups that specify both or neither property, and require the
selected u32 array to contain at least one element before sizing and
filling the maps.

I found this issue. OpenAI Codex helped draft the fix, and I reviewed
the result.

Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive SoCs")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 .../starfive/pinctrl-starfive-jh7100.c        | 61 +++++++++++++------
 1 file changed, 43 insertions(+), 18 deletions(-)

diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
index d89f6a4722..eea9e8cad9 100644
--- a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
@@ -472,6 +472,34 @@ static void starfive_pin_dbg_show(struct pinctrl_dev *pctldev,
 #define starfive_pin_dbg_show NULL
 #endif
 
+static int starfive_dt_count_pins(struct device *dev, struct device_node *np,
+				  struct device_node *child, bool *is_pinmux)
+{
+	bool has_pinmux = of_property_present(child, "pinmux");
+	bool has_pins = of_property_present(child, "pins");
+	const char *propname;
+	int npins;
+
+	if (has_pinmux && has_pins) {
+		dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: both pinmux and pins set\n",
+			np, child);
+		return -EINVAL;
+	}
+	if (!has_pinmux && !has_pins) {
+		dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: neither pinmux nor pins set\n",
+			np, child);
+		return -EINVAL;
+	}
+
+	*is_pinmux = has_pinmux;
+	propname = has_pinmux ? "pinmux" : "pins";
+	npins = of_property_count_u32_elems(child, propname);
+	if (npins < 1)
+		return npins ?: -EINVAL;
+
+	return npins;
+}
+
 static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 				   struct device_node *np,
 				   struct pinctrl_map **maps,
@@ -491,21 +519,14 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 	nmaps = 0;
 	ngroups = 0;
 	for_each_available_child_of_node_scoped(np, child) {
-		int npinmux = of_property_count_u32_elems(child, "pinmux");
-		int npins   = of_property_count_u32_elems(child, "pins");
+		bool is_pinmux;
+		int npins;
 
-		if (npinmux > 0 && npins > 0) {
-			dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: both pinmux and pins set\n",
-				np, child);
-			return -EINVAL;
-		}
-		if (npinmux == 0 && npins == 0) {
-			dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: neither pinmux nor pins set\n",
-				np, child);
-			return -EINVAL;
-		}
+		npins = starfive_dt_count_pins(dev, np, child, &is_pinmux);
+		if (npins < 0)
+			return npins;
 
-		if (npinmux > 0)
+		if (is_pinmux)
 			nmaps += 2;
 		else
 			nmaps += 1;
@@ -524,9 +545,16 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 	ngroups = 0;
 	mutex_lock(&sfp->mutex);
 	for_each_available_child_of_node_scoped(np, child) {
+		bool is_pinmux;
 		int npins;
 		int i;
 
+		npins = starfive_dt_count_pins(dev, np, child, &is_pinmux);
+		if (npins < 0) {
+			ret = npins;
+			goto free_map;
+		}
+
 		grpname = devm_kasprintf(dev, GFP_KERNEL, "%pOFn.%pOFn", np, child);
 		if (!grpname) {
 			ret = -ENOMEM;
@@ -535,7 +563,7 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 
 		pgnames[ngroups++] = grpname;
 
-		if ((npins = of_property_count_u32_elems(child, "pinmux")) > 0) {
+		if (is_pinmux) {
 			pins = devm_kzalloc_objs(dev, *pins, npins);
 			if (!pins) {
 				ret = -ENOMEM;
@@ -562,7 +590,7 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 			map[nmaps].data.mux.function = np->name;
 			map[nmaps].data.mux.group = grpname;
 			nmaps += 1;
-		} else if ((npins = of_property_count_u32_elems(child, "pins")) > 0) {
+		} else {
 			pins = devm_kzalloc_objs(dev, *pins, npins);
 			if (!pins) {
 				ret = -ENOMEM;
@@ -579,9 +607,6 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 					goto free_map;
 				pins[i] = v;
 			}
-		} else {
-			ret = -EINVAL;
-			goto free_map;
 		}
 
 		ret = pinctrl_generic_add_group(pctldev, grpname, pins, npins, pinmux);
-- 
2.54.0 (Apple Git-157)

