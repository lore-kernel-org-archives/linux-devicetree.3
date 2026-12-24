Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104352;
	b=bNmrX90vH5LuG+jQnTSnbDeKO90umevX15pBWx49qJ3PLAH3ypo5w3WZ6mUkMDTD9+ok
	 8mWMi7nZox134M5Mi0fXKzpcjCKSxNWkIthCMAs/ZA7j8DoXOAgKBssKI3UdpGUtWqnOf
	 3+gWwzb3GTebvKWFo87IJppb53ECeG931WrPPhpBOuGvmAlHyQmNVR1xuQRATo/yIBATW
	 7UcYdIYXVg45juqqovHZ0oJwgwwHK5MkY2oEtapSszjw8C5aeQTKoauafIWJrKQKHtTAb
	 rEDdXRk/KJOiuqOBWciQtby6UvoVxXBpITwPkeFQY+U7FPfEMpzKgGpjqtXA/eAKpHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
	b=dPyo1dthk7CfCtLsgkaPbS3cqYiG6C/0eNU8ah73p8NbH7OJJmq3+YRbYp/RbC8AFr/Q
	 oWSAn8L/XB3sXcZQtceorKjO+GUK9vAlqTE26i6ebxDiEQq3k0QRWu05ot7dFkp09kC6l
	 xk7qoYg0irogjONeXmEObI5djt31gK3uvfXdEURfoUAzTGHEO41xJplJV056K7GRfRTFv
	 2mk6O+DS1+DsNZipaRXRNyvIZz6DPVM90F86s/sdoDmG57BhBKBm94lpxoN1d4yQcAPUu
	 Ra5YPBQP5yad0Ii8QrENr613yJtqcH2kGjhi2KCVATCMzmvXiJ6EzaAxzlWV3mSxpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m77WxpjO;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430A8606A33F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430A8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m77WxpjO
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9c7878cc4so355861a91.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 01:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104351; x=1798709151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=m77WxpjOWXzCDmav3X7oFa3V9/MVQx8Fdmh+mtdJLnGwHpSYjeBRyAWcZ7I/OnYNp0
         QcGDW60XD4STkVfMFQk+6qqix17r6M2kqYqAYwIzEJEbU68wA0DXx3lDft45TVFm4xT2
         0tNT8ikCdR8/2SEtrC/GuRZqZMIZM9FfxIt4JO9kJoDP0TUZmTmWqFKQ8wfyU2fKNpno
         aeDNLt1Yzmz0GD16isBl7ADE8M4YmixES77s2/f/OPiGmiwTQp475phRmO+TYReq4SV0
         HpRkw7goCdFtIjKJ0k0a/A3pjTji85KLx2zFLqtxrTB9XowSpqNPrFMLYl6a8/wzxXOA
         VSJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104351; x=1798709151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=aoNY5cgtKfkdQs1sgqFGEaC2L7cUPdB5DoaDewCZWIc/URfJSivXkpQo4IRMfGjC86
         hSApVNaQup2sGSKYFOj+MbSj42t8SlI/lJp/AYZ8urXDDYHhBUjUThGF91PXOo8U/YKY
         8EmubP3Sw+wEY7+Z2zu1ciCZ8xcqHs0piUSVkc9+GscMW13GvMJDd77W7pIH3HQDLQyb
         Hk4Wc7y363W+f7X0pOsYv11/vrJQG2N/AHvPf3KIyaSDUigUTF1sJa+4sZjxptxxsUgT
         43URJu1mFpxuyis1NQx79Q3+FdPm+bmaqhWjF5TP63p0VQuZujSnK61tNDM9nE/FJ708
         wLyg==
X-Forwarded-Encrypted: i=1; AL+hErGheVE7Dz5wSahqzjL45QMm7gZEkKJ7BotL1DKCt0WzzkemTO9OrSWkilPAl1qKFzqqaXSz9kMZYxPc@vger.kernel.org
X-Gm-Message-State: AB4q+uE8jwkzLP6GloU6CoFodzHOW47WqCuoFIHr2Gxa97+dTV0NTsFH
	UBP4N+Q9AJgymh9iAe0XtTKu9Gpx7fEnCmnNYtDiQiAgYriwo0oVyySz
X-Gm-Gg: AZFdTZfpKcwwh20x18+cUzDXjoHvuBOZLPYWW6BaBX33ojK8ZpwRmSHjNdp3sQtQCVZ
	gwZ9oLqAXaFBDob9nEHg565ZPAoxSke3R7weSMdISOJBF55TuWzqJmdtinkITHK/2nFNMn0VsXX
	5RrHDeXDTWpkQv3jM5SorrAek/dLzUptTQAMNdqOkg3gzjDsMB4X2bdryu9q9uBIX5VNnntUnTw
	1J+T//D9xZs0M6DouoQdnz2zfqqeKKGLWHhBxlivdz16DwrZyrohjU15lrTFUuBrbzxRc93bsuf
	AhoPn3h9NmOww4YnNFcLjCrTCXHlWuOHT2fR/DCNjk82Mx1ykvhwX8Tbo8XJA3jAkewoCZ3r39m
	szUE1O+5mjyGuO99YZM2fiIrInGAV3GXPmb/EuRc1fhO2whhyUXlPPUnoQRmXsHTaQAsy9MvZc6
	PJcXMyO7MavhMsfjiytCT0dw3p0BHTiit6IeCDGi4AEy6uBGLPNNYZosJ26/2ZscpSEnFxRKDq0
	UkwdBBfyAAaPRqSLmrjiM7X2pLbDnSVD+7k/RPHzU00OAkBHiFny9uNEFVWVzGZ2JgoQbmmVyCp
	+UtScLPr78WMiXpkw/ByfRD79pCGO/gOC4KAl+Wlq79KjLOgun6SCUlj87j53PJWAg++hytyS+6
	cGnlrsnD2Ca0Zqfzs48WvFR+UAOx7fEfq1+GMX8XJKAGXg5b4aI0vtWJZHa/Qu/k=
X-Received: by 2002:a17:90b:5844:b0:3bc:33f:648a with SMTP id 98e67ed59e1d1-3bc033f6891mr3733392a91.1.1798104350180;
        Thu, 24 Dec 2026 01:25:50 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:49 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:06 +0800
Subject: [PATCH v10 01/10] dt-bindings: phy: Add PHY_DIRECTION_TX/RX
 definitions
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dcphy-rx-v1-v10-1-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1350;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=V9Jl4j/8wH/cPL16mM4lDIZcf3D7roBRf/wZlCPTwMk=;
 b=0JIS1q9VYh0jtCxRpzeMREU4pY6s1pA1OdpUWSA95D9ogmVlgfMTXOKg4FgESMCrb9Fg9o4PA
 kgDyDx8SU3tDHpYb7RTaKbOkpZ+pllfQ+on0kaMcYCka3bISAaYozhY
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

A MIPI D-PHY or C-PHY can be a transmitter or a receiver. Some PHY
blocks have one of each and can use them at the same time, so one PHY
node offers two PHYs. The existing cell, PHY_TYPE_DPHY or
PHY_TYPE_CPHY, selects the mode of the whole block, not one of the two
PHYs.

Add PHY_DIRECTION_TX and PHY_DIRECTION_RX for a cell that selects the
transmitter or the receiver. The first user is the Rockchip RK3588 MIPI
DC-PHY, where the transmitter serves a DSI host and the receiver a CSI-2
host.

Suggested-by: Michael Riesch <michael.riesch@collabora.com>
Link: https://lore.kernel.org/r/7425ac83-f6d8-4443-a26e-a47f9306aa24@collabora.com
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
---
 include/dt-bindings/phy/phy.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/phy/phy.h b/include/dt-bindings/phy/phy.h
index 979b5dfd8353..9ead74d9a172 100644
--- a/include/dt-bindings/phy/phy.h
+++ b/include/dt-bindings/phy/phy.h
@@ -29,4 +29,7 @@
 #define PHY_POL_INVERT		1
 #define PHY_POL_AUTO		2
 
+#define PHY_DIRECTION_TX	0
+#define PHY_DIRECTION_RX	1
+
 #endif /* _DT_BINDINGS_PHY */

-- 
2.56.1

