Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458746;
	b=mS3dfpHigV/NJ8Nhz54BpEcmxO3H7Ek9y69wyvwJ7VoDIDUho3dfYvT7vdptdGagb4DH
	 jp3fczI7VKV1mRnO22PhxgT4b4HROacb+HWZOKyf0GoqSPZXPPsnIceQUNxMmwynUDqJU
	 4EaIJ3h9E45ahO7eDY17agay5WelsgwzSqg0WPKE/8uZZ+2pfTusMZW24gjWndxL1k+PE
	 bByXI7Bo4GEO9UzpvUtcF/ALfjv4hRErXEhPZMLTxxzKmHdfFbIl84QiHPYMrhjYHhjqA
	 m8Ssgkl7STqZ6V7ITdm0ZC90tTRO6ENdTSPvIffwSTlOIXU+Nq5bbJjz36n6Ozt4QdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OcC27m3L3ArPdTB/XiA6Ram+61bR6nIkwDbChOd7DLs=;
	b=H5rrXuUGnHkD3+3SNi/lADAehNNspqZ+5nUCzniMOOX0Bi+JZe1vQmdD5p6ex5DsNsBJ
	 VBc8414D5/MVgPBT7dDcJj9avC5DKSWnGYH4PbA8Qvp+sbCT2RpBItp0zsC+9NK0YY4+X
	 +NiVqPgwteYgZ2JGN0pCjjBsM+TO4kr6Ce/w320Js8AH+4V8YV+MxbhK6lnZfwjvHv8e1
	 nE5ftyTbIvZL0NKuTvmT9oDqDrU68ZFJNGR7WmVsNLMeFNBVEa4Jtp47Tb73xMtw47GWu
	 /G/8cJagQ4Qml8HYq/xPBF8QmgJ0FCnEvT5mYumpK/u2iqXUcGH0433cD+7cRNzEftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlSOXrWp;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D57606A6A4
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 22:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D57606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlSOXrWp
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55410acdb0so18774466b.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458744; x=1798063544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OcC27m3L3ArPdTB/XiA6Ram+61bR6nIkwDbChOd7DLs=;
        b=GlSOXrWpml4X+QEgjq6vB1KZMlaGJMhvWLlhB1lRXBcJrCj6AJRda/XJRzcrOT26hW
         0KhOxrCc8ZXNaJNNN0yfwEPPJE8e2oJ9kX7EQQlzvGKUmY6Hl4lrLK9FjNtr/Zkcsq7F
         dZo1eelcP5HCw0FYlDF8r7hVlW9DtSLWJ4+nCoY2VOmHRvkmkmriN2FSaN4qJgaQ3jnG
         IUyEYpLrykMKbiwLgbLHc0zf5Zr/UQko70Fiu7E8gMW5Fi+7spsJkIof/hsVgkag51uP
         iCpG0maKf+V1lCoHBcxcc69pScTZP4k4WYDkjtb/7hgvf+cwcodEf6NxHQ1dxQIwB0Ih
         eCIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458744; x=1798063544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OcC27m3L3ArPdTB/XiA6Ram+61bR6nIkwDbChOd7DLs=;
        b=QeDrB+XMwUqtK4JdZ7c05QJWC3vT+X2U7bBd63zLcKx/Lzyun9/6whvQLW0AtU/sK7
         ZE0mkrL8Cv6cLFdauILAv/hYJFQocjYNStZivp4+wbAUcIaOGvaw+M4hvmsPchjc/dbl
         whUC0auGvzoPpzI+7yOVAvHh2dQNSCDwuGv3fGxn/7oszdkGUr4vYU/C5N1fAtpha9dq
         M95iiEy2qVQBVp82S6LR+05hJ6SHi+4KygfmraIsl+hL/fqTYEnE5JWp5xmV2Kiwo1B5
         903dG4xJBuWxQqzIIgCkyAeUnk4SIBKNtm2tWYr3DHxRsJYumkEK10iSPO+pHLyTrL2c
         5HOg==
X-Forwarded-Encrypted: i=1; AL+hErEUn2ICrfVSDLxI1BLJtdZQlA41FHbSxJ16SnjRMq41IKHtfQPt3BlHNhDk9GEnJ3naqBljuWX3d5wr@vger.kernel.org
X-Gm-Message-State: AB4q+uH/AKFscyhtIiCF3EW2WTW3M1802UjG0nhuPHq/+JYmamlMr8NV
	V+3ilWnszJBfjH1ESWGC5IMaZM7MEhlWvNOSRX5Zzryf94jipJBxVLNL
X-Gm-Gg: AZFdTZeBU1Vf1Bp4oqhv8+ZzHQiTrQXiWxKyTPwrWAPirF96XSZs/7GYaGqOlMYDWQk
	Z+pGxZZqvnYWCHRzzW1s1P1Yc+V+IatwrF+HirUSxVr+ms91Sb0aXr0O2Bi8NYEtr6u+YnzW6gB
	yyfRcueoybXPLQjtgUITVUpSlzBlFRFvX6b2gT4HFB1UGBi/icFIYiq9wNGsckrIhkCsI2oGpFs
	bqynyI9ccTbpiXtsE1hIvIX03Lv3FOcKXXJERRM3hPCsyT/KLupgJTB4gTyA6ZcG4weSXj2Xn/k
	MWALTtCe0qNF+nDoK84Mk8JZPFl01zmGdY/G03VgmKxDJV/Xmsq21Q5O4k2ubjBVHbbMMZ7G7ve
	bc+TQ9tpu2r5n7EnZ993IImQwn2ofktRfrOAtdjBl7pKJ0WZn6jAghmyWn0FfowvuCh31HAaipP
	FGCo8anJv7s0VhRYegYwvt4dAz8VPewJjBghHtQhKVSXSJ8Y0mVYMuKBqpaBpEH3G6uWoWppDoA
	QZdSM6bZGy4K8mvhxmghAQYFEjI06EQL+Cu9TDKR0nPe16J/TOcobQMmBR7jrwxpZE5hVy1o5qj
	3qfhqhkNeL8CzuTXkjir2tsLkDjLqJ7PshwDSbDC9akaFz9VV2/3Fy+Mpi5tvXxCiEw/8w==
X-Received: by 2002:a17:907:f816:b0:c55:4874:e8e8 with SMTP id a640c23a62f3a-c5674ff9799mr245730566b.9.1797458744341;
        Wed, 16 Dec 2026 14:05:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm117723166b.73.2026.12.16.14.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:43 -0800 (PST)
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
Subject: [PATCH net-next v3 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
Date: Wed, 16 Dec 2026 23:05:35 +0100
Message-ID: <20261216220536.320251-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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

The BCM53134 IMP port can run 2500base-x, e.g. to a BCM6755 SoC.
Advertise it for this port and force the 2000M speed bit for
SPEED_2500 like the vendor driver does.

This SPEED_2500 case is not limited to BCM53134. Before, other chips
printed "unknown speed" for it and left the port as it was.
Northstar and Northstar Plus CPU ports are not affected, they are
forced to 2000 before.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 4ba1b0dab1d1..436a7075a68e 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1457,6 +1457,7 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 		reg &= ~speed2000;
 
 	switch (speed) {
+	case SPEED_2500:
 	case 2000:
 		if (is5301x(dev) || is58xx(dev))
 			reg |= speed2000;
@@ -1635,6 +1636,13 @@ static void b53_phylink_get_caps(struct dsa_switch *ds, int port,
 	if (!(is5325(dev) || is5365(dev)))
 		config->mac_capabilities |= MAC_1000;
 
+	/* BCM53134 IMP port: 2500base-x to the SoC */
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

