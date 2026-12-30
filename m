Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798626633;
	b=PWMdBfttzDvewl1Nxp4Ub7Tq2a/1wEgD7wabO7CSdiIa+eDfgBkf4oEkxO8zZDhvDhrj
	 taGKQlJLFSNSr70sJBsiyPENVnAZX7l+YWlau4wukLj6tFOOenDf1SEjN81c33w7maONE
	 zdh1zXulnZyWWZEeu0QKjfztiY/p6+c6gZrKds4PdRP4Eg0qcSniikYjnhUTPUd+gUvtv
	 WW5g1AXNEgxXXdPbhSQtII4xJjw2txO4Hsvws/Wz0HPF7KoVbayicmOyNtthr/vbANzXr
	 2GkTym0SoYHsZJ/aU3DK2y84j0j/V99wL2KNDgo0jQc+2iSXBprtQBX/KbWg3gqTrvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=F4yFcrPeBWvBMkyijIknhoVnBXUF25VXw/xWiaIK4nA=;
	b=D7NQmqviBbmzMFCdZkpJ08lVjuVcZnEIcziZtCbMiqUgrU3SK7JHy5ixycbJUQ9VhHeJ
	 5y0gOpbz1+cxhDf78w4gSKY8ow5RgU646giQ+KIrvdWjEfL5RFwcHAgNkkKJ4h4re12o8
	 yquF85UfWWClmWhSp2WFNsKluk6Mmaj5TnRkXZeGyoQlbMam+Fa7a8ubFaZDdVxtLTLHV
	 wHdfsHj1Xe0WCHw2hfkjC7YOBnTHDRlgiN64OzCVqcZJCHHQ2eeDIlNpnucNPtoAyt92O
	 8znd/vm8oW1GlGg5toZBFu+X1TtuQKluLcoSxadkaChnpBBotZ4v+3K2yO7qc1N+c3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OuL3sgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BFF606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BFF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OuL3sgK
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5c708750fso4203020e87.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:30:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798626631; cv=none;
        d=google.com; s=arc-20260327;
        b=iA7iwez4OP6tA/HCuimREoqn13CUlr83PlGWahaFp/ZD0aG29iaWK1P8k4SW9tV2Oe
         6jVR7vSVdKeseY3If815TIgVIyvQ9/SPbmsTSOxrMPmzdH6Kpmzr423CuQXdZ5bcVzLV
         yCa78VgHYl9boJ7y6tNyqxowXTzChs79P8U56w+JduSH1n5EyTVt8bTGhuU+Kgw0x46F
         7EpksPWdEdbeyfpkn2Jggr1UbbjiSRcDiTCFOO9F1ZLRE6arSA5Cmh04b6IXd95IP7yR
         jE3x/wnDvnuPolwChtQtOwaoA8fYNSdyc6XIdj2mwoYUo3HMYfJr49tJIyZUT1miszFJ
         7Icg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=F4yFcrPeBWvBMkyijIknhoVnBXUF25VXw/xWiaIK4nA=;
        fh=CQMJUU3bg96qONnN5fO55Qs51QH1RocAjUj77hYhTl4=;
        b=SYTKFVl7JQ8hrZYsoF9Q9VWeJpJYxIdcn74JNDT3YbrlzjEqPXkPOCGCzFuSWzlQul
         oHwIjZks6vwvYNt3scaF0N1Bb+Ccb/xijVhPqm/u5u9+vTPyi+ZCz8BAQYZniGUmBfnw
         LbAc1GqeubWZwZIHVROTZ0uXtQAEhEGvT32K+VUVUASrW5BIyY8gNLaKnl1LwlIX++YW
         BseSQmS6iWvoT1M99I9IPnX6v+lRZvj3QBABFOh1TO730nLgDg0drNjop6+BqXLIvaZZ
         351eEJEKo2HMRH7rWW3Xv0CnZoQYPSS4ejCNxW1jnA6wjRQcdqgAMQ33WGFqbkLZ6LQb
         Mf1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798626631; x=1799231431; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F4yFcrPeBWvBMkyijIknhoVnBXUF25VXw/xWiaIK4nA=;
        b=0OuL3sgKuJ84k8Ki70zkTfcBm37Fa1Ui0I664nux0RmqfGMFcW6icKFmk1guli2tkT
         pEZfSsraUM5qV3XpmI6b/XTgDaLjqYBOj7K/jWPSuyThhxoE/YCEl2xWruu+xFi0EGmb
         vCfeS7UR2ECdBqPsM5EekP17cZKg4qTswJPxbJrvwDYFNTn177CP6OfdgfT9MLB2V2PG
         MZmsSVJUHhrjMlGno9aV2TsvTVtcELFdpxqCW3RpqVgyRklaSjaXoXvK1bwig13NaIGd
         eFZL7/gowEplGhMo5Zm2CBoFI+sdsWExYtjiPLzQoo4XbKCBtQbSET/Jz7Hdy6Bz22Du
         sB1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626631; x=1799231431;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F4yFcrPeBWvBMkyijIknhoVnBXUF25VXw/xWiaIK4nA=;
        b=BJW0h0lLk9ItB9/nn+XIGAbtkSu7hUygaeOmWjchbzchujJJw4k3xKELpsL9eJgDsD
         gaseCpvL5f4LtJuC2WsI/xN6yLqHIsNMQ2Oo3AFtGQTut8u/41fM3UgLf9sMEWlGZtJU
         hYCacw3+IO9zp8hZpZu4rwqlyFEZD2u1Oi4+lClzUwSQrYv+yUB80OHCca14ganhgH+r
         yAsfuftwXz6gIH4yrgfDPrjUN3zLvp4kd1Q4GFTFw41CGQvORQ4HzhJh1gn278yLwE40
         r4RpQ0cP95x7HR1xDslj9MOY1fV20ON3yUJvSynCadKQPPDOg4p5L64In/9zJwAxfTWl
         zNOA==
X-Forwarded-Encrypted: i=1; AL+hErEvIkYstDo7VHUyNJSBYSxcAkJlZMQquX1yEq8U3VVWaEIbK8jI/LdBsYia9xtUtBAJfW+XXoF/+yNc@vger.kernel.org
X-Gm-Message-State: AB4q+uHuMW6ApYefGJhyqJZWKJ4KIS23kqdNexzXVRbITytuqjNotpHJ
	yqcY8hFcCdUPv1nl1D28I9AouP8TdTTjgtWmeiNXWtpnn4B803jf5WtI9plYIIoBVhTaQEYHCHG
	AyCYJas6pBXpmi4DuvW9cI3AoCNHU5+4=
X-Gm-Gg: AZFdTZfQXGWdaHTxe61Q4AYY6C20FtjeXacq75v0GJWh73LXlBe+eW3HO/DCZR1hWol
	TxeE1BzhiDGcRBr6iSqTVhiKotSqjUyzDzyWv8KlrpYaYDEtpRHmGVsga8ZIWrbaFXacDmceDK+
	I+1KF/g1sr1hwWHUVCdjwLmyj/vb9Ne+DwlDuclnFpGwHvW/kYz62BRasDl93U5zK748/3QHcyo
	E/uTlow0ynv28XhZSKykvvYPfL+13Shqt/l+0DP6Z+pZ1FnArg0nvre6AhRWh/nkAtfpAkSoFRP
	nTHDL3Yy0YbhY/Mv7OeS5fTERVcObjIoXoFKUN03GunfNUcwKarfQwMeEqDGmF5f4IUHmrHwiR/
	XU9rugJrkF/oHCMiPchMNir8V3UfOQzGBXoPG2iTBci4bUONgM9g1KgyWguVHDK6PkPR1jdWMJA
	qr2vDV2ByWkpbEI/1DoRE8r4vPinGa15RKMkNRS+4rnwmdQL/jjdfGq2sSqU3aJA==
X-Received: by 2002:a05:6512:3b89:b0:5c5:ca15:9a5b with SMTP id
 2adb3069b0e04-5c5ca159d5dmr5985084e87.54.1798626630572; Wed, 30 Dec 2026
 02:30:30 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
 <20261230042634.107495-3-zichun.zhang.dev@gmail.com> <e4f876cc-4553-4976-92a6-2d782500aafe@kernel.org>
In-Reply-To: <e4f876cc-4553-4976-92a6-2d782500aafe@kernel.org>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Wed, 30 Dec 2026 18:30:18 +0800
X-Gm-Features: Aa3M54ox6YiHV6752F-4hIZzJyAzd7voSS2SDD4mkne3hkshYGRXeXPPaEh8jFo
Message-ID: <CAHp7He4gvmtVNfM4EjFLkKVMXT31XkLM1r0foDxkMOL=a_dP2A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] iio: imu: Add initial support for Bosch BMI423
To: Joshua Crofts <crofts@kernel.org>
Cc: jic23@kernel.org, jagathjog1996@gmail.com, dlechner@baylibre.com, 
	nuno.sa@analog.com, andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Joshua,

Thanks for the review!

> + array_size.h, err.h, bits.h, types.h, asm/byteorder.h

Agreed. I'll add the missing includes if I send a v3.

> Could a regcache be useful here?

I don't see much benefit from enabling regcache at this stage.

The configuration registers are only accessed during probe.
During normal operation, the driver only reads live sensor data
and returns fixed scale values.

I'd prefer to keep regcache disabled for now and revisit it when
adding runtime configuration or power management support.

> +types.h, err.h, delay.h, array_size.h, dev_printk.h

Likewise for the I2C driver.

Best regards,
Zhang Zichun
