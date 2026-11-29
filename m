Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916874;
	b=4yoS2sny4M8D+KexT0pmW0EX8VrDSedskzYpvPJ3uo8caDxPkk8sNzbn2XW9AqOgjlAQ
	 wi+zp3P18wcsDw5DoWGFcCL/x1/pu75m98aHKzq0c5yv05clVf6cG5PpBi6iAUWQiTpBn
	 THwtV9d+Qe9Mq6l3rgbI93QYwCxqcWWSI+lJiGXxAyIXq4EXOJAIlOIShdpCVRI9PJ7Qk
	 vH6opgaVAhZTtX4YqBrXhV0hgehkQNmBdut7PfeX+SaM1a2/XoMyHxo3cLkMyyMKXxAU/
	 K+tsEHVGkQtpkWkrC/7MAPYw5TXYZ6DThhwa6uAO08WSQQYPdufAMxTwMmrgj/DcCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
	b=aZO9pBWTksRmpslIzXIZkuW9vC97FcnKj9pEoWHUzKTlUGF060Tjl/JcMgOnwwWmF5QB
	 JEzTiQWRu99viafdqS1jC8tTxrc2Y8e7H4K6HoHMJZ63QIh9Vcn52aRBaPBeOj8neRP2L
	 snmby0H7ETIxsV3MLe/qThG+BdHc2BtZpGjmSE6C+eSeJDRPIrQnGVODyGDy0SMETnXTy
	 M/gIP5cC7gBV4PCeyAdT4DOFMjJORz8tANCkajaRLWjXhKkGuoZ235K7R2zi9wuOX8d49
	 tzVTKf8s4js8HrnfdRXsoTDHG6Fp8AnBz8gLsejr7lmzSSeQ1JY6aagMGMmYLfrv/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8+1jDUX;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9BF606A32E
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9BF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8+1jDUX
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so13040971eec.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 17:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916873; x=1796521673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
        b=r8+1jDUXR8mxuy0Ebzpybhlf8GYa5ILyXIR5Jz+uaFlLQWioX/fjqN7EvYwe9dXdiJ
         pwXrcQLjKG8M6jIgYzYwD24tVhqtS/8fHgmMyVsoj7n6CMglKEkp74P2xif1TFPwnEBc
         BySnKFSdH/Pwy0zNeYz0C6H5Dq54e27XkADJ1q5LkqGx06jSy5gXfAkia8zxd8ZJYdg5
         W1vWSpFONkXLth1iaJqXWasO9dA5XL++pH3sG/RObE5YwTvXYcKNCA8yUkY6HEKQhZQ/
         gzu+3LxgqALemtGqm6yn9lw6p9m7Ll1wew5dWAxDng9ZiAfrEB26KSdrRf8T1V7o68W4
         oziQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916873; x=1796521673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
        b=AZqQyM7EMh0ub+vkRKOPCyto8l8DYt5JTlpfOiVzz6HC4YOt0sM9GBUxuuHuZo34PP
         rlrqTi1sQei6l9GSYDmhPTh92ltj3KgyrL8g8Jt+y8oqeYh0ni7O5v+kfls0VgLN9LGE
         4/nICqbUCdp3JCqMqdNIMjnCcK9fmUOv+PbaeKJ/q+4q+Gljt6qOSr1UfArGiy2Go+6Z
         9BoVn5FNnYEGvHRhplBuOHjSwUIkXReFbIhcyvIII6pRYIJnPaPDiZGVXgMwFqW23k8q
         Py9JLty/0J/dHy2PXuLsH7xLT7zvtmV9sdeE6/r6AgKriozdONtrDzQn4rlYIP4e/lp7
         e3Aw==
X-Forwarded-Encrypted: i=1; AL+hErF9V0U6FIJ/bWEUXl8zMynI4m3H1eDuEa5Eovrmv4KjY3PQOMGjeEUtrEchJNCYQz6XuYcnABP8bGui@vger.kernel.org
X-Gm-Message-State: APuU4Z8vpOQqNLWRw09X4TKYiuDCnUbun94EoPgWpT8TB7Z7ErMJ2zTS
	hnGYCVClprnrE7KfI8q4Dw/NksVRfDM3IOe9/pxJFFf5GLWjvKjBJO9G
X-Gm-Gg: AZFdTZfjqd9cnzrbhqWp95ID50V2cvzPG/5ogUbeofK1toORp4rLHqdHIPa5DZgh4ks
	bnCOu8In0ddJ3MvnVi7TlOmK4PKh06Oq9v7WMnF+Un9TbQ5lTcqt9Av60y6k/3ZWhHedEYE/D20
	0IwcsNqy3U9UwlnYuhQZOPnZkbkn910hZXQRxTFl5+VLXbZb5uG/kcDElNntMsGljyWnPm2WGm6
	rvDEI7VRUYAl/DtzvPweR3B3CtBheg8RHvUzfu3f6lF9QXLIdLYwU3kAf6Ntv7sqMcwGXhZbdG4
	mLWq3C4t4aUhL4BLl0b4BjFjuoz1QugtPnNrKiSqUU4ynAF9qRJQqfVx5KPX54mzbQDdTb5226z
	lNiT/yXPDSilkJpjhvlSBMNM9zq05rTlBVvBIwLuQqEn+8KbnsdFtRJSsvPJtPIuWnUqvnyUAVE
	NrwzjHZGJLM60PEoUzq/83iCJxB7HmgI87YR4m+fFmot0jDy++ODoTsPFrbzDsyn0A6om1oxYyE
	oPYyd87fEtaqi8b59lDFgvl1eNQuWgzbk2WO79vdf+T5ejL1FOHYxctgXTrtbF8gAnZQvT7EHNc
	949yaNkGTp4ZIEIofmRWcJBqVnDzRWaB1OggWhiSif4j909yJFe27CVgtJDNSvM=
X-Received: by 2002:a05:7300:f496:b0:385:551d:854a with SMTP id 5a478bee46e88-38570845477mr27453887eec.28.1795916873026;
        Sat, 28 Nov 2026 17:47:53 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:52 -0800 (PST)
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
Subject: [PATCH linux-next 05/33] clk: mediatek: Fix MFG mux notifier use-after-free
Date: Sun, 29 Nov 2026 10:47:17 +0900
Message-ID: <20261129014745.3375923-6-akkun11.open@gmail.com>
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
index 604d3a7d21b0..d09efe7eb2e5 100644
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
 
@@ -627,6 +635,9 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 unregister_provider:
 	of_clk_del_provider(node);
 	platform_set_drvdata(pdev, NULL);
+unregister_notifier:
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 unregister_clks:
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
@@ -675,6 +686,8 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 		of_platform_depopulate(&pdev->dev);
 
 	of_clk_del_provider(node);
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
 	if (mcd->divider_clks)
-- 
2.56.0

