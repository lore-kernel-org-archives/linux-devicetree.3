Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354367;
	b=Da/sodNVTwa2xDK0I7X22wCUhkrBLGfc8VnAvVfvGk2cqqNQwC7I8r5gmpuUz8k2VzRi
	 o32uky2s3qtXWgobY4uLyHUP/w5FPcPOC7a1MBp1zwXPeLNAjK/WBCivlrNAvDSxsbjqg
	 uK5SegZCMwLeaS89E6k0Jb17XGGXeqDIbo7qImblyGfue5uhBsJ/99+L+AeeseVCLVol3
	 wlzfNlc3y3mfQKC9+HiX8pRTmGZJjW3Ipm1cTPCFi7thU89glr6AkwfVUBCtbu8NAlK47
	 VJV+Zv5hb+koj+YYXw1b86UsMAk0DPk8N5SXzKKxnBFs8ilxO5oPrJAiH3vLpiDDe4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
	b=UIXjfjpiUx/xE/PwQsJuETBZDBIzCoL7UxIT0KEM90kCDcfZ+fQt4lnZkKvy1dTTuH/l
	 ZgYh6RNAWt85wrDUBMXL7FC0a1zemRiFAcN5APSn6UH6eGQtrQr6IXPEH05KdfgtIV3Id
	 0Kb2A+6++JE+HzkfDiLmLPnyadbZ0uyMpZFv4AJ0MvyFMbmiBm1e93l4IpSiFsX6QcM/4
	 DgHliSCUznDkEcJYcNtNbnHmXzixmfj29E7UQ6kc7T5V1ebZZc0irGT7LxlFcPOzNRa19
	 l+9QBxS4OdVT0fFKSH1RfIsVRZwFDtymXQLshPzhYeOPoYp/H+TBuz+7ZgcmvG78x1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OW3DqGFu;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6F1606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 03:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6F1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OW3DqGFu
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8ddf2867f40so28263b3a.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 19:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354367; x=1796959167; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
        b=OW3DqGFu0pRtFWtyK1uWtmtWOtMSZJ+wNIN+pddgObRcPN6DJDXXtYqv9P5dpzpsVD
         wrLRf2/qOH/ZdzmxvhWPgYvrk3NoJ2syqEByPvT9YliDDDilHVaJcS6Ng1vy6nJiJ+6C
         T0OHSvvxA+lHbiGjNmN/Zm79rpNIUqYtwbhTJhX3YC2c9DLO/Qp8db4zAzDgeipMVslm
         MWTg1rI8k2j47kHfNX5AvSfT3rUl6YDgOSRN7itD+Hew22JI81IaXXHj+BNQgnQ15s3N
         Bz1/nMQIy0Vdex/T09rQgAEACF0wzwmcmlE+F6gCWtujGytVdXngT5ihMo5R1qTfrOdV
         5q/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354367; x=1796959167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
        b=rL0VWnPrYiTuZXIoly6jacPuEfBmg1zrkWcNQ+gfpO8fbfHWJQOZ8s9osa6DaFGV5R
         2yNHVsc0khjKqesv8JOPZImRyXWq7VW/I0XHwPayyU033TYXCJsJIvGs+gCV2KBCb7HB
         vMFRlItW2cekc4lHURmU692PzET9FgFod7zkmXUIoitlzUg/VtpS6LgmdcxR/mvX3BnI
         3qJucSc3ieh6qWHeuvnI17YxLZWVgyKMgpoXWgW88qHFoAw9FTjQMcjYFTx0+7YxuuPX
         kR9yr3Hl7VG6Rrq8cdES9pqbxY/AKbbAUCU8bnX5WuWtzorKBx5SH2mG6Nzs4ex0xJXd
         uHGA==
X-Forwarded-Encrypted: i=1; AL+hErGCH6JEPhQI6quMR6ITnAalZGQZxMvLycOfWPTMCYpDm11Q65FfaKkFsou9XuMv3TZ6Jy5bSjQWjyUx@vger.kernel.org
X-Gm-Message-State: APuU4Z+m8H+8B/3Xy8RzD3ChUR/+/NP2QhLmUFUTxg89oIs0xVqKhfMC
	WWy7lzY0q14cQLooUFg0XV1w0bYRmNUH8s3DUBwr3fVQWww7xE6AeGIo
X-Gm-Gg: AZFdTZen7M8PpT6gwqIqPz9UKQhSUX/x/ssr7blBt1UFVROxGNThuWcN3RYxgqV3MNq
	YSWt+CShkRrW1CrWUL8hIrq8VpbGl5t1pHCyHdwAqJJsjgKxKRgs44AEPXpYkBFHCL/aHpUtr1x
	Ejfu4dYD8i3MRKrrKNnGobbTigUvyOTLZbcVTo14bt0jOfwRaL8Rcp8B3mXhx1zXXv6JbTqgCqC
	nt4OBGssFrJsFv8+i/AdaUKxnuU249SzvvV1Nv9scu8P74c1s5plwyS8JT1+4Z3QUaNopV4zkeK
	bS5P5ZvoVHih8tUgZ88ItfxdhbCTirj7d/GjRUE2S/7ux3mLLVavmXzspVU/yfR/N78Ifi+tKeK
	Tk9Fw3vMKf3m44z5AYBMB7bY0RR8Q0USRzJNfCiLmkIcHh6Q4oLA0Awl/YA9zJUU/aN6ltroRxk
	bdrU+WhDPr78htohV47iJWBGC7wDX99GuaZO+lJWIbgC4kDMBGNWHAVVtXx9D8qCGH4lan291Px
	eFl6TRdNmExpT32gGU8tQeH/hbP3UsUDEcI46l0cMc54ODUp24llOzce+oq1QQhd/Gm+xoCwsm9
	rMC+Q+loi9txK0qRZkjsqQ1uepeQNqJJYwD3CHC2EG5rr0t1X4mn67ume0vbUu33QFGkHG/y+xU
	rRA8TvSnRxcisMVctUDXI
X-Received: by 2002:a17:903:388e:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f1ba0ee4e8mr10263665ad.3.1796354366252;
        Thu, 03 Dec 2026 19:19:26 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:25 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:56 +0800
Subject: [PATCH v9 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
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
Message-Id: <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>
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
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2028;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=EoR4W8V4/5mNIEtrKUNQbS1HekuiTOQnEYbc1lb5h7o=;
 b=10KX4h1/iCxB8+nFSknenrAUFDMm68RVHv5OOX7PxRSzrKEFv73DnaVcg6Rviwas5pK08dMEb
 9SdpayS4HIAAwxg+REPt1J3R5ZuCE12CiUtuUfbN86kFPoxkCfZqqGj
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

Since the reset controls obtained in the DC-PHY driver are exclusively
used by the DC-PHY, use exclusive reset control request API calls.

No functional change intended.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Jason Yang <jason98166@gmail.com>
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index d6acc3e2d448..4685a9dead6d 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1596,22 +1596,22 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	if (IS_ERR(samsung->pclk))
 		return dev_err_probe(dev, PTR_ERR(samsung->pclk), "Failed to get pclk\n");
 
-	samsung->m_phy_rst = devm_reset_control_get(dev, "m_phy");
+	samsung->m_phy_rst = devm_reset_control_get_exclusive(dev, "m_phy");
 	if (IS_ERR(samsung->m_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->m_phy_rst),
 				     "Failed to get system m_phy_rst control\n");
 
-	samsung->s_phy_rst = devm_reset_control_get(dev, "s_phy");
+	samsung->s_phy_rst = devm_reset_control_get_exclusive(dev, "s_phy");
 	if (IS_ERR(samsung->s_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->s_phy_rst),
 				     "Failed to get system s_phy_rst control\n");
 
-	samsung->apb_rst = devm_reset_control_get(dev, "apb");
+	samsung->apb_rst = devm_reset_control_get_exclusive(dev, "apb");
 	if (IS_ERR(samsung->apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->apb_rst),
 				     "Failed to get system apb_rst control\n");
 
-	samsung->grf_apb_rst = devm_reset_control_get(dev, "grf");
+	samsung->grf_apb_rst = devm_reset_control_get_exclusive(dev, "grf");
 	if (IS_ERR(samsung->grf_apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");

-- 
2.43.0

