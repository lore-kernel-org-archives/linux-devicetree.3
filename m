Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114400;
	b=Zu37Nery5eMFsu0Y0BtYb/lE8+iH/TrXkjZBNhyZVS2xTz07x3pLJNY/cC1+ayorti4Y
	 mIBWB51r+ukydA9ETY+Mauk1o6LDxSWpXi6We9RgCuAbDtD69db2GSp2rqZunIU/TSCQJ
	 63u/YUg+TR+A2SCoVukSFmmv8uYdVF78F0i8ipKWb7sjl003kFJp4bcKKN/Qq3dRmnuB4
	 8l36UpnbB6xpqho/QFRsmpfPNneqQf+JfLKIxuivO0pE1yngWW37b/X9ti8nIn5jMChR7
	 egL1hTZS1lmwqdBb+cxejFe5OIDO+nXQ38Gyd8vY0aSG08XRNjt5ckk0H1wbbIPzBEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
	b=o9TU266e/iygJZLFSVeAwEkrI5FlhKwRa619JRMTaknxPI1X+NW0VaUOFyYeUY0V0djf
	 RSexdwzyAXxWhArqytG3XqlofdZMjOQ5JcOt/eEsducK6LTpSXhll77NLUA47XL3f8+Q0
	 RpaRXhbvvxja7cLtKfI4yt4oBV8nZCE3RJv7Nr7U/jFfWfaG6aOuEUE+znXNQ1F233CBB
	 UAJyiki/PZJY7av2OBNZtBUCzlPb5KvIITEJpau+G5MAJUE96XG0k3+6x8Vg0gnlz/aa3
	 ADl4RKSWjYnu6G32I34wIiTib3xClitfB8H8MPmxFgHAZ3S+VVNoKuejhg029RQ9Spw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F3aWMDAL;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388CC60A5BC2
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388CC60A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F3aWMDAL
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso106909015e9.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114398; x=1796719198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
        b=F3aWMDALXu5DgHXDDoQKH/MvQEsrafVw6M/94yW4I7wCo4CCI5dQxp/aYx1RJMDxCB
         TudRkSM9/TzNboZv7Bx7CYVX6VUUmB5u/mkSHM0zcT985eODhsXkWn1IHtHAMEOFDbZJ
         Q+F/I4JCrsqoJMyAfrzkWWUK7zq3Of7o/F1yaL1TnxOTxR+t3PbvJKLR1zJl+vRT2apK
         5GwDrwMm/si8Xct4u1k2gVMvKgenACRco8b94mBkJaesJMbqdbN0hDv65oGPd4YL4eg0
         57ADKmoPzfHKb2u4tT1bD4mL2NPQ1yIZQ9hsw+JWrymR4cQ32u634dq5c72cDueRZNsJ
         Zw6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114398; x=1796719198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
        b=XJP/TOLgFVth/vVfZNCZz8myWdS+9mpDqysUIsZM2s1cPto/PJD7PCroz/XiumL2x4
         2+mIbbpgNC3sn9ITtpiQVuwdCpDWJ5ev6vq4PBKqAt4Y0XMhcjLMvFGxDKYd9qeNB/Md
         O/K094QStqcs1qdy2dLaLV0nae4KxAB7A5gEnUdeFySrhHl+xFnk70E3hy8SF0vzu7kA
         pECHB+zz6swic73knOTYwEzDVNGCwsNO6VyU6wPn9WDos8OSZcYTURdKl6RWBL5izQJ/
         es3/M5pLMqKPAJdYYnSgAiYu7fA3JFMnmaZkZgAKJ1cn0pS5ZE8GHycgIy4GrI1uSc/E
         wUOg==
X-Forwarded-Encrypted: i=1; AL+hErEUiATgI0Z+FYEzdaj36lL3KpoRHjW33UUaAfu93hmQRJTgvD2iXKIdegJH2zv9RGVY1fHLbun8XKkp@vger.kernel.org
X-Gm-Message-State: APuU4Z+BmDkSY9Pu2yEts0pawhZwEQOatAFPlNP5P0SizXKHaHUlyeQd
	yIG8QqsJuI8SPWHUyCuxx5h6ikbEbJTw7u0OnpsyY9JJ6n0prm21R5Ac64I9WmFkA1s=
X-Gm-Gg: AZFdTZeVgquOTsk4FQQ8LijrWScqkVGik1pGokRB74dzOCYaGyllVJoWn9fFIBrJxYx
	eizPkIea8ev/YtojTDo1UrARRwKefetEdQCwlhthutv0euveMriz0P68biPVwZEGBRVmHAhKAeh
	GE97Fz/7/gSnD1NK/HpqYFe0FmBLRcobi4ldtWCUL1fxkki9OIGvV/zN6fRziOZFIPNVvhQTEr3
	Z/oUOGE13RavHC2Q6PWRHGe64mIDrVhIcez3qbSQqbUSrvY0Kf1dQ5I2jJWqiEfk2SubbtKNFnF
	3/SYIJ8Ie3DOpuUfhf0j6Mhu9+Z2WcP202bRqGguq7k1c3HnXtncVoqxr6pY00AVEd5g0jbHzyK
	rR3kKTaDo28Yh/XeQwxhg0b/QaRnOrl5YhikEKvAuaSX7zz2iG9uwSSfFEDf3A2R1RrHUgf4G1V
	t4/w13iQSrOxC8OJbmtT5JZ6K5A3rlfvQbURA9jNTibc3YsfamZbUfxto6kOwCq2zVAwZLB1R5J
	lxFG3XSAjDG+xLkisO203HbVNWvuwYlHvV9xA24qhY6R2XnCbWY703O8r1U2V0LizPw4iHHM7uk
	2SNByvUZRhOY4aDZK36xh3VPhE6V37dZFDuf3abD65To9rgG6YTDFFsuZhdYtIQJmj78lSdP/7G
	FwdVUoLvL3fRLNytS5WGS8voy5cdTUTfce6O0h6YWfCIvsJZt5tK0kiJ3ss4DR5Ax3O3LbJ2YCC
	t3pwHXoXyD+pSwpa49lRahCuoImxkSIsGnBpV17FvfGFw3b0t4yi8e7K7/Gjfs16482n0=
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr770517175e9.15.1796114397689;
        Tue, 01 Dec 2026 00:39:57 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1060184545e9.12.2026.12.01.00.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:57 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 10/12] wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
Date: Tue,  1 Dec 2026 09:39:46 +0100
Message-ID: <20261201083948.2283803-11-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
overwrites the status from cw1200_sdio_irq_subscribe() before checking
it. Handle both errors and unwind setup on failure.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2f25cf0028eb..b992f6cd6e79 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-	sdio_enable_func(func);
+	status = sdio_enable_func(func);
 	sdio_release_host(func);
+	if (status)
+		goto clear_drvdata;
 
 	status = cw1200_sdio_irq_subscribe(self);
+	if (status)
+		goto disable_func;
 
 	status = cw1200_core_probe(&cw1200_sdio_hwbus_ops,
 				   self, &func->dev, &self->core,
@@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 				   self->pdata->macaddr,
 				   self->pdata->sdd_file,
 				   self->pdata->have_5ghz);
-	if (status) {
-		cw1200_sdio_irq_unsubscribe(self);
-		sdio_claim_host(func);
-		sdio_disable_func(func);
-		sdio_release_host(func);
-		sdio_set_drvdata(func, NULL);
-		kfree(self);
-	}
+	if (!status)
+		return 0;
 
+	cw1200_sdio_irq_unsubscribe(self);
+disable_func:
+	sdio_claim_host(func);
+	sdio_disable_func(func);
+	sdio_release_host(func);
+clear_drvdata:
+	sdio_set_drvdata(func, NULL);
+	kfree(self);
 	return status;
 }
 
-- 
2.56.0

