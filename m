Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951279;
	b=CC/juSj330E6mh/lDLuC3VavTHcAXnd/dSv4GFzKauG9CrhdL9b7Fkb8/06hfijvBAF8
	 M0luJ5I6rxoOjPI62YSs0bKyR9NWQRtt6bgzBVNWY2b7C+JqqLUrFEelJKtC7ei1XAEOJ
	 s5FVP+fdyrcg98V1dnAWrsOSa5dbd1wc1KmnvJH6V193BL4558F+uPaEUSP5Unj9U2HBB
	 fLx678aBrtmqMf+veO35zAuIug4IywQ6DqdjJYGXmmriVQkCAg+NEN2YHHBS8j87LO0kX
	 vtPT3E33TgD3MMShAoDwUr1qRwfAp6RICtL+QEnVXkwQhN5bRRtqZFj1xgsfPV8ZDlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951279;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JbAwTFkTMh2VumY8NrEmY94tga7xS9nBWdJHsZrMXV0=;
	b=NtVZlpTuyOPYWAvD7o2yBOwiKm5p1Pg2bBPeDoY23dnxi8Eva4GxYePX5cYjCarKmfWn
	 nX+xuiKzbmpu4kCE34lplbmjYbRWjL+5+du51K0UMX6pi/NY0QBTjhS9u+YFkVBTgjVh2
	 SXoCZP5t6Qo720Cc2BALUXpgl+wZU2pxpu+c6C+fNtzYMIkd6vE++fmAVLZx920chYOBZ
	 3+KC72uNn7xwnLCGayD1merYyvqaYiIosva8CwaXWCiP9gGpb4BdNvdsVtJaWyXE/yq15
	 b6OfTTJir7mplCGV/UXWKh+aSZl8xW6Zdi2o0lG1neh2vzNoShL4O1r2WhtGghC69bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1487D606A6BC
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1487D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4efdc8c20so2588247b3.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:07:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951278; x=1797556078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbAwTFkTMh2VumY8NrEmY94tga7xS9nBWdJHsZrMXV0=;
        b=burqfdLnS4xPL/hpV17/fyF8um3JSU6K1vtJaZCQhwPx+cUIgUaOy5lJW/AR4qLlRl
         uw4AWFZ/KX85iBKob1Uz0HkUTwP6wh9s/xRH/G/mmCwpBncJLzF1vxf86RzlDUwp4jHs
         fxyscsOIOzMqbIgAaR6g7n/ftaEdxx2Pb/xLRYc0o0XnPPHNtiMMQ+By1/4+SCNM1Bay
         dwdXLHdIMuj4xTDoHO8kjgf9jIkyD/ppIG921LKe1xtIs6DGouv12GTGrUC7qWFgh7q3
         zYDYPUu3Dsa1/tCr3fr8kzAAaq/1lxIqeyUBThnAAUzlTl3MsUc9W7XPlX0DSeIZkBKH
         B7zw==
X-Forwarded-Encrypted: i=1; AL+hErHf5G2DoUNXYl8wrtUIcPEF/wbiydpEiQE6c6euP8t02kJy9w/WTAsNCZi9zVqIqi6dWKDXGG79Pf4P@vger.kernel.org
X-Gm-Message-State: APuU4Z8cJYK4JyK+rufI8OhTgKr/UPh131JCcWTny5Vnfr5Izl/yR9Vt
	TyxKy0TQBiP5rEbLm8uNa/PgOuIUBRjtSxHL9KKkvVVx+f4scUcfdz9j
X-Gm-Gg: AZFdTZeqGoIQ1UA1rMGAat9GPCTi6Fmm5NbrD2t9Gv0Cc1LWVePTPo1jKfc/GlhQRUc
	vKCFWi8VSN9zcASW//TraRXE5buYXaMEwVuVSgDteX0KohCTm1DP+2sp1CLgKLzp5CMnECEC4ti
	1M5kabYptIdsnoYlV/NOT87M+woBwm/kDsrje4lBoQb5zHnbt8SynLz38LPDYw9gXObzJqGTxLK
	u+X92mjpFChXTWmmwTAgpT1tTvCYrNQzg9VZb6LLkCeKMPkgNEEHKvZP0L+pJ79SZh/KeEWDcip
	XtDK+CDzpbEmIf6LCIitMEKbVAkByXOaawcbmwyrT3/9ADyQuZ6J3gBU6YW0cnnduTkPNIE51z1
	9fy/rD+NDou5ng6oohbO+BY5NnwCjSeDghjfZPs+toECRBSMh2d3xxzTLGRwAop19fJPfHWJQAN
	BW8SMkkWfCdlSx6Wc/kDnSePzzc69FYSB2cWMkBavI4eHCfBiilHsnDOjuK5r8Lq5aUsIDvUKlA
	WSkZFXvacndXjk+BETFzfxUlUDxIIBMIfoiOGtEidrAe8EXb5ZFrF2skxDqdQa/BAczjr/zBtQx
	0E/YU3waQJLrT99AO72RnwWBYs2Q5dnYEV9trLPsCLHAj9fE0H74bw4nFtF8P0lw4C7PzTjSoIT
	a/jiXyoB85Ir53UcQlMA5ydYW/fWo7KP8W2DPrjkZP/S0fwIguWNVkxUJpxFuxftFDdYc451dQ7
	/OTSEM1kcPUEh/a/pnaouktTD2
X-Received: by 2002:a05:690c:f05:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b75eadd79dmr6129737b3.42.1796951277924;
        Thu, 10 Dec 2026 17:07:57 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:57 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 20:07:50 -0500
Subject: [PATCH iwl-next v4 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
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
Message-Id: <20261210-e1000-phylink-v4-4-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
In-Reply-To: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 3c4f6a097a1a..1efadaa3275c 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
 	mutex_unlock(&adapter->phylink_lock);
 }
 
+/* The MAC has no LPI. LPI operations with no LPI capabilities tell
+ * phylink so, and it disables EEE in the PHY.
+ */
+static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
+{
+}
+
+static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
+				   bool tx_clk_stop)
+{
+	/* Never called: no LPI capabilities */
+	return 0;
+}
+
 static const struct phylink_mac_ops e1000_phylink_mac_ops = {
 	.mac_config = e1000_mac_config,
 	.mac_link_down = e1000_mac_link_down,
 	.mac_link_up = e1000_mac_link_up,
+	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
+	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
 };
 
 /**

-- 
Git-155)

