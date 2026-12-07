Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681649;
	b=1hy4cN/mzHtl8sJGWTy+qBl4zU6V4EndUc+qyy1pA21tgyqjn1LuTC2Qs9glfpIiHqkG
	 w1snYuexo+Xqucj7Z02kXdhRMxl5wlHDw44vRc7eGdm38MKMTSmZwdWo+WzLu73R3J9Mm
	 D6le2CT5b9xQysv0ePzMnmQY46rmXReblDvtPLiqc2/PG+nwdgXRhGK0Yg3f+oHQorkPA
	 RH9GW9SeaK35zNzOslyi6BuO53nWutp60cAex3tY45yvPXLSgz3oVOKLoy/aNeqZmkBO3
	 zJYNZgR4u2rKU6njhcmIqGqVSmtb4aQQd97u4+Q5nzG/lc1W5IC5ozcNZjwYZgsMAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i8eDEF+spYlSJuWYUpgrqblIVp8b9jT4WecyQVgp37Y=;
	b=LC9uzb4c4e+j3UIBqbUPw4/jP2e2yc/gYSVHpMwKONuuKLhwy+a0LGlZBIs8TdOWT6mB
	 AZQlmOnGUgrMav281DppbXqE7GqZnR6u7SKkLj4f0ytyjo24y0A/Z5ublYaKo/RlRu5F6
	 +bAFc6QSzBh+1so4sXF1PFktzdzwbvFf9XxRBnFkcDF1tgHjWFTocPOTMRlDCkqbP9pok
	 WdwvWTZg0MLxrCC2A5K4fbZR0XzC9cQTqkRqIh1DSSZKRcAefPcTH6foOQL2ZJfPQpmBj
	 wPBAkr8Z+aJh3HB0JyZh5DGuQsczqx5MjF7Icvx1xhX9zAgWtph6+KL/nfAM8etdv5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdFjEO0c;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE9C606A6BE
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE9C606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdFjEO0c
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso36960165e9.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681647; x=1797286447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i8eDEF+spYlSJuWYUpgrqblIVp8b9jT4WecyQVgp37Y=;
        b=GdFjEO0cZ8JOnaJgy6Jcf/XM27rLZkJnWm2VcA/XItZjxg9ip03tenf4BsyuftdWei
         kmCPUE7kMSz7u+ADDW2A7Lov9VCmgk64xnwTzxyCEkKytMRJAqk49YaF7SYE4ViDw5q0
         k4SH/cpmb3BJ3L9F0lJYOUIBPiP2ZYFR2KmvxpWDjzZiBoGWMrmtYEy7iSghJVvBjyoR
         Y/4xhX5MaamDhFoeMY+jgL7SBwmP6MmGo7OYFLc8MvsWjyIMa2+evefE62VpKqVWo/8E
         nnjpOiBmRureCHgU+Emky1uneMY9x1u6HBEOwH8mdc++uJO/ErHTzxzWk6rf08+0/C92
         TwgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681647; x=1797286447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i8eDEF+spYlSJuWYUpgrqblIVp8b9jT4WecyQVgp37Y=;
        b=yhclpv9+rABx2wR41fJ0TCjlJ8ui+oJIPgBPLbQRmwqYU0A21tLlJrT6Os86PHF//U
         PQT6PJVHpmaw3OWa8/5dPtbuQpyPC9gmvWB9M+7gKgtHOwyz5e++dvfRPNzGR+P5j3Mz
         lpy6Qysk2xHskke3c8sA0vXAXEZHIQsJNdoRA14oK27GNfOuDOPk7FpCiG9ebHgXCcXm
         floQI5TRy0lQqRiiMvMiGFogl12kPJNNruXZN+wPET95sR0JpXqyl0rNB2c4WoqpeWWn
         Z4/cVezIKpLxOmtxGgcJtJHeqHk107tKkCIracq2Fy5EKsya8srCQDuBgXdBYom+VmEa
         yFGQ==
X-Forwarded-Encrypted: i=1; AL+hErGGfPRuNT44+RA+su83rC6mX9NFiDgaCO3m75S4mcyyNxkyAEbHtYpCEcWq3G4+rrUvblIx/2apQ81b@vger.kernel.org
X-Gm-Message-State: APuU4Z9VY8nSTwRE4eyzWScjBcveq1QW+awACJDJyLu4cQnhziEJQikH
	BmLGqL09XGnChso+MzQ3sU3qO9sX16La8YjgzmK4FowhBjI3vP0kf7Xd
X-Gm-Gg: AZFdTZd1Klsiib+9nP7Uu3GCDfcsKmNJQ81QRk5Xv+IA40XpfKovxOpR/iyUXX7p24d
	OoPqUtOFvm3sC8AxnUYftiUN5LlOwcXU0qqHLC4OAjyjpGhVWvgXWGUuA4GHhWYaLNz805FazM8
	LrBeShO9Wdp4iXaFUEJiVONCjMa8Db78szRG5mVmThdDAifJFXLeLc+zoNshNyl81TlAe43JPBR
	+wvcfjFyv8HfhfW70ApUR3maTC0bI7XLJlhk+WVVmWi7XQrWNhKOJSFIrQAm4M/ttFFFpKxUMCA
	q3gRPDDznsCqgKlBUIXOXXB01vVZ5Gt7cPgUK00WnKGK7xtKDwF1YEGWx4gWcP05LbgFiBIoKlY
	LZjzcvJqCDD+pd9saQ2eSczFzLmx1Vj5ubSiHnUIRQiS9aK0q3QAknzVkruFTEMb9X59leIsRTr
	ZvC6DS+JZZyfkCcQQIhObLM9FaeHGLNeRWh2M+hTrIhGsZ6+cbbkUS+Ok9MDQjca+TwgB9Bh7fP
	xHGF+zLt7v49D4kYU1nshKQGw9BK/GkcxJws3Q2wmq8DF0Hnb4+3d/0woGFn29EivbBRpTlu1l+
	XainvOFU4p51kNMgEtth61mIWw==
X-Received: by 2002:a05:600c:6285:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bbeb60138fmr230315995e9.0.1796681647411;
        Mon, 07 Dec 2026 14:14:07 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c13d36sm21957605e9.3.2026.12.07.14.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
Date: Mon,  7 Dec 2026 23:13:51 +0100
Message-ID: <20261207221352.64396-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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

The BCM53134 IMP port can run 2.5G SGMII, e.g. to a BCM6755 SoC.
Advertise 2500base-x for it and force the 2000M speed bit like the
vendor driver does.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 8db025195218..2a18a6393103 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1458,6 +1458,7 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 		reg &= ~speed2000;
 
 	switch (speed) {
+	case SPEED_2500:
 	case 2000:
 		if (is5301x(dev) || is58xx(dev))
 			reg |= speed2000;
@@ -1636,6 +1637,13 @@ static void b53_phylink_get_caps(struct dsa_switch *ds, int port,
 	if (!(is5325(dev) || is5365(dev)))
 		config->mac_capabilities |= MAC_1000;
 
+	/* BCM53134 IMP port: 2.5G SGMII to the SoC */
+	if (dev->chip_id == BCM53134_DEVICE_ID && port == B53_CPU_PORT) {
+		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
+			  config->supported_interfaces);
+		config->mac_capabilities |= MAC_2500FD;
+	}
+
 	/* Get the implementation specific capabilities */
 	if (dev->ops->phylink_get_caps)
 		dev->ops->phylink_get_caps(dev, port, config);
-- 
2.56.1

