Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923780;
	b=vSXGlC2nMVW9Xg0PUOIIdvODEDSHOcuDUfFVOyeunQ5M5ImwaHEdP2c/hQTgomRoOLUk
	 c/H+zo5zwSH1zVJoBmewi03hRgBfpBM/fVnpm2nulU5KEk8CcK4ygEcTQornNm6QGoppx
	 IAegSOi5qRI02TdMLmRe0T3re+5K0N74thVGqXHL03Y4JNMkpzqy0ioZSTZzv4MU7xWyn
	 E3RihiDJte/Yo5mDbOUN//Gd9DlTGAXClSmzDTOyVBPpXewFH65BTWEGQwxEEwCuHgaHE
	 L4DjRoy8ZNqE4xkYGbnWuZqpPFX5nPDxRSbR4I/DlXSb4bGDAWW2J9RFo868TJpgh0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923780;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=6ouc4zzYAwajYl896MzCuVxM5EkgcHEUKqoUT3iiOOs=;
	b=MZc64jS7HGRG+hQudrwPlie2pWmyChcdA60WYaUVngwPdLxXjGpugt7DOdWHQesJSg9g
	 cGfVdRqVE6Yr5bmxX9tckhgCmDLLGMNaff7nfyh/o3vThN84lGzASgYTZ9pJC6tjAr61E
	 z6DEIX7Nmf3u5JrMcUU/rlNEDQHbGs3tQF7hLD0AiBrxNP1TQtRzMNjNmm631bCfygOFI
	 y68rwE6Gu2tbOgngvMqQYSlTy2h9VNY9HoPmWDFz+09srXvrFdTDJkDp7fh5VXa8BpbJd
	 65FGR4YDxOpl/hw61xZXG5xCosxM/tTNbY5yrGqwBj+sNuEKiLn9VEeTf7qWYhOjvuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FpRDzhEb;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B65606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FpRDzhEb
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id bfcoxg9MDyb4YbhxcxG7Dd; Thu, 10 Dec 2026 17:29:40 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bhxbxLKGmYsqSbhxbxAl0D; Thu, 10 Dec 2026 17:29:39 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b1ae183
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=lDvSY8DyhF8K5EzcO_MA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=6ouc4zzYAwajYl896MzCuVxM5EkgcHEUKqoUT3iiOOs=; b=FpRDzhEbhyqyJA+GEhooaci6/7
	fWyGWymT6YrlajoWo5buzeW8GeMiQQvj2wRqpSVXu7bMAlmCnKKKfJQFjXRYTAB3irAzMQ4fTTLz9
	s0+4A6P0KfCLIsWrfmZgvFe47szfS1Wh+NlIT0XTCI0nfukKtR85poiQnPeZh1iQv+mHVNq1CUJ+d
	xUr/utVm+aCquOK1DvWHk5I+55URFYHH8OWy7yobamzcapfQDVTO5fbBNH1EpgtM0pXZHHSK9wZTK
	jn0wPLF07336Tu2tGIMV43f+IyKoLY80DH3Bl29WUWhH2bXocsm4lDibrOKb/r/gUqQjrPG72blpg
	51aR6d3g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:45326 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbhxb-000000044i6-0Vjm;
	Thu, 10 Dec 2026 22:59:39 +0530
Date: Thu, 10 Dec 2026 09:29:38 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
Message-ID: <4147d54c-4e49-4cf0-a84a-fddde562c17a@roeck-us.net>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-3-emfox@debian.org>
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
In-Reply-To: <20261210085155.7-3-emfox@debian.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbhxb-000000044i6-0Vjm
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:45326
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 28
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMOLj2w9RsctF4t4a51J2wc3JGRRp647vkUG2hMM1ZZr9Ty5lefUzPMZ/6ZbPfhWHQK5EGhhD+md+SNdXteTY3yv4+UVc95OT9W3G08+3RS+WeVugAmC
 SE5pn2GuqgTuVdZMRL2ltZb6zlYfX1G96RKbGDfBUT1nCRmMmnOPmOkxVXRDgG65FHrz8IjSPzX8KcM67RHvGKapTPGAKfD8/gthnmF59vBq5+sJDObJ/WDR

On Thu, Dec 10, 2026 at 04:51:55PM +0800, Emfox Zhou wrote:
> The block sits at 0x1f006000.  Writing 1 to the kick register loads the
> counter and starts the countdown; a zero timeout disarms it.  The current
> count cannot be read back, so the driver caches the timeout it programmed
> and a ping simply loads the counter again.
> 

That does not describe the driver.

> The node is already in the SoC devicetree that is under review.

This would be appropriate for a comment, but not for a patch description.

Either case, as has been pointed out, this watchdog is already supported
with an existing driver (drivers/watchdog/msc313e_wdt.c). Please add support
for this specific device to that driver (if that is even needed).

Thanks,
Guenter
