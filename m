Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003058;
	b=3yE4yNW0q6VKb3x6tMVEfR8HRwc5fj9J1JMirEoGbU0rOzJXuY79gbrqOk+KlSBnnYyd
	 TpZVJ/ve6bamNxc2M3T24eqUKap6s5q8/fFceIPAH88/06n9f87V1QYj3EVIWwVaLWDJB
	 lCcjrzac41BFvh8uK1TmbpU9L99yLeygPyEOk2Rch/Y86g8WYMenBgAm35gJJK/urWGse
	 9DGCUMIo0DIpF5DvYTv15CnyOZlTYqYT1fnjIliAuZ4Ir6dPlr1obHY/CY8M9YLk8BPev
	 rIPvOVdLuWVkaWWjEFmBNM0g5LLolRBq7ZcBhP9wry41YA0i8YsM3W9UcjYQXnl1PTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W8IrqWGe7PjWARuT00axqtg5XWDpUWn+ZXdzJK85M/k=;
	b=tdBBC+CTKdrKRj+R9bx5JciRnDTVfo8dyV/XqwSxIUMf2tCLkm0u3CJHalqF4Odj07TS
	 PAXEejol+4DQftbxEwOR4nkvYZtmPm3vzufm2jcX2+6Km5Ni2OcCw6iGK+tGYIJ/kDXJu
	 uNpwb+OH5f92+dpR0pevyFY09vzmvT1SsLdStBMBZqFzEnkqWJXsgLivWkDkJ68zDrk4A
	 HTQo90SUeHvtu6a0uGo6zatbXM/tJ6lhEyxnhV5zAONWTf7SBIeJI+AA3YqV/b1qzLAAU
	 Y/6jpl1X4w7iOWAzXmX56WtkpPDeJKuVatUPDXcS2Xao2xgi79RivQOdxlh9Qc+VXkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NerhQO5Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FED606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NerhQO5Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A92A1F01562;
	Fri, 11 Dec 2026 15:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003058;
	bh=W8IrqWGe7PjWARuT00axqtg5XWDpUWn+ZXdzJK85M/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NerhQO5QvJ6+OJx3p3y/dmGuX4AET2fC+PGxMOXuYf7hUe/X0N1Tv91r4iQvkhXvw
	 O/UAzs3eSVI9nN1IbeZ1nu+tRcDv8EFGtOEbgFGXo+b+TCRZQxfOcs0oCyOOnqPtwo
	 FLmK8dZ50/NCVxsoDC4WpIY/vhs9vTJKDTpVUsAcqr7srZzjQA2OOoKIDP0AuNIILX
	 zxpMHzOu5y7IdIz4RnV5/iCv4iAlyt7XKpAo8nt3sOR8fUnYqsJ13zV8xJqCBJhxEv
	 GtCa02YYW49FtfCb439fR9keQZiNjsGLr+WBXK/hixAmAovhmAq1Ft2SAJl7Sv25TN
	 GzGN2F+l1AzVw==
Message-ID: <sashiko-outbox-263822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: iio: adc: add NXP PCF8591
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miao Tianzhong" <3514767322@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-iio-pcf8591-v1-v2-1-803462724b7a@qq.com>
References: <20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com>
 <20261211-iio-pcf8591-v1-v2-1-803462724b7a@qq.com>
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
Date: Fri, 11 Dec 2026 15:30:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: nxp,pcf8591 placed under iio/adc/ instead of
  iio/addac/
--

commit 30330237112b9c3a9fff05b384be5718a02340fa
Author: Miao Tianzhong <3514767322@qq.com>

dt-bindings: iio: adc: add NXP PCF8591

This commit adds a devicetree binding for the NXP PCF8591 8-bit A/D and
D/A converter under iio/adc/, describing its required VDD and VREF
supplies, optional external clock, and IIO channel cells.

> diff --git a/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml b=
/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
> new file mode 100644
> index 0000000000000..d7aa443618006
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml
> @@ -0,0 +1,59 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/adc/nxp,pcf8591.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: NXP PCF8591 8-bit A/D and D/A converter

[Severity: Low]
Should this binding live under Documentation/devicetree/bindings/iio/addac/
instead of iio/adc/?

The PCF8591 is a combined A/D and D/A converter, and IIO has a dedicated
iio/addac/ directory for combined ADC/DAC bindings (e.g. adi,ad74115.yaml
and adi,ad74413r.yaml).  Moving it before merge avoids locking in an
inconsistent $id URI, and the example node can use addac@48.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-iio-pcf859=
1-v1-v2-0-803462724b7a@qq.com?part=3D1
