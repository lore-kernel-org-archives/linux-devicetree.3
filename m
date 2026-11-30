Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062389;
	b=FieI5+ufeez0ldIupvC40x1e4zEVFGJwc0q45rXVjePhkiQdGmO2MkW/SgtguvlssWTc
	 dQbfy7mf9J+yMct6ggkcu4QPDyUVoAUEP7xmyIJenR4xvrva1wjxJIdtCgJMU+02DEb6q
	 Ynq1m7MCez7NA3B82CRyO91+3qSZbOEGALqYzlCEgTzKkpJupAS22Wavhj+YnlPuLCNAD
	 Rp3drFpG/oJBDyPET/crTF/7GY0T+B/wdFJq17K7Hp1EB6khF/ZiC7eExVF2NQyuuK4oM
	 slES7rUmdwjtfOWKGky+094bFZGW+Gj7YEBZIqDw5ocIoE1KQBi3/DvTsVwa3CUZhdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
	b=2KbpYCucTHJdh4cTsuN7HsY+E6u2QAYDfxGhoJa8c1uVpyNWyKGwvx1TjrnKQ8WDpJSm
	 iiC7muPuLcsaXCPyavCTGH+Ey6CKAFLIXb+de8hYziCqLmuCIclYrx+tohDKG7O9Aersf
	 KQ0FUuXJUXSoI02rX+uCl40olIHU27FwYmdBXdSoOmKTPlTz8Xd2EOV3+33sZGZQQfsUG
	 c7cLXjmG4f37yGq8HBHHH7eUytey0JKm/amHTczSasVAG6B7iBFZ2hR5CiQBPnQ/gSV6y
	 5gIPNdHfoqrk7kJsramnlLW3ne0Qpd45CVM4pRJgcWaPPGFTaK6rw6BWywEMhPLobsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHX6LR9x;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CACF606A697
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CACF606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHX6LR9x
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so111528225e9.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062387; x=1796667187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=VHX6LR9xALSc80lKEun/rDIc1q99vr8STTmp9auoKJ6FcXJyj8ly5n3UETxS5owJV+
         APpDS6o4wAxa+S01vzdcwyEXS1/M+O4yRbbtHJqgmX36/Vd1R6oMbyZaPDbEZIDmDjLc
         LS07TjX3Ap9yU2z0iot3TvXPtwgjYNlB04kKjKtEe7tH9DXzLc8BLPyGCZhxicytjdGL
         dKmyg5DidZLO31iZJ02mJB2GWnK7wEq84kzl2MuGxwdfVNLfNN6yow9pJxkuBuGxeuV0
         fu1sFzooRZnvRUKjmoMc7gAW/+9pUwX6dwownFF8UicCBR2HuJrr7t99UqJJagZOp2fH
         Hc+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062387; x=1796667187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=DlLADXEQ+JpcVxus20p6KC+tnNGWjraxeLOk26rZpGmQ0jFPM1NXStv0yP2MbJFHlk
         KxQfZeF+lBhor04+uWbe59qZ8Ba+VW8lDFAQusGicMbGf1mRw24HO85rUJcdxsnHxcHL
         +a1Lvfoab+e88YRuxYHGwYKQChtfCY2oIsjYtdsi5ceMwdChZW+OAOoPokXmLzp0eptK
         p8BCyXYGI0hCTBiEULga7mAYR5udfxApO63pkuGBPNa1d1il0pFx3yOVGs0DIAE7RrOP
         1ZrgBhRZVgFaR/9yJX/y96ZlkriOt10yCCnlC4IXBnDshn8FTeDtWsT6co0TvIMo1k/a
         vb3g==
X-Forwarded-Encrypted: i=1; AL+hErE4kFqs8XrXWOquu9j4M6+AQ0O/iW96lNSTlt/ORT0cKNb+7+PIS8eH+WVuGJmKm6yKxl8QTS4IM2Y4@vger.kernel.org
X-Gm-Message-State: APuU4Z/w3bKxktK/dOYeC3okOxZkR5ntcZqpACru3hCocYlEQmWVsTN5
	WIX6UdvpXbcgQop9buF8wdMkrg0qrHTu/IYy4ECeDpGgf6srTdrs8Gwy
X-Gm-Gg: AZFdTZctwLdY4X8fRCMokB6stFm3O4EWeFwTLA8wZqmBL8gEE0tOOZwqsNmww3d+fbR
	MwUQe/VRbg5jwFwpGfsViyqsWnis1oSv1ujX9fFpFDK5hTm955VYWzE6jyWOnc+S5mFti0AlCpQ
	aTH2i743+XJXtFV7Aha7ENWBR75LEmoXshoYa0/ftO1XruY+uIJWUUfabPEu7cI1KoZ9brUEvAM
	tMpMe2k8WLREMwjGpf046X1YWK5WioMabv84GT+MQM5mLBI9ydOhp+lHRoQdy85qsRq9JNqlQFV
	QRhZNt7BzHlto/uZE4fg/T0TsgU2BfG9Zg3q1sO0spIiHMA35XKotVJOShR+2D/CVHBjq+bzMrW
	m/1WOPTrvz5aWxCxJY/IhqB681FXix6J9C9lerBWjZDe/s7Xinzs7aa9b0JWE+WZRPL+5IGIwTd
	VsgIAExkf7wJpRWJI9PWA8JCJ263W2RnCF/1wuWyaRUr0Smf6jnn4ha250XB8veDix/qn5vhykO
	Tf+DHJxyTaKkVSAG/WIO4mM2y+YphH9HbU4O15hYYE2JfvwrQcKFt0X5pp7QTA0aPdKrtbLEBIs
	EBw1iQy+wnD0j0A1hHmm735WVpSh+ILqXuQfep4MXGuENhk9fsgM8SxGoSF+J+LjEXw0LN3DtB0
	jRfAiaQ+Zir743njcAXK+uWaRM54sqg1O374=
X-Received: by 2002:a05:600c:154e:b0:4a3:59ee:86b with SMTP id 5b1f17b1804b1-4bb887c3b63mr713144265e9.4.1796062387017;
        Mon, 30 Nov 2026 10:13:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:06 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v17 3/8] clk: en7523: don't call PCI clk OPs for early unprepare
Date: Mon, 30 Nov 2026 19:12:48 +0100
Message-ID: <20261130181255.693022-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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

It's wrong to call clk OPs before actually registering a clock. This was
done for the PCI early unprepare.

Rework the function to a more internal helper also in preparation for
global spinlock protection.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index ae34506ce211..ba66ac6de13b 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -150,6 +150,7 @@ struct en_clk_soc_data {
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
+	void (*pci_unprepare)(struct en_clk_gate *cg);
 };
 
 static const u32 gsw_base[] = { 400000000, 500000000 };
@@ -620,9 +621,8 @@ static int en7523_pci_prepare(struct clk_hw *hw)
 	return 0;
 }
 
-static void en7523_pci_unprepare(struct clk_hw *hw)
+static void __en7523_pci_unprepare(struct en_clk_gate *cg)
 {
-	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
 	void __iomem *np_base = cg->base;
 	u32 val;
 
@@ -631,6 +631,13 @@ static void en7523_pci_unprepare(struct clk_hw *hw)
 	writel(val, np_base + REG_PCI_CONTROL);
 }
 
+static void en7523_pci_unprepare(struct clk_hw *hw)
+{
+	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+
+	__en7523_pci_unprepare(cg);
+}
+
 static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 					       void __iomem *np_base)
 {
@@ -648,8 +655,8 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	cg->base = np_base;
 	cg->hw.init = &init;
 
-	if (init.ops->unprepare)
-		init.ops->unprepare(&cg->hw);
+	if (soc_data->pci_unprepare)
+		soc_data->pci_unprepare(cg);
 
 	if (devm_clk_hw_register(dev, &cg->hw))
 		return NULL;
@@ -1220,6 +1227,7 @@ static const struct en_clk_soc_data en7523_data = {
 		.unprepare = en7523_pci_unprepare,
 	},
 	.hw_init = en7523_clk_hw_init,
+	.pci_unprepare = __en7523_pci_unprepare,
 };
 
 static const struct en_clk_soc_data en7581_data = {
@@ -1241,6 +1249,7 @@ static const struct en_clk_soc_data en751221_data = {
 		.unprepare = en7523_pci_unprepare,
 	},
 	.hw_init = en751221_clk_hw_init,
+	.pci_unprepare = __en7523_pci_unprepare,
 };
 
 static const struct of_device_id of_match_clk_en7523[] = {
-- 
2.55.0

