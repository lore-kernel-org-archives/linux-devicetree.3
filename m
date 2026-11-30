Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060675;
	b=nMkn2PVGOfL9F64r84m/sxsvVNf13ARMzjK+kGEtY56HvqoKIz/x49bPJGszJcv5OKWc
	 +bE3WbBKFujeHzoRyPVyF7g1jYdpRZ/Jf5wCl+cVSsEFkeu22j9bMitarfHAoJH73kY/6
	 qIMmvClQhZvz4rG6JC4QIPuPFH3V+djkKftr6XC1h+ga8smTBHBp7w4U4Dm01NuBl2pkU
	 yNU7m2QHECO2VRTuQpAITbjDseu8Z6ALbHmjGYtXRqejdwD8hJYa0PvfcVWrQWZfTfwQw
	 ELTrQXoT6irNfo0TuZidak8gNIMPL46dl69nfOz5F2Nus8Hd/L/dNIKjL+QImv8kgGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oSOZ1bkpWCD89Vu8VlCQyDdti5Y7Q/io7FUtB6yx9Gc=;
	b=lKvYq+vmr6h6W2cjRrIW4OhgRxZSa8CMjx/EXOjq6dqedr6xPyWtHmgrdfSN/5rCHYS2
	 VV+j99lUiiegwzPMRe/bsEVLfpqHD5XyCTRL7lt+6aiy6ZBhO+VSBak52Eq5kG06ykrlc
	 mVUqoxGyOLoQajZg5jpCd2DmS5MX5RD7CiWRA8oDzu0IkUBDSy0jus8qYTH7clJUhV3Rp
	 ezWuyUSRcUJs/L0HRS89RPeDpPZ+8tFIZw/TRwgCG83L/St6/L0IuD4l/FTRgAyqwvE7E
	 sxTKywz3I9bowaeAXIN/pBSGnaJiPDtqRrFVo+tYxUo0AbIggo+wSVHjrIAFf/1CAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irQ81ObB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD3E606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 17:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irQ81ObB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98E11F00897;
	Mon, 30 Nov 2026 17:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796060674;
	bh=oSOZ1bkpWCD89Vu8VlCQyDdti5Y7Q/io7FUtB6yx9Gc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=irQ81ObBpP7JrUx3uZ4ukRvD80ST5dcgraILnXQsdqquja0n29aeAnSuQf4H+EJ09
	 mEhlbLX+24tOkKj8tXdLtWc5Ib0ZT6/p0VKi9TGwCZBZ6oSH+JC3a9BehCO9umwwzt
	 7bqHxDPoW0aoowoFEQJbhpIs1BWnMG+7qV5aOWJ3fF6EPnDEhC5+HeRkVgjcW3mykp
	 DOw6ogoK7CyqnGTbtmrLFAFu9bAaV9fzgkqEJJmFMeR6uFS2fg+haoEXxi2vAFxBIj
	 fYs9gV5tXjd7wRUIcjuz/VEmCz0eoubwPguS7YUj2AZD3+11ra2EqG9plFAuDRTezU
	 pUwI50QsI7WcA==
Message-ID: <sashiko-outbox-241732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/16] iio: frequency: ad9523: fix GPIO polarity
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TnVubyBTw6E=?= <nuno.sa@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130-iio-ad9523-fw-v1-4-9aee15b7a7a2@analog.com>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-4-9aee15b7a7a2@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 17:44:33 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: frequency: ad9523: missing Fixes trailer in commit message
--

commit c429d7bcb8a77c09818389bee3489f144fdf26c8
Author: Nuno S=C3=A1 <nuno.sa@analog.com>

> iio: frequency: ad9523: fix GPIO polarity handling
>
> The PD, RESET and SYNC pins are all active low, but the driver handles
> the GPIOs as if they were active high: it drives powerdown and sync
> high to keep the device running, and drives reset low and then high to
> reset it. This only works if the GPIOs are described as active high,
> which is the opposite of what the hardware does.
>
> Use logical values instead, so that the GPIOs can be described with
> their real polarity: keep powerdown and sync de-asserted, and assert
> reset before de-asserting it again.
>
> There are no in-tree users of this driver, so nothing relies on the
> inverted logic. Out of tree users need to flag the GPIOs as active low.
>
> Signed-off-by: Nuno S=C3=A1 <nuno.sa@analog.com>

[Severity: Low]
Since this fixes the inverted GPIO polarity handling in ad9523_probe(),
should it include a Fixes tag?

  Fixes: 6431975789fc ("iio: ad9523: support for external signals via gpios=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-iio-ad9523=
-fw-v1-0-9aee15b7a7a2@analog.com?part=3D4
