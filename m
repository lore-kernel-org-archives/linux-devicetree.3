Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204051;
	b=2mut6HjxtLC5PxPvejU9XMD8rkimojpRladsnN8McM8+4RPN0HMnwbCvKN6W8NxTZOI9
	 mfrqw5gn1VCmtMeyUNiyD8jUIgNnHXAajOWcWirKOp1rE7r2Obdv3+/9PIf9Az8MfDnUy
	 A9y3h3iR2McJDUAQcPMLVePr98dqzTvSu9JzRqHEgk+SBnpd68r8BwSONA285aH7eDBnI
	 qcn5ClreEgEhNIby0x4V83arCL2t+h1Mbiwtr4yM7JTw2DVS/zdMi7qJWEDnaI3osZULh
	 Sr2Mpo+MpS7GD7fNVN60JYHvnFmgxQGtSuSotF/4Hwxz8NtWjCGpMus+bltxtWUoR6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FGHniW8WgJfITzEbsi3PlZFIUvh/Hg+sI6Rk66Xoqfc=;
	b=Z0VvjEEiz/VfW/5BEjL3epZL0gt3T4AqBUPrpcU2krWV7xAJoX10QnCCDefHq8Cn25Wb
	 HZnwLoU2flm3CFyETqyNq7z7ridm3b4TPk2pbj9lAxS7qrHosfqMvLZG7hu6cCf5Ow7ea
	 ajZdY31pp0ah1f8uPhMk/VoCQuJ1YHgsZLWCIvvDHrEUgujZ87BDGptA0FFyGlFgsRc3I
	 quGs8Y6nOV4F/t3DkzdN4WEDAlqOMK6Go+8lyuU7gqMs9Y1nnuaSMAvjvZPk1XVXeD3Iv
	 9q4NAIAWCVYe3w1+gpsB/s4y+j44mF55l2QXnUGDbkPXh1kFJmtKy/XVtHSjaVnyHkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqsKmXa3;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027E2606A32E
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027E2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqsKmXa3
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11555005e9.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204049; x=1796808849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGHniW8WgJfITzEbsi3PlZFIUvh/Hg+sI6Rk66Xoqfc=;
        b=KqsKmXa3OMhwLRreVkQ32hP21BwmtrAibSNcRGhimiQ4qsTCBFxjB6YxdwhyACXXGL
         CB0TXgmgr/VHS4oXV/Y1wvTbivQKPwpCreyitEjk9dIJ2p8EemaGhngEBnz7KXMwu1YX
         LBrvRs5epEmxfGgUjSQ49Mi6oNPxceBkILQYesKnyfwL+7x5eT5G9/rVOyur6DIfHDm9
         Udy7BGHN3AyFAme9hxuGAZqKJtiHCA0c7xgq6YG+uOSJnGtlUi5DEctn+uppf1MoER19
         J6JAE+WE06995yIIKfEQ/Zaz2hPfq7D4QWRywxzkd7oepsxW627je3IrfEfR0eLwJaeJ
         3WCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204049; x=1796808849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FGHniW8WgJfITzEbsi3PlZFIUvh/Hg+sI6Rk66Xoqfc=;
        b=NaSs8ugdGQ2s1fgta56gowLDNx7gfLkotheCCK1JXSO79Vf2XRNxEYpuPBUPAvoVjL
         bn/uBIBM82+eVh4SQr591aCMmAlRc1gnPlxiuPXrzni+7as3KLnRZSMIrJRr9MaQPssM
         2pst5MgaY/rR4+WXmXfjosgl1Yn7CieYSjURarqfLgxBk0WJA+BAVt/OXzLjRPOXk/8/
         UpYaSHp1klR5KiHABOvcJyyNXNlj3ZWlOijiRNNAjyi16rsf1JsB9TzndXaPUhtz2Gji
         tgGHwvgbWFNlUyeaMTHUsvm/4gQz1Z+rfQ4XCiQIvuiOgOxA+YUrsI7qENP2HalqvmTz
         iiJg==
X-Forwarded-Encrypted: i=1; AL+hErEo021+8j7zsxvItsDXv3setHBY5FwIBbvCEz10iSeUVRGB3DC1exvCBzGmFkjEu9YqSxtohjYiBeTC@vger.kernel.org
X-Gm-Message-State: APuU4Z+GYKefsPwjUrL13BWJTMVwpldC37VzGm7tHLeTgS/WJhe4jASh
	AU9KzHaTQsw+Nb2C1vendbvXoCHwH1MMSPhhpe4Dcb6A8TDkU8CpH6p7DytuvOuWYV0=
X-Gm-Gg: AZFdTZdKi0fSgGIDDC/UInEVNsEQfhl22XsUZ1sD/JqzDWsoZpUOuf/KWwWLlrL8Kk9
	L2T0VXAjnP37/N2OPl9Gk+CPLFvYwWaeUrkoHVejySD6CIS5+Ue4r/DCwBH65hA4f9YDth2T3Yv
	Hr+sV5KmZL+dYGEzO/Qjk2+NHi02LFCNWwIrJk+a/p1YHy3Wt+GBZXv2lg8Ccqrt5Ty5xU8NVXo
	kIdnc6FaifZHV1Wz0wSfeTJYO04FQff1LISXHn65Hyw7s/10EJIgZQTkjFJ2JqnUi/U+JphiUcT
	Rsf6/K3y5c7eKIC1sZCP/ZdiWcqiFo86FWLjpFsCqXJ/C+RFOTofQGXEsrLYopAmnkfWrbmdgAV
	t9ZSRtc1dKKahWz0XsX81h2li+qHxrX/yVkq245op1igdPS1qp7VlK09GSP7vK5djuCFjraC7jd
	bUFF5hMv/o+38O+WidBZI/IlvT2PaBMU1EQxnTX84g1FFsYeR8qkFMxB/zz7o2hLEUibDHG4yoc
	YSYI0BsFwUbU/xR/D60SkbV/gKplfXO6OjS3Dq2rkbA0sYdX3EooTS//ti53nih/7tt/ivSMCCO
	mFLZ6u7bzzXiSUmM8FVQLxb3XZ9ZuTWQezOQtW8PIW4Egfdnx67sWCM8+rCjNqgMv1L1SrtT3uP
	/UXf1k945AohWAKXIeZqIPQCtnkUyIwZ5gljX4bWBZZNI2Y6qeA6P4Q6aWDbtrMp3E+2cpYdZta
	4=
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr782400355e9.31.1796204049312;
        Wed, 02 Dec 2026 01:34:09 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:09 -0800 (PST)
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
Subject: [PATCH net-next v6 01/15] net: dsa: tag_rzn1_a5psw: Drop redundant ETH_P_DSA_A5PSW definition
Date: Wed,  2 Dec 2026 09:33:42 +0000
Message-ID: <20261202093357.15693-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Remove the locally defined ETH_P_DSA_A5PSW protocol value from
tag_rzn1_a5psw.c. The macro is already provided by <linux/if_ether.h>,
which is included by this file, making the local definition redundant.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added reviewed-by tag
v1: https://lore.kernel.org/all/20251121113553.2955854-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 net/dsa/tag_rzn1_a5psw.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
index 734910156dc3..aab0ec143c77 100644
--- a/net/dsa/tag_rzn1_a5psw.c
+++ b/net/dsa/tag_rzn1_a5psw.c
@@ -24,7 +24,6 @@
 
 #define A5PSW_NAME			"a5psw"
 
-#define ETH_P_DSA_A5PSW			0xE001
 #define A5PSW_TAG_LEN			8
 #define A5PSW_CTRL_DATA_FORCE_FORWARD	BIT(0)
 /* This is both used for xmit tag and rcv tagging */
-- 
2.56.1

