Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031103;
	b=pw0WGu4zwEDMD4AQO+JCff6MtPQkZXI9t43kWWPX3TjS/2H0JGnLUCbx8EHjKXLkG88m
	 us+qhJCIS08vKqswf0Q7thVFBTs/8CrQVibIJ21hE8OqfWdbC7A0SptCzIsCecMQCET8U
	 ZRgynHOm+F8DlBQ5RHDlx7b6ooucxjcyFZqRzOMg8H6x8hZZij141p6NY0UmLI2Jraikx
	 Ogh2HDP+MIssXaunqD3AVsvdXwpz6gloIpY7YfdX91X/jqiofssF58QEZlU8v70esedY6
	 B6yjSF9l1GjQ9njvNsN0kLURPnFi1okM6WtX1fSpeoCc5wSqswJZsLMKaB+Udl72/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
	b=4uraEffqqAFO1dHZGBv90po6k1uFoZgwtbMfLK+nSgx48WXGfvu0Y3XsRCU0GwyyzAkj
	 RVAgb+IqHL3skHp/b49km4j4+RAmzUkal+MZeK+jf6pdawzO2MQ6MFqxSVglWyF8nTUad
	 2Jj1AxJFolUedxfk9BQXtQXWGVefcrN3MQgFgr37graupdXjpcUJEeWY4vvJZmVG4oR6x
	 hV/b2AhegVYXevgqQHnXXk/EzGmHc+15uKaukMlrlTIuHc6ULaCeaei1Sj0B1aOg/g8s8
	 ez73Q7OVQxEnHg5fBW9meUXfnOmWcIYf68bhQD1JMSJR0f9ya0H8AQsAGcsHlbPTwDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za9Euj8Z;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A6F606A693
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A6F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za9Euj8Z
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso869750f8f.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031101; x=1798635901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
        b=za9Euj8ZM5A4x44cQbBqaeQqgfct7/KbJCP/U3MMXaDgz77SI8Ve/333TpxwZEhFeQ
         5fA2uTdm5bIV93PZ7k+ZgefzD71Ryjk22IxKTdPrrenTFS+tbhUqTqIq4wt+cjYR9SW7
         atlUau18ThEtK9s4OK3PqoEsKK4le21lOJjNw1HTyRHL5G5FtjzKSHy92GviysmbwBVm
         mcgODEq59mghYZkbpED7HImHSu8rsBcAe8JIopzbXv5/1vFMOQNluyoBdwBSfEGDNldw
         sj/ro12gI5hjJpde8EirkAA4a/dZjVh6GuAutwIQKpHYQ8dPbPM6Ns82aNQ750aoYgWx
         ITEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031101; x=1798635901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
        b=cjHJyoVLj6qNyITseqqsj9Wuq15o0s0xsFTIt0qAc3jQ6+qUZRMKp7aaQEWitSH+IQ
         TAolwTUYWK3pONlxaxLBgwCVJw8KYL8t24OjtdSU85gDKXJ/xCzRFBOrp2bipUuBWx5v
         b0CndJbitmIPyOh0dKeNEAKN9Nz9CEgfuUn/b4bniwVCknn3u16yP121m1nIF3xiB4kr
         nR3mi80Mq3K3U1QV1Fw5a1MH0614CQyL+LyEdMHc07DElDL33jf63ybi9tJJT1KX69eY
         RcFo76biA/t/pysoqmz1Y7h7HE6rcxAncVWLSuSy8Z9AIvGSkpmqWBAnNCbPIS29X5Lb
         2S2w==
X-Forwarded-Encrypted: i=1; AL+hErE2BJWfs/JWcVFIqngedRMdZrWL6iQAssiPrbju00TeeZwNzRBJKUQ0wLiHXQkJrvJXrmasTRp1mO2L@vger.kernel.org
X-Gm-Message-State: AB4q+uH7VR60CbnuH4pD8kKVwB7F6KL77g9dW7jTLw5y2e6zJPgrirzc
	5EpOStIYli/y/CtV4eN7yPMddr3yAGfuwCx+hnVdOTdT2PJDi5gc94iu
X-Gm-Gg: AZFdTZdCQlMTPqt5ouMQG4eCCmo/hnBvb2tmGBmx0x7SRuMISECLH2ypUL0LYAhUqhT
	GMMNHVKqjdLRz/GSeQluDulCCmosWuleBGaWmWTCNtJ97UIvaWOlJKRjD/AkQKPJ/2L2SfGxACv
	Hvt5lLYS2PGBzREwqiQTorYPfdAWs3DmRW5H1tArJbb+7oW3uzLyh7aIS1a8AGKxaQ0UIDlgZb3
	MoGhcH5gN6WWoUCex5aVxz92PO3x/MKmq+/irXZirfNqyWbJD+Ho0OLnoxnlOhP6lYUvSX8Esr2
	W8onHqu3494bdCtkhgAxaQr/dIY1A2Jz2pN8KaQ7XtgAEnG0G2ROUwuKunUql0lCpGbdbOFqYU6
	1Q+09soJMmfsJr3VCzy4Gomf1De+gM07mgd6h9ceeem8bx/CvkhxESUYMGyPZfC7tYA9K1PjE61
	7DCW0zEZGEapIbZaquRLngMIuGqMfYRuFmCW9iavJtYWVVwZxT6DN15aE5z5TMwZdl9H7kzcCj8
	jjtHNGGhhAbjuqsv77yjz4W5JTiaRtWE8t6Wya7BbBcnkjrabhAJ3MUIfULejzTT5Cd4vpYMzUp
	ChgfJbwn2kIjysnYRIgeNJk/CazAjav0rUac14RcIzxDij6XkxGQaMYknmy9nV06Q0YDpO0x6li
	uI0jJYumwQ3A=
X-Received: by 2002:a05:6000:420a:b0:4f1:4b0c:a2d8 with SMTP id ffacd0b85a97d-4f14b0ca57emr1447100f8f.24.1798031101182;
        Wed, 23 Dec 2026 05:05:01 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:05:00 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:25 +0000
Subject: [PATCH v2 4/4] arm64: dts: renesas: rzt2n-evk: Enable GMAC1
 Ethernet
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
Message-Id: <20261223-eth_t2n-v2-4-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1158;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=mfHH5jImr+MM94LA12aVh/w05REvKhnZVaynvqu4PpY=;
 b=l6BJsvfS9urrw0ADy+sp4AuAGFYavoW2nBHdGelQNUMLwHKL3t8uH3wl62Q4aOL+CPBjG+jCS
 e3TeS+7WNGFD8ddYBL8UVV+twQvPD5n02mwAuD8NRCOq49AlkPce3PH
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable Ethernet (GMAC1) on the RZ/T2N EVK, with the PHY connected over
RGMII (phy-mode "rgmii-id"), using the bootloader pin control settings.

The bootloader is expected to:
 - configure the MIIC converter in mode 0x0, and
 - set up the pin control settings for the GMAC1 port.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- No change
---
 arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
index 387de5034b4b..15017d800aef 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -37,6 +37,20 @@ &extal_clk {
 	clock-frequency = <25000000>;
 };
 
+&gmac1 {
+	phy-handle = <&mdio1_phy>;
+	phy-mode = "rgmii-id";
+	status = "okay";
+};
+
+&mdio1 {
+	status = "okay";
+	mdio1_phy: ethernet-phy@0 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
 &sci1 {
 	status = "okay";
 };

-- 
2.43.0

