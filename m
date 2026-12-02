Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206084;
	b=k+2xccKKoxS8ElzSu+nheE/u3rzlB/BmHo63ypNBQoEE0GArjMU8nMiIMBvsRw6atZWa
	 fjHrR/FQSbDG+c1p/Jgam/Jj3RupWzhXWmfO7eSRL8fseyna9UUMZirDNLxTgW1myt+xL
	 UtFmd0NclmdgZrUg7Z7dCFW/bp5kSmI72qHz/DYePAdpoVt/+9CaKrcN/X9jJEqqGiNKa
	 Q3qcirqjqNvptnwX+VfsjqukU501UOm2i0+6APQenHyVxBKn/ZzqkUSUlqZPlGb95QxTD
	 uh3vIDOALw2HxKtDEuznyXZq9R3HkwdkQo9SKC9R5/CYaCsSKtIr/CCO02c+Ig7yFLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cyu2YD+0JiTqu9p5NWdi6X2hohcRvSGgQozAHaYtXMQ=;
	b=bMBfuSQYsVpR/n0d9BKMyB0Ga1rsn1Fqmw/9grr84oMJ2FWK8v3eqkHauLVB16QDhxX4
	 r33YHUNRqCJSjyGOb6LUAsef8iAPa/dyKJlF95iimmy8kqgp1SIVdGWx6zp+dYPxhG5rX
	 Eae59RhMoOu6odxz7Qkufqgpn9LGuNLsl8l6Y29bd7Ny10/4vPnE7a7mELDANRHkBfT1N
	 Lx01cdtz+gggmLKv1gG4pacH+WL3WNgJsJSgfXwZwUXjFWkA1J73PaGP/ZSC2M7H+eenO
	 em4W+KprkX0n4pNP3xswBlPeuy9PaFkAsS0Y+INtPo+JhbdNL490+Yte6ocePChPgPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUjfViBN;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A51F60A2633
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A51F60A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUjfViBN
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11774814f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206082; x=1796810882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyu2YD+0JiTqu9p5NWdi6X2hohcRvSGgQozAHaYtXMQ=;
        b=jUjfViBNfFD731C+T/G22HFJs1aGTC+7/kH9f+H+DG5SI/zOLR2Ez+cl+paCyf/U96
         78XOwmljHreImXNfmYf/SMVfOyoHIbyn8ixhvIUuQugu4bmQwO9gUgW7EU9jIKDoUH2N
         dlxxr/O51qTKM4HNXRqynmzGmYIANCekbfdy2siqmN0SxT45nUM5oTdw1HhpcLjqCeWa
         bohH+nAFTrufdwowTlheaslPMiYjTcCjE3EGM5qJ33zX2jdOo2j9Kzuweiz/8muLU1r2
         Nbav7692CGucv3y9cT9CYCbIRtSu4Ykmuy+7R9cypLAEWldYCy3waJ+Ll5aZhh0InhFB
         it+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206082; x=1796810882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cyu2YD+0JiTqu9p5NWdi6X2hohcRvSGgQozAHaYtXMQ=;
        b=VUH0nA18y6izJHPOQamszfwWeAt86Yjkf9HWnkIaDrQC+YfZHH+az4Dw/YqW94LpJj
         59GXjKMy7ARiPfqsyZSQm9axv6Ic83Vs5lAuUgGcUXiO6jh+jegTlAGKLLkrIMJbvKRs
         gNIu8sMe5ZB9asc/uDPM93S3rKkKwRXdi3d+0YMo/Ta04Bbn4/qOQEK8Dxn8WED4BkeF
         uv+yUphWxDD4f3B05nrr/EP97tqUQisHK2ldlHyJ0NPtcdVuwl2Syty7equzHk8V2JxU
         1jRvZzfwZXmg2r9OLk8tdeFPbRTII/5UDQ17K8rGuzZIn98YpafjEZAt8BPXJjC7HK5V
         u8Tg==
X-Forwarded-Encrypted: i=1; AL+hErEg/Zl92+XB8VCr70Ys8VQ8z3Eq2sltS823hYalG7AhqMa6ZbRv02lq8F0rlwwLhH4iVjjHMgH8b/VO@vger.kernel.org
X-Gm-Message-State: APuU4Z/8H3bCX28ycEKBHJXMEnvD0CDRaKxaCcO1/GDes9o0qoNH3EZ/
	Q8w4Ev8rIbJOvC7ZaP82WRm9cYjmBtic3uou+HV2t/YbbERFuXBwPp3t
X-Gm-Gg: AZFdTZdTp7JFIdEWvCTxxw3gCo0rrjtfRmgOjJcBwH3v5H/Pv7SD9TkNedXaCw2V4Hw
	S7Gu5vb66EPU21KFnWTqxjaM1eURkCAzsb5RIYAyukAC5rYDSCHXP/38lCBg8ArcAA8aed685W4
	cXN4vOL2YMNPNiVwGYyYkqpimVkcMxTqyqoE4QEvkrdduYD1ho/ZvPip2xmFn5WnUen84qHk04X
	MSa/CkPFZnUYiM7W+7gLIvJ605XvSv+yuGlx/eKisojZrt+eC70dbeznFafZKf4nKuweWOsadz1
	K5e6e/+IIXrzkCaQ3Pxjv3LKhN+xxucmekqest0XisktZe714yw+KQpR78vbd7v0NlED6XZCvc9
	pSiJFZPWSXfmA2JjZGoAs9P91/+gVB/XDRcOGlxUpG3dXqQT6yhFZB3bTide6PFO/AiFOXEVWXW
	c6jyJ7itbjI075Pcs87jyvbWcWfWRo3LjefDI1vuuJO4hFSpJb01MRlX2eFP6nphC4SLdkbUSs6
	uMXCj4IhAVESlWW7710nqDEAZXvmZSQ/2MUSO/0rUqAdBHU9TyqZ+Ge+ZLweILgqumzUrpSKfWf
	E75A5k0eCxnTs8FxYfgqiXB6Z4yxxaidAuCenwXBJIzoFQ==
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr847408765e9.16.1796206081287;
        Wed, 02 Dec 2026 02:08:01 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:00 -0800 (PST)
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
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 20/35] crypto: amlogic: drop unused field and stale includes
Date: Wed,  2 Dec 2026 11:06:59 +0100
Message-ID: <20261202100714.115460-21-jnieto.alaber@gmail.com>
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

Remove the unused meson_flow.keylen field, drop unused includes in the
cipher and core files, and fix stale kernel-doc field names.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  3 ---
 drivers/crypto/amlogic/amlogic-gxl-core.c   |  2 --
 drivers/crypto/amlogic/amlogic-gxl.h        | 10 +++-------
 3 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 72892fdcd55d..c11ccbaf920d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -9,9 +9,6 @@
  */
 
 #include <linux/crypto.h>
-#include <linux/delay.h>
-#include <linux/io.h>
-#include <crypto/scatterwalk.h>
 #include <linux/scatterlist.h>
 #include <linux/dma-mapping.h>
 #include <crypto/internal/skcipher.h>
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 38b9645386ae..8ce3f6640753 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -19,9 +19,7 @@
 #include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/platform_device.h>
-#include <crypto/internal/skcipher.h>
 #include <crypto/internal/hash.h>
-#include <linux/dma-mapping.h>
 
 #include "amlogic-gxl.h"
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 3f1ce6c05558..9c3df0d162b9 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -69,18 +69,16 @@ struct meson_desc {
 /*
  * struct meson_flow - Information used by each flow
  * @engine:	ptr to the crypto_engine for this flow
- * @keylen:	keylen for this flow operation
  * @complete:	completion for the current task on this flow
  * @irq:	IRQ number for amlogic-crypto
  * @t_phy:	Physical address of task
- * @tl:		pointer to the current ce_task for this flow
+ * @tl:		pointer to the current descriptor for this flow
  * @stat_req:	number of request done by this flow
  */
 struct meson_flow {
 	struct crypto_engine *engine;
 	struct completion complete;
 	int irq;
-	unsigned int keylen;
 	dma_addr_t t_phy;
 	struct meson_desc *tl;
 #ifdef CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG
@@ -90,8 +88,8 @@ struct meson_flow {
 
 /*
  * struct meson_pdata - SoC series dependent data.
- * @reg_descs:	offset to descriptors register
- * @reg_status:	offset to status register
+ * @descs_reg:	offset to descriptors register
+ * @status_reg:	offset to status register
  * @setup_desc_cnt:	number of setup descriptor to configure.
  * @hasher_supported:	indecates whether hasher is supported.
  * @support_192bit_key:	indicates whether platform support AES 192-bit key
@@ -112,7 +110,6 @@ struct meson_pdata {
  * @flow:	flow to use in next request
  * @flow_cnt:	flow count for amlogic-crypto
  * @dbgfs_dir:	Debugfs dentry for statistic directory
- * @dbgfs_stats: Debugfs dentry for statistic counters
  */
 struct meson_dev {
 	void __iomem *base;
@@ -181,7 +178,6 @@ struct meson_hasher_req_ctx {
 
 /*
  * struct meson_hasher_tfm_ctx - context for a hasher TFM
- * @enginectx:		crypto_engine used by this TFM
  * @mc:			pointer to the private data of driver handling this TFM
  */
 struct meson_hasher_tfm_ctx {
-- 
2.47.3

