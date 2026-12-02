Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204064;
	b=dBj/3Gq2GPkhPy0pNyeloeaTHG1LBWFngDuW+dKgcgRRT8YTJvvNWAnrTcEmqS5ITCGv
	 G4VKWFhnqzU7iWcMoIr06G33jVZzwFuqZe4ATVZO2hVachJUi8LqHCwnUmkmC+mjpHAga
	 2wkG0MDcm/qceNyCjlf9iPmA6+fevfqVsYHheK42zvim3tNk68hVY6hBeus5Os7poTHQL
	 LJKP/ts907GP3kPyEuVYKFY9ehAZ0PTDHURikTv+zxbGTScnJRaoqChwjcyOucYFtsaan
	 VFvg4dYdVfdH8aWBlHln57l+VMbXCWL0dL4WzOepzB2kZgmGkbBC6gLVtZhGyxGHCyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U+Jr4OE9iqgoDj/wGFskgLC84kReXNPB1c1yg5li7cE=;
	b=PWGzsgABecH9TXRYHwTbrsciptJIr7s5AlZbHjU0oe57ChEWEIlDnxoJOpaugxqJ/w1f
	 KnHq4wuXGnGbErUXmmwu5pcy2HXlSYZC/XyekJbIuqizrJ1bZCEfmBxfUJzQO/YOMLA78
	 g8bC/xwZoOMOn/lQ1lA9YY25bul8Vo47UY6VMigSdaGjIt6P7VDZJPBkLdqdFmCgb4LRs
	 6zvR6BEGHelBhriIFZtVL77xeKu6lkkBQTeqAB46g6ZiyU2g6JHa+hZJTAL+6Tl+jQSjD
	 rMSmKm8z20NylmdX7PTs9F13vnspc25FsXMjQauRcTeDI9Dk1tBVe+tjGiUvN5hSjRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViI7+j2+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45FC606A6A5
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45FC606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViI7+j2+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso11414115f8f.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204062; x=1796808862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+Jr4OE9iqgoDj/wGFskgLC84kReXNPB1c1yg5li7cE=;
        b=ViI7+j2+rfHTAkHOrwclp4GK4Q/Nn+bLAU7E65IGEzS7u/J1BZqvM+sSewcLTAFSLw
         xGtMmvUx2xtWLsffyQsun2NA2TTqtJHhaz6hK0OUBB7dJbcyCDtgmuEkObBTqi+wjjok
         Z3kk2mqNmgsRjDl9+f+5wDB1rEyYxHHVTcukxYMW6fUyRaIG6YVGQ0zlKgazR3gdVF5s
         7HHouXWGZGRSAFrtTX/XhbN6ag3gqoYTtcZdPkY/uyR08TNxojuiT0Sbr25b8NfrxkX/
         T3kzo+IgtKP2O5fPElxu3fPsou5Cbc1gmwy2+NaZwABCwjI5kr69QcaWDd0xEqp4xujZ
         yUBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204062; x=1796808862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+Jr4OE9iqgoDj/wGFskgLC84kReXNPB1c1yg5li7cE=;
        b=tpIR/YFHS3G8td32PWVz0J32ZMwcAnHiy0i0LGb4KijRn5wDSl8iXi797JorMBG2Zt
         va0lMWROKBM3rMFIXMGzE6Vs7kMtMFZB+ApaD6rUYpkqJpzKfO1qs7cPFY7izM4ytuIC
         Glm/CLVgL5zfHl65PxVazvsngnrRAm2KqVv/whAJsHYxQPx5H1oZrK5g5hjFOUr8r18W
         MOTvdWbiXeafK05tJVfwADmvTdeOhBpWFAkp8hbAu2cHRVE11Re67rRySD5hn8/bnxTM
         ndyGJGPkSNMu91u2yxHlyoN3eB42FC8+4mJEm1btZK5Fw/G30YSPA+IIE+bocOeY9kvH
         VBaw==
X-Forwarded-Encrypted: i=1; AL+hErEeqgUfxzhAr+TjrlQIidzCemFj/6s3AtUVH/Oi5Ten/viTx7lY0bqgus7Osem68qiGjCZ+YN2yZPh5@vger.kernel.org
X-Gm-Message-State: APuU4Z/Il1CnFvXNTmuNZNz8jmHK5z/mZnSqmjOAOA9UFmRi84IXrWgR
	neo3sezQD69pezPuMSl9+FMq1afTK6KNDVbDl9oR02JuyQ9MrEbWNyxb
X-Gm-Gg: AZFdTZetx5lOakcVKLISu/kE8xMBlFm9AsmXA5C6/a313NI6IE/+Z65MM/oUeUE+NrB
	ArxeniWU4niPY/U5ecYqrfmhjLMxApT5qbjQ2J+sHXOJib/yucSQytxzf32k8jjb6J31AJH+FtL
	MLr4SJeuDoCu7srdJ/u6vOrn9PBL6il6WFTud+kpHdVNBba0ilC8FbuIHRFoBQyHgN7hX62ysc2
	D3myUSKwOcy9uhQUnjlMDW5u8lMArsYckG0AC7Sdxf3SEpSUDa29CdL7Ben+0nwPK81DI1f+tfR
	gPN+p9IuumpEkBiUPHqa7QnSQ4hkzxhKYr0dI+X2jaxlUkhG8lptVAps5P0Ld4vW+GE0R0QSp//
	bY7FImKnN4uT+MWNdRbsOf6EsTr3mzvB4ZOBWjTImA+GW5mlqFhEPD64MfhLcAmmgVqSxB0YOHe
	yf5HZKvZUgmPCX0H3kwzdzXuYzawtivGAsTwObHLO7ehIRLanPST4IfStGUeIALeX95LSf1Tys8
	vln60SC6aXqH7frupjjnezxPgJ8LmytjZUk9YYE2WIzlHoCagyJSy+IXibLRJa1CEWgrQeShB/j
	QuWdOQ7QWtUSLzOC8JDHk08EsC/hFZwtGdZ5aFJIGxksnaax9EZYi/Abh475NoZrD5nkAH3iV6i
	Lypm2Xr7TS5H806XDxXy9YHNSLe4ZIWNHMw6sfzvIaEVluTSkruhDmd7z8oM/vBOizjvMAsRurp
	s=
X-Received: by 2002:a05:6000:2b92:b0:493:8847:841b with SMTP id ffacd0b85a97d-4abb400bc12mr48536532f8f.19.1796204062305;
        Wed, 02 Dec 2026 01:34:22 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:22 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 15/15] net: dsa: rzn1-a5psw: Add support for RZ/T2H Ethernet switch
Date: Wed,  2 Dec 2026 09:33:56 +0000
Message-ID: <20261202093357.15693-16-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add OF match data for the Ethernet switch (ETHSW) found on the Renesas
RZ/T2H SoC. The ETHSW is based on the same A5PSW IP as the RZ/N1, but
has a different port configuration and register layout.

Configure the driver for the RZ/T2H variant with:
- 4 ports (3 external and 1 management), with the management port
  at port 3.
- DSA_TAG_PROTO_RZT2H_ETHSW tagging protocol.
- A fixed management port frame length of 0x3fff.
- Pattern matcher register offsets of 0x3f00 and 0x3f40.
- VLAN_RES fields using VLANID[15:4] and PORTMASK[3:0].
- 4096 lookup table entries.
- Keep MAC TX enabled, gating transmission through PORT_ENA.TXENA.

Add the renesas,r9a09g077-ethsw compatible string to the OF match
table. The RZ/N2H SoC uses this compatible as a fallback.

Update the Kconfig prompt and help text to reflect support for the
RZ/T2H and RZ/N2H ETHSW variants.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Squashed patches #21 and #24 to limit the number of patches in the series
  - Updated commit message
v5: https://lore.kernel.org/all/20261120002549.1908299-24-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-25-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-22-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-14-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-13-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-12-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added reviewed-by tag
v1: https://lore.kernel.org/all/20251121113553.2955854-11-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/Kconfig      |  9 +++++----
 drivers/net/dsa/rzn1_a5psw.c | 20 ++++++++++++++++++--
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..5af8bc1a4dce 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -103,13 +103,14 @@ source "drivers/net/dsa/xrs700x/Kconfig"
 source "drivers/net/dsa/realtek/Kconfig"
 
 config NET_DSA_RZN1_A5PSW
-	tristate "Renesas RZ/N1 A5PSW Ethernet switch support"
-	depends on OF && (ARCH_RZN1 || COMPILE_TEST)
+	tristate "Renesas RZ/N1 A5PSW and RZ/{T2H,N2H} ETHSW Ethernet switch support"
+	depends on OF && (ARCH_RENESAS || COMPILE_TEST)
 	select NET_DSA_TAG_RZN1_A5PSW
 	select PCS_RZN1_MIIC
 	help
-	  This driver supports the A5PSW switch, which is embedded in Renesas
-	  RZ/N1 SoC.
+	  This driver supports the Advanced 5-Port Switch (A5PSW) found on
+	  Renesas RZ/N1 SoCs, and the Ethernet Switch (ETHSW) found on
+	  Renesas RZ/T2H and RZ/N2H SoCs.
 
 config NET_DSA_KS8995
 	tristate "Micrel KS8995 family 5-ports 10/100 Ethernet switches"
diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index e4fd4425f52e..3114268e009c 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -272,8 +272,9 @@ static void a5psw_phylink_get_caps(struct dsa_switch *ds, int port,
 	config->mac_capabilities = MAC_1000FD;
 
 	if (dsa_is_cpu_port(ds, port)) {
-		/* GMII is used internally and GMAC2 is connected to the switch
-		 * using 1000Mbps Full-Duplex mode only (cf ethernet manual)
+		/* GMII is used internally and the conduit GMAC (GMAC2 on RZ/N1,
+		 * GMAC0 on RZ/T2H and RZ/N2H) is connected to the switch using
+		 * 1000Mbps Full-Duplex mode only (cf ethernet manual)
 		 */
 		__set_bit(PHY_INTERFACE_MODE_GMII, intf);
 	} else {
@@ -1410,6 +1411,20 @@ static void a5psw_shutdown(struct platform_device *pdev)
 	platform_set_drvdata(pdev, NULL);
 }
 
+static const struct a5psw_of_data rzt2h_of_data = {
+	.nports = 4,
+	.npcs = 3,
+	.cpu_port = 3,
+	.tag_proto = DSA_TAG_PROTO_RZT2H_ETHSW,
+	.management_port_fixed_frame_len = 0x3fff,
+	.rxmatch_config_base = 0x3f00,
+	.pattern_ctrl_base = 0x3f40,
+	.vlan_res_vlanid = GENMASK(15, 4),
+	.vlan_res_portmask = GENMASK(3, 0),
+	.lk_table_entries = 4096,
+	.keep_mac_tx_enabled = true,
+};
+
 static const struct a5psw_of_data rzn1_of_data = {
 	.nports = 5,
 	.npcs = 4,
@@ -1423,6 +1438,7 @@ static const struct a5psw_of_data rzn1_of_data = {
 };
 
 static const struct of_device_id a5psw_of_mtable[] = {
+	{ .compatible = "renesas,r9a09g077-ethsw", .data = &rzt2h_of_data },
 	{ .compatible = "renesas,rzn1-a5psw", .data = &rzn1_of_data },
 	{ /* sentinel */ }
 };
-- 
2.56.1

