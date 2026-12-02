Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206266;
	b=JeXNGtlUtveo8JE73HTpFIQUWKdnm2iYHXT6iwToEyzfltu2dZkDrxMFi3eKn3HFmwjU
	 hn13vqFB1vq2gpplQZgsEpIBt+BJbH7VvhyiHh9VH942cJrfPS6FjunTB5v1O5DKWu95Q
	 VUFKou6UyrQJGHTCFWjCWTneDpWVq4I6c7vVBwZOFe1JvSUeJA92YliM4ywrOh7OGI2xH
	 65nbsgSnpG7AJKnQolsC4P0rPYrNp3wnRcUkCgsIUryDipBhI9K3hbBrI+UTq8my4iCjn
	 LUPrMzAmcYVjvHTRxohqOQbZGH4z4zaVoBlGmbOoYgn9cZfxnJITiygPgluZXkPc16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
	b=Ms5CsZU8fG6ui/YaSGL7+kGCIouVELw7nJX4iIwsMK+3q2/KXR0zxCl/LvzxWcS9y+gr
	 SP6r1xvs/UeSyVjN/qz+FAuSDcYT8Jc8DMCfI+nAdcaBCxd/21zXxmH+UlZU+BTFR6WlO
	 vgfYEbM9TLy+qInpre8r2UTPcA+fIEq9CeOVOunB+PUy28gXLADJgSvlWoG/n5E12QmeJ
	 uR1bMZiPVclnyoylxg75d+72TJ6ENT0F2DYOE8GNdleaPEUgfACbVqGZvV2zbsZjLlH4n
	 BK38sn4p5eck9Y6/HG7sbT3UT4l/vR8NRIscLqgPSlrgJMSPfaKpFgxBQV0fhtwiRTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JScGFmH/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C0760A3826
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C0760A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JScGFmH/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11516881f8f.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206265; x=1796811065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=JScGFmH/LxkdXcK3szNNSJiK5vDDHofO8wvKsGhyddJaHzGD5KRHyRyNrZrWkkUa2s
         bpyYY1TqwoN8AMtcL4nmJVyQexX5Zlw2wxr3k85m5nS9Hc7GDbUG5/yPpScPpUzln0nu
         ijqLIH4qGz+W4NMtHXJRtvQ8xwOhzlVPK2MA3pkQWTjIhJ/HF7HPV+MGlZY5qiNE1RKK
         35q+fSOI6GsZPoUqth9TfGco8j7cHJHdQta+vdQYpOINn1P4lo8CrHB4LfTxq3EH4lEg
         s6MoLdene3UdR958tdePqd0RGCrGPQh6IdJBxY8ndtsIksrwNPtbZMUQD0tj8D5FFlR4
         NByw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206265; x=1796811065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=bDqFz4vJUN2x10rFfYZqASY0pUsxnqqxDSM6imTz087Yf8Cwl+wCZPSeRhde1O31GK
         uiSjbIgA3d2jD96zADga5kU44CTZbdsa4DwHwNMdBhC+N5i9cIQhTnU1Zv2lajfx0ldW
         VZbrmD7tsa0Iy6/BNVGKDOTvPjF31FBH0zpDKQjES+P5IcvnoJ80CqIfkp/rWUM7PCgT
         KoXMHS310xtxcfdJKMEhlyCMs2GgLhetzXUro4U4cDEc80yyRiXljI6vH0GREr11g29i
         4vTeGTQEaVy/MP+FoxmCApJ5YXaa6hleooVgVK3N11TaDEMCjns0wMvZDNjiKFjYF7tL
         WKzw==
X-Forwarded-Encrypted: i=1; AL+hErGX7VYC1psrl9LKw+97HpfSee2ntMgvOGVWSBI3J7KsUtQR+mXlMh0TjKRgOSBvyo6pvWQCrfIjwzKB@vger.kernel.org
X-Gm-Message-State: APuU4Z/3HMFnTS3goB41dUslCazA6kWDfH1YuLY+hY87ol+bCKc5elwg
	QaMVwbeyN9RTHdy4QgRfJxt65caGNiyLPTGRWobhnOABmd4VqJ55HUhA
X-Gm-Gg: AZFdTZfg2mnflHlMpAZYHFP4WHoX6c/tNORShAY+6QgUQx2qSrI/a22pW0F4WG6yzWJ
	cwKynPPNqdAh0rCZcUh22vIuzbBrJMo9JwnfmiFSzKMuJ47Ae1HNPG5NfcSEBFCGb3wRXZs1QRO
	X2ASroDTiFcKi51FpL2wPqTHIxjK+QcotxpJUtwnW+7d7hIM+iRXDIiCgtr9mxvZw8mqdI2ih7p
	7xyawN2IIQNwJ58jLKrqrRH2ovK5nxHlXTAkDbFqVED32/1HiVEJFEinyVm0V8VrS0rWGVKF0nK
	H9KaQ144H1hr5aEvw9cKuV5O/WWzPHERGFsoHOdtukR+UffZrC9fxErUE49chH5QltpKj4SvXof
	ZB98MS27zgUoaeKyHN++lPmSXcTTp8juN/OTZl87EzUxl5gaGdfg/bEYT4AD3UvZ6IoJLdCYNMT
	OttA66c5nCLyw8no0PoLmaCN82GU5sWRjS2aRMtMewWEXsB7AdB6vpyEefEPtPhIfxPAfqqW72f
	wQ8ktSR0fYuPFutZfRGSdhNXV2ho7fX8DvhBHEhvRN+PigAX+K6R6xkTLOVsnkM1ITTahFt/B4a
	Ufr1Swkvj0sihV89Bd5sSpJCn7YVn53xUjFjvalL6oSsSg==
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1006798065e9.5.1796206264797;
        Wed, 02 Dec 2026 02:11:04 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:03 -0800 (PST)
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
Subject: [PATCH v15 32/35] crypto: amlogic: minor cipher cleanups
Date: Wed,  2 Dec 2026 11:10:33 +0100
Message-ID: <20261202101036.116145-12-jnieto.alaber@gmail.com>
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

  - Zero the unused tail of the per-tfm key/iv buffer in meson_aes_setkey()
    so re-keying a transform with a shorter key does not leave stale bytes.
  - Make meson_handle_cipher_request() static (it is only referenced from
    the algorithm templates) and drop its declaration from the header.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 3 ++-
 drivers/crypto/amlogic/amlogic-gxl.h        | 1 -
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 53fd339ea7d7..e3a0b75c7daf 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -378,7 +378,7 @@ static int meson_cipher(struct skcipher_request *areq)
 	return err;
 }
 
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
+static int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
 {
 	int err;
 	struct skcipher_request *breq = container_of(areq, struct skcipher_request, base);
@@ -482,6 +482,7 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	}
 
 	memcpy(op->keyiv, key, keylen);
+	memset(op->keyiv + keylen, 0, AES_MAX_KEY_SIZE - keylen);
 	op->keylen = keylen;
 
 	return crypto_skcipher_setkey(op->fallback_tfm, key, keylen);
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 9c3df0d162b9..e76576f05271 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -219,7 +219,6 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 int meson_cipher_register(struct meson_dev *mc);
 void meson_cipher_unregister(struct meson_dev *mc);
 void meson_cipher_debugfs_show(struct seq_file *seq, void *v);
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq);
 
 int meson_hasher_register(struct meson_dev *mc);
 void meson_hasher_unregister(struct meson_dev *mc);
-- 
2.47.3

