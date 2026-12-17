Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539365;
	b=gidkf/N0iSlqrnjKdVn6UVS3CT01P4eAUpZVAuJMp3YQqhjZtaQNlOTc+8pe4CmKWgBe
	 CSbH7noLJzvgCcb4adgOtFROMyUf67ZrYhIQuXn7dXjwx53Iu24/vMFkZKcjp60C2AVio
	 SqHuEBrMPi6yUJ85YeVrJA0SaHNR/JYNsW61/JauHaLPqcgp7SXVyfcKNTxcEMTmplIDg
	 E6e5NFyzTKEhXl1BINUQGZvvSCJMiaQZ5YuYjrY3d656mPWEG4vZo6ipxYnTRmVCRfFMq
	 66tDwJpi9mndyqxjAGrIvtqZz/usq3rmSxeokGhSYZL445CF4WY7NiT+rJ6DJ/jlM8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539365;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b8Wb934ZlwJLM4GOL8AiFrpfaFhsPFPkdtE1do1wR9A=;
	b=LG1cnxpzvxBYxozPPXoBfe2FyXHVMDxVdIHwaocu85m9ixF4kZUGJZXH9xWyN/yfAcGl
	 Hfn4iPphgG38kwUlR9XMoQgzE7f+muAHI21rYsAsWqnZVOs9MGr/lE69x8vhSNl+8v6QZ
	 w7R/fNFhZqng8hXEmbvuTECuhuSVkmTWzMJHs9Zao7pvCAWEWYdHt369udzL67tBa/y68
	 F+RXwF7AEd/fh3vmyCUHllBoqHv8z9W1bE0pgDMUyax/JlraVSiiwRC2uc/qkrd0yvp9Q
	 OcORfLG7GQET6XpLyclnkzFg0c8VoHujZIkfvYRWXeFBOTtymkdDq8OlAQUlf+PF3hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTQsqJor;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A148606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTQsqJor
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF821F000DA;
	Thu, 17 Dec 2026 20:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539365;
	bh=b8Wb934ZlwJLM4GOL8AiFrpfaFhsPFPkdtE1do1wR9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BTQsqJorUi6CW/JUvWCeEehwPzZta0OyRv6B/sqVHQYsVHmJyE/EGDj1aLl3flmT3
	 oassd7sfZw8o4HI5Lf+SH0H6d6nrhOON+Txt2GdDZGSCDjj7PJ4dUNyJYZX33AHDJl
	 nExwCGQhhOSr4MLWuhjmxdzCsy3n46ljOdseBMaPSiGdUXx5Hb6dHARCBuxJgxlxAi
	 X0kb8L8jdJxmeyDVpheOrG/I1J/ntYyKndiq8nrQNeKtyjdEWkhztr6IoBk3gb9aNE
	 cd3UZzYY6NWi1sAwi5rIwKR9y2Rv/vlk5LsGiN9CPdbi9tDKzaJ1P39F9AT6jnNjUZ
	 W1i9Ksq45w5DQ==
Date: Thu, 17 Dec 2026 20:29:20 +0000
From: Conor Dooley <conor@kernel.org>
To: Minase Ray <nemu1.2500.o.o@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: display: bridge: adi,adv7511: Fix DDR input
 clock value
Message-ID: <20261217-unlit-precook-0471e0afaebf@spud>
References: <20261217-adv7511-ddr-v1-1-3ba99e0a677f@gmail.com>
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
	protocol="application/pgp-signature"; boundary="w5xGNBf9FepnwC8X"
Content-Disposition: inline
In-Reply-To: <20261217-adv7511-ddr-v1-1-3ba99e0a677f@gmail.com>

--w5xGNBf9FepnwC8X
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--w5xGNBf9FepnwC8X
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRGIAAKCRB4tDGHoIJi
0ikvAQDel/7OQhoP0cHhpQgk1MoOLOC4Bd0v1O5ET+w3LHPyLQD+M85Beae6cSdJ
szkDfGTByO/2RAwdq/BANZpc0T3oowA=
=9jmI
-----END PGP SIGNATURE-----

--w5xGNBf9FepnwC8X--
