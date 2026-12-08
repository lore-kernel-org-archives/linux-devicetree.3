Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744796;
	b=bwfrrpyskMnwbtOy7ObMCoU9ft+hqmeUj74dgeKbz7dmd8vz8GL75y9dpHH3nHBPpu1V
	 nveUP+fKAnbi4ceanFt/PqtN1sB6Zr9pOpOvU5vU1SjqB90+6RKjVGBcXpg5qedN7vum3
	 xCex5gIuZtPRvcO6yOBDAXJJ5gxvT5L+nE82JUQy/G4KC/Xf20l9umGn04uJCiXvUrniU
	 OGUATgLJx+a6lId3JiS25EO7Yv9g49x2CmEiYEeL8GcDVhBTgCpdhcxBZiW+eajppXpRZ
	 k3o8IyminNw0TnYxufF4YYr5RQGBVPfMSIO3DFXErUP4Iaglvlhl3w0oj6jHt6oD6vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744796;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=TAUGxe4S+9vOCO3VWbjPi5I9C9B3wfQVWC4ctXQyzVU=;
	b=UhE2AohmPZlYXfhVgkPKV/GHDJwJnnZ9bWhsqauF6wCipwZZFIOdkUoPD0sX3NFaKpg7
	 bELSw9R0Xcwvs82eArQ6FiPoBPJ+dPJeO7m0d1KW7cMaMJxI89LHBIwDKUtRuhhWwPvMt
	 T9YT3dWlR82aBn5D0+8ORG820dd26la/u1anTK/yV1R39szvg5kUydZ8uTSBjGDVWdW3M
	 ROHp1XXqtEkY5QIZRtMaZVDqLsmFebALaLIeqSamXva/B/F5USnV/QV7ACt0tqqQFrYJd
	 2ZRXIxMac3U/suiv/Asen0D2OUr6dL1fDz1a881Nn2CTF4zCDLnif+aDUz4rwJq+EyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vxpg9aMt;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B01606A680
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B01606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vxpg9aMt
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id asvWxcki3AR1iaxOlxcoU4; Tue, 08 Dec 2026 15:46:35 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axOkx7zX1ZHbuaxOlxJWE0; Tue, 08 Dec 2026 15:46:35 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b18265b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=sfOm8-O8AAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10
 a=TvTJqdcANYtsRzA46cdi:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=TAUGxe4S+9vOCO3VWbjPi5I9C9B3wfQVWC4ctXQyzVU=; b=vxpg9aMtSYXoNz/zIFXX/qFpEF
	PRbGCgApk1hcPkaWQi++1CJPPagsw3YNaWLtMFhP0HjfzkgewARR2ITv1LpFWDhLFt95S8ikXM9qH
	oL7YvVyCCQQzXD3jh+jOy4GTND2lFlF/Veps/N2QXGz0p4+QjLaOGbirKKbc9FOtXEeyUSHEHli9d
	ajL5F4Ufwzg4q/FczimTCJF1bday52mM1p372W6Mu/NxQn7s84Ou/gEoQXWcAvgmDvJv10/8HSGO1
	m5FhxxHvQljnuJcfg2Fo1EfF+xZLYDVaVgiYJarIaQwXaG6a/UHAYHSzhebP9m6aX2gTqrGS9vVYz
	bkiKWL7Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38690 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxOh-000000005BQ-11Vq;
	Tue, 08 Dec 2026 21:16:31 +0530
Date: Tue, 8 Dec 2026 07:46:30 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 3/8] dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
Message-ID: <e7b251bc-dd3f-4902-9026-04192e7e10ee@roeck-us.net>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxOh-000000005BQ-11Vq
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38690
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 72
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIyZKRdw/4wtxDfl/aBN3b++nXMzRNmxsilp1HKexL95W0PunAvSS7DVkQnotRn/IL7BxQ5nSZQUd3YRJWGef7X+0vUht2eG5FgV2N+e4z3Ag2bVSK6V
 G8AbCGjuedm2fmgbNIcIPz5g8tpVJs+7GCjZ4Wl2aCPr5E/yW2wIDAcsfy2og0b+IUKzD2NLulXQ13eIzD8c0oAK4RkTpLMQfDdjCbNYv/Xt1TLHlA8YGHYR

On Thu, Nov 26, 2026 at 02:39:56PM +0200, Roman Vivchar wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the MT6768 watchdog and a binding header
> with its reset IDs.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
