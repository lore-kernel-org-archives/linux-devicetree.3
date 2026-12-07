Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668321;
	b=iZaH/1i76L3AyUIkYwgYOhxJHwkWWBmcUCXRcDDeowlgvzEKd4KP6PPN61ym418tYHSq
	 uBD9MuqdtsgvAY0IcItF9P3SPkznQ3Cg9gKy4BFlYIPcBzoFPcOZYIgIM1RgMvbihJBU6
	 vIoDAjPm9Zzx2z0I46/Ahci31pEMjWSSSU16DqfxrtxY45YuRgcRHhkbdQ9LGLiB7YfXl
	 7V2snsRrqBC9I4XHepmlhbka42l86Qdz3sxqpazVJgYUC9iCPVN7s6bUsL8wAJm7CHmA/
	 jNrQpkXuHh09l37Cif+6dXLQ8BQPxj42o8WJ/586DzJH9hO2Wykg4Ed8vshJ3Ega08g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
	b=S/L55aufRqIT45NsBp3xnQTOFto9TeEjXOEETtii1txQrrQmO951/hARtU7zandnsekf
	 xg34Dic51dVEjnzk6+NQyIug6rS6kXBL4pdUY14rSfm4lTZv9OW8eQPXMTeZTzszYDWGB
	 VCgSu4NsdUXUzvbpYXDeiuFySkirHmHuvjLzrIwRs2pkdHZ/aGrMXj1phy1oI+PEIZgrU
	 MkcIYpjNpNKPGeF0jyaXSzUSgpSfhQaTRe2KzyHTcYRzZXblISe5vxStcgg7yDwDzAD9q
	 9TMi9O37CSeL9FXLuM/8MCFWtOs2FLfc76KaowNwqbEvkSnwiiZnvbcV3Bd94Bl5zCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5AB606A33E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5AB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2929727f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668320; x=1797273120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=bUsBvVIlnNhwCvARFwGiaGiItSyoNf2kh5UZ/DV0S5hcXjoFx9lgZXPhlzc9+1Dwne
         ID19Hi70VViupj44NLA70C4uiDlUxDP/332SlLnkWZHGThl/2tO/BTEE4uVKbGXSXy9X
         8IcYnp6nUReWK7Ty9rj9djce5BNSgKxb463nX8xghlOJlTbCFxmYQumM2VqEet30ZE+0
         RrXTdFboavNL5p9R2BSdCq/9m1W353PQRsbAXpmxB1MQ0eafSxBiQwVEPs2GtD31epve
         2p50qurfxcIrqew7TGQfhJZ/lBX3AS6s2jgAR04nwgJC6Yk0GT9UtfJf01qY9J5NNMDd
         qI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668320; x=1797273120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=Sb248s5+Dzzp3OPPQl8HhiNYwYt6WIvVQ71fLfxIrgDz1E1eqYtHus96XHvfgKvKYt
         paIABU4t4LlQxfXCyoNI3/ZEm2duzAMtl3OmephJ7A3ZZITJnjXC717LpwMkIh4ryPSx
         LRNI/CHQbmnOVIYJlSCuffV0h7bungMvWzhUw+I+nIpPXbPTG3vFb/0u233RbbelGep7
         OTRsDWXVcZ86xypI/iYgrzJaPd86y/EcU4K0u2QeMzUJWxP82m46MFCQGKuTrA55DAWL
         wre1iIXZ1IQ1kqyBab7GsNXGVHGkH9PPK2UWg+3PdvkcDSYWX7uR5eLUfT156nq/PWsU
         Zx+w==
X-Forwarded-Encrypted: i=1; AL+hErH/kiTYjWHCR9Sz9kkF7gTgIWsph2pOboqfOFdWaTAGn1Ie7C9IaZrCqY6N77UTOY9PjBWJ2J+yqGYu@vger.kernel.org
X-Gm-Message-State: AB4q+uHOfFJ4JS/fKDKgeJYRw7USFxEYqjatZrdL7MHOb43HL6Humm7K
	7Gpe7VXgPTnJ1703nNnVDGDqbEcoVfUqONQ3hp7HSLsYDoXzmKZjZ713
X-Gm-Gg: AZFdTZdkQ7n1Du80w+ZKV+8sAQLCa3+QDchRBBGzw+ugPLcZMuGYKFSzN+ID97Z8XkZ
	nfQdfL+Z9tFNI79NW1I4Pl0w4JvxpsPLFzn2QTqwEwAKlYbIgRSCJ+iyBZnZfFhI+WA+2lpGAfo
	wKzg6iXdgjk3cpFFGMdP5T+R94LOg8xAmbL7mTmBXUTy3GjBZdTyRy/+pcB+i1JzWPkvnB8z9Yv
	X51iSvEOWYWgLMVqTWzFPj0T1u6/8cAd5HlYFzOq6zfRk2WfJHbrNFeeMmzntWKJkQfQo7PFqEY
	mLzivBi/+dCwVV2nR0N2hW0NyCuP3q2t6u3qcJucXg5wVolqTVkUcdSlgNGF6/vVbOxQgrDzr8j
	0h92QLjOfrU44jJ+s8kyhEPPkHgMBBJmu3Si1FE9aJCkCQNMyY2Mp0/BOrsucGSqA4Wx1GAUd5N
	CXtLLBKiUJMrWIFO7PP6MX7s/64PCqE0ZLGNXO42Ic3lu5pCP3MD/7dppcCGnvGESlvVG1lrpvY
	pCt4Oc7Z96aS6u7s7BxrnfZ6BQ96809caPswUPjSrkKQLhvAG5H1c24y2Jn3cPBbHOm5nYwhamm
	yZmrvnU18isMs9Cfm9KF/ej6ROKrZQV7wQmVS/p29d4ISOAx0P2FfXxEJPmph3Uy
X-Received: by 2002:a5d:5f04:0:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4d1ebd95e7amr20635674f8f.42.1796668319683;
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:57 +0000
Subject: [PATCH 2/8] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261207-t2n_bringup-v1-2-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=851;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=T5hhoUONAhw8DX307eNEIUu18t1Bg2aRuq8uCPSlwhc=;
 b=GjlSqR6SyuYy0jd8s0S39O5XOhFmZqu2uxGBgBX4UHBF3xB6oMGL0zDwbHkg7ckIB2gf6sx3B
 3Ph2oTENS72A5yrSuow5yanvDneiBBmu+L9994x2NPUbqLPfAASbgWv
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/soc/renesas/Kconfig | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 89cd60da03fd..d6b8bfcc1d9b 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -390,6 +390,12 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

