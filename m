Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750336;
	b=Pq2dWFo5/i9ddaLZmZR7fLq6khJOJAvgqGdjs5VdkhKjiu7Tfd8W5Q8td7Ill3agCjdO
	 ALmJV3vyirUhNcEuDbTKsaDigpbUdd0Qgz1hfEOMwhg65PFXpwkPfY9gou7OU6tRrN8VY
	 meEWxG5RFDKaWgyvKWvREuLgVE9KIxLOcYt4kPNsBIjQSQ36WB0SKTVZdWX6+dhAl8VjQ
	 TyiWaagbJ1aE+Dn9YMbJfFLY9aLXPUS7lRzCf/tj0TP4QWhdqyaTJs7o+X3/ww6751K5Q
	 sFMg6JObojbbMvEoATnUXA5CJibZg2NSWx//j1BT0JOUJPIYQn1RyjQZc1q5YEh2uqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rDhLsopcCL0JKmxnI6derGGf+za7DtDJQVc0ZY/lagA=;
	b=dr01hB05KsT9sJ52FPSMgLiCurdjg4fV6iQZsq7QPx6d48boudEr6jJscEm+Rl9P/m1A
	 9VAMkfriBSx0VSHAs44kitno4K1ArJwIfIYP7zd5sudUrhYO1CkOTUbcEw9hA/khUDoer
	 OtJzXhZeP9gzEgNSo6HY/bbVjwpFp9FlzRU+k8vIakzX1SjUwUPu46ToBv/YpxV8GKjBl
	 Tm+03ouNJlvBQVJ9jcMzpH8QjDXlo274/xNU8EpmVfq5n6Oqg9rcWLTFXM4TkBiLr0ua9
	 Qw8YauM26FhFgBLu47fsY118MVUKKNW7Ouqh3WEBLuSC7bPoKJwbPxOrAbx2103r0iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=LdnI0ccq;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AFD606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 20:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AFD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=LdnI0ccq
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5836200f8f.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750334; x=1799355134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rDhLsopcCL0JKmxnI6derGGf+za7DtDJQVc0ZY/lagA=;
        b=LdnI0ccqPiu34AY5feJjYd8F2piW+vQWQFBYFFAfkS5F1m+F7WHbemTuSiKOCp26qp
         iYelK03EaXIDBPEWLlV0K3ME0doGtxeYiSbB4ZOO70iQd6NzT11HVB1VwJaSpuEtfWvP
         l5i7/65NGM835ku5dALzjaRs6XD7QLf9E9Vge5LOlkpInmM3CMgOisjxoN6G2INxDqZj
         supFSID+DaCiE+h64SC4mqz7ty+pAc9K6eibLF0YXSOONVecz4zCtoijAl/2nyJ6PQ70
         GcJOSfbelkLF5dC8LbnC29MoBQvu6mbYLBsOYqntonwEc5KTva3BZOVkPaadSSeLcVGR
         1uhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750334; x=1799355134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rDhLsopcCL0JKmxnI6derGGf+za7DtDJQVc0ZY/lagA=;
        b=EDRp6TjlNytkXfwfHwbRkaS0BVtGqkh6W0fijg2P3en7bh7gLjs/jKuAfOlBJYmJ3+
         Yy1UKVPTOkkDcF+qTBoTkxhgcWWvcdFpOOgR+rWVQP7NNDABuV3LMMRRq2DGNfVGr/lu
         m4NUl2tYtxBG+5DB+PRqJSB1drspUS3tGGh/iNtXnigZvKoqLRXiIgvrqKpNHLtBHeX2
         wPJtCuUyJeUIk/zxxTF8bwxaOn1fvgo0r0lJ/GNr3NxVnPIXe8hFGAI3K4sD5w/LtfzQ
         lH83RzZEbRn5fAVcxp8oopJOjJ7LenzZtpAOFMwGBNB42RhyOFxgCHuKyVa3LPCNdXly
         RKXg==
X-Forwarded-Encrypted: i=1; AL+hErGwg0s6rOloh9dNzmnFeZwH6AxgOaQ+gllCTAKL4Z18XZX/YMoYmPbGedPbhP2FB0BrVylKuTt/F5E8@vger.kernel.org
X-Gm-Message-State: AB4q+uHNUEQM+Sn4LdWBN/aYUNb54zWVeP0PZUoGi/pKBnL7IP8Fhiz0
	3YIprkXjSCZv88XUCtxBO5oMgPnNYIgeiwim+MdyfVaAv2++KVFS6KzxrvV+B048uiU=
X-Gm-Gg: AZFdTZczhl3vYCG7IveOWURlsmpNhta73U5ulhyBSM/1lo1TKwo0GlUzuhAuysyKhgB
	BBkUqAwwVV29X+cj6HXeBbbkR4uQzEHplS/oR8OuTLmPlEEqHmobGl40jRyYk8w1KjJ+nFbGYZr
	4dO1CZQgIBO7EAZcnb00yrogQOMZPg8EAXIlpuuqloQYbHEETRR7mQJqglMs04kRPlvBOIcM/zT
	jyPN+jy7W3Kn7EzJ7LUJT80E30fnxlE/KHbhJR7/sBNaaZcu4XHiYXsW7u1eqZey7B36aSyBj/w
	Fv1ADZSyqsRmsxYgHX2A7oKbYkG09xNVMPjb5rfhPjeJ1rJ9YUanWRsJ7r5Z7aSVJtlkNa06a6M
	XVNX63ixZl7NvYeUUVwIegyFhMI6fOylwIA3ApHrk2pffYmkKBSXXaLn/Ehm4ZHHttxpIMnW7cu
	j+Ma8V4rArxn3u71A1TIL19X30UL3K7LVzQ/n0ucU2sr2RCAPB1mR4EeNdOxgHrXRdls7p8qOAr
	xr19akB0eZ+VirjlOBg5vJFAYSlk3ElLJxalkYT3Bytuejdk35xfWTJrlT+VBhJsa1hwDwIhOz0
	duC2YQWJMm7h8rVGnHbOAPlfYMWUlq7KDXAweyCLwNnxMol2zBnj76nHcIiACK+3OrF9oTowe5w
	tGuZCBve7juGXzmI86ErzGgNa0/h6kq80AReIQFgczf+94UBGs4uQsAgjXrDP02ZQRqez6ppy+d
	iYjDfF4L0mkMZAfdDtwyecxWtB4XrV+hR1dGfXoMI=
X-Received: by 2002:a05:6000:2dc2:b0:4f1:5e0a:7c6a with SMTP id ffacd0b85a97d-4f15e0a7f40mr32187426f8f.54.1798750334671;
        Thu, 31 Dec 2026 12:52:14 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:14 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 1/4] dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
Date: Thu, 31 Dec 2026 21:51:15 +0100
Message-ID: <20261231205203.1472700-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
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

From: Robert Marko <robert.marko@sartura.hr>

Document the SDMMC controller found on Microchip LAN969x SoCs.

Despite sharing the register layout with SAM9X60, LAN969x requires a
controller reset before stopping the generated clock, making a SAM9X60
fallback unsuitable.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v4:
* Clarify why gating GCLK without a reset rules out a SAM9X60 fallback.

Changes in v3:
* Drop the SAM9X60 fallback to avoid unsafe clock gating on older kernels.
* Drop Conor Dooley's Acked-by as the compatible list has changed.

Changes in v2:
* Clarify the relationship between the LAN969x and SAM9X60 controllers.
* Add Conor Dooley's Acked-by.

 Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml b/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml
index ba75623b7778b..107ac6aed627c 100644
--- a/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml
+++ b/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml
@@ -18,6 +18,7 @@ properties:
     oneOf:
       - enum:
           - atmel,sama5d2-sdhci
+          - microchip,lan9691-sdhci
           - microchip,sam9x60-sdhci
       - items:
           - enum:
-- 
2.98.0

