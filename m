Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624496;
	b=f+LNu/pYLA9fSX8mQrYxJpjPujc0dGu10bNm907HKnGS0YpBIjFflXqIxhIT6+0LGsC5
	 EBka+nEPvukRyDF0nPGMI93Eg0OayjrrXmRJ7Vs7pEqKg1g+av89MYu5wKphiaQtTGGa/
	 uGVI/Nrb8AFE3WZO8+TScBjU3mkB86JAcbWxodOvFwDRLkTEhDXXdG7X+h7L69Tnl/9L6
	 1BX6vlfW5fWfHKEFVmzjLx6UC0mU89FXIIaZ2817TDPQk6z68m7fsA+HdOjlLz2o8vMkE
	 syLX8So4C0uiPFyhigLRPKV6wnLocw804ysDG1+2L5WkZDQMMOaf1sQZT/9WVKqWxYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
	b=UPCuGvdbaK/JCWb5BxnEPXK3HNI9wktqsY/qsF79Uihn+RU/otDQofjmuv3lWbFczNeY
	 G6fmFl7/fiOdel2vZ28r80sqxEu+t+czPIK0OCakdQxXSI2R4y/AwiYsUM155+08e3Hzf
	 iT7rLAqIGzPpZqxUnAdLCaRF2xfgq8R4REb6CgSJXbugUYaGc07hdfdVwFAVrAEkdtf2r
	 6/22lg1rMJc+KI3lerhc9sZ7ACea9JAan2L1PmczpnM216PDUg/PLimnN3p1QLDpp9OWF
	 sO6RH6yP16XMSz5QHoyjxM0z1PhpfrKOpySava0rJPiFpxQ+Pq/WP6Bqt/KYW3OW/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoVKPUoU;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D740606A680
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D740606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoVKPUoU
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed488691d9so780660f8f.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624495; x=1798229295; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
        b=xoVKPUoU0HvQs253TjOfheNWtCuW/113uqmt1AMfxKlPf86pKYk4oMcmJKr91QtVjv
         HRklstx4HLv7frlV8ETRbR0vp1z2yH9D6xrqN/evBk2akzyRXpBRCBNQ++9gDJUUCO56
         0wMjvvkd/YBSEbS843Mk7iRrTEbQoNPsHo2YJ0SW1lWl0kly3l4/eYJNmItvCIQOqzVM
         Dsc0Q+ujP1NdEE5haCoQgACccwKNZeSGN9nogXR9ZLtccFmnx/TYQs3dzwLq9ZG4Okbz
         Ku05JO1HgQsnjNUjQnNLGsigBs5SkBom9KbOKTa6ezMGrUqgLtdoAomCbR6vqj7yhJj/
         h+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624495; x=1798229295;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
        b=qKG/gDJgS1fvMq9n+ATPfXWGGRqT3w4emK2myKO9RSyOwi/TlnRXUQ/GyGfPFxy+rc
         9/iGI8Kn2K/AMfH0vWcvIj5TGuHe/gkgDIE1CAUh7u/5MX4EgIWySOBAKr17ea/km/XN
         ye+lh5rP9DbOOyG3YmFw8auz1/sjprw5lcDPC8C0MB1IeW+7nmdl2CEb5u0NpNStvEBY
         bpih6zPvisGPzwiJGPoi45W6wgfJ7W68cQJAD6yuqLDzkkqhqAlGCSvAwFNd8wmJMwnG
         ncV9bRry1PMpbXkp/d5a14mfat2en3CJ5XeSLPO/TtoEdJT9rSxQRoaiXBrelS02z/4M
         txjA==
X-Forwarded-Encrypted: i=1; AL+hErHOkvnP0+tG+XrFGDA1D+Z5LCUZxeaLjfrylx62qQSn/8lV5mxRUTW076Zf7vtTJdi5rSMpXVTlIZtS@vger.kernel.org
X-Gm-Message-State: AB4q+uENVT1whTHDYFTE8BJYMiT2kDvkSYC9XFo7rcQ5jdhdh9V/rIVg
	7ET7/d1PDepz/L9kR4thY3toHhuFF0EyIUno4xSTcEcF51DX47iKbzXk
X-Gm-Gg: AZFdTZdVEkle4s5r6/DADiCOjuasXE23QPOPk4/AFhwA4J4ejZLKSxjToPESmvBVkj3
	nSIz868MelGOtIuBbsiPvAp5FJocdZYeBCMgBON+5tz++Dk/mslwWm6AZAb+HUeOAVDVpbsv86n
	cbQ1t6XHF25nqchPw0RyipYP9ZhWnMPs4VGdUzGJDzTLUw3b2TD7V6LfI39cd0zB02GEteM0TZw
	gfJ8SlYK4OHB/8whqXQ/9EMDOuccHgUrc4sj0zpoTHQ22Mced2ZASbta7lia2SJpYLBPRdkeWxt
	XOiYYktTm8HyZFYemgp2/CcKv84Y9Up7ayFN1jryPEh6ITFObkZ28oA+zy7doOygdG7kKeKGBfb
	+8HVOqUmf0rhDedAKbpEQ2/12oS2B3iXhYBXutvT3rELUrOxQQV6s19Dz/I1DXAjHZTlJhm2Xiz
	vi8maOF+sQkFfPFA2uT79mPPae54Ajsth5NDAXxNrglbVyU3kDBj06rvgxoMNiZJlYRw/CNWZTu
	eHoee3g4G4FzFc0n2jBOkiU5qLp9AIZaPeE8WU0ZEWkBuBTnaLwL0hxcHj579pmkmIhlihZ17A1
	AGDLbgAdE/41/yX2fxDiIbbVa4gJWACIIJr46Dp1nCLKRB7fcWM7Me8bySVfZ/0oCaZDvM5E/r7
	XJeiXNW3PyvA=
X-Received: by 2002:a05:6000:230c:b0:4ec:fa6:295b with SMTP id ffacd0b85a97d-4ec1f76f589mr11332255f8f.52.1797624494660;
        Fri, 18 Dec 2026 12:08:14 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:14 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:11 +0000
Subject: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config
 symbol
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
Message-Id: <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=1679;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=FNkrd+/wH+j+/nBJuShfO3KRzdgIaTjU+7GTMFuOax4=;
 b=1ZLNjdX8SKmDu86SHha8xqgj5x8pE4gW3rAz5NDOCa3W+rHgIkG0+RN1Z15K/EMU5xI9y8KYX
 u9VAOP+6evLA7nQstlJ6YYsvoBI0cytRmeCoZLFxSZhqGTpTtSs0RJy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
selected.

Introduce a hidden ARCH_RZT2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, so that other SoCs sharing
this IP (such as RZ/T2N) can reuse it.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0a0aae447005..0853fe4919aa 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -64,6 +64,12 @@ config ARCH_RZN1
 	select ARM_AMBA
 	select RZN1_IRQMUX if GPIO_DWAPB
 
+config ARCH_RZT2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZT2H_ICU
+
 config ARCH_RZV2H
 	bool
 	select PM
@@ -448,14 +454,14 @@ config ARCH_R9A09G057
 config ARCH_R9A09G077
 	bool "ARM64 Platform support for R9A09G077 (RZ/T2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/T2H SoC variants.
 
 config ARCH_R9A09G087
 	bool "ARM64 Platform support for R9A09G087 (RZ/N2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/N2H SoC variants.
 

-- 
2.43.0

