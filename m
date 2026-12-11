Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997574;
	b=icdMHOGEKqrdIIss3Ri42U/x/sUdzo4CkpmJe0F24bfTcLiylZco13x15ysoU4aL+DJl
	 LG1mz14T3mv81HmJn1oY5f12NwpemD5Fm8W8mDSIo4IkbXEaIx3nAnW3EtZbWiutAG0Jc
	 ppjrKcq6k0e1DOZxO410vabehpxRoC/IoFJImHYXFsF8Jex+yFqNI4KH6jB9KmjsNXFX7
	 yCvv0jadf+ckNOFfPsXmobCdnJFj7enaAE1OxlscTSgkVE6Q2bEKqgu3Kirwwm4/6oOeJ
	 LIM3tx6nqILtXKMV8uJZ5RkVclDFb8oQWkkBC2PwXJ5SqelNzb60kI8hLyASPWLESMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997574;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3/VomKEKzkyCmxLBl+1dbtXsDvfyM0pKkyVkLAe6G7A=;
	b=CnYvwC3tXdP9luaaQ8cxpVur87ln2ekvWX3VOzJL17Waz7i5vaJ5idAxCSx/3D92C1Xj
	 4CJtRMdHR3DIh06/f9n9GmJrWa3x0qFVvCyIS1NRQpcOW9UIzpke8I2zd+mbBPFN9W7MQ
	 AchJK5daAJWrFYVH2egxNccjMQDynj2fLkWLVB3cvCVT7Y5f4x2en7m3aowXkM/v31kcF
	 80HMjykWjQ4tN1H30g/ab5L8zpxaG7tUf1uQtjPGkNwph45rE4yhTqn8wMFTQeXFQ1Bzm
	 gN2tQ3ehvspVUopq5zZmICoLwn8OWiB90hHjyQYCq+vE6aTY3Vz/LHjhaUdCovdX/hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=jI8TJt1E;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96956606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96956606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=jI8TJt1E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=3/Vo
	mKEKzkyCmxLBl+1dbtXsDvfyM0pKkyVkLAe6G7A=; b=jI8TJt1EwPRNBceNcvpR
	0vLUw6vP6ILQ0oZ/pp8m84pAiliO6Af9IuYaRqHdysPpPs/kyIVyk+Pw3ATaL9d8
	rCJO2h8itdEM7N77v4nYaD41dnjzv3IRWAFS/VS+Cf7Tb7AR2PS3+Fjss5KRDRFM
	7UF5Su1NuWbgZMxiTFlJV2BdgH6Yl+xHFtp+A4S0BYsvmVtMc2BebjnlFg6q71FK
	5Unb/cs415NDM0qT7lkhjk1GbAcY0IbAoZFIMAPhgM+0YLZeRynlvHqUjIVq/C4g
	YhUSUEEFVt+HkuPqx5h7IeJqfuUhh2mKQhvSMw4bbvAoGS6cwovBSXF0T3m8UhFY
	bw==
Received: (qmail 1425901 invoked from network); 11 Dec 2026 14:59:30 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 14:59:30 +0100
X-UD-Smtp-Session: l3s3148p1@g7/RGVxizp8ujnvP
Date: Fri, 11 Dec 2026 14:59:29 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: i2c: qcom-cci: Document SM8350
 compatible
Message-ID: <axwBwWIabpe0Tv2f@shikoro>
References: <20261104230529.3040285-1-vz@kernel.org>
 <20261104230529.3040285-2-vz@kernel.org>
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
	protocol="application/pgp-signature"; boundary="H+l9F8552T+6jwuF"
Content-Disposition: inline
In-Reply-To: <20261104230529.3040285-2-vz@kernel.org>

--H+l9F8552T+6jwuF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 05, 2026 at 01:05:27AM +0200, Vladimir Zapolskiy wrote:
> Add Qualcomm SM8350 SoC compatible to the CCI device tree bindings,
> SM8350 CCI is compatible with CCI v2 found on MSM8996.
>=20
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

Applied to my for-andi branch, thanks!


--H+l9F8552T+6jwuF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmscAcEACgkQFA3kzBSg
Kbbltg/9F3RW/BaIpK3jwGrqyLSkuDMCa/j+9ilDU0JzHgmSDLDjOkTeJO496vuk
/slSH6pEbWZGkdinpWfynw0noju9Bo9yWhWTgwzF8ULylbpv//s5iq5PsSqqwMYs
tRwPt/rMbl8ElG2GGJ63TdNlrn+qXKlgwKLO92M0oXuAVG0CkZWOMgj2a6AdqMM4
L359Yrz2tvONKUIz/dCDAYVad5Ug5xhmaY7vdq2Sx90jVzpsbYAT3ieqi2wUWbjo
FhXqfjIesS3MgkDU/UFAdCMyElhemPLmqWcljUP0LzSnjqOwIi+ft1Z/c+bpgcCW
mkW4V/FL6OanegusxOSGXGhTtq3rG5VqQYWnFnqPhmHqh3UxS8oweXff1EKkh3J8
uA/OCqBC0+EatEn0XJd/DlIEng56Eiw/+PYsIvFkHkIk+JZJ5AOdadbSoZjRNDW8
vQ/CLvPx2NVe943hJx7xjuxl7qxgEiwJDvELEzuzyHt5tLrZzyUs/B9+/sbytJpF
fRQPlxjT1DXCyqU8tuTVTktAw+NpXABMdkTZ7LZ1SBYpsixPr50T4dSbFs/9Wa9D
MVt5JH47oHYwooUfU0rl9DBNYtBbZsR25JcKFWMTzNgvOb7LKTnj1WrjaYEBeLv9
ZZ9fym8zePrt8x4nX0nb3PtWcHlvkFySYWIn7wK52+IW54gEFRc=
=avHz
-----END PGP SIGNATURE-----

--H+l9F8552T+6jwuF--
