Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530279;
	b=GFARhtFwJjElXPY0L30sF/32fykZwT67M8achaX5n+O0VLY6dbbzSaDJWxiZLLZ231GK
	 Hs6KJ7hKniI/WoDc92+xTR1Wa25lF1zGadCws5S93c2ntHCsXxQ+5gr7EFjcATa96V6QV
	 o4xPaITnZ9YY6ZzOdQQhLI5Vq37us7eTT+FhqOcPIAW6vbwUBf97Wrv5O0TvgeyYtXL35
	 we9J0M/j2QSL1jNtwA+TTQYUnBphPhNmo6zLNKEeT+55nzJ5nPRL5puoWOQcEyQ3vpYXZ
	 Rf8bMHK5YfEdHZWSRdL15t/PcrEPwgIX+SNFZgz5N8PL0rWOO7oDsSt6N1GaHl5g2bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
	b=jpadhvzaNvv+34/3qKm5HMngsc1mvF12RULjy8jMe/ivzYssmQc+SNsHKpjkDeUUiWF1
	 t7a5bd6W/s2hBojyIrDzX3nkdvVikBlz4WwTbiagv6NrjbJikqDf/mmbMVt7oafTesLNI
	 0J7Ga17COA2oJNb4H3lnAwQO5HjVnVXf7mi+eITj4/tjmhFTvJVXoj5rLaOBlGILp+XoI
	 3J8ZFYijXEyOnow3+JP6Hx7VB2i/HcAtLfuv6XqAbY7NNeug5tLDalP5tykFYdAgnVePo
	 Dmw/4F2Qy0OfKqfVhuhBwcS/qt+PQAPZsm+A9N4Hooo64fQpAIpNml3Ly+/3ShTJhAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SI5Rc/WI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96A2606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D96A2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SI5Rc/WI
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso706004e0c.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530278; cv=none;
        d=google.com; s=arc-20260327;
        b=WArori7P3YoFqpmRx3RXO7Mjkt4A2N6fmOY7Xu3+CMsG1+IcRHH0n2icJgT2+bxLrh
         FZ6dVf3b/UV4Fja6yh5RG/LitvsCP3Kvt8nHOgBatj6iSkzFK1dSSgC4kQ8R/5q/tscZ
         WyFgAbr7kG6EkoAy/Qx43MXJL8+TU1n8IVKWV1vseAwqdGdwVG4gX2ikIIFhwjn7rQBZ
         EbTDuHrr6MQTmbumnxLTvZTSwD97eCGPZvU8hJC1fxstBIVzl0ygYUg5Xqm4UnW2mePP
         94dA2mLFvQB20BuH92X361f2Z2qq9P1tHadOh9VybinbpvZKy7yCVvD2vm2ykgIR0/0F
         yWbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        fh=uZ1n36NWoZWykwsXO/MboQKS+7zWqdk5823OpAIVBCE=;
        b=XphfcsQwFr58q1Pcr5+kQkppoFsBp7aWcrr6SP3cHDrrizdU0Eb5lQBopLZ1+sOmSe
         YtefpsbnQ6e97vfd58amDHX2lGT4FYIPCRE9PETB8qFCU7tARbaYcDeBxigzuIfT3Nof
         Z959NG0VGCL7QTFisWqTdTNMNXKa4xLqjIUc07p4m7pk0RQQkhmrujmpuMBcgPwhf9LC
         Z7cGEq84NqHl+zjvkbpUwL7JdWxwWGshJmR36zZDT/ZqpqQsftbso4P4lSpwxUu14kKs
         XvofLaCPVDfmwNMrpOIviHr1JHPOlDfXr2Tee7HaeJeNMxQuswwRRS6BkjZ65laaROdc
         LwaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530278; x=1798135078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=SI5Rc/WI+bc7SHTudCaGXmdIT/xfllxK+89AEPs+NkZpvnst7jCuv4BnIivRhJXHdV
         Qku84cKkOYIIOOPQ+TdwyqO3YhYF2+fziNXgiOVaLuSSCep8ExGvhXtmwRrUxsUMGOIG
         ItPXwrJZqimCv4QTA9/sfvmeWI2rfnFG5KTVSbHJiTp1u7iBHiWUNx/mAI/7TP4d9HGx
         CTK1fKiyH36lBrojcnCpCVJoFnP1l0IjIp12JaIeLi+wBFrVhLW5c8u9xYnJphkX8XbS
         Tr/46I4CQDHcSdzzzKj+OwhcJldv70GNdU4pZxt5aXL4PXVSPEjmJwkh2nk1T+Fk0YLl
         Vm6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530278; x=1798135078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=uEIqRaXBLVFzON4lB22LAr3pPgf7H2Jw0kzN3zCYeCnwCU0KmAQHQiTJv/i2yveC5C
         wbN+65D1gN8yX7H9Ya2KMtvwxX3j3B4JuZ59dVqQPriXkD2agOFniqUx+ZPrTRRZcWZr
         Ya/vfF4T1J8gfradlzJylVNKHUbh6diuHQXUTYAHuX4IrhutRBd1zzVx/vHpewWYz4TQ
         rQgupy+hfKSrtVAeiAhYsJwJGdk9V/cFiGwrZSUvZiqumNH3n9wy9ztTxJFTjqGLvMwS
         HpDJaBXDlzGMLS75/2rbpFellFWvR0hzxMyGnTdWDdWmgJkIQf6w8IhHxmNd8G4TGL9y
         Dkmw==
X-Forwarded-Encrypted: i=1; AL+hErFtQZHVOm3X957ttBGK1gtw2EGUuDUsgIUm37nwHAsa7CtymfbOch9hm9EirLEhWDNZn6fq7qyOGcOl@vger.kernel.org
X-Gm-Message-State: AB4q+uGutqP9z9MH4YLsZd/avXBMhZNuzXt3ssSm48BisoLeYhTB34Zf
	QHq4gNVXswk7mJJ42OJmE5zbB076lXDuUfm9q7EB69feksdkb6OC0pRehGTOkQsEb/lpK3RUiKD
	HFncUqxAg3ehErjdgByc+FF268CJDHMA=
X-Gm-Gg: AZFdTZdOfNjDn9YMj6HfEhpUYEz/07CCqMabn+M8MpscqKqm8t0iyhdYOQfmJJRgVBF
	dLTvYqTU+eKo/Zc36JjXxex3VGwSrAuojSdJwwvobFT9d0CxJv7f10J56mOFTu8TI37Xv8+yVbM
	xdVi3eG7VkLZhOMu2EClrhxJVLyoIBp4DMyvxpKCSpFd4FyB2/4LXeiFcu2SP1eqUjIKYYwZpET
	ANn4rSCcCCPSrB/gOULr94pHvJGQaJN/Sjct9h/cNYKJ5aKAfr9IMitC1La7gmfVWCcBDtMiN07
	h8iqVbeD5SON0rRiOpsmA9GTps7iINnuVpVmI/ig8WRuCqaOKZBNA4OQ4Uu1snhfBFFRs6P5Tdg
	ETW+U8EEmlKYUHYkAJB/EDVtX3F3IPtzcs/lryDHSAOdtQjGWlGWKGqVYsjJpjb8L1Q2jyySuFq
	I+M1OFh8kr5J8ySdk49zgjbVsU+4WzbXEIxbgVvd7yMe9JynaHg5tfemPgOBPojrBYYLlGyLG+t
	6Tjx9y6NLmpayhNDGn5syKW6/hznoC8uCUxEYeABjgSdPJVdwO7EXLo+N83aQjFEXidr0eleA==
X-Received: by 2002:ac5:c910:0:b0:5f1:c7d9:b2ed with SMTP id
 71dfb90a1353d-5f1c7d9b422mr426801e0c.2.1797530277751; Thu, 17 Dec 2026
 09:57:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 10:57:46 -0700
X-Gm-Features: Aa3M54pSiIgMnWS20eapquljBlhshlGv0ltwlN65erVv2cF4kdDarTkZdlouGNM
Message-ID: <CADvTj4p9_wJG9N3x6sJ0MAcPawo76uZMtXu-XYMimEbHvxW=FQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> > This seems like it might overlap with what this series of mine does?:
> > https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-52=
36b215cfdb@gmail.com/T/
>
> Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
> H616 patch, but without the RX trigger work.
>
> The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
> reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
> A523 setup as it is, with only a new compatible.
>
> Would you like to add the D1 to your series, or should I send it on top
> of your series?

I can add it to my series.
