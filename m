Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619481;
	b=zuOwyxG4M6N5WBdBbWJZY9SN73ZWFuRf73Ten3Us0cksjuynUUNFz5P0ADRYfkhZqKQF
	 Lbbw0OlgWJzG5ZifFj10dQGAZsIetBoPYvxql57s4xp1IhbPHEvhOBgfj44Bcl1HpE2OM
	 /2Eh87mjn9R/vMXLdJE4NwQMzCTI8ab+wOUTrQffuTChCa8b+3JT6CE+FXlQgzeSEc5Rm
	 Duj2wqnCJjG+maT/u1xdIOZ0XgW5Rx3nCgaa9DF9m1Slrt9T91Ia+HKlwUi548pgtDj35
	 IM40ZKhvG/SrFn41yRFvprv0gQU8j9ruFV8nVbM7vxk/uCwJNlVSypechfSzMwHfYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619481;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xMobrSjLYCopeEfva/4mHS0NddLBE5Vc0ls2uih/PEE=;
	b=Czz4MsWjkU0tFV+UhUQkV2WZgv2MqMLvMyCZtpDeJT8kzvvsP7NEIla226lykHamVJ05
	 EicYVAwOXcpWP3T4qbjpwRox7dSBqOlfCAUM6GPvn1QmGVvH4rDr+zEyEwP+g/q+XJ4tz
	 bcrzh0xsMtFL33RRvb5+3RkiVMmTg+LWLSf8YV6AgNaX7Sb5LXcWMp+Wuzr6g0PEgKFO8
	 uZuIAa9qyfNwrYWvtRQ5fUFh8hossN8kO/hqRW+jz8qfEzEu/BXqnyvDxbcUWxSkVVdQm
	 NLTkrFpVsBQ6IqqCL7KS9LYo5+dOzsCb03fOujZ/prbYALjxSGmYCnHQ4tDBonYz/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLEoiojl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDD3606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 18:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLEoiojl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A3E1F000D9;
	Fri, 18 Dec 2026 18:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619481;
	bh=xMobrSjLYCopeEfva/4mHS0NddLBE5Vc0ls2uih/PEE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RLEoiojl6QuKaf8w9/glsGUV14kmwdEg4Ujf+m1gcAfGWW8/EhF2LG50zUY4DTq2B
	 g0fVl7N/IlAJAZC5FG7KutYLYZr9sTyh49t2cE6KLUEerFrC8XPKhT/uIDYAcDr3vF
	 KPPV+zH/9amp5HujQCLxScUFrDjnhTG9hxycEeG27Vgqb1wi7eSiwQxO0aCWnEzscV
	 brBSLDT413F4sdxxPN8m/HsVEofcEum+Q9KOCUrokn+a/unApd0wv9H0mkPeLc1rSH
	 kCeiAYZcsDDy8B1sprPJfaggyEUiFi91YEIgm955aTVXJWXNFvbphbRviOufVpW4xz
	 gKdGWiKPvt9bw==
Date: Fri, 18 Dec 2026 18:44:36 +0000
From: Conor Dooley <conor@kernel.org>
To: ao.xu@amlogic.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/5] dt-bindings: display: meson-vpu: allow RDMA interrupt
Message-ID: <20261218-untimed-program-83de1e814a4e@spud>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <20261218-meson-rdma-v1-1-274311e2dcf7@amlogic.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="TobaypPxrBR3Lg7b"
Content-Disposition: inline
In-Reply-To: <20261218-meson-rdma-v1-1-274311e2dcf7@amlogic.com>

--TobaypPxrBR3Lg7b
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--TobaypPxrBR3Lg7b
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV/FAAKCRB4tDGHoIJi
0vaAAQCF4dJ/NSyDNzFg6DQa77Hef4Dybi3p0cok6m69j81aQwD/QGtDdv8pwBIQ
X4LtmGYD5D3DAhvL2OazSv7rsB5jQg8=
=oWMs
-----END PGP SIGNATURE-----

--TobaypPxrBR3Lg7b--
