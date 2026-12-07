Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670870;
	b=Vb6HPsnLFAZ5cokW/h+20v0kFlNuQRYnvsbiIJv2HRHxG+jg4P5MJgMjWT7FEfBpzt+F
	 WL8sDgxdUOnAPMlX4UOxpD83/PB/Se1d6qT2PWGHQaBw07fQkmwfYOqqjX62FAbwyRjfH
	 vTK7gbqcCLcuIvC8uBRvqJLRzRu+OBERDn8OkM8GaMIH0s48rvrUrsYkPM+entDoXPyYx
	 m/ODVcGSVdOnSrMW2/KQEhiRnHxMMf5Zy/2iEF88+BJQsQQ6yIwF4Y6pUybl77WudDJt7
	 XsHIFMarKLZvb2Tuy+P5tr1b8XCNMbzq1361oxadB4TfQ3+z8+lIbDP9S+xJ5gGv8AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670870;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L5RZx/gTHKUTkPm3dUibGzV0ZQuRx7lp/kIuPmRFql4=;
	b=yG0LAdITFlStfwywVB5n5EwlgqKJrK7FbJNAucyB3q3tOPhkIDTwo5kxRXpXVU93VYKI
	 bpxq6Tvkp3S9BhCxFGSeeoKgqfnG1LjtPkhxKmFJTbr65JtFkQOGnq4wd1AFarz60h+Hy
	 KsQVgPGYo4AxX0HVd8RnLK8+pGbG9K0UdLI9TrWkWPlce28pv3ZXrulrOn6RGV0VJ2L00
	 C2m8GFnCoFmdb0y7EJ9HxozfSPmFhL4qTlmtbrN7ohHqhkh3d/Ueli+dRM2WNfydGAA0f
	 XRxJyyMm1QQBEY0kVGFHYME7ri54cxrs7SM9fLlyrFxxu9vEShX35S3mz1IHn3SSUsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzZS05fn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AF1606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzZS05fn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453351F00936;
	Mon,  7 Dec 2026 19:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670870;
	bh=L5RZx/gTHKUTkPm3dUibGzV0ZQuRx7lp/kIuPmRFql4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PzZS05fng/uQWAqUWlo2lhhVcGEZx2Ngo5of1VkFo1nVm2ehNZmwL9pkegqk9bn4E
	 l8WqqN+8fB7aVmU/WwMnNzj92N9oOCiRtT7h5plznG1vqWhBkl7t3CkhCHK+MDW8w1
	 ZjYbXOZ4qp+NTJwugzlL4RnK1wnAqejw2CHAYQ4ZuILI99d6kTqOcY4Gw4ofl3Hxct
	 lFC5toJ6WFP/fiEYR9tKcbx0JJZZrnwJbIsQKNK4LiJKEaqyciCqtPp8mFxjRUL1OW
	 auiPKiBZ+JuBQIEPitUsizeqsGISqYIOGhU41x4MoNcg0AhmN32EVomxI7FZ3p0Q6L
	 peqdAx0R+jqOg==
Date: Mon, 7 Dec 2026 19:14:25 +0000
From: Conor Dooley <conor@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org,
	maarten.lankhorst@linux.intel.com, mripard@kernel.org,
	tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
	thierry.reding@gmail.com, sam@ravnborg.org,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	Wang Yang <yang.wang-wy@siemens.com>
Subject: Re: [PATCH v3 2/3] dt-bindings: display: simple: Add Goworld
 TFM19048B panel
Message-ID: <20261207-deskwork-coronary-6c3a36d72578@spud>
References: <20261207150206.561354-1-alessandro.zini@siemens.com>
 <20261207150206.561354-3-alessandro.zini@siemens.com>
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
	protocol="application/pgp-signature"; boundary="PZYSLcuMN1KYbSlw"
Content-Disposition: inline
In-Reply-To: <20261207150206.561354-3-alessandro.zini@siemens.com>

--PZYSLcuMN1KYbSlw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--PZYSLcuMN1KYbSlw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcFkQAKCRB4tDGHoIJi
0jwaAP0WoGHOq8o61nW+ML8iBR5v8tAZpjpmFeuoX9B6iqEqegD7BE0X4FpvkIiL
SmbNkjPFwpPu3eUlowt6xC2hn2cFdAo=
=Z9rm
-----END PGP SIGNATURE-----

--PZYSLcuMN1KYbSlw--
