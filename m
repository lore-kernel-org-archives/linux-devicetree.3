Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247997;
	b=togzAGySLm0sYtMfOlXYCTKGB2M4F6CGsGS2r09HViYf6qk48brFpO43YeRqrSYlYxZr
	 a3JfQ+a+vnAzSuskmurxBaz7Byhj7JaXfK64DF0z0ClHyWzPeE7CP3cg2hHWRq/+y/CMc
	 iUR1rRTTK7QRIkbEr6z1TpArqV/vRvXyCSiHqDqMq8F2h3rkRXmMmnNpsfIq8tmwhZAXy
	 41V6KYxpI/C782gaJTv98DqX4wbnzp0c1ATKj4zxW2NXxUSDteKxN5brY/RV3+bkwZnnh
	 bD3aIq1bg1JN9RlKHfDtiLDVk1y0GDf08s+SMENzmdt8L/rPnRcRWRFeeySCoO1hMZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247997;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=RpEZ1LcmPRB7fNsto7IXNIHvVWwoC9ZshG1sTQoEHSs=;
	b=xQ2lLYo84E1NohzN6A/pTi9LOTz1wvjq4w54Sqcafn+jPRwsfKJ8SUHrMxhwjv02m8eH
	 tFAPZxnJhn5yT+/m+/yNxnO/R1zwPAOMcomqLHfjFC3OnomKfI71SbETkPB5Gw03meorW
	 Qm7EzgSqE6GmkD+SOXivtJ3OeWt/DLWF55A8YsOtJcUT5BLW36wdp2q5KkeXw52IDl2Iv
	 YWPQE329Lz4gP0EPtW0bHJU8NhLsOmFn+3DfQcocDTaJ4ncnzzzRMm4Kn45RbGOrjpSvk
	 rtWho+RTbo5dBj5nAqAe5+nIr+CHv0/48RPMXmv601kLsWLSHFFIIjzcSitTTDM1c4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=blZg59WE;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB7C606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 21:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB7C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=blZg59WE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:content-transfer-encoding
	:in-reply-to; s=k1; bh=RpEZ1LcmPRB7fNsto7IXNIHvVWwoC9ZshG1sTQoEH
	Ss=; b=blZg59WEk7h6M5XyouCjY2P4TVCRt44c7GyPEEMrhlW4NmubEiZKcGz5p
	jngbA256R+TYbbNEhUFcMY3O0+cLTkVAVz6USlAW+0vGEaDzueWmvqTG8EB+kK5e
	W21CUnN2m7xXe53z1YjL6CnCPKdgiAEjOzyUHTrbkysLZEiqnZqbJsxRvjbO8VmI
	2xGhllJ/Be3f/04QWaod+3k2SnHDRUULPTBWHRnzsgqyu/mqy/hGmhw45DBBMAwS
	N7xmTZZNKaEcj2xv8ng5+T56rDaO1H5KoqGJujMZijJVI3ZMAOG6LEYRZzAG5NDj
	9S8GtvW+oKsFkDXdZbE/KBtRphPCQ==
Received: (qmail 931694 invoked from network); 2 Dec 2026 22:46:31 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 22:46:31 +0100
X-UD-Smtp-Session: l3s3148p1@nNlzk61h4N0ujnvT
Date: Wed, 2 Dec 2026 22:46:30 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v2 01/10] dt-bindings: clock: renesas,r8a78000-cpg: Add
 remaining PERW clocks
Message-ID: <axCRtqqP039bxLS2@shikoro>
References: <cover.1796221861.git.geert+renesas@glider.be>
 <5d312e7e9801ca97da58b2d09991808cef0533e0.1796221861.git.geert+renesas@glider.be>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5d312e7e9801ca97da58b2d09991808cef0533e0.1796221861.git.geert+renesas@glider.be>

On Wed, Dec 02, 2026 at 03:55:17PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Add all remaining clocks in the PERW Hierarchy, as listed in "Clock List
> (PERW)" of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in
> the R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.  Include
> comments for already-defined clocks (which are part of the DT ABI and
> thus cannot be changed), for easier comparison with the documentation.
> 
> Some of these are consumed by the DMAC, GPIO, I3C and PWM modules.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Didn't check all the numbers, but this resembles what Geert and I
discussed when he sent v1 internally, so:

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

