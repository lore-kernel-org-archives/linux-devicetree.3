Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104359;
	b=ioG1ZJ55FM3G8X+HnD5qiAkH4t2qm945BhDRwgodK0SNPAEdbAu6ufpQaA1G3lSf/Osu
	 HvVHhvinUx31B7Ep8WsgqRmdj6kpe5TrFXdmZbCt+tfFcmZfJ1zCJnmbpJkoBCbjHFikT
	 TSFKoopGO3xVWfgkP3RJpY845W1Sht+MJqtUHwkyO1/WrMCG6cDsXi7cZCysaYU8unHCW
	 6cW/S3QdA/82uovHEoD/egCCXXofd0iZp5VzsT7qh4+eicSG3B/KCvG2ui3zLeWRP5nz2
	 zo6gCZluvwtldkB91QXCJxkySccFPLtjQhOh6uDMl0dyVo0228nQKOIgvHF0qt+Mfvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
	b=5MujBhDJy0UL+4iLUAwqq5VqT/HFdOGsDZ071WJIiKkfjRWISebTl+jlOvYqUzyt40Bw
	 ZvFDdHrs0Rrimorxi5wSUn8ng6ISpGAYJDi40skF3UdCmx81Nj/FNwCTYKqTsjggkjIc4
	 CGunexeMNFATrOe0hDB5zNIQa5CV7ZIU191/jn0ftzrwzemiOUVE6QH1IB8KOySO48Ly1
	 ksq3tGq01LgBgOhMvQ2seQxoZx57LMFflolYEEC3Dl6trW7YpW54ZFNyVzyQdWbjMO0Va
	 jD1j4rwOEFP5nvfIjPC9tFdiHRhomMXudPfcEg/9lXifCZ8UwpHoMBs5GqJ6O3L6qdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaCPga0S;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8184F606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8184F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaCPga0S
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bba839b6caso367414a91.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 01:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104359; x=1798709159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=NaCPga0SW6iDeKb/YEafDDmaHlu93sTb17yIb3jlMDdAg6fH514iiFFw2AOVsANM6b
         LNP1H0CNbVzKF92WZw0J8OW/mF4bjdLO5zL45zH4FH2afkw3PUeOGui8TwT20vbfoCF4
         zcoQvWFkTHL6tY86DhVk2bS+Gp04LF3C9swJeSyxipPIS+3RobzryF6wNEE7DVOHJM9B
         y4eR+HCigcYApBFBUHxKPzJpz1fQWrsvKfYnIKZVrmqrjHjYQ0ET0QnWKzfLfie2OPPJ
         D84nA0ZFnuhRfkm4VeSFohpIscqyWBsF8Un8aEMXYWEcDUACbfxBE0cOGYYsZVVCZ5Gx
         7LEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104359; x=1798709159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=X4YUfTzt57LCJu9L9YOq4aJn0Hckx7ya3B6lVBmPnxqFgnp8hM1u2kkzbFmrr/pP1G
         4n68QQXA7jpZEJ9tV1dNrYZ/UxWPctXHCfNXb5XNrJSAGunR4Zn5cqoJHWamso0b6VPn
         jcxA/qpKok3GXSOFA7+fJNFncoMeFB83QDJn9jn0BYb2qi2fwjULdtjbN7B4abP3o6so
         RU8ZkW2PD3iIpkBThSA0gZIZ1pkVH+QW9JExxJS6E5PzMdzMDLb3FmlUj2P73kSJIvZO
         iiUllxP1pRKHhnAyqOErc9BRpT/ivmYSt7XLwGAAG1gJxJHyfHZQfuLl2xi7aF2vNwL6
         FeUQ==
X-Forwarded-Encrypted: i=1; AL+hErGC5ueoLukOQYR5nLwkE7qlBq1mAHgZKF1KfUS6l/zZRvv58XipuJaDK/CmL1Kdb5VXzENkSLSi5LO7@vger.kernel.org
X-Gm-Message-State: AB4q+uHV+xUqyNwvXDQr7pE7/bdm+gR7RKh5qYDbk1l1+WW0EdNnRbmO
	GXGfEsAyjhRR5VPiXM2wJJQWudrbo4aSnQqnEq7cCSPf+wuuAYBLAqOX
X-Gm-Gg: AZFdTZfFzkGYhYQnzVQ2qs7vb6NFK3DvVUc2ExjYK593XRcXZSvMfZcsUMo/UDAVJIH
	mSANG7Q2beUSbLJS2KEaAdDsKpcCE4X7E6oz6fyp96tVuAVunsJW1m6RvRmM1cG/uLmXNtGNQX5
	niEl5HnTiLHKvioNT4j8KHsCNbgPtAZPFyGcacDMYndw54NDajExmS50Hl2LvbocD+UlrYEa/2U
	7AgIpMuEfEzw7xf0qkUdaR9uTUzhOxOybk1Kwyxnh9vDXB0VDs4kc3b2eEZaEHvnWZ8bic0c3Wr
	oXcXykk9qvpUYZkxH8+zfLpyZ1FiJ23PrLYBVWmlkSkxfSxCLrxTH6bOWOPF+zrNNzKB+BjRj4e
	1e85BQ7bQA7Jq678D7L+vvVukJXdP5q9HOdgSfoPLSyojEb8XGOEiX4mbhkYgL+clMxdN1AccCx
	WNNg/WcGREyKRVCzBlAciK1GO59P2fXYpIVg5185WWVN4rOcwmtdyRkYKm7uXLw4CRwU6MxC61n
	SQi9+NO8hDxm6oHI57bDtsdTQAybADu6Ki3hWvG+coA6pZ/GcvkFe5Uq+t8ACRWN3ofKPQjz7Xu
	k3G181bfxu+cCQKVpKbb7Cqvg9BWWnRSbaudh4PP37CcYbQ7Yzsbf/tF2vbFQ1Q3m4EyIE5u3RG
	GV22w1FD+2WaV/1e8ZkM3/6QpIONUEcDDxV2YHlde93KQ1FL0Uhh9/KEmuZRpSAY=
X-Received: by 2002:a17:90b:3f87:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3bbbaec49d7mr12581661a91.1.1798104358279;
        Thu, 24 Dec 2026 01:25:58 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:57 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:08 +0800
Subject: [PATCH v10 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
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
Message-Id: <20261224-dcphy-rx-v1-v10-3-cbec238464e8@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1805;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=pakcFtBtt+O8jU7ziEaV42XDA8xQmwA1YpWxMz5BpEU=;
 b=6vgnEAOFtJie4hJKxp1d8x3Q5bjWhg7h4iV017fwlmH3LevC005qLwXwu/thIgnOV04JcJOQ3
 nFR8JuSg+npBFQ9FwmsIHqE+1U7zwDW5eSQFaOSXzc6RbM3WbXUaiI6
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

samsung_mipi_dphy_power_on() returns on a PLL lock timeout with PLL_EN
set and m_phy_rst still asserted, and the PHY core does not call
power_off after a failed power_on.

Today the APB reset at the start of the next power_on cleans this up.

A later change moves that reset to runtime resume, so the leftover
PLL_EN would stay set, and regmap_update_bits() would not even write
it again.

Unwind the power-on before returning the error.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-174059@kernel.org/
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7382043e1f31..ce1bc62497c5 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1343,8 +1343,11 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
 	ret = samsung_mipi_dcphy_pll_enable(samsung);
-	if (ret < 0)
+	if (ret < 0) {
+		samsung_mipi_dcphy_pll_disable(samsung);
+		reset_control_deassert(samsung->m_phy_rst);
 		return ret;
+	}
 
 	samsung_mipi_dphy_lane_enable(samsung);
 

-- 
2.56.1

