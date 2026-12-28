Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433159;
	b=tKGx5jc+EdIZC7X80JAZATnlCV6UgxZK2XmwhM7XcwW1I3TZkaWHE/I4MxBuGpFWm8gn
	 LiW5l7FhUP4qiR3j+QfQKAipOsSxMeIfo0PMic4LY8q2AgEqMDYX2NqwdhEeane2vGoP0
	 7TlDUadqPbveuIHcm53qzSPTq4Wr7plhf7QbUVsVLNdbMujPBupMrfikHBun5i18xiR99
	 j83QTAD0I7P614276mqYQtzj+rt0qIDnKyPYfotuiExRJNcmvOz+VXKfDk11ct2sEh1As
	 hFfS22bmgXEiNiaK1LVlKBujk9pBYd42/5TVDeYyOr4vWJQsjwX9MQ+MVaogaGDMZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433159;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pw2ClUn8DKWyqFO46bhSlOjS3fPydcYVJd/yPFmm4iE=;
	b=P+cHC3P5Kzair50wjvaZ+uDcxeZf7TU5+EUggZhInNKLJfPPCvE5nHMsB6wcLd9AiIRQ
	 H82KmDooMN/isWed7jReke7xPQdhnPm02RMHmwwDVwAHcuQDzAH3FLA+6Tj5KCPSVugGm
	 WYuHjzNrpjuSTwjQEhLd6vume6XqhPBh2VbUifOzMcfb3NM+ck6xwE/7S97lfpfI6h8OW
	 9BwAxnChIXGsXVfFnExglNjNTDU3bznuLRUvTOqoVsZsO6RpQy4hw2imcLvtu8HAx549w
	 52RM3AAfkzhStx9rIjXpmz+FDIUOtLcMcjqKYGDqtyqVu6P+aDu6d94U5yXnOCKU+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWmotlKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC89C606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 04:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWmotlKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80BD01F000D9;
	Mon, 28 Dec 2026 04:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798433159;
	bh=pw2ClUn8DKWyqFO46bhSlOjS3fPydcYVJd/yPFmm4iE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RWmotlKVGkrDOXmhq/n0oECyLzrGFGSs9QOa65qPjQQ8pQkb0/sHTCee42EPav9h8
	 Jtjg4ggcGr7vrvMgyT2IpjN1Fo5Z8ba+TQIKHyXmm9weLQUaBQkLY7TWVsr7ZG/kyg
	 Klp6F2ygqokxOFIVI07gOfxHc76FmfwVFoImOOtyON0HhnpEYhd46yqLJyRddrK5Fw
	 ahtn09flv1pNVAR3o83HBkTuBaue1CrGbZnFuuHUlr741ONrZugpvo01X0mOMMr+v5
	 RQmjo0UWOLEOuoJuT1dJjYOIvNtL9zjYlvHq1qU2KTUaTm7NGdfS5y4UjEunrzUkxi
	 QeJq7s7T47tow==
Message-ID: <sashiko-outbox-289979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] regulator: isl6271a: add DT support, mask readback,
 keep slew rate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingjian Du" <xingjian.du97@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-b4-series-2-isl6271a-v1-2-5854436b4ab5@gmail.com>
References: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
 <20261227-b4-series-2-isl6271a-v1-2-5854436b4ab5@gmail.com>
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
Date: Mon, 28 Dec 2026 04:45:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] regulator: isl6271a: missing Fixes tag for get_voltage_sel()
  mask regression
--

commit 7a098a6607d547770cf2cf6b53ec21f248e2d7fa
Author: Xingjian Du <xingjian.du97@gmail.com>

> regulator: isl6271a: add DT support, mask readback, keep slew rate
>
> The ISL6271A driver previously only supported legacy board-file platform
> data, which has been removed for PXA27x machines such as the Sharp
> Zaurus SL-Cxx00 series. Add Device Tree matching (isil,isl6271a) with
> regulator subnode names (core-buck, ldo1, ldo2), and fix register
> handling and probing for reliable DVFS:
>
> - Mask the readback value in isl6271a_get_voltage_sel() with 0x0f. Per
>   the ISL6271A datasheet, bits 3:0 hold the 4-bit voltage DAC code while
>   bits 5:4 hold the slew-rate setting. On Zaurus hardware the chip reads
>   back 0x1a (1.35 V with 1 mV/us slew rate), which exceeds n_voltages
>   (16) if left unmasked.
> - Preserve bits D5:D4 =3D 01 (0x10, 1 mV/us default slew rate) when
>   writing the voltage selector byte in isl6271a_set_voltage_sel(),
>   rather than clearing them to 00 (0.5 mV/us).
> - Set ramp_delay =3D 500 (500 uV/us, a 2x safety margin over the 1 mV/us
>   nominal slew rate) on Core Buck so the regulator core waits for the
>   core rail to settle before cpufreq-dt raises the CPU frequency.
> - Check that the chip responds over I2C with an initial
>   i2c_smbus_read_byte() in probe(), and log isl_rd[i].name via
>   dev_err_probe() instead of dereferencing i2c_client_get_device_id(),
>   which can be NULL on Device Tree probes.
>
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>

[Severity: Low]
Masking the readback value in isl6271a_get_voltage_sel() fixes a regression
where the 0xf mask was dropped during the conversion to get_voltage_sel().
Should this include:

  Fixes: a9b2899b9dee ("regulator: isl6271a: Convert to get_voltage_sel")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-series-=
2-isl6271a-v1-0-5854436b4ab5@gmail.com?part=3D2
