Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902002;
	b=Yl9kifxIs08URnD2g3zYyRLfVscMtEjxosHGPxd9b5c/M70T0I7XZONmDawcNk1WJmps
	 dcbtCi6Sg2vHL9q+SvhHPMPgMnCwc4dSbIBmJpc0N0XHnpnF+dctklMlwOt8QV/eKkDFx
	 0dHoZhFLnM8N19lGO4byLsApcbc8eF9UNpZexoNpqiPbiFsWpGaapTIDXa9fuOWWnfAXe
	 5tFSaSsF/+0Lt5RkDtUxLTm/aSxYizgWZWpjbdur+sERUxJjJEx98XrwOk57g8TfDS16X
	 Kz6W6bxw/phh3faKkWeixu7T9+IpKZGeGOYCYJLQlznXJ8aDID4dRtNg1zjKsZSQgyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
	b=mOWvBbQeU7O9Mhg745z5zfYz/e9Xzq2MD0tGfBBPNT+Wd4ZuDHnJSNZ4HQN71k4/SkNN
	 Y2FmMiiWUbIXLZ0/6JscqxFtRDQGRSupkToPrrohAvTaolBRLyxUUPD4tYgcKvfGuT9Fu
	 JpOaYTtH+CshirmfUNqA0u3+NFJQESTKWCoFxHz4hd1W60MDSwzj30rG9kTN8DXE7RJJ+
	 D9C1p+p9UjaUZSUVfaun+JuN5Oteq+wep17Kopvqfk7+K5385hGMCVtHdNm/UAul+ntRk
	 8NByzgdir8jAkPJWLRR3O9FriemvCLXm/A78/FEfAOa9djJinEqnZNiixgyzYBT/wZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=my6l1pQi;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2C6606A68F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2C6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=my6l1pQi
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so850892eec.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902000; x=1797506800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=my6l1pQi6kkJpz6F74HN30J1DMpTR4RDi9Zy+7Oekxe6NhOuPtkxIX3RyGOzNAR7pH
         UEinKkt51EtlrlwONUK9Chd+sd4b/mtoptQaW/sV9XOQORpx98YXXYpgLQqoCEPsqDpZ
         edt4JgR020YJDcL+UCRiFuVBI2h0FB6JyilWjalyjbZc1LcplKiCJIboa/vZxs3ig7b5
         vRcHQuMzQ7NxWt8rSGghgDNzl1bQEg4zFXCZ1WG9/pVPOEYvPO+PEttIxzUJQWHoiqIt
         owcnCiD3rs51g1Mkvp+Z+owDGUJ7p4z4/KOQEFW0Bup1X989pWwAPBhrFFWmsMT2Jx4v
         J7dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902000; x=1797506800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=x29Bpj0J4Jjf0/yAPkRNbjt+okQcIOIF45nGuRbath3zLdQoGkHP7PcVJM+n0tEEPB
         Iap08eV2lkZWB2qrMWi8q1Do9X2OvaL5L0HwwCYvqfR6OQjWsG7Atu0wcqjtoYmVKrip
         lFYr5LXi1wxbtGVlY39opB742h1KB2/iYwvPccMxgeBLjSFetPCw7JXiz31Sq35nFwsa
         C7dcSv3PDzwqb7cXS8DX7Ef4/Vcik8iy+nAdx9dYLsvBbpl/rfNOmGyH4v2NyeC2rj+z
         A2JaNSR+tdX3tjU3ZJ2Pwkc/gnQYdWGJhvaJJCqJ0H68O6ZF/jmhSqFywKSAQSPw0tad
         tYqg==
X-Forwarded-Encrypted: i=1; AL+hErFy69tqQyQpP7DyHzpHbEe/oDL+sAep8k7H48AgyfJKk3ssdr9ZWE1uCwL6BHBx/uFyHDsFtOy9fnV+@vger.kernel.org
X-Gm-Message-State: AB4q+uGnYPsjftJknbxS4paFf22uDrZnmqsW/WtgGhCG4r2f7P1iIrsX
	fWhn/RLRCM5LSOd8w61P235gPOsThGs36iEgEPuVG14jqgOGRHQEEBWs
X-Gm-Gg: AZFdTZdRRTyoQjwWpxvBMb936ZFXAalmbbbQuo9YrRkylhjD8SUWx7dU8BIJuWaYoRw
	gUychXRd99fq7HJtsyzYEiCa9rubFcF1/hewzfGGXnoNKiSs4s4FUjhLojPFcj7XmnYOc3AJkGp
	vfT3LM5OzjQU+DHw0iP0oU1aa6sEy9iuvKiPOh/NEqNYmIw3MC5bjDQh50ztwa2GBqYjIkvfoOl
	aJKQ4BsoJC4JXTcSdfQz37hMgr+QZv0/1bXuoghHzJp0zvyKm1SA9pVyos0tog6WcvWEPxsdre3
	pTNog62HXbX3ltgSaBCjheVrl4NkL9+bkMhUERtdGeSUJvkIX+B7DdOBKc6OEUM4JPVuY+JPhm7
	4ooWVHqr1ToMa6B4xaniWe1yDwtREDCQ5Yo2G+ePbUe6ioDwE4fVW5/qcVO3tqmv6C1xufN7rDH
	ROMjCku5QV3f3Z8nqd+lS3BDJEAiRS04XO7bJNc4yWcIQvTGh7jvNieI0J6M6DCUgFymYClig6B
	7Gsh+yaEm3xlAGf8h9yyLqHqni5ErsZK+pHdyPP/2OlFDdUbbmL4clVvg8dB119jJ7ALCJ6EiB8
	IBZuCMUtS3ZBZu8nAylgKVj+KeQ3QRCjZLdM8fLClCR4Nm8ljGgSXjmt71hxI8kcrIDfwBM1fYa
	BK5iQkuTO203tt+Odxty+wccekXl88i1/NGo7sPSKBx+G9c8J1zPqOSjepyh0/19Dqfek7Q==
X-Received: by 2002:a05:7301:5510:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-389bc362599mr4911165eec.6.1796901999933;
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Thu, 10 Dec 2026 08:25:57 -0300
Message-ID: <20261210112557.36960-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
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

On the A733 the PHY0 control registers (ISCR, PHYCTL and OTGCTL) sit
behind the OTG bus gate. On the D1 and the A523 the MUSB controller
holds that gate, but a host-only USB0 port has no MUSB, so nothing
would open it.

Take the required "bus" clock as PHY0's extra clock for the A733. Init
enables it before the first PHY0 register access, and exit disables it
once phy_exit() has finished its own register writes. That doesn't
cover other code that touches PHY0 after phy_exit(), such as the detect
work, which is a separate issue. PHY1 never uses phy_ctrl and doesn't
take the clock. The other SoCs are not changed.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index c918085a9281..cc3c9732e36d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -106,6 +106,7 @@ struct sun4i_usb_phy_cfg {
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
 	bool siddq_before_reset;
+	bool needs_otg_bus_clk;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -843,6 +844,15 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 				dev_err(dev, "failed to get clock %s\n", name);
 				return PTR_ERR(phy->clk2);
 			}
+		} else if (i == 0 && data->cfg->needs_otg_bus_clk) {
+			/*
+			 * The PHY0 control registers are behind the OTG bus
+			 * gate: hold it as PHY0's extra clock, from init to exit.
+			 */
+			phy->clk2 = devm_clk_get(dev, "bus");
+			if (IS_ERR(phy->clk2))
+				return dev_err_probe(dev, PTR_ERR(phy->clk2),
+						     "failed to get clock bus\n");
 		} else {
 			snprintf(name, sizeof(name), "pmu%d_clk", i);
 			phy->clk2 = devm_clk_get_optional(dev, name);
@@ -1035,6 +1045,7 @@ static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
 	.phy0_dual_route = true,
 	.siddq_in_base = true,
 	.siddq_before_reset = true,
+	.needs_otg_bus_clk = true,
 };
 
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
-- 
2.43.0

