Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744669;
	b=uZHK5PzUZ5NBgjmNzQI5hwhMR3jfv6lRSZHJS2uGWBXR8GtrjaRpV4Vnlv3dX8ZMeb7l
	 +vsIOoBXmJJLFGfr3Lct2HT3xFTVa0NYKgdqNSysiTy3roe7FycJFBl/6e1IINYwCcEqT
	 ZdxcF8o46kb2S8NB2fUcWzJtNfucWVCm3behGldV2uLc/HEKXLT4wq24yaWhYBksPhXiv
	 2iquQd+GIl1bgPwfqsjD+nriSSbn4GCX8pzJCljCfdp9XzxoAQC2S+lir4LHSgZfLIA+o
	 raDluRQivqlADe4nRHSYv9D/PmogJdsm5L3k0HRxbhlir6M12vD2XGQNgEM+HEeQqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744669;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=fWIo26ImMPDm+quwG8uT1QKqWyeYfnqJBr+O5P7idKE=;
	b=tgkAvoC6I1IqzbhK2Ub5Ku64wdtVQY/EXNBF5+ljtyrl1PUQcooUpiDma52QSP6AAR21
	 uULuUouiqZlCPoYDtcn8tooApCCH+NiOTzw2LUQe3DfoIaFjLJ0m8qPPBu4pqaEuzGnXV
	 300lIb/r1RaUWMcMuXY0sA9pcmnICLU8dZwr3PaX7vo8HsLz7D/rufEvwrJEDFL+3h8TD
	 Y4A9zWrI2KRSFFzqER0B0zcx2lY+sUNviUsExM9BeiQMC7N+/DX+cUJZojjUsSo75zM6i
	 NoJ9Z3a7gKvnFzUdlh80xgTbGQhgUlEaI5cnlMZAwoMmwEyro2pgQmQbuwRdWoZUgig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZyIdaTKr;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92E7606A685
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92E7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZyIdaTKr
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id av5MxUhmKyb4YaxMixur0s; Tue, 08 Dec 2026 15:44:28 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axMgxbDsrdTimaxMhxm83f; Tue, 08 Dec 2026 15:44:27 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1825dc
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pcl_BSsBmK9Co3tdVogA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=fWIo26ImMPDm+quwG8uT1QKqWyeYfnqJBr+O5P7idKE=; b=ZyIdaTKrFieYMjsgIrCuTRUBJm
	XWLHI1FYhdpD8k3UvCD/2nIhBCOgp0M2Rii6uNXF5QOXt8jog6bBpFko3yhCjEipbUDwp1PeFPmoO
	RO4B2ce9pONzNF6NUDR7hjf2GLytuAmfa7lSVKUG/o3Gl2y6Kf6SJRLmyLKrj53TV2NxW0yQEHr10
	k9kybGeD9SYLfBqmT1FE6SvplidJgn0vevWCk9xGpWJH25r8EpAwTDH68lFe8G1dMGzN1BEK6VbEx
	yrusgsAp9cglLvX7MpcXJBqz7JqKtGFKx2gYd6AZNTH+tZ+bzALE4eQOjskq9cIx6jMK6Hvq253Wy
	Jam6E34g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33122 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxMg-000000004Kw-1tK6;
	Tue, 08 Dec 2026 21:14:26 +0530
Date: Tue, 8 Dec 2026 07:44:25 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org, Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: Re: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733
 compatible string
Message-ID: <11fe4660-d453-45af-8530-45c0b3b09189@roeck-us.net>
References: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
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
In-Reply-To: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxMg-000000004Kw-1tK6
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33122
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 48
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDklfbf8/f0yE9HjuLn1hRIfhB1HwYXRRdwW3vlZUGMJC9VhIig8WZW1sQrJjR1xEQCVaNcjuEMj/J09mRnCiQ0bxtMTkVwn3tDz6Ll0f7P8InUnntbP
 LGm5DYEjiQ10k8PviKLwhDroBJgSVwgPMctFuZsZOaR3cVceyJZRLcYMzAF9RoG/ifGzWdLiJA3jelLtuExbuFNrSfm6Mg6J0fIk9cSVBhkS5sUkq9st0Xy5

On Sun, Nov 29, 2026 at 11:21:18PM +0700, Nguyen Minh Tien wrote:
> The Allwinner A733 SoC has a watchdog compatible with the one in the
> A523: the control, configuration and mode registers sit at the same
> offsets, with the same key fields and timeout encoding, and the same
> choice between a clock derived from the high-frequency oscillator and
> the 32 kHz one.
> 
> Add the A733 compatible string, with the A523 one as a fallback. The
> A523 entry is already in the list of IPs with two clock inputs, which
> the A733 watchdog has as well.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
