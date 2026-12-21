Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860683;
	b=AC6V330o1X/m7j4euO4h1+e9ykcFK1Olk8MnRvt5oDAV3eA9kMI1YzA/fTVM9ykr0yLx
	 2jM8iuG9t6hKclLPI7GRYARlE7ZsmZYWPtzk9Srlo14rEtwZ7VA6s8+PuOoTKeP1KMi8h
	 XxpQ5lK5bUvIq9oHXe1mbEpcpZ+cHh5GME01N3X6rrwOdzJb71LiiQ+Q2TbZwEwj23SkL
	 Q+aGfqXnU/w3NbYs1ROyz2nMvX0JeGCeI372at+iyiSWlSHZNEMv4WYX3QeZfIK6hZgp5
	 S+H92C7kQng2BjrqrHE/v8ecKWL714OXUIpLqz3GWHff7oH573gFgVbGOHnVRsrwNcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
	b=oQSzqadsAyYfC2xLMwfit0tL8Pz2XXHMmvJ2OyL1ry8lVnozcljmARQx4DFZZ5dYabKd
	 GRVduP1r428IGXrTVwNgK59b+ltw9Coe3eNU46YCroanP2yAuS5mZcOo0Na7npZk0JwBM
	 iuTEYzc8uImWrUxZmhCOjpazCLZIc48lAfBT10IJntE1tjrnrdgrlB2E6MyCSLy+A2igb
	 Zr81TO1dnZMoNVlGwXHKi17gnOo54Wi2IVMYwdhRiS0hKE4+E5j2nelXhwapxLqPqQZ06
	 Gcn4vfnnCqeAWkkfa681EcqRphfbbZWzV56HMDsQH8zyDKu8k8viY2OECVOjXsd+X0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFrh5MG;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74994606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74994606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFrh5MG
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa42d64daso2982984eec.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860683; x=1798465483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
        b=zAFrh5MGUyy3xK7IZhvvgHjdOmsPJ3ifOqLadEV9VRK9WV+4SZ12diIhxUqTeKhCeF
         gBuWmlNxyEgBRUmrbwpGwilI9hmjo8wxGXnLlaXDTYJ9nVNctFRmj8aTINzs7ApGx+nU
         aMaZQbtLY2JdvVjz5vcGaLoX5GaJgfBhDy+x2+imiTwNM2gPV+FLXLEWNsn1sCHn8BSE
         3gTtUMPxlcF0/BWmqNuKFLG2IqEbmW9A7tDPH3VxN9R6OI1sqEZi79VHWZ4F9Uw9GTyY
         dAPMJEQFiXwoBpA/toPkopsvILqBf7l6Jse3cckdcibzYd8Jv94uzV5psWyBTpj1Gl7V
         /2JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860683; x=1798465483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
        b=fLc1NiOjoIXH2XZiHcqi6gSW51awHYIZnJUoLsjCx0GacFDqqII9GxC4G+8BV7/GzW
         0mx1UhLF4JAVoYeq59s/GdGolHZODz/W4PD3mtxbitSjbCm1JAsr6ShisApScyE+EM4m
         u5AbANmYnSyxD17mDhvb/gwpfaGrjK7XiYqpuymzDy2ktlisr8BArYYtoikIUdh7ZeG/
         zfumQhS7dUC+Sp3SaSfBGM/hUYJ1GFtFCnnSq4AT14zeydGpxyv8rKIMjOfNejPNO25t
         2kfS4838d5+oUHn2FlKPXfz1IZoWEhnbZoU24/JFm0ZMZNukKvilEuPiSE4BHSijMENh
         nWog==
X-Forwarded-Encrypted: i=1; AL+hErFIdDGdOtM0KOz+j1M+bxIc4X+xuXNoyfJmbEYHu6MpycPRRXv15I497Eoxa+YS5KMy76Q6woc4gBJb@vger.kernel.org
X-Gm-Message-State: AB4q+uGnDCWziKuwtclcOvcaa5yCXQquH+g8kaeCTdnonezpeT0qHvcs
	dP7rOHHGeMoR45J4a9L5k3NAmRAJYPej5oHjmpPK/QFDAJ5VKQvNZI1T
X-Gm-Gg: AZFdTZchj8u4MagpfN8SC1tWdGpTlnAOQcMouMqOpCiObaiO0+ho3hTpYPYRpoyt3zr
	F1iOtaaQxSz2f2BSrl0YOgd4YfGsax7ADaFvXffN1goPWm4AvZj//BKPCWBBV2QZCO81MvTG1k1
	o2PD+MZO4du+/Q3q6uO0rmQy5RcjgSuCuJOuO7brSW83mi9S7uuPkl5/Zp9w5ax1mVnMaUA/05g
	G8ZihkUFwOn/OuomuvTzuYeb5+ylUu6M3+V9nKL+i7gTPKh+AULV63tXqe9MpWpan3557vJqS9H
	w6NxyZdSZNYQlBkQC9QlvJVsXXUlJJ+DM3F4fp7XDCmfP624c7tN33KThoFfGhYQFwdAUYWezfv
	c8b+wLvQ3sMs318SjS0tk4dlJUslRY6zRvtOqMxNFZeKErQkSGQBpo8SjfRF9oEaXXRn5tcukt1
	bw8hCfdsKK8cuSSg/F4rKMnySEIoGRJbnlD0TUB1T3PkotdKahS2Bj1pBgZmIDQHMtwsuONaKq+
	IKZvNVowrf0/maYtwBh2GmK4ub48RzD8waGzo+sUrIw5fVEhdJWD8QJYdwFAD+iZQ4rri0kF85H
	xUCuroMDfDk59ay8bD6qBfVIowI9cHHRMknYvNhaRmGG2gACc4TUiiBivicVz1I=
X-Received: by 2002:a05:7300:7b91:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38a9cfe7f82mr10319285eec.7.1797860682567;
        Mon, 21 Dec 2026 05:44:42 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:42 -0800 (PST)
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
Subject: [PATCH v2 05/18] clk: mediatek: Fix MFG mux notifier use-after-free
Date: Mon, 21 Dec 2026 22:43:49 +0900
Message-ID: <20261221134402.3672780-6-akkun11.open@gmail.com>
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

The MFG mux notifier is registered through mcd->clk_notifier_func()
using devm_mtk_clk_mux_notifier_register(). However, clocks registered
by the common probe helper are unregistered in its error paths and in
__mtk_clk_simple_remove().

devm resources are released only after the probe callback returns or
the driver's remove callback completes. As a result, the remove paths
free struct clk and cause a use-after-free.

Place the resources acquired by the notifier callback in a devres group
and release the group before unregistering the clocks. This ensures
that the notifier is unregistered while its clock is still valid,
both on probe failures and during driver removal.

Fixes: fd9fe654f41c ("clk: mediatek: clk-mtk: Register MFG notifier in mtk_clk_simple_probe()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index ab1adcb0085f..d15099b4cab4 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -591,16 +591,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->clk_notifier_func) {
-		struct clk *mfg_mux = clk_data->hws[mcd->mfg_clk_idx]->clk;
+		struct clk *mfg_mux;
+
+		if (!devres_open_group(&pdev->dev, clk_data, GFP_KERNEL)) {
+			r = -ENOMEM;
+			goto unregister_clks;
+		}
+
+		mfg_mux = clk_data->hws[mcd->mfg_clk_idx]->clk;
 
 		r = mcd->clk_notifier_func(&pdev->dev, mfg_mux);
+		devres_close_group(&pdev->dev, clk_data);
 		if (r)
-			goto unregister_clks;
+			goto unregister_notifier;
 	}
 
 	r = of_clk_add_hw_provider(node, of_clk_hw_onecell_get, clk_data);
 	if (r)
-		goto unregister_clks;
+		goto unregister_notifier;
 
 	platform_set_drvdata(pdev, clk_data);
 
@@ -628,6 +636,9 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 unregister_provider:
 	of_clk_del_provider(node);
 	platform_set_drvdata(pdev, NULL);
+unregister_notifier:
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 unregister_clks:
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
@@ -676,6 +687,8 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 		of_platform_depopulate(&pdev->dev);
 
 	of_clk_del_provider(node);
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
 	if (mcd->divider_clks)
-- 
2.56.1

