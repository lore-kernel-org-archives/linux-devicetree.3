Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206054;
	b=y5uCvbz2GAXL65+NgznQ7B29nOSQCQpOIYizxHMjms+yklegASqq6y8SozKSi8jZontH
	 zYOeBRm75izn4PNU+xZgSbHWhyTPK492OEe0Imgt9EFVepUXqtZdKXs850GK/Rd3hdPsX
	 azgTx4ucgun0z9IRvij4M9rHOl12VTngo6rpzaUqmo3x/OdvKdO0syNN1KnjgIbnuj9R5
	 hae/D7lgXgti+YXvRwnH4a96Ii7CsCSGQzuqC73/t+5LisW3YA3J2bYXs5BKopXkU44hZ
	 K7VzdCbjkSWW14K8ePXlP+P5/fpW4BFwgvo8/4C0YgRFsDhGgbNX/bZe+MHv8097Ddg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
	b=sSY1wtIIHIKsMKw3RXL99BWXcgFrLWrm9RW3yOocI0TzUXNbgxyimvkCE/Dm7t0n7H8d
	 Xi/O1ID3XJmEPtJeELBJGans7izolAt0zvUD6uI0tfASqFNLE5L86oyKCxMt+tJNwBlfr
	 KVse6h9xbDaiE4MW9Ig0Pm2Xd5NOU8wUDrZfJKZKLrEmiZPFR5DZ1iZed6/ovwkyNh8Fo
	 Od2FdJGRDAAb51FrJkZHap9RvYkiy5rZHYZfLmLbZzI9Fi2jhN1pwiC5AOIDMbxaX1wV5
	 9FV4tcNO1zHBNeAlmnIkP8dZGRhVoRSHOPT0T93O5BhmG3RvOANI/v/o7oxFQQ3vy1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4f9mAAM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE64606A6B3
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE64606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4f9mAAM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1531619f8f.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206053; x=1796810853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=P4f9mAAMgKgHK1bwzg4vciRxRf9thJIOsOXZUu3K3c+LG/XjCXltzh9bXokJg5mDU+
         DdnHYQPV+Ixz7Hm58YzK1QjafXbfCyKiw4nKBeQtPznj/gj2gyefjOf0Orn1viFPxbxe
         kQhlilHUF938BVwxcUe+H0lmiuO2/8gLitDr7kooAce3xmRU/0anTwvkE9Bpy1mYui1K
         TSXl6MIvpiVyNzyMgXh67O0aXQr3kZD2heBRAszkZ8WyZ3VK7t9Q2jHnhp435fSO+yOS
         uohQGktJKO/UxTw1INcNYnTtwS/vrKQH3YMUWIw/Nvi0pXxtVeWNFYeQt/jG9Crd9y0t
         xeEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206053; x=1796810853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=rDrK3VZfNvLSeOEW27NiWwIJ1acNYrTAH1yOuVuOA9GQMhiuN7t5I1o//BSv8OhKb+
         Nq/m82cLddTcSNGXySkod8iUWZP+82fmJvrn3T9TSAwxz8kzJf+b04WvXTZyEsABdDqg
         /ca1gNxUO5kjStJQDV9IiA16YhZEWNDh2xEbx8zGB6PnAv3eK7qLCB02AxmtorwaveHf
         4oxg+ft+42WHSGnlOLEFhE3k/BETdAT2QKEOExKQFGM20dEcflfP2fuOVh5ty+9H/l8Q
         d4RBlbe1VRPcb66odLzYN2G8sqnj1xEj9M47ijlobCIeWRcsmkVCSdlceG58tGQ7o1ng
         mq2w==
X-Forwarded-Encrypted: i=1; AL+hErGGsRYs2WNVaxt2av1uM+H2NxkR3f+xe8EyvoTjz9m6XgveD05unVe/+i5AnYe2Ud4tyIQOwaJJXxjo@vger.kernel.org
X-Gm-Message-State: APuU4Z8PLx7xWmwJmNJeq9LuJx1toR7yjPxp8IJn8u6bpLlrsOE5Qm90
	AYwWlQuoNiIdxFArvERQhBOgGg+t9Bo/hEWoelIuQZ4C2woxdy9hFzck
X-Gm-Gg: AZFdTZf5ZzThWiSz4oBNzEyjvSSfHTzMX7AZr1O46N6B/4k1Sj4i9RABc4XmEEmqW/Z
	0h7311dRYydiUY4RAqzL3gU7mAnfEGKmQHQq3fPb3wVh8KW6E1+aJQlX9FckmgMVhRAroyFHVjX
	455KpvJpM9ltCqjzGZFkVpZJ6KgC9NzKrRjj/bfNV7wT+aCJJ4BefJAun0mdRiOTx/9zX5rccIi
	mbUeG1NiUNDjF5/vprgfsbll9b2jReRDlx+jm8Xv2zFuUhFnbRyWM1VO3rYXRDb+HBDOaLWzuP4
	U1K1s6bLNR+QoG+fdNd8FVTgF24gcU6Nypv58Kkxv+W5YbL+49twf4w6fODIBKHjW01/C7/dHr7
	ddC+H75EjIMO0eoa8dvDXBJp1nrwdgoAAPE6Js3E+Molz12xfn6QZLaDz/GO67lVRrR1zPsoW33
	FbOeHcwDwxfyzQJlnEI+HoOV1QZYvuLMSQ1xrxA9EZmYJnp5us0swcL0+KZaOpaHrGjimCnuEEB
	j5++5u3cevEC8znh3LCW3yeRmPJxcLVYE/RpiO7K2rpSu87+myYX0Uq9RvhTdBGCA8UjTbIzqpS
	j0BkvFYyx9E5liyK2k8CKZ7xLxztn96diTEN4VFhMVPNjw==
X-Received: by 2002:a05:6000:4812:b0:491:a219:8506 with SMTP id ffacd0b85a97d-4abb55183dbmr75612140f8f.48.1796206052514;
        Wed, 02 Dec 2026 02:07:32 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:30 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 05/35] crypto: amlogic - Remove clock input
Date: Wed,  2 Dec 2026 11:06:44 +0100
Message-ID: <20261202100714.115460-6-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Amlogic crypto IP, which uses DMA crypto engine,
doesn't take a clock input.

Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogic GXL")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 --------
 drivers/crypto/amlogic/amlogic-gxl.h      | 2 --
 2 files changed, 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 24ef7d5a5607..37224d75edfb 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,7 +9,6 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
-#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -267,13 +266,6 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
-	mc->busclk = devm_clk_get_enabled(&pdev->dev, "blkmv");
-	if (IS_ERR(mc->busclk)) {
-		err = PTR_ERR(mc->busclk);
-		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
-		return err;
-	}
-
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e0bc5c39bf2c..5149dc6e9f60 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -91,7 +91,6 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
- * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -101,7 +100,6 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
-	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3

