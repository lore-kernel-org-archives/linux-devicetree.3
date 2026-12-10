Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906117;
	b=4WoqxDsHoYWWZ81DA8eCk6+ae5uUGoKpjM+Z8DJtbQWjCQTMZUlqXc0dm+EtUaFl/OaO
	 lzfVbS+ZSkS7p/QErsPSV15DaA1gT4ecw/N4G+VbPq0s6BH8Auy8FdLkca6Niup4TvBHQ
	 VQleVVxbC8wzAQgEYpRjvNMQfAPMxlE/OARjPTSOPpRuLX7F+v4DevwVagw57Maygtaut
	 jMb5ZeULSA5j6amn/uJXCHxCS9k94cUGojztsaGkzbiZIrHWfmPhnrEm9N565AFDRS+5/
	 u2iIrnWHBaS46nDFt+1XkH/ckreXp3fkEf1GMgRr1Ajzw7F5zGa+A/MO4GHTejZtYlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
	b=XZ+Oq+qGG7xuAVcBzPFGUj4zcygRKIW6apYJdEHG1MJ97GoouacI46m9uyv261xj3cbP
	 srQGj9A4mmXGueQ3ElpjV8NzGFOhsoWtMYjDbuuqwpOCcgpFtl8OW+jrIy19OSy6Luprb
	 FgLgKo1gvbw+8zNlCRWGzsnnjdFcjX00yh7HWSmGu/BRR5EsYrgUQ2bjq3ulz5BDInsn9
	 upSdaMMDkgw7IdpGNOgKKFqBfKM+01r673RRSArLGkJ6qcW/dD7Cg1xemUCbR9sbpNJFi
	 0WWdPJFWmkRO5RhOVpNESjaigCs6aTnNQOSwQnnhu2GryAvFoPNSSglNZgqwrTsEO7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TycuAUg5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95D460A260E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95D460A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TycuAUg5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso1951035f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906115; x=1797510915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=TycuAUg5Zc/RPMJJa3OntZzeQRzTtmcqMxqgM1cJ6LCBjEPQohTW8hvNEnloi/hFs8
         XIRC0jasjdqQ8j4cOe3g4FUo/B8mat4+VAYMfQWd0M77Qk+xxUu90ly6C1gAmjoIu73k
         FjCQMd5P8PAcDy4NywWHxuwgzDxa2vR9hWJ89BDlryrfjk7Asu841aHMMbh1Ho6D4EiT
         MKmxZYXITEgqh5l7i4CD5Iki4YgutJKIM5HV9NnrhAHI5hsHI3hxIt+KPTdCzWr0YMBr
         Ad35T0coOnIlzvCyVOuNdMPaqeWNpql8EHKwrxdeYm16FW5sCynVdNLlkFQ2OQKVEXS7
         leZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906115; x=1797510915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=I4FLn/zxoDHUb1V30mDHgh0E5nG7CpMQG0Oih7dGo5Z2eKIEoja/zLSqdg6ATA9D1J
         trjz2Ecz74FTtmeWVqNyI/B+XReYr1UKQNfaRYcoBAcUxYuXKyUMTRsyvXtIBlefOyFC
         zfgK4tLwicgTAaBLft7t+wiu3S4Mmnm1pY+lFM42GSdSyghKziwpNgKgKEf2mCMsU2UI
         T0kDjIpSdcOpHxKMEbwJnRujADJ0chJl7z6PkHYyqtsoCE0FDQoWVYEUeYRzVc5kEhOu
         MHnYLygkiLDQISboKmQvtO0TQpZgD8NwKxm9SFnJigMYWUapemKENyLzAcRWEX0irvIG
         BW/g==
X-Forwarded-Encrypted: i=1; AL+hErGMuXIkWjPKNA+xTAYXDwCU+VitC8hG5T1nb8t2KDovl59GOouDScj+Mz5LA+qfUGow6TIsMNdvO6IE@vger.kernel.org
X-Gm-Message-State: AB4q+uGbceuW0YZA2iIGoG1G9QcXvcboQwIKJ3j2p2fSFUoMVT9BaHGI
	wlaUpFeK16qfwyh87gqbIjR6oFsAZwSXOqvE0AWB7XOn51ZiBLyWs8BG
X-Gm-Gg: AZFdTZfGc3oARuAs9cqLxC169xKJAXOQif0/VPz6AUiGwghD6/P3wOlfbRQHm9CwMj/
	VLkX48hbrDXuRTKceq7DD2W1Upom6zzVSLIvIbExlB1rlnt+bitCxrT0TXK9Tjyp6qQhnVks9nH
	Kbj+W2+MCB5JDU1PWYO9eNeBKmNL/rh4G4YWkFxKPR4Ae4Jc0iaoUJRABSc48B0O2kRX7M8ZVh7
	gwvSniuA9HlpEwt9hWWht2g9PkKT8hpfRrknotY+bd7il86dU8lkDm8PnWiqunXwyCTq1tgRpbG
	BO7s02L3oh4luxsJeHPpe+Oiw/fhp0WUaByEJTewRy+4leig5pqRaMzb8Wb+4kQWek1ZG3dMqsS
	pKkQWHWMwBpxJw8SI0RdMCuPZrP9srE5knFdEcE3HNwkV6EIleYMBf36NsiNLB9kU+YOMMyx4U8
	yRUKvdQ4xC3WxRdcGJW0jhjdhzW9QrrHjz5pQPSB6d8NNErWTu3hNz9nUQHtP5nDPquByIb8Kz5
	xNLtpHpzQiJMz+0i1+x8yy6BSw7VvPsneRwZsn1W8YqXPJATGSuNTpreY0EH2y3D45FYv59C2Qj
	tY427XPoEz+HtFnTq+PmvOc7OGf8ahva7wmoHup8ZdlqaJcnBIUvdTTds/+q3wiQMXfzHmdzo4A
	R9rr5RK/FSGhRBmS4Ao2EQMQ8nNr8yOlpfw==
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr9913558f8f.48.1796906115067;
        Thu, 10 Dec 2026 04:35:15 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH RESEND net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Thu, 10 Dec 2026 13:34:38 +0100
Message-ID: <20261210123444.1105789-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..ee75f6acc2a8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>
-- 
2.55.0

