Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372096;
	b=DOgkJGZN6O6H88j/KhFfSPxq0PTISdTrdjOaz9wUNP4RJzPcIDvQ6PujazKwe4J5GQUh
	 9MNMgZ4HbAdL9daDhMyOThtoawMoDHbPn9sSZvuXNwO6h/LnCmNWjPlx/igcFBJIu4x7/
	 lF3p3IbmjiEbEz3Tm/T2yQxnkx1Ui5fl7H6ld/x0KSJe/zxKDOk8ODUORMgtBXu6zZRKo
	 2Oh2TDapCpBawmk7lNtObkDjURGLJ04tP+Bq10f0t8Ea4r2R9QDqJqJqlJ9oXVkT9Svzl
	 J2t78JnqnY40esn5LbbXQUZ/CF/ZttMgX8F6Te9Ul6xuwBc/0wQvvlt2ASBmy6Y391Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=4G8w8D3uBBBU3udZH+/PoA0P7Pe/OmQDRY2ADs+J7yR+2ijxZuImznINdIGJvdW7ksMZ
	 faWO8cHW9eVlRsa2J8kpcXa0WkD2IPAmw6U4fxwY3mqm5ppzeExlN6Qy4wAC0/XmQOrnm
	 AdZ6bNHb01SxtnwHeUNO2tcr+ZdGIukd+vZ34AScSVD+llXlLakAbABiyGFVjIJdbVsOT
	 FWJUOoMTfJK45AtZzqyXcCM0jw+SCA+4ktDqaX+ii426sVbzmalRxhbAvztpYcj5iufex
	 dl6e5Q0Kp/FR6rVvgEFaap/2QCFr+R+ier80rSqSYRGo3aWksj5EzkIsV8JgEpoJXgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0QKOiIv/";
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05925606A682
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05925606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QKOiIv/
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so383507e87.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 00:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372094; x=1796976894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=0QKOiIv/UX3y69PuA/+1rXAs1rwo4k+HP5kbmipKUUjOLyFHazdZOmaHkb30cZoHZ5
         siqZ0V+QByv3N+wHK4M7JJZmWowYbY7NljBuWWk5DcpWdzMvCX3SNVObto4xXPaeqXn2
         XYFf7h8wZQk0m1G/oA8MxS2pMkb+AA2d6PbKDrHtb2zRL4Zj8MGIKGiUjk0x0RtClSm0
         izF18bslxIHdWZEUlmlm2qTPyfArM38ScBUQrAiNsvycQYxCNUS3gLCkQWpYOCGYMm+8
         slosGyKLm6qjIM4YGehI0iWpKBnv4oQcb40A8WknXMtmKQG/tIMBV4Babztxd1BhNSsr
         PlKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372094; x=1796976894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=FyKWRqXJd5LhyQHFX8Hbw79uKjAWcIyf0gnkX1PUXX4osOCd/gtA7ZoGd9NTSTsf0C
         8mOg4SP3BmOObeKjVftNQspZEopSDbh/ddVcdJd0PD/fNce+qFfh592eYQT2iDERvThf
         cG+j2+Oo+fUjEj9ICamqiby0SRFAbcu3a4oN02/YLauf7v5day8MPNApIQyUeGhvQ4gc
         MqpGhXvfXZg26TstO/wu+nOBvqZNkrA1CoAW67jNn265M78SOTcxGddJNZSSmfoeEgHM
         BAgDhVOQ5jRntTU5SaQILOUkTVQDyCkAqLMbObnmihypsdcsCZnAY0UIoACX70lq1a2p
         ayHQ==
X-Forwarded-Encrypted: i=1; AL+hErEe/g2xagwsDH/jBMfoiMeDYq9WNjgv4tqSuS8SdYNsgKVu0h/uAVfyiZZlVLUIFCauyZUeYPi8mHKh@vger.kernel.org
X-Gm-Message-State: APuU4Z8my7M5QWQnsJNBKi1KlYaYmxlkv3lX6sCLozj31Jd5j8P622eI
	LoMRNMiFs/TqNFycytNaZqIDTSX9A6ry+Mv/tbG+OZH3aV7WIX2cH37T
X-Gm-Gg: AZFdTZdW3eAXpbQUYm5hOBem/lPpk7qAt7V2Rn5lQnIlNf22iJnyC6JnYve844nK2L2
	KWOed26cq0BJl1EQCTvRGM9phE98FjhBkAG3KJHXjWxthfeY1ZbnTAqaQpLCncsMDQkP74z5CPp
	IGhesmG8TMVch5g5PoTm47cLvgwXMK2quYvvm2aZ9XIIlqTw7tFKTH54rKxjQwjIgIzayLH/6dN
	4EyoxnBK/aHt4+jb+4QEceli74/o89jOFL5Ua4et46WbOkW6mCSqoF32A/rxKTVllNLRtprDLQS
	dvKO0xuAl4GH9b+JiyM7RKK1h6RrMSMJoK9DIIZRi6U/7DMYT7Sh4Vg4ivUiz6yIrAh6ID7hVpj
	p0r/2EkEn6hLkqVgUKlajy3slbAs4PY5zD3zLPDJeSUO/uSQ5/FDHAYFfO3njXCo3UJdGSItdBe
	ts6CunYitEJ8nf/Yq5jJSGIc8EavC7uBB6X5vGsa4/mGQjxyuDmfNOjQPd/YFfD9yiQhysy5w43
	6tiyJgjsYOA/T2wn3xyl+D8jRGlKALxZf+5n7NzUqNMduUFKbQNopxpf6w4atONu9+jyP+qq9+3
	CCaRaTiq4Fhq76+N6VghXXJKV6mS8A==
X-Received: by 2002:a05:6512:250d:b0:5bf:b144:fcbb with SMTP id 2adb3069b0e04-5c386176b0dmr312303e87.28.1796372094095;
        Fri, 04 Dec 2026 00:14:54 -0800 (PST)
Received: from NB-6746.. ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a5f1csm434572e87.7.2026.12.04.00.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:14:53 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v9 1/2] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Fri,  4 Dec 2026 11:14:45 +0300
Message-ID: <20261204081448.3199171-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
References: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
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

The kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
incorrectly state that the caller must hold the MDIO bus lock.

Remove the misleading sentence from both comments since the functions
lock MDIO internally by themselves.

Fixes: d90265e75584d ("net: phy: add DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY driver")
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/dap8211r.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
index 0bf770f8ebbb..1fe20efd394d 100644
--- a/drivers/net/phy/dap8211r.c
+++ b/drivers/net/phy/dap8211r.c
@@ -69,7 +69,6 @@ static const int dap8211r_internal_delay[] = {0, 150, 300, 450, 600, 750, 900,
  * @reg: Extended register address
  *
  * Reads a PHY extended register using the indirect access method.
- * The caller must hold the MDIO bus lock.
  *
  * Return: Register value on success, or negative error code
  */
@@ -97,7 +96,6 @@ static int dap8211r_read_ext(struct phy_device *phydev, u16 reg)
  *
  * Modifies a PHY extended register using the indirect access method.
  * New value = (old value & ~mask) | set.
- * The caller must hold the MDIO bus lock.
  *
  * Return: 0 on success, or negative error code
  */
-- 
2.43.0

