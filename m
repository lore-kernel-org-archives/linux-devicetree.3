Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300019;
	b=NdA6mqGGtyGXgBMQvrX/s7vATjtG+Xuui5xZJYV+c/h69V//cmTVBmxsIvy3tlnibqOu
	 JbfGJgLn8xCMXe0jXikhfJyFW1m3xvftN3ER6sURd9BtlAoQJvVcB9kvCgEZ3FgcuubT8
	 r4tFbKvDp4EKzW8UepUrV09UTRc2MMtqw3bX+sqCH1/Y7Jin+ta5HREvCQ/6qnHFcG/7c
	 j4L1AkoG8oW5Y8H8T26FDch9ric6hKnIMONWOF06Z8yCBLXCF6+bliQk6FV2wiMGSA91i
	 llB9L86r1fUza5RjMkXsJknBmnd9o8lYZVWKe6GzsFbt9vEv6+Wk/H/IsPvYCvs+zkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300019;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ajzHNE2APO5UqPcPfiGHZZP7gPHYRH78AQh9PefCK8U=;
	b=jj2nPBh+UwVnc2lr7nQ/5Dl61O6m7Q4MpJfZRW/Rdjngxa6WUNHVlxgIk5gXtIDKKHsH
	 Y1aVhReflTOlGCbngZUclg6I0HkxXiYRBM1EwnUMUyreEgtBHBFdhoZtF1U7+GtA3/NR9
	 bgOgHzIGl5xj6awaKUh0d5Mg2z0wVYF3LMEzitloFAcyJJGeHosfWgl7wQWYfj1BO8XGr
	 BtS/kbWGs3dx9PJV1ZlQyZb7TXKhOIOa5hy1SdXxRlFTwGwLb1hO9PAOlnRye2K1cg7Vy
	 fvWomOCPIL5ZC9DGkP4smUENY24SYMizc+awUIuY3Z1QoK2HGjXFvTtuBVDRjLJrjDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=kzsFeVWS;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42317606BCE5
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42317606BCE5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=kzsFeVWS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=ajzH
	NE2APO5UqPcPfiGHZZP7gPHYRH78AQh9PefCK8U=; b=kzsFeVWSHjB2/rxTjRRI
	kXSaoUHLRqlKFg3PSZgcl14+z/06nLsIkK5D2GETQhJjZE1xvHpcDJ9+y7vPF1Kv
	DxEyrE8oqw1WwhV88nxRmemF5h6uEnE8e9Nurfg5guV8swzsKGcqq6gg/EOROWxp
	TCGhE0t0f0JEL7lXPqRVEbUe6nlmkbDvELfUB+y/gGAVP0kn5ipkflqTm2tzPXbc
	gcj7s0HEMqIfD0q5snxuDdy/wW8z5X0wju4r+x0UeIP7wKijZyKWr6AAIip4T38S
	DpOG2mzd58QtNGhnveyMxMOA7g3IRAxndXT0BCnZhcblCKkl8VC5IB4nhP1DtaFj
	Mw==
Received: (qmail 273731 invoked from network); 3 Dec 2026 13:13:33 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 3 Dec 2026 13:13:33 +0100
X-UD-Smtp-Session: l3s3148p1@U6QwsLlhO4ZUhszu
Date: Thu, 3 Dec 2026 13:13:31 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-i3c@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: i3c: renesas,i3c: add R-Car Gen5 support
Message-ID: <axFc6yjgw9IR9ehe@shikoro>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
 <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
 <aw84UZfBtDJ1j15E@lizhi-Precision-Tower-5810>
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
In-Reply-To: <aw84UZfBtDJ1j15E@lizhi-Precision-Tower-5810>


> > +      - items:
> > +          - enum:
> > +              - renesas,r8a78000-i3c # R-Car X5H
> > +          - const: renesas,rcar-gen5-i3c
> 
> not sure why need this fallback? if new soc coming, should fallback to
> renesas,r8a78000-i3c

We tried this ages ago and concluded that family-compatibles match our
chips best. See, e.g.:

Documentation/devicetree/bindings/i2c/renesas,rcar-i2c.yaml
Documentation/devicetree/bindings/mmc/renesas,sdhi.yaml
Documentation/devicetree/bindings/spi/renesas,sh-msiof.yaml

I could list many more...

