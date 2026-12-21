Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855345;
	b=1Dl8xqXkawMGXqcrNl9WfHjNT8aQQyt+ogr7plZxzlHH1lr62WS3qwgLukLrr2EsERwd
	 lUhMY+bK6tggg/oGeWdU2Ce6Se1WO7k6Cwzx5fLkC3e+4jKyDDsqilUdVAmRd2h18Kmtc
	 VcxXO9MAYk9ObtvDqXVtwPA7vJizArxTA8i7BLo7hdh2gIsbkE6P9r6X1gUrIFhDgX+dz
	 PoqQU19YiSpbmwng3XqkWwBj9RCk4A6RASDuRr/JNkhLiPeSARUJF1sg7cEmC8atptQu6
	 mGxQdbT++SY+bQ28GStLoXLoD8DSwHnRWY1o0wieAh4sd8WJ1AvElxJG2YszXk38DsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
	b=e34Ox5NkMr5SEln/fVTJAscFUm9XI1ZdZKi4MaT3XNmnlT/LupYAp1IqNRqKzcMunodg
	 r/vFxwMgFanqUqpN6gy4eVdkz4AuLSSeHIKWuJPxMqbACIgJ7GnXLd3dky+3yPAvDB3AX
	 2PNpF6T9ancpFLWhcL4oy7Oc1aw2wtp9FLWkVBhfMoKzgyISoKGsAIbmZG/0D9pe2LUln
	 ORT81vQaIvwAYamYatLbQdlqZgqFYIUYi1fbvLY61vuQZVt3ppThqfJcBUaEWja84vcAH
	 7u/Tb2NHZcbySIDEOAC0fl93j4KP2thUPmnUolpVZwGIIOT6UZyRdBXcsd+FevlX6LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p7zwx7gH;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5CA606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5CA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p7zwx7gH
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso36059525e9.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797855343; x=1798460143; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=p7zwx7gHc0UJAiD2mICrLgCwuBq4wVizyT1DQ17XDIEiBKzdGC9V49+mJURZcDA69Y
         tGa/cX6hjevTTsu21IABQEW/FhdxaozpNsj4c2OT8eKNCboqjhfeGX5E+N2AB2hXbBg3
         26upPNVEX4UdyAx/Rp8sKOwVw15zdq4si0SmlQJtDbQOE53kqrtTj8jPj7KN9g7m+hw3
         htVW7FQBxYtoSr9dTEXX72bUW/uldUjJj6WBlKIAc7WdaSTmI5LHbmDEy1CGUZF/u3iK
         90m1Qwd+VegtCoc/xtrgBVHqS6sayFB2KGb5Rbl6NlwrddxVqvnx7lhAB82foj69ntip
         awGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855343; x=1798460143;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=MFTLztjoxm7+dIem/umYL3WeaihZThPqEs50KMQAEcX+j0fN4DYx84dij2fvXYxHmm
         45hrIdXPWelbDzOsx4UfwYrr+f2cVdfn5iPu/oLdHgPnoKPBPsjUT0DTSyF4/B07WDz7
         /pxbW0vAmkAISdo01I9KYaZ69MAc28XPNtJPx4G76Yu3njby/DEDpuhO42joyg2wFpmc
         oaXsvQrXbC6+qh3oHPJ+s2fNrxB7vEyvw0Z7wkDoRojUHcaKk2BfIawU49RBfH3R4QaD
         gKHNudd1W/xOReqewvWnY5+rV7wqW/CxpwVCylE+jKUpW+8fChUp/gqg1UygMRo5/nXG
         L/9A==
X-Gm-Message-State: AB4q+uE3ZxHROePz1rKb3uAZSpzHKYEPidapriigv0UAMoW3gE8O0OKM
	Nw8svVhgVq5DibIc8LuD8fzTSkJ7mqfVY/XS80rweiK673fy6VhH/ZSqy5oTatwxTn4=
X-Gm-Gg: AZFdTZc3pTcXm27GWFFOYwamWw1s9fqD+ehxh7MEpZIYPhcJ6A+pu9Pto0eopQz+0z1
	SEF19QyOL3rOlKFhfcvH9cFax+8tq4aEg5k3c/61Qv+T8w2n5bgkx5iC+5LjRygQqN1ecGUl2lv
	b/hp97PKY4WjOb9kn/mvCRWdzsAEsKGkZ8X26Z2XhmkBXT4Dzoo6JODGid5KKd8s6ZLoMzpNMXq
	YmEAbBb9U+C/eY8+ZmUIvOANUNyRz9CvcoVxXh2jhxjVwpDyNswdn7FR5MdpoZO8LDZ9kZInUw3
	4SPElmhp9/lkfkNhzKbLhEqNFWVMD9eNe+mDhyrVs3dtl2hxEeEPR5fzLY+zvS91IyWZDtSAjlU
	f5tdQAItxPhdfKQf9oSKa6Ikzly/f6zJo8XZPbuPPseXkCnsx/DRS3Y6bgdVV6hsxdRtrY/Wlbl
	HjuYjp0t7pKo5cb6FwjZzAhWeUrIrQqRVXGJA08DNSqGda1s5a0g43SYhH+gx/Z6y9tlTbiSlTj
	GZk6Ra7P3pzuroDLE6RnKfA8Dw/fd8spE4Yr5H5HjVKwq2J431tJwp/0CqkAdOTRCes2EE1Sp3K
	eV67Kr/ZqlSQmEFuglFD1qoDMfvAFf60OItlscmTIKxk9jwn4C0kgon5BSoESgTvwzePFjSheMZ
	z
X-Received: by 2002:a05:600c:8287:b0:4bd:c7e5:e458 with SMTP id 5b1f17b1804b1-4bdc7e5e57dmr20519605e9.35.1797855343064;
        Mon, 21 Dec 2026 04:15:43 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm130454635e9.0.2026.12.21.04.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:15:41 -0800 (PST)
Message-ID: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, krzk+dt@kernel.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Mon, 21 Dec 2026 12:16:27 +0000
In-Reply-To: <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

On Mon, 2026-12-21 at 00:35 +0000, Jiang Tianyou via B4 Relay wrote:
> diff --git a/drivers/mfd/sec-irq.c b/drivers/mfd/sec-irq.c
> index 4286280..6f5d2ac 100644
> --- a/drivers/mfd/sec-irq.c
> +++ b/drivers/mfd/sec-irq.c
> @@ -487,6 +487,7 @@ struct regmap_irq_chip_data *sec_irq_init(struct sec_=
pmic_dev *sec_pmic)
> =C2=A0=09=09sec_irq_chip =3D &s5m8767_irq_chip;
> =C2=A0=09=09break;
> =C2=A0=09case S2DOS05:
> +=09case S2MPB02:
> =C2=A0=09=09return NULL;

are you sure you don't want interrupts?

Cheers,
A.
