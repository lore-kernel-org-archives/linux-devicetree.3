Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206081;
	b=qtxxa1zdayvVt3k6/YCEfjubYQkLS4H+f0mL3rECkE77oX3Ywt13U6Ew83wO0SxFGhzq
	 XcxiOJz61tDL+EsgHcxCz+IPDRMKf+795JZOFdHIpg8VZJHxUEziDKLbjaOuD+vKdyfEn
	 9/amPlQhkFUMzD29KiqK3DEuiTGPEZmYvlD2ki1nCzW16XQip8l3sPs2EiR93sMngMI/v
	 da17ULhAvSDMmrqy0/IimOaV/z/svHN0jPriT2JtUYfYKNt/k2g8vFDn12BmAladk5CFk
	 KBMJTsIu/r9eDklMZKcXQUsx7Sxe+dYTaripWhzYABuQmfmx5E3nnk/6EGsw1IKtMuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H6JuaHlgOFaTRvm4ik6+FqVcECQ77XVTUFxb5teXNtM=;
	b=mh/tAkS1Qenap8+zlXWgzLvnUl1ymMmF5aYsMd2BxDShDPxv3pSJWrhmKP2FqX92gOj5
	 0/N0O6zUh6IsMhXGdxv6BWcb1ePaOI9+ky3BgiIrBWZSkLn+VpJ8j/FtAS4pNyL82oaCu
	 C3Zw+zG9MsxZX6XbJKEP6+nFk52ZfCCF+RJklQB2bbqAnSI7XZeQl4YdeT9lGxKjZKywb
	 /b3rT86m8t7x65KnfhcLq4PrWMVGXWwhzZkEx/uU+07djjmRokfcjwsH/wa/bliMw23SE
	 v+s7g6o1ZxqnSg+ZyPkKJrAf0jQiFgnuFimcLV8CLbbBj2Y9kOLpWr7CqUmXXKr6pcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0PDHRSP;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F1960A5BD1
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F1960A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0PDHRSP
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8254571f8f.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206079; x=1796810879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6JuaHlgOFaTRvm4ik6+FqVcECQ77XVTUFxb5teXNtM=;
        b=d0PDHRSPnABdQx8Xq3p6rQpKM5jMdlAsbZcPhCbU8cYoQNyRviMsZvCtxvNgyKj5Ra
         LWh4Mjog/IS+zcWvCGnyRWwjK7wBwDStbECNwf3Vr0lSqf8RD6pHz42jrVH9tI+bMTxg
         K5m1EVPWkoZvQSrgODeFplATakGVX6xpqtZWdzsSdDwMWlhONJIBOeKCSoCdCD1wyGME
         R5QjofiVnAIqRt+p56hqlBfQWSBcJZqIan8zchBmnoYO8lHAoN7RoT3kuL0kCQwFeqbz
         06RpO2ryZybkoo4GJ3nPgQkOYLKUOih2T7VE7TbPl7OTuUKdUWDB+Ayiz35WBe+0mztV
         yDPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206079; x=1796810879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H6JuaHlgOFaTRvm4ik6+FqVcECQ77XVTUFxb5teXNtM=;
        b=1Bsn2WUaFyqfAjG730Jg8KkMZ0KE4DKEjdKCKKR5sWFch+mxKLB4NeBI6pn3LUQIsT
         5zPVhxkSkxTHiL63aftAGSAZUbs5Rs6YmL6CsdpJ/3HsWXjTdkhoF4nO+bX74Ntbt3oD
         nVn7J1qrBncMRJ1T1o9QMcvSQy9OnIVSObCmVgpAY9uUFrVbDkCxxue4JRl/TFN28ERg
         z94YanE+j27cKHKRifWFQxW/PAPBQqgBGIbdmRUcBkS7zKpEOHiwQg3VCiTYPiDhS3q7
         kDbjNkmDPyrm5peq3pn4glBj9Cdb0f6BeIUekH7Tme4+ouOVcg6BJSKyZTE4MLNB+9gV
         R90Q==
X-Forwarded-Encrypted: i=1; AL+hErHdZnPwHjiDtOFJTzsGDiwk3b0MnjHTY81P/g/bgaFlUR5Rk8MlZNqjQm4HeOK6iHSQIxYEJts6QMj0@vger.kernel.org
X-Gm-Message-State: APuU4Z+ojv2yY2kaQzsvKMAliXJZ7Q3oj8LzUNSDWV0X4B437wQl2L+K
	f/6L/sHTIS4fimxGE3vRYH+u8Dn5r1/xjead+7I4igTIDZLLeVGrDS8q
X-Gm-Gg: AZFdTZf0GPQI4OxsgDtrcQBkb9YAJRb1Gzw/dXteeZ8BD3tywb9LCx+1ffs/CSHG+Gi
	JR6S4tv0rEnZajPl/FMuPoHlOFlvoxgsA2/bmUsQSWV7f/K0czgRx2yf3AYoZtZcPA1R+R5jZv+
	bCbc1DPkgx171mAq84mlg44JxFF5b/JNigXvHc6QLytC+AhDiF9OABOJmTBELBoMLL2HgHc79P+
	SqgNUTM8dLpypJEcGbjh5/ewBORLTZbKQeIbmU3JGadh5iz0vvHiqZrgNWDzXyhazuTVooNooOZ
	D6cl8620EPiiowY2q1tB5H85rupvVRmeIfSRF2SAv6dz1F61q4yGdoOYG5Nn5Ynw64mTvPbs0xn
	WmkEFBGN9rgSDVC2Pt2Wx/LOiAGCtBFW1xuz8192gRZ2I6tFwSJvCv5kNB6sZKrIe1SnhsABCTK
	A2aQDZX7kOqHK97C0cfUXUCL9BATFacgwLQNLWoYvvBmOR8n7UGWfeakczKKyj/lC1JGTWepOwK
	uThp96H8QTAJ8b1c9Gx91juLxt0TZ6i0lVRwwD0GQWgTZFAlfeAmvloG3pyF837vB+YPfu2qyeh
	h+0zw5OzsCZFZRzUlvbRum+X4KkKGOaFZAGDEWMMnA0few==
X-Received: by 2002:a05:6000:470c:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4abb759dd4dmr74368529f8f.48.1796206079277;
        Wed, 02 Dec 2026 02:07:59 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:57 -0800 (PST)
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
Subject: [PATCH v15 19/35] crypto: amlogic: hasher: add one-shot digest path
Date: Wed,  2 Dec 2026 11:06:58 +0100
Message-ID: <20261202100714.115460-20-jnieto.alaber@gmail.com>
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

Implement the ahash ->digest callback so one-shot SHA requests are sent
as a single engine transfer instead of the init/update/final sequence,
and skip the spurious trailing block for digest requests.

Also unregister the hasher on device removal and lower the "hasher not
supported" message to dev_dbg.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c   |  9 ++++---
 drivers/crypto/amlogic/amlogic-gxl-hasher.c | 29 +++++++++++++++++++--
 drivers/crypto/amlogic/amlogic-gxl.h        |  5 +++-
 3 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 3a6bac10bb04..38b9645386ae 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -237,6 +237,10 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (err)
 		goto error_flow;
 
+	err = meson_hasher_register(mc);
+	if (err)
+		goto error_hasher;
+
 	if (IS_ENABLED(CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG)) {
 		struct dentry *dbgfs_dir;
 
@@ -247,10 +251,6 @@ static int meson_crypto_probe(struct platform_device *pdev)
 #endif
 	}
 
-	err = meson_hasher_register(mc);
-	if (err)
-		goto error_hasher;
-
 	return 0;
 
 error_hasher:
@@ -269,6 +269,7 @@ static void meson_crypto_remove(struct platform_device *pdev)
 	debugfs_remove_recursive(mc->dbgfs_dir);
 #endif
 
+	meson_hasher_unregister(mc);
 	meson_cipher_unregister(mc);
 
 	meson_free_chanlist(mc, mc->flow_cnt - 1);
diff --git a/drivers/crypto/amlogic/amlogic-gxl-hasher.c b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
index c83739ec3456..978cdcd8a4f9 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-hasher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
@@ -51,6 +51,25 @@ static int meson_sha_final(struct ahash_request *req)
 	return crypto_transfer_hash_request_to_engine(engine, req);
 }
 
+static int meson_sha_digest(struct ahash_request *req)
+{
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
+	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct crypto_engine *engine;
+
+	memset(rctx, 0, sizeof(struct meson_hasher_req_ctx));
+
+	rctx->flow = meson_get_engine_number(tctx->mc);
+	rctx->begin_req = true;
+	rctx->final_req = true;
+	rctx->digest_req = true;
+
+	engine = tctx->mc->chanlist[rctx->flow].engine;
+
+	return crypto_transfer_hash_request_to_engine(engine, req);
+}
+
 static int meson_hasher_req_map(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
@@ -251,7 +270,7 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 	struct hasher_ctx ctx = {
 		.tloffset = 0,
 		.src_offset = 0,
-		.nbytes = rctx->final_req ? 0 : req->nbytes,
+		.nbytes = (rctx->final_req && !rctx->digest_req) ? 0 : req->nbytes,
 		.src_sg = req->src,
 		.areq = areq,
 	};
@@ -310,6 +329,9 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 		if (!ctx.todo && ctx.nbytes)
 			continue;
 
+		if (!ctx.todo && rctx->final_req && rctx->partial_size)
+			continue;
+
 		if (!ctx.todo && !rctx->final_req && !ctx.tloffset)
 			continue;
 
@@ -393,6 +415,7 @@ static struct meson_alg_template mc_algs[] = {
 		.init = meson_sha_init,
 		.update = meson_sha_update,
 		.final = meson_sha_final,
+		.digest = meson_sha_digest,
 		.export = meson_hasher_export,
 		.import = meson_hasher_import,
 	},
@@ -421,6 +444,7 @@ static struct meson_alg_template mc_algs[] = {
 		.init = meson_sha_init,
 		.update = meson_sha_update,
 		.final = meson_sha_final,
+		.digest = meson_sha_digest,
 		.export = meson_hasher_export,
 		.import = meson_hasher_import,
 	},
@@ -449,6 +473,7 @@ static struct meson_alg_template mc_algs[] = {
 		.init = meson_sha_init,
 		.update = meson_sha_update,
 		.final = meson_sha_final,
+		.digest = meson_sha_digest,
 		.export = meson_hasher_export,
 		.import = meson_hasher_import,
 	},
@@ -463,7 +488,7 @@ int meson_hasher_register(struct meson_dev *mc)
 	int i;
 
 	if (!mc->pdata->hasher_supported) {
-		pr_info("amlogic-gxl-hasher: hasher not supported at current platform");
+		dev_dbg(mc->dev, "hasher is not supported on this platform\n");
 		return 0;
 	}
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index a44290fcf3a0..3f1ce6c05558 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -161,7 +161,9 @@ struct meson_cipher_tfm_ctx {
  * @partial_size:	size of the partial buffer
  * @partial_addr:	physical address of partial buffer
  * @partial_mapped:	indicates is partial buffer currently mapped or not
- * @flags:		request flags (for example, is this final req or not)
+ * @begin_req:		indicates this is the first request
+ * @final_req:		indicates this is the final request
+ * @digest_req:		indicates a one-shot digest request
  * @flow:		the flow to use for this request
  */
 struct meson_hasher_req_ctx {
@@ -173,6 +175,7 @@ struct meson_hasher_req_ctx {
 
 	bool begin_req;
 	bool final_req;
+	bool digest_req;
 	int flow;
 };
 
-- 
2.47.3

