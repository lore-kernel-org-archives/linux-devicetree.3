Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206268;
	b=SxPkYRCVErdhAA3BzGFOXSsc9BgtYPrMhA1TM4FCWIkSd4ygblbI2cxY0h+g/7DIyE28
	 XNIM2ehpdS1oXx8L6ndKI8teIJ0JRxO6bCZNRIhoyIW5siDqnbNFWhIBXZDFvDtIHUMxk
	 DVQO05M7TwM221WeyQ5TfY4T1uXpBtx2YsrdxsV3VagXXOlYNuIdOiHpwONC+BOOR/ieb
	 +yK/Kfa8lssNTRz3/MqJpumYo7hE6FRNDI/JgeYODzmM5C3Eh9BcmzGK/wt/fNEmMEpC5
	 M4JQFGR0O+9biupykJm8FHlF7l4m5cdJ4CKCBSEh/D6fPn4sq+P8AhUWA2E1oSOOqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
	b=FDiF6ZvLtjIfgVBN5u1iaIV+37+2zMC837CyX/KVRijHs2B7cSlytFMnDFY0HEmifsP2
	 TqHYzHcHQgs0CFTZI3pMVO9DIQeuyxotmj7HePcaQulwjLYAZRx+c2dCghYgpoEJGtAPb
	 qLYB9EA4P3vWZymaAZHd8K3vmo06405W3BUWmIWiosNriBJiRtkzaFQoem+JORKxOJdf5
	 oBUjzCGSbwm53Lf9wbAJ+HCAam2d+WlUHrk4GsKjLfwid4M7teQbuFvHyrvLDreA5irkh
	 H+SRJQUx7ovY8e5bULPrtjcgosnKq1q6BiFI7sapMhNjZfXA2IN3YqG+AqvbewTh3jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIER5CrT;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB609606A6A7
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB609606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIER5CrT
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so103074725e9.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206266; x=1796811066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
        b=QIER5CrTLcTK7AoOjN9BJdXt9u22/x1ATtijTIYm8OC4iZZlRVn1oEPROjrUvVLF6+
         wfDmbTdkoV1FqUck485E4tD8wv/eA+T+PKMN6ZiRfKoFR46PLEmWvyWMpO3ezdENtFXF
         brYi5grLxC/o30NMkPE0Oas3vmBCa12QGoOjJzi3UR7fLf/Xr+v+q/Ix/ia+zriDoVEP
         ekRUTxHjbWEyOqo/T4ofnYNFTJhaovQd7xScX9cijTwdtxtk/0Aay6sGdjKbAAhYtdtz
         S3DMgClPhrTJUeqOufCmArZS5Ludd6PlQ1ATHzqvZgrWX65ByHB43EwfBChOzje5Ofk7
         wVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206266; x=1796811066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
        b=MoiLQFqBbgqP6Ixrc+UKRVN/CN4dVDngHW4jqmQl1+jQ5deNZVYtSslmjx4i/xhQaj
         bMgigeToPabj0b0MgL1dD8LDK/BfEhK+OAozu3ZZ14FLsEbWf3i4RsYEUTX/NeOZ/uAO
         pHpWTwkFJznsK5R38HZTOmhxVVLR5trGNyvq/nqtuIYZKr+nIlRLly8hGw0c+0+vBS4l
         LQSa0r/V6c3iQtoVzMrB0TxqOxZGEBN3X/FkZoOGWCHh9fJZXBssezxCFX5r4tXv3XlM
         0fzf4E+zGr3HNtWyYQz0dRHCKiAPdtRlJm1369DVIMKszDtzuu9nHruIYWW/KLWK3NMa
         IBUQ==
X-Forwarded-Encrypted: i=1; AL+hErFFtURPbXHPi2hSLKQgaYPudX7D2DFdC5+leqP/dLComYp+PF+zeqzep6iaimn5YxKlS1g706UE8bZt@vger.kernel.org
X-Gm-Message-State: APuU4Z/HLubKOcXNdhHx0D7weEo9/U6vxWyBC0jaK6WsdmDX0iAi1bRb
	xpE8aBDmPj/l/cnXcvcTHBscT1AGGlK9PQQaNZTAMPKZuPEjbJATKmm7
X-Gm-Gg: AZFdTZdSCHx3O0Zrk0wGpf3I9E+HBAxWpxg2YY8PJUzw98Sa3FyRC3iOovc4Uj5zVmv
	hftwe9xUz88eX8qQ4cgtOvWGa/QCwuAcOG9m1OHwgMAHM2J+0D2FrCU4xtmo/pGKvOP+IyT04Cm
	667YBRixhjKebgIBMyXlZZ+h0lUFjKf41LF36jhw+2p0WuAvUjkcoIxOTFYz//Z5IaYZwiDVvBB
	PQAXNuSFFA4McaLp1BUba5WjlOv9z/rhGheFu6GJUlkDXLQa9DDGIY545nksLpd9WPib1JlJG6D
	MgpdXqk7GwZWuTNcW7474mY2KVjHZpX4fz7+g0SmcnYeihhPiZpLgGu5JmI1RSihE5HtAA+ct0D
	NHsDIeuJ+B7p09bq2F9FPtROrMmSCrh7AoBcYm37m6cizuYukfblAy0rM0L9l9Tg9aQG06nNPjm
	+2Gs6ByqlbirDLjj2a7lAOU6XxdXS3iJYY/J7z3nu1SLt1pHF63JJk/wL1fXXhr3BpPSZiyRXm7
	3uplSIlQV0PT3+IJTPCTQrOtpLZCzXEyF51B7Ihc5/pLqJ5QXnJYXDFW/UVnRCTq9djXsdcsYR7
	s5cs2FFZuKSb9q8IOOXFVl4s0MwkiT679exPKpwQzpPVQxkiPAJqHxhCf6A49fS150ze
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr760722505e9.24.1796206266387;
        Wed, 02 Dec 2026 02:11:06 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:05 -0800 (PST)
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
Subject: [PATCH v15 33/35] crypto: amlogic: initialize flow completion before requesting IRQ
Date: Wed,  2 Dec 2026 11:10:34 +0100
Message-ID: <20261202101036.116145-13-jnieto.alaber@gmail.com>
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

meson_allocate_chanlist() installs the per-flow interrupt handler with
devm_request_irq() before init_completion() runs on that flow.  A pending
interrupt reaching meson_irq_handler() in that window calls complete() on
a zero-initialized completion whose wait-list pointers are still NULL,
leading to a NULL pointer dereference.

Initialize the completion before enabling the interrupt.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index a464a8b76211..18c1edad9475 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -125,6 +125,8 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 			goto error_engine;
 		}
 
+		init_completion(&mc->chanlist[i].complete);
+
 		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
 				       meson_irq_handler, 0, "aml-crypto", mc);
 		if (err < 0) {
@@ -133,8 +135,6 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 			goto error_engine;
 		}
 
-		init_completion(&mc->chanlist[i].complete);
-
 		mc->chanlist[i].engine = crypto_engine_alloc_init(mc->dev, true);
 		if (!mc->chanlist[i].engine) {
 			dev_err(mc->dev, "Cannot allocate engine\n");
-- 
2.47.3

