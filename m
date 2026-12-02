Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204053;
	b=3sVYnglIBAyDm0ewPcvhDfEX1QtPkAebL55XnPgd/aujtoszBMn7pBro3LF/9SMa/GgV
	 /MbDVE9+85KccEfVMNKrKH7Yei2jsryFEteC8JUvmMXwn6RPpO/caqC05V5SIwrQaW3ZK
	 kEJjytAxDRcVTAxY9Gn/vJv82nyR5+JkyylYu9+/WP4xxjIgTNBOwGjazpQYmDSbUctFi
	 gmcG3hifcjA+FtvoJDphWD2HE6zlGbJOLDoujtkLKQPLmHqkLKiELMkk6zxukPOO9UXly
	 Omfm7V8tjUmEpQUxSSzPJWV00jsChqGGLTOdQTLHe0ZMxMhynQhw49chmk87/u6VDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rglEy9P33Pl4Abjwyhhy6nHGlbuSyC/F2/qnJCKym3o=;
	b=ZAQEnUBr6aXqGeg+Kl/kddUUC5j18rkMLLmYP36LV36VWjhnsQZs/dAVH+X+4bBre5ae
	 DYCr01CdzMSCWSreG0Z5DSrqbeLKrjedUTgGZ9CgMrTUpZa524lhs54Qd7B8nUnbFfZ3d
	 O/i/KBIwhzoNEcQ9zDZxKHaJ3vDSsgWTPvHdL7TY0Fy1528iC9Z+0UzLpFkof8A09F9AN
	 OiiwnYF8/LZaz/m1hx5gE9J3/shMU1UD5dVW9GhU3sbLxbJTo50iBV57VmyiYRgt3KMdK
	 pNgLJA8DMwje48ORfVbs2ObQ/vBlBqVAuFUBELWzHQgQappir4sUOjP0Hwy6RzjBQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrVZNVpF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8CA606A32E
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8CA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrVZNVpF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6974728f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204051; x=1796808851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rglEy9P33Pl4Abjwyhhy6nHGlbuSyC/F2/qnJCKym3o=;
        b=zrVZNVpFRT64S96kZREJHA88Clh9tC6fgl2sFUJYXsO1vxUBpG6bMTdfFB1yL15tRI
         J6Nof1ZYahaOP+tDqjeTmuzSnuSyIyPM71oqrLGA1+vZJlTIKJLivuDC76xbHHb+yvWt
         8myGa3bexJMS8oN4zMh1ytAcfSN/SG0jR3eTnoatPQR/w1aC2UV0Zyg96miS+zN3R/ho
         uOdbKBOPaiAfcptgAly4rmPAjbfz9m3CiEIjdMPBf0rQNKryOvPEJC6Tq6zgrqQ5rYre
         WidQZEbH71QyfvAn+L+Jp7JBe4KjePSwUN5dkwkJvOS4qT62zlQbXW3dpEzcokDCDyLE
         3DNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204051; x=1796808851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rglEy9P33Pl4Abjwyhhy6nHGlbuSyC/F2/qnJCKym3o=;
        b=U9vnZAZTRpKHpClbxEWqxPGak3hGYuI/bAH+JGt8sBTJ7gZAaebHaVi1K8c3PhyFq5
         yShhEQVFp4kx3A3mj2z8KNFa3wT0Xv7PlNsYTx7IPf0PlEer9JEM850w5pmeUE4UFJrr
         4qiNvWR9WnbcIFHb0aac7V1umlyRThWQ9eAFZrlwJzDCtzwT8qIlMbm9WZmrkJqlOY1l
         Dy/SJzycoaSyjjb0yWLVf6AIlfftkHgv4pgrEpqWCfpY4ViE83XBdyDN+amljKFkmdxM
         VgzMv1LmPIQsLDTBP1lwcIt16oqD7zvnsqxEsFilic0DHZfLRC9EkfkjkBoLYC5BBekl
         jekw==
X-Forwarded-Encrypted: i=1; AL+hErGTkDr+5ZGoLgjub0rO6DJ6WesOd4c+yYkYOTsCluDR4w5tRVqeqMQQz1url35JoWv2DWLxWdJvBEZW@vger.kernel.org
X-Gm-Message-State: APuU4Z/P9wt8068RZE7lzQ9++yL1Eu4xNDHiKJzPtKskj8Ptr3gh0/SG
	amYS0FiTDm+adLRE05FvsSsovv4Pz9L1HJ0Yc3CKe9HJ+oUuA9/9hO5i
X-Gm-Gg: AZFdTZfe7r5iWLPwIRtnyyHXXAf8J5TIe6Tnz+3l9Lrhi1+8zUf2tjZCIkKg3vy+krO
	WqHQkNAC0D33KuGMdVGan/OyS9qg+RcOrv3PEpr9E6cA7OhiwgkNZYrHXSsg3ZODj6/wl+LXz4W
	3Vh8RVNvmEhnByUWUaZlUljtzEeN0Ob9PjFe6mS9afgxFFBpOWSCcQ+MRNFG9cVOC0eC3tLxu68
	KHRb48l3wAz8zXZ6kGykbMkq5WdCK6zAbOgjn8Ir0CqpX5WKreh3clwQrsSkjwVXRpbuSWfh28G
	jpQoaKFXgdPz/eJYK6htsCvQAp9zPEhy3Yv7okyhkaarpu4UEwMRPvSWVtQAnjHd1YBNfr5hIU4
	/vcYBjlyZZUA6c8llapuyzouFQhpVSu+9dpWUrYtzY5dHPmtMO1ouTar6vMb+R1VeoMBx89y2iX
	mjE3tLG0U1VszBK5DNQ6l44HNghwqJ2ZsitOoqtIwNiH5I1bV87UQW7WdxmMCKhX1jN9KvIjGGm
	yD3jeutVHhNYHe8GoSGo/SsvGs1Z6XHnh6s6Y3MSGNHB5xfei0xpdl88Ey+2+PIIv8KKP5f1/u+
	myi4Ht0e+Sap8/Am4RdXwa6A5e5ZWB4CTD9UfrJw3BBqp0zpvH6/f6s98QvtuhGN0dDZbZ+qKbw
	BVm/dGL300iQFimVx4w1a9YL/CEJZMM+N6zbdsOR6Vq1ohZkgB9zD5FCYrc6zmGuSWP/sagO3fj
	g=
X-Received: by 2002:a05:6000:4704:b0:4a9:760f:183a with SMTP id ffacd0b85a97d-4abb400aef0mr79615398f8f.32.1796204051042;
        Wed, 02 Dec 2026 01:34:11 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:10 -0800 (PST)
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
Subject: [PATCH net-next v6 03/15] net: dsa: tag_rzn1_a5psw: Add RZ/T2H ETHSW tag protocol support
Date: Wed,  2 Dec 2026 09:33:44 +0000
Message-ID: <20261202093357.15693-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add a distinct DSA tag protocol for the RZ/T2H ETHSW to separate its
semantics from the RZ/N1 A5PSW, even though both use the same tagged
frame structure. The on wire layout is identical, but the ControlData
bit assignments differ between the two switch families.

The common tagged frame format is:

  +----------------------+-------------------------------+
  | Field                | Size (octets)                 |
  +----------------------+-------------------------------+
  | Preamble             | 7                             |
  | SFD                  | 1                             |
  | Destination Address  | 6                             |
  | Source Address       | 6                             |
  | ControlTag (0xE001)  | 2                             |
  | ControlData          | 2                             |
  | ControlData2         | 4 (timestamp, portmask)       |
  | Type/Length          | 2                             |
  | Payload              | 0..1500 / 0..9000             |
  | Pad                  | 0..42                         |
  | FCS                  | 4                             |
  +----------------------+-------------------------------+

The differences arise in the ControlData interpretation:

  ControlData field (bits):
    +---------+-----------------------------+
    | SoC     | Meaning                     |
    +---------+-----------------------------+
    | RZ/N1   | [0-3]: ingress port         |
    |         | [4-15]: reserved            |
    +---------+-----------------------------+
    | RZ/T2H  | [0-3]: ingress port         |
    |         | [4]: timestamp timer select |
    |         | [5]: reserved               |
    |         | [6]: RED period indicator   |
    |         | [7-15]: reserved            |
    +---------+-----------------------------+

Because these semantics diverge, register a new
DSA_TAG_PROTO_RZT2H_ETHSW protocol and corresponding tag driver.
Update the Kconfig help and module description to reflect the additional
switch support.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Squashed the kconfig changes into this patch
  - Updated commit message to reflect the Kconfig changes
v5: https://lore.kernel.org/all/20261120002549.1908299-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Rebased on next so DSA_TAG_PROTO_RZT2H_ETHSW_VALUE is updated
v4: https://lore.kernel.org/all/20261104182105.1102555-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Updated commit message
v1: https://lore.kernel.org/all/20251121113553.2955854-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 include/net/dsa.h             |  2 ++
 include/uapi/linux/if_ether.h |  2 +-
 net/dsa/Kconfig               |  9 +++++----
 net/dsa/tag_rzn1_a5psw.c      | 23 ++++++++++++++++++++---
 4 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/include/net/dsa.h b/include/net/dsa.h
index 09f3043d57f0..a81fe7ae4d18 100644
--- a/include/net/dsa.h
+++ b/include/net/dsa.h
@@ -63,6 +63,7 @@ struct tc_action;
 #define DSA_TAG_PROTO_MT7628_VALUE		35
 #define DSA_TAG_PROTO_KS8995_VALUE		36
 #define DSA_TAG_PROTO_LAN9645X_VALUE		37
+#define DSA_TAG_PROTO_RZT2H_ETHSW_VALUE		38
 
 enum dsa_tag_protocol {
 	DSA_TAG_PROTO_NONE		= DSA_TAG_PROTO_NONE_VALUE,
@@ -103,6 +104,7 @@ enum dsa_tag_protocol {
 	DSA_TAG_PROTO_MT7628		= DSA_TAG_PROTO_MT7628_VALUE,
 	DSA_TAG_PROTO_KS8995		= DSA_TAG_PROTO_KS8995_VALUE,
 	DSA_TAG_PROTO_LAN9645X		= DSA_TAG_PROTO_LAN9645X_VALUE,
+	DSA_TAG_PROTO_RZT2H_ETHSW	= DSA_TAG_PROTO_RZT2H_ETHSW_VALUE,
 };
 
 struct dsa_switch;
diff --git a/include/uapi/linux/if_ether.h b/include/uapi/linux/if_ether.h
index 1ffac52c39df..9fd25c5d96c9 100644
--- a/include/uapi/linux/if_ether.h
+++ b/include/uapi/linux/if_ether.h
@@ -121,7 +121,7 @@
 #define ETH_P_YT921X	0x9988		/* Motorcomm YT921x DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_EDSA	0xDADA		/* Ethertype DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_DSA_8021Q	0xDADB		/* Fake VLAN Header for DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
-#define ETH_P_DSA_A5PSW	0xE001		/* A5PSW Tag Value [ NOT AN OFFICIALLY REGISTERED ID ] */
+#define ETH_P_DSA_A5PSW	0xE001		/* A5PSW/ETHSW Tag Value [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_IFE	0xED3E		/* ForCES inter-FE LFB type */
 #define ETH_P_AF_IUCV   0xFBFB		/* IBM af_iucv [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_NXP_NETC  0xFD3A		/* NXP NETC DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
index bdeb60af764b..3c18314aee95 100644
--- a/net/dsa/Kconfig
+++ b/net/dsa/Kconfig
@@ -199,11 +199,12 @@ config NET_DSA_TAG_RTL8_4
 	  switches with 8 byte protocol 4 tags, such as the Realtek RTL8365MB-VC.
 
 config NET_DSA_TAG_RZN1_A5PSW
-	tristate "Tag driver for Renesas RZ/N1 A5PSW switch"
+	tristate "Tag driver for Renesas RZ/N1 A5PSW and RZ/T2H, RZ/N2H ETHSW"
 	help
-	  Say Y or M if you want to enable support for tagging frames for
-	  Renesas RZ/N1 embedded switch that uses an 8 byte tag located after
-	  destination MAC address.
+	  Say Y or M if you want to enable frame tagging support for embedded
+	  switches found on Renesas RZ/N1 (A5PSW) and RZ/T2H, RZ/N2H (ETHSW)
+	  SoCs. These switches use an 8-byte tag located after the destination
+	  MAC address.
 
 config NET_DSA_TAG_LAN9303
 	tristate "Tag driver for SMSC/Microchip LAN9303 family of switches"
diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
index 957663c7c101..fc84f9f109f0 100644
--- a/net/dsa/tag_rzn1_a5psw.c
+++ b/net/dsa/tag_rzn1_a5psw.c
@@ -23,6 +23,7 @@
  */
 
 #define A5PSW_NAME			"a5psw"
+#define ETHSW_NAME			"ethsw"
 
 #define A5PSW_TAG_LEN			8
 #define A5PSW_CTRL_DATA_FORCE_FORWARD	BIT(0)
@@ -111,8 +112,24 @@ static const struct dsa_device_ops a5psw_netdev_ops = {
 	.rcv	= a5psw_tag_rcv,
 	.needed_headroom = A5PSW_TAG_LEN,
 };
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
+DSA_TAG_DRIVER(a5psw_netdev_ops);
 
-MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW switch");
+static const struct dsa_device_ops ethsw_netdev_ops = {
+	.name	= ETHSW_NAME,
+	.proto	= DSA_TAG_PROTO_RZT2H_ETHSW,
+	.xmit	= a5psw_tag_xmit,
+	.rcv	= a5psw_tag_rcv,
+	.needed_headroom = A5PSW_TAG_LEN,
+};
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZT2H_ETHSW, ETHSW_NAME);
+DSA_TAG_DRIVER(ethsw_netdev_ops);
+
+static struct dsa_tag_driver *dsa_tag_driver_array[] = {
+	&DSA_TAG_DRIVER_NAME(a5psw_netdev_ops),
+	&DSA_TAG_DRIVER_NAME(ethsw_netdev_ops),
+};
+module_dsa_tag_drivers(dsa_tag_driver_array);
+
+MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW and RZ/T2H ETHSW switches");
 MODULE_LICENSE("GPL v2");
-MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
-module_dsa_tag_driver(a5psw_netdev_ops);
-- 
2.56.1

