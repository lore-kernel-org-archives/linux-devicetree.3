Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797801280;
	b=OBwahrr3OoQwLHPb6MqvOllByWReP0L7HcPyKCWFJN8M/3cEsAywqfIAS0tKj1Fw0F68
	 8rJYIcBYoLqZ0YsDffOhqeuTeNMo/p+IT1C1nn4FQKuLGMfYBKFZRv7ZJx8aQf0epw1RK
	 nenLT/uDeBT3hItr4QoBQQeLsrWb1DOsWtPxGdEH6+U5zsiUZ1ojXY7siqmWUg9UAzQN1
	 +RkWO4GPcKD+kVCsV1GMHgip1Onv6HW4r8iaYLo3ws9pPvcSRlAQfuXJ5EEl8Ke8OfDyn
	 ETEutASIFy8RHidbOW28O+oEBsVNj7pgPrN3uODIq3Dl0pGXoyEAnoW1mjcsQ0ZRCKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
	b=2CpsL2+X41UF5bik0wjNpiZQJK7h7OFdmuWeIjqbWQh7GFKcU9seQmNEbV8vwOxKhAuW
	 x4g4Ii8cgbbumj8aBmPVdHvGpdx51+rVn/kCx3C+3+S6PZKQXnnayoPAcYmhW2TBtECKI
	 +VrUPhSl/qWba9bKiDqXhin7AU9YRaU08gbLPPNisSeuOUEoSvsuCKHV20uuURqRwY5VJ
	 Eb07cTnXvf1pePQbVNHUUuQUu9AIGOhP8k2hFcOJMkVpwNCJC6lY//8EftgI8rVIjZWSt
	 aw47IV8pH93lO5pWx2xoE4YmPqkK9sVLWRjuVhOcwmQmJqYIEueSPr0GoL45OWCXykQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Gx+Zj2WQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B75B606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 21:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B75B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Gx+Zj2WQ
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680c21f000eso3106251d50.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 13:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801279; cv=none;
        d=google.com; s=arc-20260327;
        b=myQocHCsShN0hxnE50E9KxJJohC1yXvJop9QYxSUFrae3baTmol12O9X5FT9lIuPNT
         VBExT3wi+liWyb35gLyNwxr6W5AxOj8WqID1aLFofy61V43FoEEeHZ+jTXd3l2LyFQ2V
         /s+LOxY4S7ZA0dN4by92FPj3yyH32MGPn4wbFwbOIGdoEJj1dBEzexZbAOGFhlsL1htS
         R9ZZQiiMJatAcFna93Q6W7a7y5aQ0dRzjvjXVX2IajAoImNbL0qL1+JYpcNE6xHzhRln
         tQre6hXHpDBiN0/sCttTLLDqdP4D/i8tD9E7VaPhApUGvjMIjcIFo2CngoFxD5q4/zEL
         df9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        fh=j1uOc4+8r7j7t4wxYo0itpkL2yxwel8v7V7pIZLJ2hM=;
        b=nrwWsDShMHSItxbLXSv9QE2JSTifpnwuxjJ5+h4L/nsw+uT7igadvUnaFsV7POiPvS
         Ii/cz4zM0YEDFv9UWZjEd6Yuc1teUiqlLDKe/93MIfeq/4tnRKmBFLLUFuFWEu/pFPk8
         ihsALYPkgGxna5a3dwhSWNN6BXgQht4JmOXi3gH57pkbU3ZNPpR647eGUphyFRU5AS0j
         zcocvihG9NeMe77xgii6/Pl/NCQis0Sjn3AahryrKLxOGjYCY+hdTA9Xtv613m/0xmwI
         YR5C+Ky2Zmy8J48KMe3CvdyHhzctSsXV711vPTvslhMgDParqJ9Dzl2d5pgnIRwWSmGd
         ICjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797801279; x=1798406079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        b=Gx+Zj2WQWM5n7UVP6tjFGWWlij1kJS57o7HhQPhb8OOI0U/1Mm5f0o3aVRJJMFoczW
         OEYGuBDUGHz2WerkR27/GiBPgbUMn+8PEbNGcfDJCDENjYuJ6V2vQLpHA6wWpcXdD4gg
         OH9Vw5CzZBWmrexT5qvtS1UTVYmTQr/OYR3ZwWBJt+2/GQ2pkmU4JM++V2Kua6QSln3z
         KF8Ve6GSmkJIKGfxJ3p5q4BM9ZNlko2aEhXgq/INi5jDutmSHSJTUBQja7Wq/tfpAoqr
         sUDDEteQlEZkpPxUbNKh7WtBsORCzinoZ9KfrMQD4icM5tD1oY9xFYHYPl2mPq2urD/9
         vJmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801279; x=1798406079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        b=MscqCxM+b5r4OmZ7xnorC8F1DGTYX+GSoHrzY8TK0l2m/qs5ncfbAyEFERGT8LRarV
         yA6032LHyi2O27CEzJfkBs8tXjbSilHLUoOJR8iHNPO3paVkZOvFOPe5PhVew/DZvxiF
         5LVVINUAXTI0PfrewC+yoQWJANeH2YhTzhst9KOFPp/lZfHqCKriHZXzpsHkNblC2CGr
         NLmGJyb+vHj2UCUlTu73TvzFexhoxrUgZqMmelDsxI4LxyPfDHXK2u3M8wsU/mMKoRfe
         EQmEsSWvb/4ktS1MojO0CU7Kx315He0lyXJT4VYBkjypG9cRhDEdsv5ZE0pkAjBfbm1A
         dLAA==
X-Forwarded-Encrypted: i=1; AL+hErFfJpRIpV/Iu/0Bek/ighD+w32Bkl2iZDQzi3FHke+CmgAInWGVlS/+27LSZS/gzYO1xlgmHfOXn25u@vger.kernel.org
X-Gm-Message-State: AB4q+uG68WOyl5Kit/Fbsrn4zG2sg+HhZBnjUzAHkxhc+MOdgwPK/WZk
	5KddzMSS/yDYvRBTlo8TYRJhcouEv3nGhYnxp6Nvh6vIG4CtxFYcyYAL8mVZEjBH0sdhZYJ4spb
	nGyd98Ovajmnj7oq8d+G+WHQlnWY4TGc=
X-Gm-Gg: AZFdTZdJuvOZ8LVn71zViMPF6+a4yelwA6GWxCfTThT4MJx/tpjKkLnYWBxCpp6ZI+s
	8UVnRszzF8QrNdne1EG5nkZqgtN6jJPmYVnHt2dKDMZxcpp3VcoEWKDLpG8n6KsSRvcQB43WFl2
	AgZlhXrtgAJ9UviwH5geKpKEamC2xrVrhrLhGyDx4eFvN016EY7uBXf3z/hfR3WoE7wAVOBHuzJ
	NVAZjRXyODASu0Ha6OmM7jyeghVo9bM353YbGTW1KFa+v1027/fKiQrUaXULkgSwuvVVXKoseSf
	yinjrHggxd7csb6uLUz9s0jPC7lkj60i7XTBppBoxk1C1TynISgRpyp1zwqXrN3PTs2Ug5By/7M
	7SCxKFSf4cOFO5DEbSGFZM5oXI1nyUcvjHgAMhTTM2FF7lbWu3hdqlWLpZlewNOtRS9P6egul+B
	kyalT/LTbcjVPjfyIhxR52/y7hZN5csZgOyS/i
X-Received: by 2002:a05:690e:134f:b0:67b:ed25:6981 with SMTP id
 956f58d0204a3-681d9e6acc3mr1829651d50.77.1797801279277; Sun, 20 Dec 2026
 13:14:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com> <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 22:14:28 +0100
X-Gm-Features: Aa3M54p0YXmfV3Rr00YXiW1zFtFZkGkjZEURVx5T3QLSx1FlqBUTEtvSi77Ksqo
Message-ID: <CAFBinCARe+02EEow6vnpdCK3LKc3todJE=Zg6EHkFBk63Upj7w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 11:53=E2=80=AFAM Valerio Setti <vsetti@baylibre.com=
> wrote:
>
> Following an offline discussion with Amlogic engineers, it turned out tha=
t
> AUDIN actually takes the full 1KB range. Update the example
> accordingly.
>
> Fixes: 7894dc80c49c ("ASoC: dt-bindings: add amlogic,gxbb-audin")
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
