Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258761;
	b=P32SdSJto0Xl9fFZOrdL4MQZSakMOJsfDOclN/v6vI8FJmVOJU9/13sRdmvwxJ81Lr5v
	 fl+rwKbczQurr8d8laFpvtAOhm5jQfiQGHtgVmYNmMe8G9N/6f3vnfnoTOEJWOgl2F/gp
	 gc+iOLBwHNtyEf2BANhZld9K8oDWgP14XQrCF+Ynen9yWycZkZHl1OMxvQHekOBN9BXzD
	 yuouHd40u604yrgjx7qJMWAY1AI2RbzfovFq4yBOlCZCplrHbM7/2j2z0O7a4HYA8tc3l
	 lKeYBaSg9vole86Xg12LxUqJPPTZhMrQp6ElK2LMwUDFZNLwCIiFihI7JH9zYIiusYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258761;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YgNNYZEPq5LMqEsfidBP8+dv2GXvlNfdclAmUfNCmZ8=;
	b=3UQY+vhNUwgNLA5lQdOiF63tgKyFhV9V9RISyY0YAZCmHX9xPEAa+K+P1yyxaVafMTQQ
	 jw2C32G/dhyl7MRQInnZoHyjqJ2lzUbEO03+M0j8fakUZf5xak/4jeS2gMmhrck09ta0o
	 k9tOFh2s9pdua7GDdA31GHG51p6Qjys+BXpV1+BSKxNiOVamdnTfWx0lDywyxvElkaAq+
	 BOgVy3J9lgrgLNxUpfa1dVIgCmXhfWQDr7/fzXsctIhlvlUWLzSWK1fxUnfZxooYxx5LC
	 HM2jE7+b1Q6Y1Q62XPDclrUqPsesHWBJNRPEfVhB6bLu7pHZpufqsczTBa4d6LdkPng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQLl8CFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66962606A31D;
	Mon, 14 Dec 2026 14:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQLl8CFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8073B1F00936;
	Mon, 14 Dec 2026 14:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258760;
	bh=YgNNYZEPq5LMqEsfidBP8+dv2GXvlNfdclAmUfNCmZ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dQLl8CFDGpyRp6Kn4Pjh/cYOlN5oDZ0A148SDCzhRgYbaz/Llns3Mso6c35NWIMGD
	 9l20Rz5TTzF2+IonJcPDeomp/YThqvLpv5Yu02AEe0EJgMAG7z4/x0NzznthBOsD2r
	 fqSfwVbWwQqN1zzzYFsq7X7TNeC/eLVm+wHyuMrdgklFUta4aVyapdX/SV9y1jAxzV
	 OEZTekCcwkIGaP7/1ACRPzOsbh9qH4HEfam1rTsaJPbBqb0BfaOLYIr1bEJzynBT5e
	 2qHXeXCfyfdVjc0bMoVn5dTUkvnTl1NH2DdmgKSFnOaF0Nb7/aBiD3tECjX/PW1XcC
	 k9s/ZKzDKYHdg==
Date: Mon, 14 Dec 2026 14:32:36 +0000
From: Conor Dooley <conor@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: cache: qcom,llcc: document the LLCC on
 Seca
Message-ID: <20261214-rethink-backpedal-79f090cbb22f@spud>
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
 <20261130-seca-llcc-v1-1-c44750b05f34@oss.qualcomm.com>
 <179630630797.127483.15554865989425074560.b4-reply@b4>
 <20261203-famished-tacking-2be5db6a412c@wendy>
 <ryrn4oiarck6uqnbp3kmft56apkekfe4ik5ybokmh5cpozojqx@7iotxgl2izxs>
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
	protocol="application/pgp-signature"; boundary="NAIddGRNcXXFr1Pz"
Content-Disposition: inline
In-Reply-To: <ryrn4oiarck6uqnbp3kmft56apkekfe4ik5ybokmh5cpozojqx@7iotxgl2izxs>

--NAIddGRNcXXFr1Pz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:53:03AM +0100, Bartosz Golaszewski wrote:
> On Thu, Dec 03, 2026 at 02:12:51PM +0000, Conor Dooley wrote:
> > On Thu, Dec 03, 2026 at 02:58:27PM +0100, Krzysztof Kozlowski wrote:
> > > On 2026-11-30 16:25 +0100, Bartosz Golaszewski wrote:
> > > > The LLCC on Qualcomm Seca has eight banks and the broadcast OR and =
AND
> > > > regions, the register layout already described for X1E80100. Add the
> > > > compatible to that list.
> > > >=20
> > > > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcom=
m.com>
> > > > ---
> > > >  Documentation/devicetree/bindings/cache/qcom,llcc.yaml | 2 ++
> > > >  1 file changed, 2 insertions(+)
> > > >=20
> > >=20
> > > Please organize your patches per patchsets targetting the same
> > > subsystem. This is qcom-soc, so should not be sent separately from ot=
her
> > > qcom-soc patches.
> >=20
> > As far as I can tell, it may as well be qcom-soc. Since the cache subdir
> > was made, I reached out about the qcom llcc stuff but was ignored.
> > I decided that I didn't care since the driver was in soc and going to
> > stay in soc because it didn't match the role of the drivers in the cache
> > subdir, and this stuff going with the user was more straightforward than
> > splitting it.
> >=20
>=20
> Hi!
>=20
> Sorry but I'm not exactly sure what I should do about this series.
> Bjorn: do you mind this kind of split or will you take it with an Ack
> from DT maintainers?

In case it wasn't clear, I have no problem with it going through
qcom-soc with the driver.

--NAIddGRNcXXFr1Pz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCax/+AQAKCRB4tDGHoIJi
0tdNAQC/qDnVuW9ijhNWhAkXZN9HiIRV7EUBaIQFYCLfGbCYVQD+JWtIGuapEqh+
NP3PnO9Mqp2LCaqsiImmCoFAnjGQQAk=
=x5fJ
-----END PGP SIGNATURE-----

--NAIddGRNcXXFr1Pz--
