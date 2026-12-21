Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860672;
	b=h0Lg33cBfZPjfqzH8e41MVoP8gyoLgPJH4e5HCXaBrBLoOJ5eCi6opQmSA3a+/yPvS7A
	 LUrLLs/DYtU6iowHu2Dwt01mUcZlUKtsV36s4fhE2qLsWJYwBEW854KcTPykShPe6Etqd
	 hoOjNmCA3eURyzlh+6GzCciHsfP6wW8B3dNfcrY6cEo2M7fw0W8ZmOxcZHaNn+sUxoTla
	 m/7vY0qEP+v1TX+85pt+NLv9oAnXk77F14K1yO/UXBBhnqag7JnxdT5eTf3Ou927mF0qi
	 End5O9h9WplpjSfSecFtwbIEAyeklpCDgr9aBXH4HbbRHKC3P0/rY7MxgxP0tqefGYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
	b=Ugn+7s3LZhMCx1NriLmgXW3V2uFEfwS1h+IJBJv69rfo5sfFx0r/AmB67v5cDsQqEqzA
	 Im6kHyJ3UDgxvCp8GpZxuR3XGza1fz9Xmnmohis5ARP//2J3SAfZBSFZAibL0EqtFjuyp
	 N+TSFa1lkjSj2mzwjaVk9T3UPgot0Db0DTWqhCIOmo7CgJfcLaKeM+WHxhteUTQLQNfQE
	 tvzFsvLKmwDUTFq39KwpsCsSIYBDVeJEW36R2J7PqKFIPU+whMAvuThyOaMuOCdFTzHtX
	 0ZyESpK0N6MJ8OhW7J+zABZqZKjEVCQg1KpkGLr4lDGMd2MDdWbuThgxxJ/LJOG+SfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRzD4ESz;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFADB606A33F
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFADB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRzD4ESz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso2442484eec.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860671; x=1798465471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
        b=VRzD4ESzoYt13NwzggiZEnNjoQHdwE+fcMpcvdRmV/kjp4mQg0333iMtrnaYjhxG8W
         rDfXTiYzTu6zwtG7l38KwSRlrm45r5npFxRFffijxlPJGwQFwRuAWOUub/rlLnUJCqB7
         +HDQLFDnqYZnyKN/Mz7xe6dL7P7zfeV5RWdaWom5n4N20YY6U6KNCPvOjGwGFUjkGYfp
         mOLxKZniqjHQvli054nX24Pz9TfOn4slA71NWVRTqgOVyJcebxevGZYwHIw9wSV3cnZf
         sIhZE1umFvVO/gVNKsK7vUEggzNuH0lyIaTLc5d6zWOjq+N2MuK7Oe49szHRGVelcemS
         jafQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860671; x=1798465471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNNk5Roc0lR/0vdXvGKFhO2SI3GwPnTg/9FmP1e7sSo=;
        b=gqCG5aK9M2uQZUs+6crwUe6KcrT5FI8GZqQyuFnD2zj0LkNwrIbS32dKU6hge94jDx
         zT1me7nAz9ErBEi6h4CMz8H9ickhwz2Ksg5OsrTg/Zi7C5/EvvaSGkwnhe4OJUheZ7u7
         eukhzvUEHgowbOJI1YA7xonfjc5rphXcNaNmYS8/S93+bZPeohginueRTOwI1r7+y6qI
         GrQQcTnG3PvyzSH4NvzE5G5a3S3bKPk3G/Xu5DACM8WjghSh3sCMyYIVuLd6p7Cbn24K
         TKolHXMndrnVOZEJFtHmoPFOWvXmHhQrH3pCGC1R4Cc6W573atCU2qBep0SXCWBE/dzC
         JDaQ==
X-Forwarded-Encrypted: i=1; AL+hErG+gVu0tuc7QZQYwnQEh8b3zaaSuUglkXf9eRtK3pRKmp1XQkFkOUzbcd12acNn6RY9DDmI310D+V5J@vger.kernel.org
X-Gm-Message-State: AB4q+uG5yoeIPBnEl0BiPlMj8MomUDDPY9/CXxiX98/qGvRbRpjzbG1O
	ctab797QKja10eZ1XkXnJVBLXOAEdb0F3WsGh3zZjvXBh9StW3WYlQSc
X-Gm-Gg: AZFdTZd7fGgVP4zHwDrwYVCO/gF0EoPj6UyfZNzk+XSAI6+SSm7yvvBnmB+B4VYNsSZ
	jElB8ckgbKKZupljz3QHD67E8dPnigR5EBelsszeO1btAIHn6tf1I+/yn4Nrzey1FvRQ7zrBzlw
	dznMPW2DkWQu3yChZXDQcaI4ZfdQNm0zWdym3vWO/xHpVbhKZ6tFK2nHwPx7K38vh2IjWgmdpx4
	dPYGwK+gQj6+c/jdu8dFsqvYHQXKXPw3aXhRp5BU2iw+IQxvWoDhNaOH4BpLiFcr8xAIa3exDeq
	oMEvX2qfzwTFXpHhIyeDp1/8KqJKQTvwiw/zZnBKD7EaFW1TXzDXc6ZfPGhDb3lUVd0jCfKSJxS
	USiFE7xProFMxJO4iFrfnMc7psBMhcF2iMe90QpfRbpv30NDMLkeqMzt5iNZjg4R9IBlAAR95pZ
	eqpAIr8nWHxvsKTxzpF/U/kb5GZsoGPx8fbLqDfscLAwBbo2bBghmWoj2WW6xtxRzWHQQ7PlQcN
	u+hf7pvHsNkguIuyjbZZ42U1oJhIq9HmVSCz27l5nRcGFw+kB+7UPt6QW0NyxeqX8huTBr/ZEwx
	u6BNfs378pW17rmezATDi2CsFCdDJ9TIunPjMvtz1QiYs+eeU6tL1JtKOZbSmiE=
X-Received: by 2002:a05:7300:f691:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a9a024865mr11048535eec.1.1797860671040;
        Mon, 21 Dec 2026 05:44:31 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:30 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 02/18] clk: mediatek: Fix NULL pointer dereference in pdev remove
Date: Mon, 21 Dec 2026 22:43:46 +0900
Message-ID: <20261221134402.3672780-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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
2.56.1

