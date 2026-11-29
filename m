Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916865;
	b=kbMpTpnhsv8nP+iHTakLVmIYNf1q2rAQdKq/Ljms/6gGDavJkXr1IFYH51zQ85TRNFaE
	 5H+VjrUdSEb8MfGEQjT2SKcitrHL6ScwS64Qfm17sxY1IfFjR/iMx+33fdW0py/MmNinW
	 mQsx1OXeekUI+8AMxmQ1LRpeA7h3l8m1fA+auiDvVz/jItN00ePwbwX2U5JqD2Gx4WEh9
	 kNQrckAYRyqfrJB+UQ5fcZh8a1T/KU7/jSYE1CwK+AUKbCrO6rknHbXDCWW7a/P0Tm6nj
	 Wsk4Q7NWExD4lIpVAOQdsWoT/bNcwnuCvd62TbxvpO6hV3RxKyBHZqwErCe8eV3BdDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
	b=QsfV0TeHM8U+RB6TLERShs+MPGeRx4QcUjQDpj0UJQwD9L6PrsI95sYV1xIMwNmsHTWM
	 Om2amzV8suZKr9UUWfaJn8iNR1jG4FCgsCOxz2wmxvm9wG78u/iHq0TmBPVVc68ywfSt8
	 uSIOjpkHjrQxCQBDgRpHPW3kwH6MBXg7BKP4GTdK9fSUq9FeNpmp6hqclwNmlNPRavS98
	 LbIwNQUGhFvlXS0vJO4aveptrwy7vkYTez+gxT1yFYusNFjE4D+vY76CuDzieajUNgDQY
	 Ux0dOc2MrUETjcs0DyvI5KNClIjgElmXljwVsZANqBdjZIDkvD4fqNMx3AX2ev7iLxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQM378zc;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900F2606A32F
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQM378zc
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so13392853eec.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916865; x=1796521665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=fQM378zc6yYAFGWw1R8y2+4YfJm4s+CkREXRncX93cRJa65g0JMyx/9S8K0g9Qz04q
         f/RrhGLdo1i3hXI9ndFuln6bc3KduAJKB6kDKmQx5okmzQj2a8UM9Gx+c/wusNh8LV2T
         tOmLWOCzWvR42BMH2AEjavagnTZkAYpxGUahcluEbhLXzESBufZb/pUXk6UDONYiapwq
         3OorLYAx1Z5bg2lfIR7yR6kxqP9OQfBWhkTfZ+o3SUTNReki27vLd4ghGbaZFfUoGQx2
         mbUZ8TDmFRZuvMYAUJLSXs2CjL0MJj02Aux+g2gFBlVLcSifdOCVoNrFGKCmSSa1p0QQ
         HP8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916865; x=1796521665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=Uq31KEUonQuouz8j6flNNoaoZtzgtJHl3PYfLBvL9gZWq+8BdpolGfNgQ9/E0R4yeq
         nU6ARFycKueRs9vUjW2df6FD5PGZla//fEjrB3sD+kyTCfFS5c2CsiM+pheZNzORTvVV
         04iGxbbEGMwES9lm4uG3H7MAuVmdYgY2dimfuenadksOsoabWnfi1JMBmAKpQGgh3Zua
         fla59VLxJ71fUYDzaIwpgxz9a1+JQmtCUPT7SVtlkCnRggmAsjg3jIHJtasIocrmBmW7
         ZHOxSTc8rDVDdzaCjLZmaMKgKWTEOk2yiMkzbLKOKvKPobYesHdYlN7kUFlkhylAWGdm
         GCYw==
X-Forwarded-Encrypted: i=1; AL+hErE77MkeSl64nDL18Ve4qt2NpmKoNzBuN28pPxIDyqLx8OZ8f9nIYtAMhQSfGzYC9OP8KcMa80j2v6hw@vger.kernel.org
X-Gm-Message-State: APuU4Z/bG065D5t+XOyPVn3Q+MQMzliF9IGPPHy4OdIJSiXSqdJd5TNI
	wx9sQSoimTqlIBtX2FgzoBieoG5Bs1YBxLyViMod7ELquLDXb9lwoy62
X-Gm-Gg: AZFdTZezYtmlbg44F1mEenPyqOzfEL/0jSYRT8BGMwfX7D5zYw1xHZyeS6bPYDkdGdi
	qKc4LKixPuJOFh5BxydKWundQfwWMeijDKpnFVUtq3ubBlcz5sO7lh1GHIgNudhbX5J5Q6NVgEp
	dTYzOTv4p40SxP64FfBlAUTvF7qzJ3auqlGCAGNS1vk5FeJG9AYlxmiS7J48SqSqlyPHJFYCMc/
	6A5HSQqJyRWSdCJFkFK/kYnrjp0ZfnHldaH5xICKRVkalNftv1YW/Vx84bhZ4mIpYLJ6nGoN+t1
	r5xSsbF0fPKQwrnu1Ls+bV4XjOqAcuOjhRe76o2kcYISEQ1ybtIeATqSuIB9lWzBcKntlcvqJSD
	SHPnPiVRsnL4O8SAnusQYusPSjnPTyzzuItIIQfjO30CYwNLUvPOIgRO6mAjleCQR4mi0D4IczA
	sKPi0YkLpc26LHC1DQiM5zSue05t9OP21jBaX7YqXPnh/Re5CESGkE6Se5aU9/78nj7HglQsjlf
	ZmMpGiLgQANeevAgY/ghNwss4mqV5wmcCXvQ4f17AkSZjPd+dObj0trxMeMl3+J3jHm/fqkO7t5
	WFaKf1sQC3pUHWBtxw+e2BKmKhs203vLojBNIUQ5XQ==
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr22231249eec.11.1795916864695;
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 02/33] clk: mediatek: Fix NULL pointer dereference in pdev remove
Date: Sun, 29 Nov 2026 10:47:14 +0900
Message-ID: <20261129014745.3375923-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

__mtk_clk_simple_remove() only calls device_get_match_data() and does
not fall back to platform_get_device_id() to retrieve mcd,
so when removing clock drivers which are not registered from devicetree
such as mmsys, mcd becomes NULL and should cause a kernel panic due to
a NULL pointer dereference.

Extract the descriptor lookup logic into mtk_clk_get_desc() and use it
in both __mtk_clk_simple_probe() and __mtk_clk_simple_remove().

Fixes: 252091242404 ("clk: mediatek: clk-mtk: Introduce clk_mtk_pdev_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index f5938672ba20..5d8bcd09c9b5 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -466,25 +466,34 @@ void mtk_clk_unregister_dividers(const struct mtk_clk_divider *mcds, int num,
 }
 EXPORT_SYMBOL_GPL(mtk_clk_unregister_dividers);
 
+static const struct mtk_clk_desc *mtk_clk_get_desc(struct platform_device *pdev)
+{
+	const struct platform_device_id *id;
+	const struct mtk_clk_desc *mcd;
+
+	mcd = device_get_match_data(&pdev->dev);
+	if (mcd)
+		return mcd;
+
+	/* Clock driver wasn't registered from devicetree */
+	id = platform_get_device_id(pdev);
+	if (id)
+		return (const struct mtk_clk_desc *)id->driver_data;
+
+	return NULL;
+}
+
 static int __mtk_clk_simple_probe(struct platform_device *pdev,
 				  struct device_node *node)
 {
-	const struct platform_device_id *id;
 	const struct mtk_clk_desc *mcd;
 	struct clk_hw_onecell_data *clk_data;
 	void __iomem *base = NULL;
 	int num_clks, r;
 
-	mcd = device_get_match_data(&pdev->dev);
-	if (!mcd) {
-		/* Clock driver wasn't registered from devicetree */
-		id = platform_get_device_id(pdev);
-		if (id)
-			mcd = (const struct mtk_clk_desc *)id->driver_data;
-
-		if (!mcd)
-			return -EINVAL;
-	}
+	mcd = mtk_clk_get_desc(pdev);
+	if (!mcd)
+		return -EINVAL;
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
@@ -668,7 +677,7 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 				   struct device_node *node)
 {
 	struct clk_hw_onecell_data *clk_data = platform_get_drvdata(pdev);
-	const struct mtk_clk_desc *mcd = device_get_match_data(&pdev->dev);
+	const struct mtk_clk_desc *mcd = mtk_clk_get_desc(pdev);
 
 	if (mcd->populate_children)
 		of_platform_depopulate(&pdev->dev);
-- 
2.56.0

