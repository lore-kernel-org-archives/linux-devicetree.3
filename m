Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249242;
	b=nvTlfEmr/uPj9L3LTUHOiga0w5+foo8h56kKbxs593mHAxeDNS+Svw3MhuMckB68Z90e
	 hyc24MrshyiSyyJMhza9jtEo4bz6bpWz2zbJLLGAEb2kbQn4L8Pel5K6PeBPX6ksp4v+p
	 vpiqLu4kEHGJjWSX3ELwOXsl8PBgw3PlmEtAuwj/Tq6JgzfKsLup7qGNjx4xLi1IctaKw
	 CuB84BxUn7/p+0pxBbQhqGkISqvaEbOMiNsHAuNEqogmZh+pe8ePL1C7AtKrBx8GmUdzG
	 p7LJTct7B2JwHBFtc506kqOI/6GWTX2LjZDNGicleFLxQq0JgkhBK/CqQlkjcu4gPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Wjnxh8BT5o2EaVHQKU2z3uuuVkI4LEQKEHI7BxO3tM=;
	b=jLJDUHJamESOh5uokNP43nDYT7na/1hyM/R1k6ln3ghVFMPbBZSHfakZzUzLPzlWeKfc
	 5S1sq+lDCqhExaZPVvXc0pM7lrVDk0mCDc/qXI+cnKJsx3awEZ9N9yIGgRKl97D0vXApv
	 +HilDnmt0uuINLfG+BlBhiQJXO0/GOmEkdAVf34wlE/05wG1xaB3xVQkHQFpzhJCBfipv
	 SwPzBrkCaRIHyNUI6AGkNYg/SUOLZxcLluZybYgzGJKINgb35UgXK43llXHkw02Pos4Al
	 dXnBZ1gSEgRiCI38YxLLVDF2oZdqDNXWW16t/VsSOkCxBnyxB2SOfE6nxTek0vNxpKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3+XlMqp;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6860C606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6860C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3+XlMqp
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso29618245e9.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797249240; x=1797854040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Wjnxh8BT5o2EaVHQKU2z3uuuVkI4LEQKEHI7BxO3tM=;
        b=N3+XlMqp7qmnqWTybUofq3HsBcvoPqIw/prPpyv5nVNsct/8dWcVRbznWU/XuKHK6N
         aK1SYZEhu2amKC3bbHBAi2Y2NwbYoRVYCd1t5+O33zrar2mY6UdoeQXoT0ESCOBlTNhM
         SLozZbhRvofuEvG3KzioXkqtZM6OdtILV1K1fbruCi+shVUbKl/wYkg1RSloaNE2jKZ0
         v4KBU2KaOXMv9iXhV8D17NsocJ1JnsIVAQDENb/pDUtpgTVP8kl1x1lDSrsy/1RBbqkn
         3bwg4VWuNkbCvBGNOU4sW65I5B04D+pvugYyRkxuLKDM6kkSH91W+6HgxlbhaMcNxJCK
         OWPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249240; x=1797854040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Wjnxh8BT5o2EaVHQKU2z3uuuVkI4LEQKEHI7BxO3tM=;
        b=eWRRV97BmCyCl2m65zZedwoqb5s5uJ5IYv4CDEuqOrjxRoshr4nLLmBCa6wZM+JdIP
         gxmixwN8X1UKKTQqagpyJHNJqNoR+BksqN2oJbkdS3t555h6nqYzNwr4w2YER3RORDU/
         lU2bOsVcudzqVohGvEGY34rcBJWOAiBkzEAyH/0r5kzfLSGrw8/EY6O1/UHZMF9dKh6e
         GlleyeMXeJiUcU9/bIdi0ud47VT6pXmvAGnhsky5c/rjwmEk9eDL8pZ7tjhvqgBMaDGD
         qFL85YDrVzJVZgIkwgaqo9jEoZVzpfEm+oNVQLy6/4Rz8lCOEIOQx64E0reEBR0c1q/Z
         1hsw==
X-Forwarded-Encrypted: i=1; AL+hErEPvIE7HJABWruFcw+WUpFHN9xG6p5xrqdId1ESx/I8uREJGhA2efAprxMgm+Izm660/MZjAFpZX//p@vger.kernel.org
X-Gm-Message-State: APuU4Z98VC7OmCaB3LBTno/HOFeWNDxmCaWA3LNzTuAVcWe8dwJjvfDK
	34Yh/Z4q+gs23ovgqfzqiowe7JPxdz1VbmMycbjtVdEcBdwFS7TCJb9g
X-Gm-Gg: AZFdTZcmTEQ1kA3f2aJV7NSZYhwLyfWYzA+xUaFfDfTKhDPQa7nJfKkGYiygY6B+AXq
	2xcjbY9/tzvj9ITjWmT6r969uuTgkyip9ww9Qw2G9qwZBOUgLCQLyI4XhXVVRAZpwWeFEXN5fLU
	ipASLgqxYZJyJfgFEu7EAJtIGJplLS7XMKDfoM4KnRpjt0NQsQmeiwCMoTHn+ogMTz6/aND5uHX
	i+wO/RcxP++uLFaS5Zaz158M7YDCyu41A4vgFdFi3WbrmXjB9NS5Su8k6KIVctkv0D2nG9LX2DY
	gdmXLqanR1sRV7tVS581XxXXrAQYMckiko/lCOwMzasVGWt7ThbXqDBMXp++pgz5wEPoiPZBuRR
	0irFVT4VC3LW/0x77zR43AluoFnnPP/vC9O/vytCpY6D3ROyhI0OnUDMkndHr1DjPOOihC1XBC1
	YOyrTVj+XUIMh9MUSDN4tY58/fBYsUl8dKqEqHTnYu58ZRbPc5q3rcXk47itgD+g4WO8YDXwskj
	3Dj1I2NogeNp/zIWy7YD5IAztFJzqWqT9LREZcvB8pRX7lyRQtFs2EvwXfe6j6C7y1aG0eqzROj
	jCbekJvN9xpjQ6Ws3m05RcPNrCKza6Ip4OJSuEbRsv2K7PETvcB/CnU0
X-Received: by 2002:a05:600c:8589:b0:4bd:812a:57c with SMTP id 5b1f17b1804b1-4bd812a07c4mr50639075e9.12.1797249240440;
        Mon, 14 Dec 2026 03:54:00 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.255.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm273124025e9.1.2026.12.14.03.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:54:00 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Elena Popa <elena.popa@nxp.com>,
	Fabio Estevam <festevam@gmail.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: imx95-navq: use "dma-channel-mask" to reserve channels
Date: Mon, 14 Dec 2026 13:52:31 +0200
Message-ID: <20261214115231.1039-1-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Use "dma-channel-mask" instead of "dma-channels" to reserve channels.
The index of the error interrupt is equal to the value of "dma-channels".

In particular, for MR-NAVQ95, what would happen is SPI 143 (index 30)
would be used as the error interrupt even though no error interrupt is
specified!

Fixes: 3893cb7b4674 ("arm64: dts: freescale: add MR-NAVQ95 basic board support")
Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx95-navq.dts | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-navq.dts b/arch/arm64/boot/dts/freescale/imx95-navq.dts
index b668c752905b..bab62e5dfcfd 100644
--- a/arch/arm64/boot/dts/freescale/imx95-navq.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-navq.dts
@@ -50,8 +50,11 @@ &edma1 {
 };
 
 &edma2 {
-	/* channels 30-63 owned by M7 */
-	dma-channels = <30>;
+	/*
+	 * channels 0-1 reserved for V2X fast hash
+	 * channels 30-63 reserved for M7
+	 */
+	dma-channel-mask = <0xc0000003>, <0xffffffff>;
 };
 
 &enetc_port0 {
-- 
2.43.0

