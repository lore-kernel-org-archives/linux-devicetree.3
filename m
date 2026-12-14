Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292024;
	b=BZ+1RRz+Tgd+YER4UL2orMBdYiu6I5KTzKFYMy515CUunyfZt+xW+MC9Xw5v5At0eVOP
	 yl4mJnpYYzGCi4XVZNi4qqKdSNF3XrM+JG9+SUPeMgpCfK5K/uFXGaSYTGBMZesHfKcLj
	 p48dV7q2GTrVjWl36jemOYxkELFtDAc5auWV+iVYcX24DnYoUqkca6jXtDpfUaI4fSo3W
	 pDESysw66rYbjf3nEtD76NBghj09xYzBNC9aGeTM0sON0znt4K0GecpEo/KVQAz/MhQU3
	 80/gr8IuNInjCL/eusVw3E/nyn4gSREMCeZ2ewPVVmHPiA0kCWnJzAf6/gSTOB2O12w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292024;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aLDMJqSbVGbm+C9uCsUFrgsuQuwA+VbF8pYfeK3HYXE=;
	b=ngwNULkutSfoornGjngXkVHLAsKLpaZz3LRjBN3jJG0WFRwUdqPzwZa7pe+a770u6+08
	 xDAZTnbMBtaPSXOkMFCSObUVzl8vZwumXOKlQfJtO9JU6hWuFIkFPoRbArIJJxYN51ktE
	 H5ElRRYzrxybIi13olj/FeEU+Bvwk/uw18eNo9ou2QglACk47kMqh2Fd2BU2cfOgt2Y4p
	 QdXOGZTEiLmMX+6rostO5jC5pidHXCpNKp1Cz2gm//86CUfc9dJ57QRtf1+ZL4y86vSi9
	 982BCPA3lt5Zb/QfC2M8zQ1zItA4i8nExVv5f+IdaE88ycbVFZAxq7sAJyBqzNiLNhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOODYQl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C5C606A31D;
	Mon, 14 Dec 2026 23:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOODYQl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8811F00936;
	Mon, 14 Dec 2026 23:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292024;
	bh=aLDMJqSbVGbm+C9uCsUFrgsuQuwA+VbF8pYfeK3HYXE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mOODYQl0k+pwH548In/xeaQFqNCBndkobzoEwWZ+wUtj2YbMLF4pxmGVaAMmYQDAI
	 S2tv/3nq1QanElLOB9C6eMl3gjnhKCQzJTuge4/r4uz3Nc6vNUTDniHCi1DRVAVyKz
	 Sia4qIhnejUE5gvktSC+/aShjHXW2YgM9StIYpWc3OM82xuNS6ADDlYzKdfWUi71M7
	 fdPA4kkKOPuO8gU+jG6Q+6Hjtjd8XQt8igxosV8KoknTvAx1tuumGeJ41cIAmrTkii
	 u46CiXiWvz/YxpwOhvtxeEHffJZ0JL13nrk5RXKFyVD2zD4dgnMlMYTvyPxGTJn9Uq
	 4prIRsIG1idVg==
Date: Mon, 14 Dec 2026 23:46:59 +0000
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
Message-ID: <20261214-ended-grumpily-80daaee01122@spud>
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
 <20261130-seca-llcc-v1-1-c44750b05f34@oss.qualcomm.com>
 <179630630797.127483.15554865989425074560.b4-reply@b4>
 <20261203-famished-tacking-2be5db6a412c@wendy>
 <ryrn4oiarck6uqnbp3kmft56apkekfe4ik5ybokmh5cpozojqx@7iotxgl2izxs>
 <20261214-rethink-backpedal-79f090cbb22f@spud>
 <a52egift2zuaupzqrqcq4vi2cujbtxjn2wojcvdw4caccsw742@bn7veu7ugamy>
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
	protocol="application/pgp-signature"; boundary="3CB96oJjcRFhCLEk"
Content-Disposition: inline
In-Reply-To: <a52egift2zuaupzqrqcq4vi2cujbtxjn2wojcvdw4caccsw742@bn7veu7ugamy>

--3CB96oJjcRFhCLEk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 03:39:22PM +0100, Bartosz Golaszewski wrote:
> On Mon, Dec 14, 2026 at 02:32:36PM +0000, Conor Dooley wrote:
> > On Mon, Dec 14, 2026 at 10:53:03AM +0100, Bartosz Golaszewski wrote:
> > > On Thu, Dec 03, 2026 at 02:12:51PM +0000, Conor Dooley wrote:
> > > > On Thu, Dec 03, 2026 at 02:58:27PM +0100, Krzysztof Kozlowski wrote:
> > > > > On 2026-11-30 16:25 +0100, Bartosz Golaszewski wrote:
> > > > > > The LLCC on Qualcomm Seca has eight banks and the broadcast OR =
and AND
> > > > > > regions, the register layout already described for X1E80100. Ad=
d the
> > > > > > compatible to that list.
> > > > > >=20
> > > > > > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qua=
lcomm.com>
> > > > > > ---
> > > > > >  Documentation/devicetree/bindings/cache/qcom,llcc.yaml | 2 ++
> > > > > >  1 file changed, 2 insertions(+)
> > > > > >=20
> > > > >=20
> > > > > Please organize your patches per patchsets targetting the same
> > > > > subsystem. This is qcom-soc, so should not be sent separately fro=
m other
> > > > > qcom-soc patches.
> > > >=20
> > > > As far as I can tell, it may as well be qcom-soc. Since the cache s=
ubdir
> > > > was made, I reached out about the qcom llcc stuff but was ignored.
> > > > I decided that I didn't care since the driver was in soc and going =
to
> > > > stay in soc because it didn't match the role of the drivers in the =
cache
> > > > subdir, and this stuff going with the user was more straightforward=
 than
> > > > splitting it.
> > > >=20
> > >=20
> > > Hi!
> > >=20
> > > Sorry but I'm not exactly sure what I should do about this series.
> > > Bjorn: do you mind this kind of split or will you take it with an Ack
> > > from DT maintainers?
> >=20
> > In case it wasn't clear, I have no problem with it going through
> > qcom-soc with the driver.
>=20
> Would you mind leaving an Ack then? :)

Sure,
Acked-by: Conor Dooley <conor.dooley@microchip.com>
I usually leave qcom stuff to be acked by Krzysztof, but I can make an
exception for cache stuff if you like.

--3CB96oJjcRFhCLEk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayB/8wAKCRB4tDGHoIJi
0u2SAQDbOYpRvt6GY+fCjej009nvASfcf/EndpnmR/CbfBLfdAEAqDa9+DiFeRo2
1ZPHf1lk36kZ/orRrcxN8e5x4Kg92AY=
=A2J3
-----END PGP SIGNATURE-----

--3CB96oJjcRFhCLEk--
