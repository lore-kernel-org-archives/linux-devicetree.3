Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812885;
	b=LVidzzH/njKYto6HR+6hshGqA8bFNSRcsWB/S0pAePwQ8hd8jXxYMlxZ8ixRNm1HBImQ
	 +9DqDb4DQDeJNngy1FB7PS0qGUEl4nBvCT67TANHGwMtgZyaOwMUEiU9CxckpwXcZVXxr
	 NhhcrMtmXTyqtuJ9o2gXTH1OK+Xjru8d41vVbGARnflhyXYOQvh4m+aBX/pqYEvy5dyci
	 VHGdkpICeuy8xY2DuKDw+r2YuegiYx1Jq0f2LztxbABNsKPGi/XFm3HlZGr/DFhcQ5+eB
	 GTqR93C6pmH9BOmumJYxCT5vF7ZqBw/E3dkTa3/NOSW3JO4fo3Edl+aHGoxYBTdpSLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
	b=YmO/9dx/pfezU5yURcdwTaxgUtIBMvR9f6KhG65HQmFwPEjqhKDps88xSPuGqMmwSi17
	 Lu5naEkRwKHpL+Z1NeKftQqVZSQyJfT5wutB0mwru0b5geg2bp8YH0dqMMSBUFli9Fqku
	 1Rz3Rxcs74dLvV1n5UbgjzfZYWzh4vruySk3hAeIZ2jgUoHwhFrLbL+m3n22y+1DZoZ63
	 6FfGj6KZTG4j6viS5Sd3wj8B+IqdiDz/6TDgFt506p1trCPmxiyzFrr6X8cVqS5fLgDnp
	 644UhOq6OzsDJ90usiibCnSyThQXU+GyfuDv28EF8hIbbzfiHjrWaoSC65WiTw1tpkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxzoqFiO;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1B3606A339
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1B3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxzoqFiO
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so632660c88.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812883; x=1797417683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=RxzoqFiOKR346c73KhNDVQJlsfloHrHxoPrwUQXXgezYZKXLiD4zHLqQua84BbCXdf
         WxTZjxDNfzXdOh1qI/MH5uRflyAp6RnrJmnK1BKNmeVi1yqPy3PI3LshhoDfnM+Nk9mH
         NZKzUFbxXl2rfgx+GihTR4AyCJfSSouZnZM+Gkt/tFirCIsqgfbJBTpQwvH1XcJYCHv4
         WoSlJwWFqB6mbM3OtB0KNwTEuus7jfx5KrYU9NENj86qcM5jqLEOtxzZciolSmDPWsQ5
         I3eq9jhTCLoTjYslW11Q+GVEaB4ulOc6FBt59X8dKL3Ky5p52qhFt8CCVE3Jf8vg/Kt3
         x7hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812883; x=1797417683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=k16RteXOA4DZR912Jx4f/eK9t+Pzl4aowXHapH6tiRe8lDaniT0vxbhIhaK3XHGJ1o
         xYqKPQTIjo+OAOYXEQKWgk0qW3wjTV8ExvczXiOUeFq1rTZX0tjuvyfP2iKbrfTQ+GFV
         UAyejBkcmnozM9jvQt/H8Y6XgT26WwaL65yFoCosi0HKP41e9L+zkN38o/eWeyv6hdmh
         yIdgMNUUT4Vx74obsABkGK06iAM+DvwmxYD3PTm0PILAxtXsONe3aVCDIVo98qskxK1o
         bQ6+lkxVYeS939j8bp/hukz3AcqKraKVQGmy7PzZ4mrp2gtlBEmUiVI8KQlLx0zNGOXD
         AxRg==
X-Forwarded-Encrypted: i=1; AL+hErFf6hzNvXRUioBi8ljFwzETeMKFS2G8O5hxeXWcwk0i4Yc0sYZACNys+8Dk/QqJvk8Cc+yEms7kp8sp@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lwws88looiuzrjjSNoL5ZpPtWw17JIbN4IOxv8+A1kpRpypox
	qJr061YR9av6cFXIHiQuJgLST5EvXFrTSe135F9AkS2kq9yKeyugxJRB
X-Gm-Gg: AZFdTZcp+ZWd9VdFgnVLaBvgljMlWWKHEtFUGZVHp1xEfJps3hECS4qEQ72/Ik67Ork
	xKSDU+IFOGK1+kpVzqXdcyOjPNysR3wxZ3kYcX2C6+BiEerE0jTR/fYa+Fl7Z5WTlccWdIVmPkm
	T26ZIAY14Ph3PGxpZXTvLZX6V2bmp8dzDA78oE7TOV//eQ13iNcU/U1anDAN/kWIV/XMNPQl5jA
	LrBmudPNIN8V2iQdZeT5BjIcCgdop5ctm3pm7PK00+zo7/+TwMMaCtF2r4rcCF00F2Fqfr42YJr
	me96rb6UJPxEUdVrC/SeykP7/dNKdOh8f1zRrjtG/Uklgcmpt3Q9h58GIXKbmjrxs9fP8xKCGtb
	thdHlILQh9K0s4XRLCS13DoAmB+aw0Vby3be6EbELqZuYse3s7momSNdEysBGuc6tYVD8TSVeZ2
	7MdNnenjEMTm8DQ+zBIKYBON2C+BCvP+ykQF1mqMbEBj7YrnsgCSc3dLOe4WgqfvGvoNuHpRHbQ
	OLkZi1l1hcrt/zSoB2dhXxqHE6WmCQM1QbQU659Gbm9u+U1W83wLr26r/3Br4Ztslw9OGYdzcvc
	C5SAEEMhRjuliWQRONHL5VVezGIleL4uKZ6eTpTBYl0mNKuJfvGNbywKEPTOARO9Ij4cIrUum1V
	xdKLUj3ZzKcCMBwCpz+sf9j3Uqqcn8qdhThS6rUOzfIYTfmI=
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr1866345c88.4.1796812883436;
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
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
Subject: [PATCH v3 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Wed,  9 Dec 2026 07:40:25 -0300
Message-ID: <20261209104025.84201-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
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

