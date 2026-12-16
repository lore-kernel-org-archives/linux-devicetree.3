Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420617;
	b=yUaVHd3ApcEFds7d5CMjWJzMg2usAcfa5/x/EIeee+dmU9N42wVzgJHBjebujkWzEeR7
	 UgixrYfmknRcnyfM6XdxvFkiPliQac3pkobSWhbeCKh5XoRv/DuY+Q2ePK2yVvLItwb8Z
	 gS87bagK2hqGqZ1+mgcBQdYAMVbb3uk6n1Fxsg5jCOb3WPzABpmwX45oju2pItZoI9O+4
	 oeoL5GI1l7CdRtL9zCTqTFR3NvZ6944gFPTMAmjlG3pvhUlRqVKR65ZHmix/2HB7zqEhI
	 mHbYTylMT02vG5o/rwAuVMLjMixFFVDt6m/h6EXRvqzR8u2gZe9p7xm1EGLSrWw8GYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MDtk78PX9pg0VYFIq2q4zHfUWpOgxw0s+/rjPSkTqUM=;
	b=YF8Iq2XyBGwj5RDo9TZm69dsxiS+bNie6H6yYvyLYZh0Oy9+gpTyUfRgeeTYD/UbfdcI
	 sa/FhRAEQG0jgtKKLSmpzXEvFGtTBkPRrWtyTxlVnR4BTIpR3k6VfvTvVArftpaxGf6tN
	 e35K6K7DuHVYzLe1DP5+01FWV50hzEeuVtOHIxGavWUrHJ//MjIrxrlq4xLqwjU4FVLkZ
	 IL7Vy/0J5MpkdJBR8bTZQbcE51Tun41r7NBE41eH0Kh3aRoFcXq10GU7DTOZFjmG6zO17
	 1I4ZlKfEfEPNTEFWOs2FdUNvnRaiOg0fVTGRryh50Z0/JY0zzsr5JaKVjfItwyuEE6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqGwPCum;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2AA606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqGwPCum
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92F471F00936;
	Wed, 16 Dec 2026 11:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420616;
	bh=MDtk78PX9pg0VYFIq2q4zHfUWpOgxw0s+/rjPSkTqUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fqGwPCum90mNsfHRfRAcRX9jDWBnkEC3rto2NqcPM8VlacPdVBPkwbkghNvkZFvBh
	 efm2tV8Hr4kxQkuYZlWDeslNLPkdInUsNmSmi03s1hHjKUoKHrRSaKZLbnC3+ACAFF
	 Ut6b1qokxJ8FfyLqH0wRJvvrXNVdKV+fSF3Lbxw2llPZNvwheDyKXCLxVfCs3tspBC
	 aZUqfvf5slfWv17JSuDo1sdnaoQtD1uJqvgoEsBs4SlCdLiM4pW9CV8PaOwQvS/C7i
	 Ox8B1KOr13NichSdJfo+QKF9jOtNIL/CIUyJaLbx24yX7WtRr8z5RxRi3iKYRpVNJN
	 ojAj6k5G7BgXQ==
Message-ID: <sashiko-outbox-272896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] arm64: dts: qcom: ideacentre-mini: Set the VA
 macro DMIC sample rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-6-83980f537640@oldschoolsolutions.biz>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-6-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:30:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: fabricated dmic-sample-rate on DMIC-less board
--

commit a57e60b6c2b36f045425194b7f3b5eae79b7a029
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

arm64: dts: qcom: ideacentre-mini: Set the VA macro DMIC sample rate

This commit sets qcom,dmic-sample-rate to 2400000 on lpass_vamacro in the
IdeaCentre Mini 01Q8X10 common dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.d=
tsi b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
> index 38ab540d6e74b..84aba32e99fdb 100644
> --- a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
> @@ -649,6 +649,10 @@ &gpu {
>  	status =3D "okay";
>  };
> =20
> +&lpass_vamacro {
> +	qcom,dmic-sample-rate =3D <2400000>;
> +};
> +
>  &mdss {
>  	status =3D "okay";
>  };

[Severity: Low]
Should qcom,dmic-sample-rate be omitted here since this board has no onboard
digital microphones?

qcom,dmic-sample-rate is optional in qcom,lpass-va-macro.yaml.  In
sound/soc/codecs/lpass-va-macro.c, va_macro_probe() still succeeds and
registers the fsgen output without it, and va->dmic_clk_div is only used
by va_dmic_clk_enable().

Encoding a non-existent microphone sample rate in Devicetree to silence the
dev_err() in va_macro_probe() misdescribes the hardware.  If that log
message is the issue, downgrading or removing it in va_macro_probe() would
be the cleaner fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-x1-ideacen=
tre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz?part=3D6
