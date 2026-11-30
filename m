Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001949;
	b=gFa+wlL0+XZe4U2tNJSyO836K5ovu8MHr2S28I9DlJZLk7zfhalvxCn38a69m3Ug2o+l
	 kR+hcmu3EhWIei4S5UjKhDavdiogJq+UrjFOtvxB27D5oTiyy8IjIdY2wga9euiiueCMj
	 PhWjnsY+ahvXQRvR24OtHfS01vOG/YJRGokRmgw6H9sspp/sIfC2c+TGkWPObzpTnrVPf
	 cq/5nL1oucL5ZqL2h6sdi5o/XH4IRMwrGyiKjjAHlwGFdgk9aJN+2objUXH8j/gMR5UGw
	 iiM6/taJJmilJh8Td8PdmH29hCWEE5PBRqXaGMYXV4PSJdRETuDSAa/Xc9Cb12hXo0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
	b=JfFfJAL+1yIHAI+DxoDnD+ryr5D+GtPQ+GRT8w6IFkJSGWiSqTYCfpnapqjkJeqbCmap
	 lthzhj3CpQ6rfKNUULstuPHgVHeS4W6kKSmyQcuvypFR/YYEQGZ3UGEl6DrI57oiJ9fwL
	 Ab7QDj93NwCrkDGBDo33ZVPqzTkZj8sztZ9rNJ3FZXyhsHUFlw5Ep4pKZP6FI6qECMSgf
	 n58O21S46Yad0YLf/WZ3Ezz5HIMrhPOrWvFWR69/cOW7/dwkQx8xjK/aP0rj94z6CgMZr
	 0YhcMFFMwumMHelosDlsC6YH6xGUfmjlEIU0evsm4wiaRvP4lOs1yPdwD739tY/K2jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tt/hBtu9";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34902606A334
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34902606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt/hBtu9
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7137229f8f.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001947; x=1796606747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=Tt/hBtu9pT6TJ7x1XWkFshQ77LHUbhl8txBtfqYDOMIKG8P2dmf0l/DG5Iso0oYtFo
         Ltiw1tCuLYmKgdEWCASMMI4k1Il+9qrk8z6+GAtAg3DBS6HJa+m2WZA2lnhOXbCNIB6A
         TysKX6bE1TKeqpSUYapMrTBCQH3tm9l3T9eiuGEp49HbH09HSrKIEIK/tgpFnaXbgs2s
         tDZQayftNpYnwXdDIepuAqQnloyG3z7H3N+5V8p1MgZTyhdKIYDdU/8BZxrAIKNfhD5i
         uSWM5gKX/jhAHZ9IP1j9HFhPctQAfA1w+wS5o+KMcetZjb3QdLnSgWfQ37VCTlM/9BmH
         a/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001947; x=1796606747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=baVCOhqzDx0hMcIB3NLdTfbkHTkmj8/leljTa8kQ9dc18xWYPsLv0yYaVfWQnHoyN5
         qZWWwARDbgj3hGHmgaTteQ3UhuIqbxkOs7Tr2wmuGMvTKIXYwCGufHB/+DOYZ1RaxjIu
         uO1gPNUEnPJ4v4yCS4wSXSZMAa4ZVC6BJ9TOWagFlyt/hYOdOD5CdK0uz4I6pt6oPtHX
         E/Yl+J2s/pk5++sv+s4Qgcqpss72BTK4Ajw+KOZ3DNmdR6M33XwPNQRb8o4eV/cPD4GX
         OjoTTLWeGvhbPCdFvDV0CEyPXnaBHTekiF4P6CEIg1uZDgp5CJbcNvWas4JDXzYbpgHp
         oXlg==
X-Forwarded-Encrypted: i=1; AL+hErGqaUzeIShcAIRIjAJ/kHjH3kRxMLxSUEJ5H6FikpoNQjZfEQvNrZwzkbmRY9+VaNP61R5Z/60wpM8+@vger.kernel.org
X-Gm-Message-State: APuU4Z9Tky/v22G/Aj0nQ4T7Tq82vcReNnqruGhmcex3XwBjbIdcf5t0
	4QjfbcaSyVznetu/z4mb/h/xYdoY5UCrkLlszt8n9pttaaxZKtieGcwe
X-Gm-Gg: AZFdTZeWlDgP28279jEhlI0m+SdOWQOFfJEwmVLIq6A1f+Hckzmb89/+241TxHWcQHL
	LpBbNNv0MxfDnSKg6E4sRP2QlsnXDmDcRiWHZ3VJRCbKNG4Q6s2tbFEypK4fP+aaGD3pLJ0JfWC
	+7D7ytHpS/A0IZ17aTUsivoj0ASz8JvoYVqQVWDfmuCwKiBm5LOAI8w6KTYGfYeVGs7eGYodqg0
	lJWTcMYyeNgmZAgO9CqNd5mynAB3d38ApxkkDCZW3plqc1jDWRt5EdHjGRdzY1/7iGr+UVsSW77
	E55zahT18hTVNzxqFO9k38C1YhYz8wcv/ZU8pHonBbym/D3uFZG/pnDa4ozORPcl0yAXiF4aGAz
	s97lPafFsU55ABeOJb1LXFYB55+dS/rvpOtxF1U7mUVzlmW30Dp5WRJaFJnXt+XaWxZelSS9QFF
	OFpw7+VHVPiFMo0oq7JTV2siYl5KXch6zu748aSDBPeqC1xNSKhIZzQdohuXgUwiq+kdr52GXl5
	4b9Ux1HFNol1k7+zzeBEU5XdvwW6lwGYx2UlvQQuV75P2I27E4cWMWd/C2D/l73B3j9H4UMAykk
	VeP7MUNjUNwiqHRORrpSp176PpyUjm77OQu7IoWBSiTzhJ1F6TjvwRAAQds80rxYtu/2vFU7k9M
	5EkScSpghmakkmGdfjZOkVSWBBxVmUeHIZ1iWfVc=
X-Received: by 2002:a05:6000:2c13:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4abaac57beamr62685376f8f.2.1796001947608;
        Sun, 29 Nov 2026 17:25:47 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:46 -0800 (PST)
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
Subject: [PATCH v16 3/8] clk: en7523: don't call PCI clk OPs for early unprepare
Date: Mon, 30 Nov 2026 02:25:01 +0100
Message-ID: <20261130012507.660547-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130012507.660547-1-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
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

