Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109705;
	b=W9JG+cg1eyoStTKw1skymFyyVFDdtNcXSNOsRoKE0M0Zjndtbs3OqK3AAi5qzFfq4Wjx
	 lJ/yQerdthu+Ge/fzq/2n1Xua6xcFC+a49GXRt3ZndeCSulic5+hWTKs32QlH24oYZtSB
	 FxOoXcbxpGmlepxjLP0kYsQqbbExnbN1Q15C8bnQeGmMm/tgjYH4jgTV3mHSUkkpWLBMY
	 0tVfpECHELgpVs5GdXkimxoIJNKOoWGZnMqX1ioSLK7s4CFEkRYeZkVGwB8bWX6EU7ZGU
	 0wnoPr3ow19lvRxs7Jd94w641RG5gJIXENzn7Bb11lRf8ZxSqK9rVKObRHefsZh0Xkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109705;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=e1I/E/W0/0Dtj2T9W0RF3db3FuqpkIYp8YDTVPShuaY=;
	b=qTl3/VV8lupaFYKXQt+MyDz/bIQrw9127uAfbShsaWwmLNtE6/atCai4NQdb55CT3zw2
	 40/zvLqzzAM4WI1NuNQNMFEb9LISF/dMMAd4Lj4mnBnXGeSF41utTUOxXYt7v/xGJw1bf
	 FNTR6BVVU5D6tZB7YJxE70PJx+307fi1HIQbdcdb7/TYnX5nxGCpxngDCTZ3OVXxnNYeH
	 NeaIZnPr3cDRnnmhmnuvW5Ec447H6fqUyXn41v3bI53zpdiwiA2onvQrLnBhiqe1HlVEK
	 LzguXclaMW4aM88O7e8nv4c2rKOTCvM6qu+dYLKL7fm7t7r6m62ZleallWIE7D7UxEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DBD606A6A9
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 07:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DBD606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4f4095a7aso101241827b3.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:21:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109700; x=1796714500;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1I/E/W0/0Dtj2T9W0RF3db3FuqpkIYp8YDTVPShuaY=;
        b=ukssoFvKBsv86oep9R9lf17Z3QxPgnwn9EGTZWJI/wNEpvEscL6g2zQRVJ+kQ1lSru
         snFNWkIJJ01lvfvdbW2mRBqmUziJkAbzQi9Jks7Qqz5J9ipPjzARe0EYQ2noJtvS3rw4
         YdO6SdXEOSj30nPQPrGhMVW9Tq+S/F+KGI2hkTOHtwAlgTF1nTH4xf3KABxSpU9KWTHU
         tVhyNyxbukfN+OVeuQkBjgmF2La0ljNsbUvXuLzrSwBnRPCmLnvGsrkkk2WRh/BTB2PC
         ItgPc0Nmnri8Lfxf9rp4kqX/Pg3TKU46jFMREEx6h8ofDruIKGPadNHm5AwmzmDFE2w2
         AMZA==
X-Forwarded-Encrypted: i=1; AL+hErEHUyyehjqc2cipU9iyF7mGjGrkreBU+Xwad9P5grxlUi4mjZBXBgP55E+xoEzYYPiUbdGkuG6unGpp@vger.kernel.org
X-Gm-Message-State: APuU4Z9HEnDMcN5i6WEBq4TTROGRPyYK27Le/+4I9b+QSLafjkV7prB3
	uLv7ANL7tKA2cWINWKM+sN6iscdpCex6kzvlPWkgsQobszkPpwZOhWiG
X-Gm-Gg: AZFdTZdAr4WE1PhE38kh3+OP+6Zx+EwDI6AmDzqVZLmEJmPXBeRi/n98qxTDns6Td2s
	158nv0Q+VSTwXanvb14+yM8ApAdm6hv9LXEPNMkDheVyKfGK/kkqY3AqhTDvVGnh1Gm6lDZNX70
	p19+/OEd6xtGUuAbYJrui7roGcQsmLWde2rWT68HMUEToI4iv8ufQtrXjIVmY7tUjSQkhJqHMKA
	WamUHzXiP0ZctAz9KDGVdwezpG0ziXWISfN3NZI9IqgnYyaMYR0vtdvorje9p3gRuZr4gBkwgK8
	X8iNrsFRFz1pXsdwi1LNSiW6Kc42gxQypsWwnY8U3aFHrgNsIbfYwi7mrg7JWejXaI7/23rauwI
	WuqCuKRWDHkpciH4/BmO3Ai3Jn0W4StrciHOiT1p6lAA9YF7i7yZ5Lqb0QDiDTlVnr1FileSLwZ
	ePWtI2BeogtjioPOgg/v9rIS8MCIIMgzYbcIpflqvt6UIL3h8GMLSETe9EQtSz2nt4WVko7nvGG
	TBN6KUn3L+oFyO0yj49y6jDwZqIdsjdu1fFVw//Uzc5DVxUjO/NMQTmA5ssAyfivX61ptK2DsfH
	tRngJNohe+e9Pas05j+Td4ZVf6GQ764qqy1VH+ZFLIPm3AjWosfcwVtMkrfvVVpat6szGl/9Dur
	cDsX2hCbFzaNeINbxiSnT0Og00qwWFjX4qmJ2Abw6FZ6SbTTMWq2xdZTUf6lpGWXKTS/5DuuyQc
	OSZCQhGPVFf4fj5Ymbp/EeGOM=
X-Received: by 2002:a05:690c:2a87:b0:8b3:3fe5:f6b3 with SMTP id 00721157ae682-8b520537719mr163399887b3.50.1796109700161;
        Mon, 30 Nov 2026 23:21:40 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:21:38 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 01 Dec 2026 02:21:20 -0500
Subject: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under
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
Message-Id: <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
In-Reply-To: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 60ccfce3c889..914482f5256e 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1058,10 +1058,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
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

