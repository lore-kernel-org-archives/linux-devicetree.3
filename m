Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722224;
	b=Fhu78k2VOtqEPPXUY1bYSv0dv3rWTBa5KncJ+VhcE5Z/DMXNr7WovAKqRQHiCMIlIYty
	 77CXjzlQiMAe2lsTdoMOqhO5zuo3AoDEOLJdWLuUFhSUzwf3Ymhg4sR+GzCqw9WoTBEIL
	 RVv3GCZwht7M701fWrkVacZJS4UDJPrZGfdwPOZuD/WbjOkIS2jcUrDRExIAeNpeL00of
	 iLmh3/C1VWre44IvO9KeYBZ5wHe9a9YEaky/hDi3sq7Z7YBgBcBLd9vm82P/5p5ewy5y6
	 8dSiqsDeu9pd8VhSQAUqypj0k1RIQMQfNAhYhMOiLtja+UWpFN5Z/GqiAnuwqEmggNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zeGAJSH9xO3BMobris+JIi7RACQmFSnq9DH7G4mqyE8=;
	b=HE+ZIr3avMbzzOnNtrPI5cNDIJ8efY76u3ER0tNlK3Rh6dW1hM2sAvCixzs6+Y5t0hSN
	 mI18Ho2g/cvmraszQowcgwZGjlAkYoQqZzemGuy3wPpR4n/zZsxa8S2UkdcVjjFrAbNIj
	 8bmjXHJhF+YKPqTi5UzUPCJuhYgmwUda7LkYEDYL6VUnDAmpxBLrAvnJ+nhi6aOQFHKPr
	 2BDpsmskLMpLCto+WOh890NP67+q/pxb2D1qGgMX0h1v5kQyEZlHnPuZyCQfFbFnkEg+4
	 UuOF0kR6CH/5kqREnolcsgJStPP43Nn3bzuitRZes7fw7qhfKTEWAaGEJacjyTRViFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNXZyEZH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AA3606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNXZyEZH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2E71F0092B;
	Tue,  8 Dec 2026 09:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722224;
	bh=zeGAJSH9xO3BMobris+JIi7RACQmFSnq9DH7G4mqyE8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FNXZyEZHpF3z7CFUB9HCoYJduQbsD8STLIpVh/qahESHXrtHQeL+pYRlW57iiTYjZ
	 bvE5XsEOdIzg3010bZCdQHVoAV0XshYIzTyqVET0SrIcWcMTv4pl6DfvZVM5N/gtKS
	 +KVwbo1imtfKMye+/SdA4goXkAEQnYfv5pgxcU6PY/ctjQFjCfUPo/c93SD+Yf3o/P
	 qdi6RdEG2/5l33ZqrdcK0vblPjqHoNEbJnOo047oBwrcuxJQBwqXlD+dcJC4C5JrKD
	 W3KLBVrwjTZVfiroaMDSLToxHAkQs9iooHtWSyijNxzA5k8bgE8a9bO8jXjDtf9KLq
	 93eLjvoBhYfGw==
Message-ID: <sashiko-outbox-256082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: spi: add ambarella,cv75-spi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Long Zhao" <longzhao@ambarella.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-cv75-spi-v1-1-f445f8090c65@ambarella.com>
References: <20261208-cv75-spi-v1-0-f445f8090c65@ambarella.com>
 <20261208-cv75-spi-v1-1-f445f8090c65@ambarella.com>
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
Date: Tue, 08 Dec 2026 09:30:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: spi: missing ambarella vendor prefix in
  vendor-prefixes.yaml
- [Medium] dt-bindings: spi: invalid snps,dw-apb-ssi fallback for
  ambarella,cv75-spi
--

commit 92e4997de01a0f92a7c7f540ea3eb6b3f18ead8e
Author: Long Zhao <longzhao@ambarella.com>

dt-bindings: spi: add ambarella,cv75-spi

This commit adds the ambarella,cv75-spi compatible string to the
snps,dw-apb-ssi fallback list in the Synopsys DW APB SSI Devicetree
binding.

> diff --git a/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml b=
/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
> index 95a5bd894e93d..d4f4a7b9c8c93 100644
> --- a/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
> +++ b/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
> @@ -48,6 +48,7 @@ properties:
>        - description: Vendor controllers which use snps,dw-apb-ssi as fal=
lback
>          items:
>            - enum:
> +              - ambarella,cv75-spi

[Severity: Medium]
Is the ambarella vendor prefix missing from
Documentation/devicetree/bindings/vendor-prefixes.yaml?

There is no ^ambarella,.* entry in vendor-prefixes.yaml yet, so
dt-doc-validate fails during make dt_binding_check.  Adding the vendor
prefix entry in vendor-prefixes.yaml before or alongside this change
would avoid breaking binding validation.

[Severity: Medium]
Should ambarella,cv75-spi require snps,dw-apb-ssi as a fallback
compatible?

Commit "spi: dw: add Ambarella CV75 quirks" shows that generic
snps,dw-apb-ssi probing via dw_spi_pssi_init() cannot operate CV75:
dw_spi_hw_init() over-detects fifo_len from the 7-bit TXFTLR, IMR[10:8]
stay unmasked, CTRLR0 bit 17 is not set, and DMA offsets 0x50/0x54 differ.

A kernel or bootloader binding only to the snps,dw-apb-ssi fallback would
misoperate the hardware, which writing-bindings.rst forbids.  Defining
ambarella,cv75-spi as a standalone compatible without the snps,dw-apb-ssi
fallback would avoid encoding an invalid ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-cv75-spi-v=
1-0-f445f8090c65@ambarella.com?part=3D1
