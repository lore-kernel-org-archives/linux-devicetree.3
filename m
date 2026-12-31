Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739173;
	b=fXu+RsHOnwn/0bpiUTZ7APu8X1Vcm/grGv+cMLZv5fWmWxM+0frLQ/oLMH3J255kCTQi
	 gxM/HzhhjDiLsBtgXgHt+Lw6gGxh/AiYphOFGKUl15nK1achsms9sdU90fRLPrDX+Rg76
	 rjpgkwTrmXNJ/aciP7NV39kIwVSEMAT5TeZlWMeYVHy3mqO4gLefKrHm5isNuRfCPe0RP
	 /9n1181zgy9BOiME6gwd+eISH0D0QT8rIqJd2iEnnuuCmJYcRX5Czo33tkqpgxFkr9qjF
	 ipLeiLQvBSu+SpDzZkVXvDoCOof+BgbZE1UF7ZepH6WBZ95hcchcgX5QLaDEtcmt5mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xTIf+X2QZ/qlby+VyqOoE45pYXA1ojdYiTJjMrw0gyY=;
	b=EsRsKeUYIAKhwcYwqZE4+SNurUStIaOLgU+nkgB/sQbV+MU1aJ6ieto2AOSd+LhDmiuW
	 wREN0WeuCOlomlNTN6J1Tz9sNVSxiL5/vb8DDVhHufJyC5yuGnPoktohIvpxwrJ5npenA
	 9pte5d7fqPpbQHJO8GaaLU3U4YbQ2FYrvP09Lz9YUdHokniYHjmYqfo1AuL3CTWnLEplk
	 e3VHMl1RLiQnSIDYnLhzZIPuZM9781eHduXt4+7G6lRumL9CWflwSXAnj1IBmS38YwvuZ
	 ydrIobuV2RazFFndsg7aY0GR3lkB7h6kWubRfy96kULMj+BsrWQ6qcXmitQ/B+kIAiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=wTxlZYPA;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29249606A688
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 17:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29249606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=wTxlZYPA
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so53441005e9.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739171; x=1799343971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTIf+X2QZ/qlby+VyqOoE45pYXA1ojdYiTJjMrw0gyY=;
        b=wTxlZYPA5AGwTqiTlVFuIGmEqqbIl2r0wu8LRqV/OT07jv610WSAyx7gj4AtCn7/pY
         AsJX4y0j6OLB7RX8S5pqIVXfQi4Ygc6vCGn1eqHPlRB00l/YhLC+g4yPDUv0bbZjP0Tr
         7z51YUPnHDcH0NT1hSIjWB3g8sc5WdQt93ZxHu7zBvEBsHL8fqFMIQg+dEiXO/FZIfwB
         RYR/0H+oCzUWqniqQcPBMi9frzzdmV4vSLruq4xk7qo5W1R6wT+bd9zIAExZuFCPvI+T
         iCpP6mLeTgDLryBm3+4E4yNDC6WMSvOxHoES/xwxxDZ953wQ14Hu/Qx6uwEwkuBBiFxt
         r9Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739171; x=1799343971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xTIf+X2QZ/qlby+VyqOoE45pYXA1ojdYiTJjMrw0gyY=;
        b=P9mVDNznZ7yjhEhqIv/Zoy5wXYGhtTLJxZzteFMoBiCH+IO1wH2um9tKqnvxj8mpNt
         +bDMXmQhOBJ4UM/02Iv/a6yYwni5JI13wP0Y8GH2F/LiCFUc8lRQmZXlf1Ts/oq/uGn0
         N/g5b46jBO8nc7Z+u4cwFNAoUfKUohD6pNrN4LFYGNm/v/fqe7xfsThXut+8J3Ce/fI0
         /n0sMN2NZPwy4fvWLvCMYTBEclMtBZYcqCClOE5b+gLe2F0v897m08tTbFWJSTXbwtEy
         mtV4m+ZTReBz+J0NGXJVzP93TN2cK/AuS7efdBmlW7yD5aaABhioZToXb6hAvj0tYlhc
         S4iQ==
X-Forwarded-Encrypted: i=1; AL+hErE+0MXxSSkTf0G0T4PGsMh8hcPw0JlyN39d/FB1fBrGt0eFVwBLIl+RPAjqW+cbXCfCLqVFglJDn2Y7@vger.kernel.org
X-Gm-Message-State: AB4q+uGwjDB1S6YbyB8WfRgeO6xNxTwxXezQBn7f50/cXIVk6Z4VirjR
	M2iuq9q3TyHAhqv0kndCmDUkNFZ5COsIKZ4dK/aMYzysEsO4aUsB15bqica8L2yZSq0=
X-Gm-Gg: AZFdTZf6DjG/s5u0tNH1Ie2Gs2MGG17GKJ+VDeKPNiJlFOChotcjgfFinhthOTqmL+s
	BJBROEnUfornD8WmuasBZ0yMKyC0YNM5WVQ5aRj1QPF169wTDHYQZ3REd4qsUc0+1X7R+3Yfuxd
	4F09WCM34DmJhEjwZP4fLCvTtSoPv5zLmnVHU/0y+7Lxe/j+oJCNnOYAl7WMKnBRqPfmoZElNPF
	2/OO+5ma6vOnzLPINgMZlHSTzRKHuqYQnHzPCGBvF84xNLTC3xtbXBad1INCJk+PxOwaE2npMFe
	BbwYF04xZRlVUntCULnFv5pl+1ecDN334Xxz9Jrn0UksGclgKL5mcHSGyQaYWglvRoAJSztMFN0
	XyIj5CS7wSaijNyF7smsbbHO6NPGmy453qN7rLVFt6MXT0zg0i7VgNFYFsbqzWRja9MoRs3NbeL
	ydROLmIf1LFqHVTBcs3ifeO2zPeLrTuXVOUFMBY5Si9hB/+j2ukCnCe6kLE9EqE1osv+HqZu2ug
	sMc10c+kCjqaQ0lvVtJS7ZPjEHCKO5fCuCd5gZmy/UA0PryYJa0oonuOCs4Oi12Z8GNdIj46yc0
	/jTVW3WY5YIOMoEgNILRLC4US+66oZ2S0kRrPXq3s0A24F5RLnNWMG8oGQoSQ4eoVpK3KXoGgha
	8zk+dMbNuxJ9F556kLfUvtcJTXaGdt+1QhPbXWqBlww3SzKSHVAz7DzNwqkbhdVXVIMwhnkfxdy
	DawkSwdAS/unMOlDspl3b2QFy6lMdJWG0jpOTZMlrL3h+j
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr444814355e9.2.1798739171185;
        Thu, 31 Dec 2026 09:46:11 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:10 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 2/5] dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
Date: Thu, 31 Dec 2026 18:45:07 +0100
Message-ID: <20261231174601.1011498-3-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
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

The LAN969x SDHCI controller shares the SAM9X60 register layout but can
stop responding if its clocks are gated during runtime suspend.

Add microchip,lan9691-sdhci without a SAM9X60 fallback so that older
kernels cannot bind the controller and gate its clocks.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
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

