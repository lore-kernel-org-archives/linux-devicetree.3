Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928017;
	b=kAEOuIjTXIZDK9JjPqlXOuivTaC0Ddb8qAQy5NlCkI8L+5zXZVxoYROgZuB4enOQyKfR
	 9RBCd8hOfYqm+SfcvPVCayKH97gCtW/FLbzO2KncCchfptxtLQqc3m8Yrm2VKl4XldZWN
	 K2KAXoW8VmFjN46zehnSWTMTBYDtmfI4N04Q8tFisfDnU1BbXXUFtNiOzKskYq/Xx+SQS
	 nc/kTUu+fd8BKuBaSMEvVwSHKvLaMLUhwXYemk0L6bQd48mXJa4pCLAqfLm98mwb9em54
	 JVbe4lEIoc1Zdx29a8woGN3t10HMxSJMllDaYxNw4AAwWxSk4sWCIn1TZF2SHmsCxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928017;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AiOJVIUWWsZnTeb2bDQzw+d7mC3wdpu/Hv3Wu9KxyyE=;
	b=U2wqydA0WtapZeU8Kd/7ZPzEAEnz7OpaZrKbcP38oJ9EVrnUiNdcsJ/eWJJMVKD0TQTQ
	 0YOEaf0Ffe3+vDhOMLsPCZpaYySvPNn1nx8dzFhw4w92Wj0kiEvMVtehJoyU19sq2BNcA
	 /6HFbI2p/IYMY2HwW4V2oG75yzXEw9XeQKFxKi6lbTAtfjuJ+8jzOCRrjxbo3VvztteiX
	 d6m/eJ9rnmaEbsBK6jDWVXonoz3UhEV+skgBb+sAlE+Hh9vh48MxoqAQAIGT1ID8sk580
	 T+1dqQeax5Lwe2JOpybqNE3X3qi7jUr05jYd3SXKH5nLhEkzvbb+ESYBwqtbIMTKkew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqJPnf1f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC239606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqJPnf1f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809341F00A06;
	Thu, 10 Dec 2026 18:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928017;
	bh=AiOJVIUWWsZnTeb2bDQzw+d7mC3wdpu/Hv3Wu9KxyyE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BqJPnf1fGZvaCdpG72pP/t0Gilmf8pgVS7Qba7VxGKjzlRoRDiNa72YeRbPo8pLSA
	 whZwdpz+mxE5Wpj+24PqOAbmjkWomNTmT+4IVwMzGlS/F2ZAVsp8teR++24q8x0pcR
	 03ugCvSml+HZPd4gAFWoIJvLLKzba/ua3rB14/UxsXSVtTwFMbPq9Q7aUkXlGOagi3
	 o2fp4XUse8XZN6nwfSiNawjpKMWbqupDYCYGObYugSiqKNYdhAMWnSbiRMiBJ53wVw
	 y3WYmrb2mdq6ZEdClFDYvy+HfWfHAISHDCTupd6+qbD6y/9FxHdLgJ4xcgpIOtL8Oc
	 Fjy1M7XoUfCAA==
Date: Thu, 10 Dec 2026 18:40:13 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Message-ID: <20261210-sherry-regroup-f5ae503d7e54@spud>
References: <20261210151123.1486581-1-weihong.guan@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Hq2j8osPSQHWXsZE"
Content-Disposition: inline
In-Reply-To: <20261210151123.1486581-1-weihong.guan@gmail.com>

--Hq2j8osPSQHWXsZE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Hq2j8osPSQHWXsZE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxryDQAKCRB4tDGHoIJi
0sCeAP98WyWRjOeYlYaL6/tDWYTpGAp1cLvwpQzXyrWQg5PwFAD/eJUYLCBC2V+Z
Ik5ZacrCCT5tuTnay8LgthQM60oxcQQ=
=myic
-----END PGP SIGNATURE-----

--Hq2j8osPSQHWXsZE--
