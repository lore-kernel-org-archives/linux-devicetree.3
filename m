Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001947;
	b=leTb+G55MAurbU/I+DWoqsZt/jzfS7orvIEuUSOAON8r/UAwEBfRki0jyBFWbm9JbaHe
	 hznhuEFjPPzx+n1xxbcOsqD6xhMI3ryViO7TBnXEfoQ5eC8kGvYYifzsT1baK2HVB+6fM
	 QdhhM3cEIqNJNETJBRJzFqsv9kfKWIrMAZ9RwCsE3wpKkLuGnlXaYLdC+6o9SQQtGVC3e
	 GE20hlNyeC+y1bwWAI65b4iQS8zrlxT95mB5QXR2MHMds5cNHTG6BqieYVce86t4Ivzwl
	 1IsiJo6QCzllDxvrAUbqqf+EuWGUy9uO6aU8Czfl0x7/NSEbDNa9ysvZoMiPwb7GTRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
	b=xf2F36gigVdHEaz1gIxnGQRZNy+szMhhTzY6vqQXZ0N/WCyammovmibeET3cEogemZf3
	 2auP+PSglSnLI6QqBkYsGr59T5TYfqQlfabg0/Q1wwn6b7H8MA//g+3wYUuPUZ2uMmI5O
	 HFEoIXGzp8XoQDVk4SRWSLZTEPGaoePGchWZUQ1RZz9IjbpZISENCj8/qB9AfSdWlaA5H
	 t6YdnAHmgHsmq8ujMVJJXsxRX3bpXijLtaXQ0H4IxAXLA7XEEMWlYfP1KVg0W+5sgcNgA
	 OnydS7vOD7yV660esezAzcOrWgvoxiyt6NmSESYgbgFWIcf5ko6RS6vx416efb70KPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEY9XZ7L;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BDE606A681
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BDE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEY9XZ7L
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so94948605e9.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001945; x=1796606745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=nEY9XZ7L9yZGnV47tyWzeTT99HJE3YAICGpua7lC4xDfSXKNkSWvqbq+nhE1cbgOuV
         PE8Q7IL4Yk3Xeyd46CHljq8tUOUAL7hbeQDu+NLn00n9bClfGYMAG06P5SXM/0rPsXKY
         MZmmDDA4g6g4b9cmcHGNzq2GnO0/fS9ymv95ddxJ2e1+pdbd4EE8ilfrEIFcmGULnFkC
         hB/yLtQGgBJA2GwLdJLIxBFTInaLLtudZiigzFzKbfCbZo/m2dQWBG8WL4FUUX1qvDEh
         N41wUv46Xjv3n2Eo7BF8RR1pDm7zeXOXGrRq58hheP5WSrkZDpl8Q4tS7btZfi1iQWiv
         dJIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001945; x=1796606745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=LTLxNi5EOt96Z+DfbwgTbbO6Dr9WfyEAfBeRMJgRtkTNckmnAyhUNpfsMIWBUPjaAD
         wpOmVuijVpn4KBNJJHhYlVqEAxYcayPSvQDmHRvw6zTGMCUKpiqK4xXg72Y180JQls2u
         ly6LwpJJVr9aTMv/0dVhfPyvJrxgajiHGQOYZB6DfHvSR13bCUCNCoSVvVrv6bcEcvdi
         uU0dNJaevCZ8pP3M/QS+5tBdLNE1igMD9hMEvQhSYI/Ec2QZmq7RZzHSdZxaPhdlXmu6
         m3Ux4QRn+C6HCy8E5N4JUAL+eBxCtOtDWEXL5o2Y791Q4nhv7Vjby/Z2tZ+99Ab3Xmkm
         cvEw==
X-Forwarded-Encrypted: i=1; AL+hErF9O7Wbhh9cF1Z7Spck7ia2RvuRn7Meny0+PxKudlLfqRo8adFH45S8+6Nd4Obf390iUhfvQ2ynNZFd@vger.kernel.org
X-Gm-Message-State: APuU4Z8hOlr49lJwibDAzJAy+aSZef3uRr5Bo2vzPAOnZv/YgzfEZBJN
	JPOnnCAbYdA46SIMF/j8ujmnbyCsoY45fMQD9z9y1V9P3oH4dVV6Oho7DBGdGQ==
X-Gm-Gg: AZFdTZeYhoe8BvbwQNBH50074s6Oe2fNTuPuWRa9fsLA/F0zVaxCo+k5zXMI31wAIpm
	tF/G0MZUIHXPhW+4wBp6K0FIZDTXp/mOyLWklcugbBNlc71hNnVL457/ZhDfGNZQiJGRkYMGegs
	jnyr7pTj0Qojbb/5Cz6KgjfnToarR9gVSOF36320FSzZ3C+lWPE/M2N4JWxvCQOFr6byHkJ8bkW
	vHwUMuHjXseHlpnbkVLRBV3pK264DEB7DzN8AxAyoU6X8jVT1cNg/KoRSZdqBR0r9wKAd4xkObD
	SpJuOkk6n26FAZzdXrn52tzELAWeQwOzXlUhVk5KHXpXrjJY7W4ewBSF4wmFsBKhGQkG23MMPbt
	x6kxy/i2Q7gyojVh6yAQRCc2VK0HgFfOhW4JFFaORft7v/NCHx8tHzjWX6PUCz5KYXzLvKCXEcO
	nPJUUB91R6DAAcxxBqv1yt7NcaBqOoCyOJ/6h3l7ylX32112V0MOssgfwYkosxzM44KVPjMK6l8
	pjHJGl3/yn22HhHfVzGyBw/0JxPIXZN9IcR33PMek1xTEO7mGTlvYkEIw4y+TBWwoBjMb+zr4cg
	JPxMFvb8KXd1A+4xZTlgO0B+0HhFExfnUwyXefqh3pVPFMXnZnCAOp7tDcCgy6uYUmGxT4JCffT
	aJl9RGsnDDx0zruXMeg==
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id 5b1f17b1804b1-4bb88938d38mr653756155e9.30.1796001945221;
        Sun, 29 Nov 2026 17:25:45 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:44 -0800 (PST)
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
Subject: [PATCH v16 2/8] clk: en7523: use devm variant for clk_hw_register and fixed clock
Date: Mon, 30 Nov 2026 02:25:00 +0100
Message-ID: <20261130012507.660547-3-ansuelsmth@gmail.com>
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

Use devm variant for clk_hw_register and clk_hw_register_fixed_rate
to correctly unregister the clocks on probe fails.

This should never happen under normal condition but it's better to
handle these cleanup.

While at it also switch to dev_err instead of pr_err for register clock
functions.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index b38d7b5dc0ac..ae34506ce211 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -651,7 +651,7 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	if (init.ops->unprepare)
 		init.ops->unprepare(&cg->hw);
 
-	if (clk_hw_register(dev, &cg->hw))
+	if (devm_clk_hw_register(dev, &cg->hw))
 		return NULL;
 
 	return &cg->hw;
@@ -707,10 +707,10 @@ static void en7523_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 		val = readl(base + reg);
 		rate /= en7523_get_div(desc, val);
 
-		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
+		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
 		if (IS_ERR(hw)) {
-			pr_err("Failed to register clk %s: %ld\n",
-			       desc->name, PTR_ERR(hw));
+			dev_err(dev, "Failed to register clk %s: %ld\n",
+				desc->name, PTR_ERR(hw));
 			continue;
 		}
 
@@ -755,24 +755,24 @@ static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 
 		err = regmap_read(map, desc->base_reg, &val);
 		if (err) {
-			pr_err("Failed reading fixed clk rate %s: %d\n",
-			       desc->name, err);
+			dev_err(dev, "Failed reading fixed clk rate %s: %d\n",
+				desc->name, err);
 			continue;
 		}
 		rate = en7523_get_base_rate(desc, val);
 
 		err = regmap_read(map, reg, &val);
 		if (err) {
-			pr_err("Failed reading fixed clk div %s: %d\n",
-			       desc->name, err);
+			dev_err(dev, "Failed reading fixed clk div %s: %d\n",
+				desc->name, err);
 			continue;
 		}
 		rate /= en7523_get_div(desc, val);
 
-		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
+		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
 		if (IS_ERR(hw)) {
-			pr_err("Failed to register clk %s: %ld\n",
-			       desc->name, PTR_ERR(hw));
+			dev_err(dev, "Failed to register clk %s: %ld\n",
+				desc->name, PTR_ERR(hw));
 			continue;
 		}
 
@@ -1103,9 +1103,9 @@ static void en751221_try_register_clk(struct device *dev, int key,
 	if (WARN_ON_ONCE(key >= EN751221_MAX_CLKS))
 		return;
 
-	hw = clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
+	hw = devm_clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
 	if (IS_ERR(hw))
-		pr_err("Failed to register clk %s: %pe\n", name, hw);
+		dev_err(dev, "Failed to register clk %s: %pe\n", name, hw);
 	else
 		clk_data->hws[key] = hw;
 }
-- 
2.55.0

