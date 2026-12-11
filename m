Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997534;
	b=S2/PVtRRiUZlP85ylRCoYmAkt8gnkokvPndx6TFixU/8nwUb3bZInVlqmzG42vvK+f6w
	 dk/QkJCIrH72vWHfW4fWxRMp5LESIS9oX7SLvWUlFVBOq5Ekglu5cU500SfQ/MAd52yi+
	 AdK+s8pD5KspU96uFm2cz60WVlVVW+7QjRPp6f/bDHhbr41uX8u5PbwTmKO5bb79rHS6P
	 mdurjA61Xqr2iZ/w7UFR9XAvqIlwg4WzMGGohPNb9TGQ56RJt4rSoWlTlqkSEmzeCRcn6
	 9LSxtq5m/e04AcbJMxquyNDbttASWZusHwP7zYiGFEja/8hFOxW6xRwPIRbZIqUDSPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
	b=22bpo23PeEZr07WPZszMormqSqLIx8WYoHmKMU2HZEYbojBYddjfErRBCi6tx1WCIEVx
	 VgS8TfEabsE5TNP90u7pNm6PUTAROph/2obmU6hP92egKS1WdLzyQgNbvAlxley6haFQm
	 X21cSjgb/0ZMkSPVBcYe8quZujLC5rHPgYLnH55namRTS/MKmltXTOTSoOHenjBZle+pu
	 Hqyqsg/9UgfbmX8P8WTlR9NcdkfxJnYLl4hRGPnyYYm90rIVqjnLMwgxm1uxBEWZmV9WW
	 2aDPwFgpLNHJeDFSvdpxhynS0aVyaizKTeq3QgcmRiYKSu+7g6qFw/c3WkPC2/jN7+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmA2k2bu;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F83B606A6A9
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F83B606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmA2k2bu
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491971ac844so723162f8f.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997533; x=1797602333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
        b=zmA2k2bu8fpj3QA5Pwu+imcrupYRz8b9zO9VFb4k1DB2PmxvzkwlCvn6iXYBrDXBWW
         HS8JU3W1rIYbVUnMJenABLVWcrMRsi0dOSU/ZOdDuThCmYxz33nFvXuj12clo2n/OiBZ
         QESLa7mDE+Ktzqa4jmqD9/DX/wPrOkEJeMTwySm8NskDTfwjnEizMXYn/Vlv1/AI9bM6
         ZLAnhz9MxC55yprJWnq58LMV7RXoI4OJ9uqDGzwuL7nxLAWVbzbfgkWtp5QPaD+nKGDX
         AmMqJ7EbWO5a0y7Mm90cRl7CT/9PsOCAtjji0m2cLKHBN/ne+JvQhrNgYIt88IajQU7o
         t/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997533; x=1797602333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rQJPCkn9nxI9T9N4XHQUnDmwxg08o2uFo2bcLt2VFc=;
        b=wFGqRhuykyEg1Y1cqvdtx0CjS7O2FrO6fa/nfu4XbHSQ9u4aWKcO6Y7Dlocf2F4z1i
         J3n5cmL+aSAk9LBCTR0vh5/EolPgBG3d5JHWr2MN5T/3CAtyLgH/wKxeObXFu9bwSDy6
         xFdJ4hITk1Q8LVrfBfNRV7Pgp2Krd5YGpegOIHQ7/V48GnV6a3y/tl/ubPO53tTd6c4V
         MwwS+h+dXFx+MEAeAuH6STZa2SmilKNGhEY9L9ExyzMnsg2qObZS54YB6Z89Y4J4SD51
         QXxwbYweEFmJiAtJU1CDxdRCds4aVDWmKf4gNjRXIvjHo96PJNQlQSeSOUlKePiTS4DA
         vgxw==
X-Forwarded-Encrypted: i=1; AL+hErE2BUdkrlhyU2FnywGvPtdUaxUfW88kc4VBNnXTiWHn2CcgogognA9QNyQn0HVfM21WekcgCooN81EA@vger.kernel.org
X-Gm-Message-State: APuU4Z9ayf7b+8/C8jN1R8geqZhKftzz2btDDGaSct28WYlEc4hWGp2c
	veMuy+Ban4f3c7IgBSihCl9kJYoYuS/JNyuRt+l57LQc26Ag/tImx1PK
X-Gm-Gg: AZFdTZchTd+9yZP/XEXph3su9izlabl05vxOmyT9Vnnt/8SA9WyOoCqGg0bm9FCaTsn
	N+dKTxpglgvsTUc4sVyJJuFjIvcep0DqFQ6lFpk8FmqA51/t4l2EktclFysCIO7CEXW+KaraQlb
	QzOXABxtxoLfLNz8M3u70xIBxRRDp/fp90MiR6MF1Acwmh8VnSHRZMh+HPtkQek8whEA5dMAUHB
	2aypZCTGBWJ60dZdePNYm/XIPRc4nEQBpa0EHaidOiuWo6HVhpzUP4IV/u8mZ3BVqZ318yGtIt2
	m99u5Qq+xtaT2cFR9ti5ytzYdF+3npkGB0eNkAsRQIT56HeL8j2KwNvO4z9qaOHAuwnRoUnYr/3
	LlbnJoO2seFWfUeXaaW0UuUbkKbWJ33/52WFYqv9FlFKGw996HIBH4co7MpJZ8IN6OUz0fv/1t4
	eqwifTdRp7yJ+Wc6mcSFUH+xn0wUdblIuJmeiEpAd913obci06e+TrWFloRp+OFayntTK2tzFa1
	41Gy9AQULXTXPfBCwx24K33l4QX4LQNQ+oxxl6D6WmZH7jW04dR8UktRIst5VA1dySlEaVnFtDl
	L5i6oFziDT1x2hSayEYC5YumjZBn5lEAMT2KDHCUoq76Bg9vgHk=
X-Received: by 2002:a05:600c:548d:b0:4bb:f744:73d5 with SMTP id 5b1f17b1804b1-4bc27a20102mr51804225e9.18.1796997532854;
        Fri, 11 Dec 2026 05:58:52 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 7/9] ARM: dts: sigmastar: v7: Move the reboot node
Date: Fri, 11 Dec 2026 14:58:35 +0100
Message-ID: <20261211135837.1216279-8-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The reboot node is currently inside of soc and that makes
the dt validation stuff complain that it wants some properties
that don't exist for reboot which is just some glue and not
a real device.

Move the node out of soc to fix the warnings.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
index 3eeafd8c71212..db661e189eec4 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-v7.dtsi
@@ -73,6 +73,13 @@ xtal_div2: xtal_div2 {
 		};
 	};
 
+	reboot {
+		compatible = "syscon-reboot";
+		regmap = <&pmsleep>;
+		offset = <0xb8>;
+		mask = <0x79>;
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -105,13 +112,6 @@ pmsleep: syscon@1c00 {
 				reg = <0x1c00 0x100>;
 			};
 
-			reboot {
-				compatible = "syscon-reboot";
-				regmap = <&pmsleep>;
-				offset = <0xb8>;
-				mask = <0x79>;
-			};
-
 			rtc@2400 {
 				compatible = "mstar,msc313-rtc";
 				reg = <0x2400 0x40>;
-- 
2.53.0

