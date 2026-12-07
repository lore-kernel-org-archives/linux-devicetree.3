Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673302;
	b=1Fm/33XRXf5PqyndMRrEHWpUQYbGjI6EuyHDwTvHuXEkJMKUUxLwVgLYXKwWcZobjSkJ
	 4QYthMsZ++dIVDERNByo/FlBkIc4u0sfQZ7Y7gYGbK92sHIbiR+jQxzl3QpE9Jo3O/XSJ
	 b0IfEL1u+Hi0j6u3Uf47mfSTPgGRfPlCy68wjfG4l70MOINr/1avfZjhXBjWdVeH46W1A
	 OnvExdhw/DLZlp1X66v6Y0A7YReV8iAulpOjmIKAvCcrmDWF4CNGBE7uo7qJWm2bLvK9V
	 tXlwgQOcYGxK0yTbaEZPE6ismQEXFTo1zkxcrbVSdliH6z1FSFfOOfK6vGEMGtBom4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673302;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HStc2At7aQxLvdh4AMwHZHrIzcKeRRgwib9bQ4B0s/k=;
	b=oenL1LZG6WIRBokc/bLw9J0/IlM+XDK6N0WvLrNHllijhFBqjORjheWfRwCJuXGBrlLt
	 bZRJG4QWuFIWFzLhXJReE3Lyi/0yrIYviyDcVZ/tceU+CMoppJjE50OECSOhCrnriZVJw
	 s4y0R6h1XSbWAPBuAKDwAyadFoEYv4eDWBMUb41ejWJ7DehZ/j3+8w7w7WvLAmJ4dLYPy
	 j6TByqJnhOZoax3bB/4OuFooXNx3H78SPzD3Mnm9UaTtPqyny7y7qBkhdi4le5I59P3k4
	 XJE5YqXAOkpQiIg5DV/ERKkCJ/7Un0ENERdZLzOU3msSLjdM/NgH4hUaSaXkoWRAUEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2+0HCea;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A502606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2+0HCea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CEC31F00936;
	Mon,  7 Dec 2026 19:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673301;
	bh=HStc2At7aQxLvdh4AMwHZHrIzcKeRRgwib9bQ4B0s/k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M2+0HCeaRUN3pOMOLTkxHRqOL2uXeNTSNJaAwZOuLqLyWEVomOkn2roivYe6vo/L6
	 KSm+FxDNnFRSZXNXdwKEY7Ffp+hanMPh6hDt9dJiWSyOzGkNIMvHCBhkPfkOKtmKln
	 TTBd2iOcPLmKhVJXXSg9emvS70fsawbvtDjwjiaDJuBtPq3B2sJ3KRgwg7qU6BUhmQ
	 gOFf9U5jFYPg6FE3Oq18M+2wjGnHrDyHanoGHfF5MYlYt6k+Q34GfWlLG/ffUpgwZu
	 ppSH7RrgQherFWcUMlfgIT+3lxDB5PoSbRSrkfdAfkj+VXkpRGXFC+FMEN3NLPnzVq
	 YeMTdT71b4elg==
Date: Mon, 7 Dec 2026 19:54:57 +0000
From: Conor Dooley <conor@kernel.org>
To: Frank Obergfell <frank.obergfell@bytesatwork.ch>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: display: panel: Add youritech
 ET050WV05 5" LVDS Panel
Message-ID: <20261207-shivering-grumbling-73703234af2e@spud>
References: <Message-ID-deines-v1-0/2-Cover-Letters>
 <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
 <20261207092756.415080-2-frank.obergfell@bytesatwork.ch>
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
	protocol="application/pgp-signature"; boundary="A/ATXL/eaY8SIvLk"
Content-Disposition: inline
In-Reply-To: <20261207092756.415080-2-frank.obergfell@bytesatwork.ch>

--A/ATXL/eaY8SIvLk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--A/ATXL/eaY8SIvLk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcPEAAKCRB4tDGHoIJi
0v0TAQDwHHWPHyG5yXVFMCHWSRCmL+EcxJXpHKHKfNd4G49GhAD/brNgiKF4NVQt
Esr20NjLgutYOxN2mQbYT4vA3PyIsgk=
=8rJW
-----END PGP SIGNATURE-----

--A/ATXL/eaY8SIvLk--
