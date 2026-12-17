Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511860;
	b=hj0wRdiPslSv8pKZc6DbkQAXM/LCZCzxj2RXVJVDxrzCw6RbNoX1MbuRXNJ3Hco8mZvl
	 1ZQFr20bknIZbQ6X+dE0yuiTJHhtKEFNBDvVzSHtl2L72olQmtj9yaNWVgo6sIwNyIkXA
	 1jVX0xvYUKr3qvrc/9bPMdjsqgncW6IpPVuMkDL1SQUXSlFWNm+sFIySpNuZmb54MKjAs
	 HYVOmMa5K6i/xuuoMZb3SGZrpM+4NAPCmiAwtYa7VfqnuiFOkuTIYZMAN1b4M4eIgl6iA
	 YFoa3WGfCnZnVLFoXzWAAitzD03pXoG1i7Ew8Uk5URt9vY7SPTFPPqEhDnyvnWpmctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
	b=0wRQ05eWffRE6j+5Fa8el/ztYizRThBL2ZTwJa3EwcovbvjWQQWEXeWhNM3Aec7dqnIs
	 kembY+ZEWPg9cqR3NjuMOHkJLOVdbDJELXWMMBHeNk/uiF4pVAnIW9jQatwfNsoWmIQin
	 x1KWxLMXbTRrsqa4S9XPXF0ip/gfusHKllfk/EZg6Hi3/j0HqwNmtv4Ibeurnjq15UKQ3
	 upz+wm+9dZ78EKgpjtedpdHO8cqrPGc63j7JtETv27vR2coQsRpGwq7BpNRWeK3DZlig9
	 bdUmoNrxEr6ayRNjN9UqZPmnPdSl3e/oJ4y3/b301NtF8m6UZV9mOVDqvuEL1tUgOTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/2kl+z7";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656C1606A33D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656C1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/2kl+z7
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso740596f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511859; x=1798116659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
        b=W/2kl+z7tDuiHUzGNxXFkSZqO/VoSsCdWw7CGS5DIgiFifSyTrQB3MyhELBxYgcvoj
         mtmKsVkFTH9u/HZ1QiW0ma4Gr0KHcBMESn3Qoxpo/OZY0zcMp3u13+SSCbT/dtaobvHQ
         vS1Kha0Ytu+VDJqzWdj9CzXKC/KHEvY9QGFYT//9z/Bj1bwNzAmg5fygZFqedNM/CFxb
         Rc212MIP3XLGvRF/4NT6eFb64UrgSnd2SlDilLt0XbBSUqv/hUKHq6vNpNkwx5ZroQnj
         f1ZKzneESpWfwNnjNmI4lDBBbwVRWrGAKCUYV8wT4jG5nhcrjrOS4tHVqga0KUJR9JnK
         yaQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511859; x=1798116659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
        b=HG18JP6UQnV2xPVBQMdrNOfttATIS+G2cEDu+GCfMJwm3J1wsrLT7h71cWR23B59gM
         mX1aFBwxM/mPXEi1yAUyaGTI7OVpDKUUAtxn5nsDw5XyOJrjfefNALqZHrkMCDpc1IbT
         FmkS5VH3aSu2pEEkMyKi49FWnj/IBMxj0NINqSijf9j6/OQ0ZiHn0gi9GCEjhg8c0rAq
         w2cIxPV5AeKJNBJziAuBJYLVf4q01OQqrQfq+QHblh0AAYHz68GzBsODcTJLkMy39xAr
         5GDNwOHG+0qkQUH1WXJ9h/r8CMIKg7iZ2VDOXkNxoAFewNNgRmySsaerEJLxyDb0yNQP
         BU+Q==
X-Forwarded-Encrypted: i=1; AL+hErGG1NP7dt5WXmG8yQvigntF9BdWL4tI/w0t3GcRbN4+8zf1Dc7AVmPy1H7rkoc2UAPWVz2ji8Hr7jzl@vger.kernel.org
X-Gm-Message-State: AB4q+uG3e4xOMAtEvLgLesYU9/ZMYGu8eUH0tyHgz18L1Wnu88IY+wTW
	U7qT800vbm7BMpiEeWwEj/Y9/votj8jY1WD2cltmgN86/Y/U4GXcAyu1
X-Gm-Gg: AZFdTZd7/kVaEMbCXd7kjfTwrH3ymTRMr0TXujb1BKTVZ2bVqffWAVbGrlL30FAw9Hv
	vvJKICkWIbpV+jq0CtLYBOOM1e8SD4Djz39bQi+KD0L5kKWg7UhFwJGTwVfK0iMufVIp4mKjL69
	xI96NbRkzw8tSV/YZtSehVtN2GlgqozXtEKj4AM9OQA6TlVDHNAo0BdmxCZO8CqyQXegw0TrmgB
	gILEK1X10nIEZ1Kzi4UCX8xAtNmb6LvqW7XWVyu+u7TB1C/JLhcYRqJ5dwCAzLbvFtKcwClHeUi
	u3YRPOulznW97ehzBrWQrw4pmNs0q8SlWNH3mzONsKtX5++B1zYj88KG2DujBwnpuE7+DRFjEoI
	D7X/v6l5Kg1gRWv1/UVGElXh8lzKWsGRV9S0SYrd69nwkQadkKkiKZDJIVYeFGWLa7lCkqYDbUw
	d3lQ6j7kgPGqQv1r7aZ5WJNfc4YtBIsOE/bdCfJChAF6F6mNBqyK3z37cnIf2QKNFejZMf1bHSd
	Wjcpd+PUuP0B1HQOs+4+16RF2ogM6bBHaOoZwH1uJbzRD/edXMG3U2GzKGOfoxQjG8Bs6EdYf6A
	9tpjLghBnA76xRbErbL0P9O3LRctxCsBTO04rBtHmW8JGXloRtNGWLACv8V3qF+Rlgw38lZbjlG
	GkZFWFdv1O3mydvVxUwBvxjQCNzNvN9QS+GBvqH9uxVxDdnl9IBo+GIumFbAbhAUBoalFzpj72z
	qYN88+z0V5AjE=
X-Received: by 2002:a5d:5e8f:0:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4eb84e00294mr6915678f8f.21.1797511858738;
        Thu, 17 Dec 2026 04:50:58 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:58 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 04/19] ARM: dts: imx6ull: Fix SNVS pin muxing on VAR-SOM-6UL
Date: Thu, 17 Dec 2026 13:50:00 +0100
Message-ID: <36c75e3a2f7755b8a16fc434dce798695bde0c75.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

The TAMPER pad offsets on i.MX6ULL are relative to the SNVS IOMUX
controller. Using them under the main IOMUX controller writes to
unrelated registers and leaves the TAMPER pads unconfigured.

Move the Broadcom Wi-Fi and Bluetooth control pins and the ENET1
PHY reset pin to the SNVS controller.

Fixes: 235c070343eb ("ARM: dts: imx6ul-var-som: add proper Wifi and Bluetooth support")
Fixes: 38296261b071 ("ARM: dts: imx6ul-var-som: add support for EC configuration option (ENET1)")
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the SNVS pin muxing fix out of the i.MX6ULL module changes.

v4->v5:
 - Use iomuxc_snvs for the i.MX6ULL TAMPER pads.

 arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index f120b1dca75c..7049ac0283bd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -14,7 +14,7 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
-&iomuxc {
+&iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */
-- 
2.47.3

