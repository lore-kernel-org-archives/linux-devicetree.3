Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248042;
	b=x64Y5lDMhKdrlJ3/egIBISUSwwJNVXYVK95ZQSi0xRg6otPlWBAO+RZbuz1v8taCPatC
	 V7M/VW337VUAvhOcHr3TCANXcaGx1srfg2OP7a6/I6aLdOse63vCqDfnxvOMCx9n3RHOg
	 NCouswJiCWWTK/qE9vOA1CGXxyeA/HNYnaX2HzJV2Hw0TkSR0zAuf8fWOUy7B6NbaiQR5
	 FGQbGzWQBoR72/VsV+g1t+wC7mph049FFuAGk01axfdPIzZj+I1tpeo+D89crUrEgbMUH
	 klGMHnNBGAMnhloKyRS97z68HuBb6F0EDHt+XhmYaw5bt4n9QkbCTNSNxXiNLNkBc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248042;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=hMTEX9GLTROvDfzb3Q/+fA7rAvm8bCS5g4l4FB5qYSI=;
	b=AyLqCCjo0vqxytOk+1HkA2/aBX7oR02CFNenVLbhMCEYV2wRQhWWJU5NSWQtYpVhUs50
	 eoPP07WhlL5OwBk8isODxfD2HmP3UH5/6DsLVwRNDdqfmo6FIsdx6yJSPUBOymEAvC4c/
	 maYg9uD0SBM6JiAUNT6EoYxfmPOnC1QMUNeRpqmTKbNtQV9wmmgkzKoc+o1ESrAhRvewS
	 dHLqDPgBWxfSBfwsIhqjKpRdLe8NZNawyGR8ZCsqKSZhVwsSJMcyVqQPPOXlAS1HhdR8o
	 PaxDL0xafTs16vUiOPsnXjhPPEKDfyFGPDxih+/xk4IgIKxuZZgR141ov7iMR1ejkdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=knkz2SWY;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8E2606A339
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 21:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8E2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=knkz2SWY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:content-transfer-encoding
	:in-reply-to; s=k1; bh=hMTEX9GLTROvDfzb3Q/+fA7rAvm8bCS5g4l4FB5qY
	SI=; b=knkz2SWYpXMKr5af9m+d6bBz1QiE+kfT0Dv/t8AjTVHG2X42QS6X4QuJR
	2LFNHZPVyFozXjWoOI68uoCQHP1gIJ3N1POwoPIlhnk7NH7hYPWoww3KXfTwohnF
	jIiNAkFvxJX1XKU59RATkIlSMbvmDSJTcu4qtgNFCnKemP/+wdpSgwxcGRj3vJGI
	0ENw6rr875QeVOiY/8D1zrYZCnavZ0EK8QsMJ88oh/2r8nNabSqM9vV6cCFU8Tpc
	Ro+wOQqHH8/cjsyCnUM0OmlkCE+UnwUYAKN8XrjIEZCSfdTcSlHB6HN2F5/mGRzE
	JAJEIUVbcPczQAK4mHbWjT9YA/69A==
Received: (qmail 932030 invoked from network); 2 Dec 2026 22:47:14 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 22:47:14 +0100
X-UD-Smtp-Session: l3s3148p1@yhYAlq1hYOsujnvT
Date: Wed, 2 Dec 2026 22:47:13 +0100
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
Subject: Re: [PATCH v2 04/10] dt-bindings: clock: renesas,r8a78000-cpg: Add
 all HSCN clocks
Message-ID: <axCR4aWUet0cvPZx@shikoro>
References: <cover.1796221861.git.geert+renesas@glider.be>
 <81fc0d44c5d1549ea80e66a28f39e95ce9549221.1796221861.git.geert+renesas@glider.be>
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
In-Reply-To: <81fc0d44c5d1549ea80e66a28f39e95ce9549221.1796221861.git.geert+renesas@glider.be>

On Wed, Dec 02, 2026 at 03:55:20PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Add all clocks in the HSCN Hierarchy, as listed in "Clock List (HSCN)"
> of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in the
> R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.
> 
> Some of these are consumed by the GPIO modules.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

