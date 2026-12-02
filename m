Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206255;
	b=rJvxJIxe8T1RVGT+XBh7s0XvbBEYgK8zFXWDDbYMXGvJsOytqmv43aImMawB5A7NcE9v
	 4h2NgzfLtEabZPuBM01qM9vovwfLjsN/hTICzfi6ibo7CYECaXmr63XIe45K4x/eUYYAi
	 O1rFxFNkS/3tZrTiks6714X+EOXgwShy7NNErgAfsSsar9SyUmJrBtesAqYPcl8faSJ4O
	 +qAhlZ0zDssmIDBVL5Lsr9P21G4CF6Fq/GqhYM3dKhN3BLhQBxcrs1L3u4DAX6ref+Mt/
	 fh2YNTw5EDPOkoQHTe8VprSKUyFu86oeLzmXrjcRTgtDJro5Vrovjt0ReabavyEHuQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
	b=bLu9SHtEBWvia8Um/SOD5xc9pv6HBrTh2kNTBop0IFLPJ0A9al9Mvgg+ZjJRBvNMZFCd
	 12lznG5nStVyJVJx91uyFTv42xjMhD68j7AOmhyrMjuZ3DnWISvEgV9nT6AhfZU+6ZreS
	 pbnKhEAkEbZONKXre8kLr/BaS4t525w0HgjWAgprnVjmUSTenWFpcgXnut+CIfaZPeW5b
	 2RSSvvKI0GYCzmy9X0R5SXg+uoD9Z8ixPOcCd7hd9WCiqiOqo6sPHpc1662eYiiVwAd+4
	 zk5VSKUyj7GGytwIgRr7xuz44okBuE2F520o1dMQhzfOIrfWFCuuUZs7wgKD4HnWNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdttagO1;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E687F606A6AE
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E687F606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdttagO1
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso5986938f8f.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206253; x=1796811053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=cdttagO1rY0EoBxPHG5tdk5a5Nyi5EUKQkSHpnQRpF3CKjQbV4ZiIAD2Qsshh07BTr
         irEr5ipqWFr+HCGaB+MpmlkAZzaqjaSHzm76C/Fn4HKISijZGvak36jVIx1oNxVckdrO
         8eeGIMqX8K9c4NUxletvBI5nAhEsWrws/ucLfQvMdawoTp3OByFcPIHr0rSVkO0N3fpq
         ouymnlvVFCgAXKDFEMen+J/hQAE9PYDvn2nRBXHnCm3s48nwGmv6QSN0h3bnXG9DuAIa
         07GPmhDx/06b3d1JaqKnBgQ1riFP5+G4SzvPMpTvFYcNPCxP/YiPP3ov8cAmGE5NUqIs
         Adzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206253; x=1796811053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=L3+fie3rqeVLpnDVHDQG0s8HrnH3grBu7miNyPJ+uNOtmq1O2QheaHfSpOzdnn/DSM
         SPhRzkMqoi/3Wg3Qtm+WZhfXrhBk7tE86hgkcP9WW34e/k533A7MdBQuHd0EuIjZfTqB
         Sxufn0ramQ0TO7qLXGDaZkM5E0tbrHfNoyfJXyZ5Y6cgcegHxXXm0k1V5j2YlRrihX+w
         AheTuKeruxsj/VrTo2dVTTSeahefv2zFKHvVRemgCyki+HEqZW6Q7XGDewAHFlBjlW9L
         czqRMwhwap4PudMaNSHrLjAmYSkOOFFY8fYX65ZvSIyK5cYbO+7Tl1dIH1a6NzlZbkXl
         y8rQ==
X-Forwarded-Encrypted: i=1; AL+hErGUruZnHlKH2A3ZaDi/OF9vPi6sIFZMifySTGZlnLOAS3sph2yn1j7amkYyiNeH29sJnpNUSRKmqZmh@vger.kernel.org
X-Gm-Message-State: APuU4Z9Oy4l5+zh5Yj9dmTWAuvTOBTx8LczMj5NkLd7W/aYWAJ9OJCph
	0w5HNUci+/vNZgDPHhIjJmeikHwZGT2fLjhbTdG39wkrivMTV4CTjHHh
X-Gm-Gg: AZFdTZdj/DLubEzVtWf6uUjBFEAm/GDY0dtotxeBArxf0jm28Q5U0ZyY0dDqkGkVEUn
	WK/uEGPT3eNLzuOMOqTGFDR7njTpmbqaIfjsAr4IwtNIlMrYEhTg1rJ/EGviRdFQfT21v1Ig/hr
	Fw1u3ep7sES0dfDy8qvS3gJzasaddhvmJzXPyap/GoWr0viRKOz+qU5VUX75pq60CtnZcBqA+gX
	5QZS+yMCGnVrjGtuQFE3OGnmxi9YazxInmTkyR+0Xo6S86jCtKC1oh0yNiLbKHRdmJHfIqqnEEG
	VxomtqvyifDl1whakgLhYG/Qpq5yZTpW0SB6lWe7tfTMYZUIaSwPjoeMWhKh+ZYf26f0E4L9IT9
	lzOfvQtfa4PZqAEstBZAIgBv95aRfubhE+Jxh7gDwrt6teOtKKHARZq391T2NlYeKmZBFVr6mD1
	R49WzFpmXFOIos+lSMrRpg8J7kOQgdoN4hNiBZnF/RIvo2PYPoqnEKAE8/z9ALxp9FDC8bvhNv3
	xDUWkBXSoZj5Lp0pObbwrlcuzYkeYymtFLCLGRHYcYeytortdDN2tIOhK2O9CC3F7+cwWFXavmi
	GfX9RbHqhcY75CSG/UqZDP2MVQs6YgqkpwaNljq6WV5szQ==
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr841007545e9.15.1796206253209;
        Wed, 02 Dec 2026 02:10:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:52 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 26/35] crypto: amlogic: fix probe and algorithm registration error paths
Date: Wed,  2 Dec 2026 11:10:27 +0100
Message-ID: <20261202101036.116145-6-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

Fix error-path issues found during review:

  - meson_allocate_chanlist(): propagate a negative platform_irq_count()
    (e.g. -EPROBE_DEFER) instead of replacing it with -ENODEV, and unwind
    the
    channels already allocated when getting or requesting an IRQ fails.
  - meson_register_algs(): clear algs[i].mc before calling
    meson_unregister_algs(), so the entry that just failed to register is
    not
    unregistered again.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 8ce3f6640753..c11d7d8250ea 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -106,7 +106,9 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 	int i, err;
 
 	mc->flow_cnt = platform_irq_count(pdev);
-	if (mc->flow_cnt <= 0) {
+	if (mc->flow_cnt < 0)
+		return mc->flow_cnt;
+	if (mc->flow_cnt == 0) {
 		dev_err(mc->dev, "No IRQs defined\n");
 		return -ENODEV;
 	}
@@ -117,14 +119,18 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 
 	for (i = 0; i < mc->flow_cnt; i++) {
 		mc->chanlist[i].irq = platform_get_irq(pdev, i);
-		if (mc->chanlist[i].irq < 0)
-			return mc->chanlist[i].irq;
+		if (mc->chanlist[i].irq < 0) {
+			err = mc->chanlist[i].irq;
+			i--;
+			goto error_engine;
+		}
 
 		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
 				       meson_irq_handler, 0, "aml-crypto", mc);
 		if (err < 0) {
 			dev_err(mc->dev, "Cannot request IRQ for flow %d\n", i);
-			return err;
+			i--;
+			goto error_engine;
 		}
 
 		init_completion(&mc->chanlist[i].complete);
@@ -169,6 +175,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.skcipher.base.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
@@ -178,6 +185,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.ahash.base.halg.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
-- 
2.47.3

