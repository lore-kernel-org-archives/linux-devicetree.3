Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354347;
	b=GX96QGhLw+R9n7/GWebN2la9j6uu061WZxMMtUfbfSHhi9Qyp0Fk0Fpts5QFWdlm24j7
	 GPDytZzf6lo3RroxxDinYpN8+CDRFwaEpqjlVnz2AMemyxYz/mwxeevNS31ZUvv0frHLl
	 szFoIzNRH0jwt0q4JOXDvAMrE7QnBj2RwAK7V2TJAJpaV/MyzpfW74hP8lEoIpeYWykcM
	 LmNUBd9OvKf7N0Dwhg/gT0/3FhtvjKueqBdu+If0dpw3siWK1fpX2zQol4m3gOB3HW/dF
	 pvsIQLjO8Vmyj2XApw5DtNLfXAeWtWdt9C4FpluWJSS3OjHqXmSqsNo7CrZMsCEsxQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
	b=GHrBEMP2cy7NKfNmGAA2j30Iiz81aLoGG6zAMiuuUr5MCoqapUAGLq0pwZvRZEgp+0XD
	 mXbvKLYwwBmPf+zWCR7veqzj/No1JD+TnLpy9sTvR38IYyMuovxk2DtwYu0tWVXvtbEc8
	 0DCeoOj+wMPluOFQFir00n7CIxCUEO1bv67RuZV4Ygmz71ea41tc2692735cuzlDmtTbG
	 XBMh0nQF8EGbzb9ghzuBmHEqzt1tG26sHIosCTyvXIvg01chnBC0xb1QvC+3VPgcu489i
	 USKTD8sqwURpnlESrhuSHr7l1IxrozUvXnzpjbaaSBjLI5y4vpm/u31YmleeJaHFRHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNR7x05y;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8D1606A334
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 03:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8D1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNR7x05y
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdec1c95fa2so60002a12.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 19:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354346; x=1796959146; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
        b=DNR7x05yC6pOARtUkrnewRKXyMgF1WILIexM6OPOlPXB2r02/tnnYRNO0c2hF3M00C
         Ev7rgH0O2zs0K6mFxhYuun98pJpM+1iF6xtP3nnanOtou5A5MgXXDsDV/ERaefIRI+6l
         rjTacJ3DdVrcDQux/W/vZbqU4ptHx9jSsBe0bndO55wU/05uzgRCbVYGQhtu6OnvKyzP
         i0Ydui6938Nv9AuaF2WXsAREp1yXa9AQM3d1jriwS/qum4NcQImqFWqaA0VuCtoGwHzK
         BnPuLZGhlwE9TeVXtb71nNmqbsALnx9FId726dxpyARXCN+3x7E+ug62IU+q3NUTYq2+
         molg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354346; x=1796959146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
        b=0Y5Oj/Vd+GPhDOwOUPgGMiDRBxtGIp0nsr+Cj9ZGxzBoILPZyJxayUKbV3ezXxh3Fz
         y+csTzM9WwGrM7v66O0sa8afLTTu10raVkVvM/CVIPH1HBp3va7oHzVCTeeqQC44yioQ
         4KdR1GuAZ/py1PoT0xY5KbSw32+IFW+/jiHZ+fgaZJeCCqvnysirwGPdc+sqj0sZ5Low
         BHSjiARRWX52VKIi4hMRESJThYoThLXln0UKht+v6PbDAhYJ3mhneotnbBhUfNchqMIr
         xJF7gP6VxCbBHYFXznisiUI5NwW1D/EeWKcfzsP1SFmR6v0hd+AOsE2IgnY1o2sEyhxC
         DdHg==
X-Forwarded-Encrypted: i=1; AL+hErGjMeRjU/K5ZiPqmP1IBxLNmduiNkcJL/B87mrZw9eWnGrqBxHjCd7XZOouO/flFwLjfwP17i2sJXJb@vger.kernel.org
X-Gm-Message-State: APuU4Z+zMBYtmNrPPRqPprpU+gxj2b8UnE7qHwBS0O1GWXPtg/QU5O+h
	5msY1Q4mWp+6sf6wK0BnR7BdIlI0QFWKwBuf74lCRCP9yYhF2vqwhuWb
X-Gm-Gg: AZFdTZd36hIPGd4HIkxBqxt7aUD2QOgO5LWvCDL+HZgTnCksEFT1hIm5FzKTyBfSZri
	cfkRznDsnrETeuCtjfYiAYbvqQDA/hvXqm+ll4RNowWEGUsPuh7MFzA+kVl+ab0a5121viuw1ZK
	VQ/y27+z01Jxn9iARVZlCZBxJ4Xbo0Aq/PnkTJ3yaA1EbbYgODmtL4R10rqVvdxeglmI+93hwDU
	KpXoHUOJejZYaDZd0Ljkjq7/rmPhJREWadvLRLRpdlpAjLNVe0KZOtwCpVlDRjUrsEdmROYbEft
	cMJmg+pe49e0WePpXsKHJ/7zw3hgiHN4ByX5WZaIdA9eomCzNWf0/9Gdpxv+vIisBnsnoFpCqLf
	0nPGtgWdHwS0Jl+Lw2xkYiYP2mSRxcBS6g2kYePRvbIgV2bKAl9vrtmnhYCpd9nw1qHbyqBBYq2
	jnzzYMI+x7JSvY1oTaiZ/CWqU8xXBkb/Me99VxJ3b7ud/9kpRKyKpqyLC/oIymwJTA2QpX2zDWw
	TgLHyi0VMI5Zskz8Sj/OwtDMqGMouaYtz2VTAgHPI4yz9sfS2CoEJvlsI5opnyIbcekwoee1tq8
	KxsGPyns8tuUstHVchGC08y4CqHxh/ALLcpArxv+l+SfzDM0EPH3Yjx3IX9UTbt1dnzfZJ6svfR
	iPOM+kWkz1nJRCyRLLibT
X-Received: by 2002:a17:902:e5c2:b0:2ef:eadc:5c98 with SMTP id d9443c01a7336-2f1b9d16373mr10236065ad.0.1796354346016;
        Thu, 03 Dec 2026 19:19:06 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:05 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:51 +0800
Subject: [PATCH v9 01/10] dt-bindings: phy: Add PHY_DIRECTION_TX/RX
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
Message-Id: <20261204-dcphy-rx-v1-v9-1-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=1350;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=aNt6jFbb1EluDVRLQW8cmmY5lEvfVnKHFjZpwctNRG4=;
 b=p03oA5/Yq0AH63pOd9TSos5m2zo7F0ff3XYIPN6Hn5s48cHN/Ulb55a+kJMNjvNPMV11RMRIh
 wBWIHMQqTLEBwXMAonqLudcP4Dz6PpJX9cplf7gwYNUoBdbqrBp9aw0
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
2.43.0

