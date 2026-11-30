Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001958;
	b=zfY0CSkfXIFu8Jd818t64YCknki0DH9qYZQGreATVQEzl7xICS809PuC4V4IR2WziUO4
	 uIr3ryCUQhGoXjEacxf5kgHOQfsDKV8JO9mcOwQ6+T7ofoR6jMZg86SAlfvvk3b2kwEZQ
	 IxhiscO2grpDOT9XA+an5lPH3sNRT++GC2X5AU2BuSwPEr2YcSFQP54ALJF7HVPwJf/5l
	 O4ZjK0W0WZS/qxJd1UU9+f7sZO6EmCCFyGUAUYCGqGR2Qp/3IFIsOFFG7GFJBHsZmbcMs
	 K4JqxjDvq2KQx6WmzrOdOmdllocoPAgTpQe5Rbs1N/1QL/H4to+xUo8ucSwQUDa5oZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
	b=z4OyPZ8cgp3TySLceKxJ4cYqNDjiVfrF+GttKHbutIqK6Iiqk9teGec85dTd1/dlZWJE
	 vbeN8H/rM8JXQpQT8N37drzMFDUE+ScJbp6wFRF602S9bBndfZHTdv7in8nK98lqq3PHA
	 6qVh6GNlqOpjMMyuAIG36iKTmcsXpys/uate5a71CcfHzmkj4v6c39zbOiFAtNtiCI8Xc
	 uQYnC31KZWM4BURY0c290sy57C42NMMDosmyFj7W5kraSWLsc8D6hWcXgD77bGbrZw5+L
	 ph0c8d6pH4bcRu2WcsMb65nZaldGyfJpkf4VWuuASJZiV7L+rj3pDe5BLWDdkcdwi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAyDdJOQ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7620606A681
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7620606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAyDdJOQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso8714198f8f.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001956; x=1796606756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=jAyDdJOQOFxPIwcCC6lrH/Sia14jYhxb4uQfxyPS1LI/ql7M3Ww8G+8JrM6tKzGuiG
         9Yakg5Yq7mTNCs1ASPaeuh8qk5SnPbDH2ZoQq1H14XuueZR7cnWGff6kM6P16FqPfe4b
         r3XE4LJ50zjpLgIgoYhe8fN+3zQaBF/AjqUfG1panxmsFBP7bjWWQkkg+BUSoPYO3+L6
         +461ndNg04HTNTt2baHxUJEX+lt+s1nRMttxSnLEFOnqlljeC7FyfX5S7ISOVwEAtnYV
         n9LPsQNXfJYKVaCzohABr1+0lEcpIrO5YNQofa6kU0ai8fpET1C2fagRbSo/i5Rmz0KY
         n2kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001956; x=1796606756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=a851D/+m8d+T26VU2UlFeYmtocVPwnrXXKPAdnDQvq6r+coIoaS/K1RAUig2Z7Txdl
         nyeTy4/t+v1Wx6QtrSGo2YKtB3RuwNTH9SJm6zUPlGgpKXxczO+AU0H4admgLPFgQhbF
         zHrYA8ICJtAn3ga4gcvumi6YbN6i1zRVnnX9NHt6rYHRnfHJ+wC6iz2OhY3MsEzafLSn
         IVjUSOL71tXQe7jv/RXi1nEiE7sFJHLQefGDFRsi50h2vCiHoHYFE0xhZo5of+DHKlQL
         EZDYD+WTAhdmrDIJlq0vAjsu2UwbkU8bQOQLuyP4+owFWNjYumXncZYegMFO1EbgBC5Y
         4OjQ==
X-Forwarded-Encrypted: i=1; AL+hErEnz1fAJAYHCji+sQPROHrgp46LldNcEWJGyEvqJeofQMTHfjy9RXAzYhKMij9oLaql3YZ882Kwv8JL@vger.kernel.org
X-Gm-Message-State: APuU4Z/5FPnvGeN2SlbEzETYkrfcEX80qRm/bq5o3iY3iLcZz8lxzOVC
	DwnSqr/RXu8gllr2wiygQEqTTr464T9hmLhJcoxJUsUhWi8Pb9j9QOHi
X-Gm-Gg: AZFdTZe4tMCKsFA6mxCwnAMwadd2QfSOyg4UsQqYaThgkdkyQz6LGi6+pko+7XUtIwj
	vNS48wIHkpCTNdqeLcn5NAHFBQKwCnSRgOUXN915M1eFL8FHBuA+BBFnUhQLshMjAyf/n0NHtbr
	PWkcqxW7xuj/w7fDrNxEvi7rXj3T3ZLiZnhITsd4Gq8b3yHtxVxSU0dGfCJVLSNls+P4rdpaktN
	dYwUMjy68A5hzD1jQryGnL/UMG8CG4Pa9+Z6NKdPOai4qH0/VzdU/0dNFga+YekpEzQ1Pvy5PwN
	OlbMiGL9putZWUnrkHugdiDLS8AOvzNnidMNtz0NanQ7AXAkSS7PC9ukTZ3obVuzZEx5fXsSqol
	TZAa9bxKhQzanKaLKv0JumF5Brp1dpUaXOxfW7EgxqvolvsqEWH5UTe5hjGZXPxpLPAl1IJ4pHj
	c/iaaRWF3E3jJZDeFiKrrPc4qcXagI2Gch+njFyPgwVHQg4/XzwCGPFylu8lnqNwz+WZZYKiMW9
	b+vOx8oamwBluaySteRFGpm1eG34Qjr4NrTrTJK0QkPppdpZMsp7CeW0Zid7MhKGCIVSC7H2Sq/
	KXU2FUXIRMIETnjSzK8p/S++8I0j1uiSKgIRPj7FVxn20Dkutr7zp7alVKLMiAq3kDh/TFve2qD
	bp5xVT842SREXx0LYjQ==
X-Received: by 2002:a5d:4b8a:0:b0:4a7:b8ab:df75 with SMTP id ffacd0b85a97d-4abb4f5a070mr49489990f8f.44.1796001956051;
        Sun, 29 Nov 2026 17:25:56 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:55 -0800 (PST)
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
Subject: [PATCH v16 7/8] clk: en7523: generalize register clocks function
Date: Mon, 30 Nov 2026 02:25:05 +0100
Message-ID: <20261130012507.660547-8-ansuelsmth@gmail.com>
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

Airoha AN7583 SoC will use the same logic used by Airoha EN7581 SoC to
register clocks. Generalize it to register clocks defined in soc_data.

Add the clocks definition in EN7581 SoC to support this new implementation.

Add the .num_base_clocks value to declare the number of base clocks.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 59eb41f9fa80..e91fb9c066c3 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -151,6 +151,8 @@ struct en_clk_priv {
 
 struct en_clk_soc_data {
 	u32 num_clocks;
+	u32 num_base_clocks;
+	const struct en_clk_desc *base_clks;
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
@@ -1117,11 +1119,14 @@ static const struct clk_ops en7581_clk_ops = {
 static int en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
 				  struct regmap *map, void __iomem *base)
 {
+	const struct en_clk_soc_data *soc_data;
 	struct clk_hw *hw;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
-		const struct en_clk_desc *desc = &en7581_base_clks[i];
+	soc_data = device_get_match_data(dev);
+
+	for (i = 0; i < soc_data->num_base_clocks; i++) {
+		const struct en_clk_desc *desc = &soc_data->base_clks[i];
 		struct clk_init_data init = {
 			.ops = &en7581_clk_ops,
 		};
@@ -1602,6 +1607,8 @@ static const struct en_clk_soc_data en7523_data = {
 static const struct en_clk_soc_data en7581_data = {
 	/* We increment num_clocks by 1 to account for additional PCIe clock */
 	.num_clocks = ARRAY_SIZE(en7581_base_clks) + 1,
+	.base_clks = en7581_base_clks,
+	.num_base_clocks = ARRAY_SIZE(en7581_base_clks),
 	.pcie_ops = {
 		.is_enabled = en7581_pci_is_enabled,
 		.enable = en7581_pci_enable,
-- 
2.55.0

