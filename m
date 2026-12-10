Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925295;
	b=PfHFb4O0BKKzCqUSfm/hl7eaTAmP4K3fHoZxzhQzfqIm2ny2ypD4OGFTKYYwuF7/qnv3
	 cNA9qvwse+FEnBcUsZan6o+HrQUg7ZEAYUJW/qfo2NumBfpwVV7CKRAT6BHqcA7Iw0+0Y
	 07dz4MrtQLdgvlUbjZmyu5zWWnWP6NFWFIzf/lOKkzGRSo41xX5aYh5W74WmENbfvWVBh
	 7IWJNqpJ7X5Hn8qA5iy/RIL/6a2514KweDr2pSgppqqU3eXzwVK+0HnODh8zYVtjGyxgg
	 5L6HVn1ovUhKRBnsVvW65xnzGIwIzl+a4+wT6R8hCwUGWbRa7XzkDYcg6s53G7yoe0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6AgGrJSjVzZ5RSxx3acVOKrZDDESDE93n3XPsLlglxk=;
	b=JQ/bS3rkzOX2f/ekXYiZBdhpMBfEkuOZtYLFBHEsOqZkF2iejOM2KD7EaTJx7nb8H5dj
	 x/TPjq+uM9/SWvKq2fMf6beYNcsSGdTOlyeyiAnDClKLvjA7ahrXbdRtteKClj0YDRPUk
	 P5flNFupVKqh6vl81cASYlIkx6dCO5Gkjzu4fcmDnvKWz3V62Pqoal8nD9/ynbT1XfyJc
	 WB/PcKo6g0LkSmPLaym9AEGAgAQxYhTl0uJ0Oyx8ZQVaNeNEvLgacn+poRQTJ7Vay+p3r
	 Gzotz1BDUBgZTV0wcJK5fY3owR0FJD72rLZvx+m0LMwdgnCtgLoINpc4MgQUKHSs1bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oagt2GWm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDF1606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oagt2GWm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso11928f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796925293; x=1797530093; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6AgGrJSjVzZ5RSxx3acVOKrZDDESDE93n3XPsLlglxk=;
        b=oagt2GWm+UpZ5sg7KBkxSP6W49GBCNEm5COHKS0i8rqrfy5y5aRUasWSl8JKHJLHQW
         p0xP2q9uwb4kG/+GPNX2NQ5Msvtb2uVYaxh87+/jHpIQL2yskpxCWTJ9vyZTxibjMW+j
         7COppYQ0fimtFdPxNYZ1cOYGLApGoY7osS9xbCZVIZgGmNVm8xCNunIgZIO+qYZWubFU
         SYamcCHbmWDcpS/Uht4I2W7jqvYAPRk95mDEvd5XF6OaowyvK9OYV7ku5MkZ6Ln+7Kpq
         UkT/NKmsBz2Z2sIDQUvdmvvejtIcQwMsi2/nDz3dwo5vlxXRmaH8fNn5TTwcHh77G7uS
         yPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925293; x=1797530093;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AgGrJSjVzZ5RSxx3acVOKrZDDESDE93n3XPsLlglxk=;
        b=dEFFS6s1OXlhXnrnbDunNfwsEYqZsy/4syVZ0DTZZZRqBqLl6V+Q8xanuI9Z/Ox+gD
         nZxLkAsBT6yom1EfwBl0JN5E51JN4D+kkDv+pAg+4Kr5q9cuHxGjElm6DlTo6QoBB2RD
         XnTunxqSIfjQeCS3a+FDBL7ncee8uF75/4IwL3lgmjfJ0iB8NP5mzMM0o597H6VuNzUr
         bXhokqV/0mhF0yaVwkvpGSZ3+9dYXun+9mDVaD7HsErEbkFrc3dUEnYv/kbFETKvIvP4
         hTntFeG2yadjIcWKs43Pii1PcQUneanwgTb8pGaiSX5RNRl/35Z0Q3H9AsVyjOSyRiRK
         jZsw==
X-Forwarded-Encrypted: i=1; AL+hErE7LvwtR06tCe5mbeG/vIlzcIyyIgAPCl4zDawCB6la8w89oDZlolLNj25Y89DFZl+v3EaNkGWb2Stp@vger.kernel.org
X-Gm-Message-State: AB4q+uFZcK9ofCLjBxIDgPPB/jm69NcG5MU3xG7Aj5ob9VhEorQecG4C
	09kOL4fp8XsQCvmCgg2T/sZOA3CMTwQdeAhCRhcNxH5tNiQZ1lmEF2XzLAiD2ipUmgM=
X-Gm-Gg: AZFdTZcRPpB+s9ZeqAfanF9KspKCO9hTKkZE4R/aQuxwVwFpmbphb9CaWxfQ/N7cQxh
	sM2HBD77j3TAIOeuR5kaIF5osUOLNDCQ2z1LB460CXiWTvmEhQ7hm99mtOXc4XcmPHk8BCgGuD8
	uQtqKileZEJaycL6USb/A+OuyzdFr3JprZZpWjKZ8xOzXxahR8fWXmFZJdLoM/0DCqXXyifL5t2
	ulPrWarTpHEJ2Dz1IX27vDGaVs5WX58RJzWpzWH5zgXprkQxv2wYM2XvqfCtwN7VxPBm4eOawL0
	9ZtVA4f3oaYCp0cKmsHzBcQ8G8jvC5HsrWkD5oPYz30pbTVUApKhYfkH0YAMj5N2Gv5YpOSBKkM
	wbGYRxl/W4JxmfKueXzuSx0iJ41YCIhN9vG9zIKKfRjE9cbvWvvQ4AtDUcPmB2rnD3X4ESxwo3Y
	yfc6VdrTMuuvWW5mOUIL/1MYxFyidUuI2URP+LtYvSy5FLOza3yxnl++M240dGpK/2tb1VgQPfb
	8ugYhskPcor3VVAP9SWcg+/Kk+TXhLOWVGxFgNoMqy1TiR6mCTBZ8mvIoVivSRKoygFy38CP2dV
	ksF4Js8v4ERD71o2jL1rROko1h40jtW5xsTytMbWIzeykSRK0Y1UYaMiXQcWfOTy1RCzQUvdYrk
	DfpfjS2miamUpPDpBb2WXblyReu4tLoxl0FAp2g==
X-Received: by 2002:a05:6000:144c:b0:4ab:7c3:101 with SMTP id ffacd0b85a97d-4e0496ec265mr10899286f8f.22.1796925293053;
        Thu, 10 Dec 2026 09:54:53 -0800 (PST)
Received: from localhost (p200300f65f125a08aaf95971aa3b7ddb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:aaf9:5971:aa3b:7ddb])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5af2sm11725784f8f.18.2026.12.10.09.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:54:52 -0800 (PST)
Date: Thu, 10 Dec 2026 18:54:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: =?utf-8?Q?Beno=C3=AEt?= Monin <benoit.monin@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jun Chang <jun.chang@metanoia-comm.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Randolph Sheng-Kai =?utf-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: metanoia: add MT2824 PLL driver
Message-ID: <axrnIUZ-_x0VtfMG@monoceros>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-3-3b9858947189@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="tvo34poxgfxcuzb5"
Content-Disposition: inline
In-Reply-To: <20261210-mt2824-clk-v1-3-3b9858947189@bootlin.com>


--tvo34poxgfxcuzb5
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 3/4] clk: metanoia: add MT2824 PLL driver
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 11:57:34AM +0100, Beno=EEt Monin wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides struct of_device_id with less
overhead than <linux/mod_devicetable.h>. So please drop
<linux/mod_devicetable.h>.

Similar for patch 4/4.

Best regards
Uwe

--tvo34poxgfxcuzb5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsa52kACgkQj4D7WH0S
/k5cNgf/XWMTnK5VHnqYW3R3nzdxZhwSL3SnLi9ayb5WDp6jnF9T4t1Cui6t8xYA
+0zxHe9KEHU7fWnvzbOrfywRgFHnDF9o8XoJsJ3bUvinURMzyWLEP9ZbHOdtumsD
MYS/rE0WN2JG8D9b/xHRUFMnRQLo7E4eyKgzu4inLTJ0Ayi1/UOs29jzLVB7VEuJ
QTl3uUtgq4M8IQQBkPN9qr6K2Fk9E473xL3c7CWo7RlA3Nd07rHHg0gPwj37yS45
+/qe1gl6Cy/jBxiY2MUKVOKoPGMrn1jtv8KpVAO9CtJNpUdWYFnjKrqKOx96Scm+
NKzrCik8IgXoMe85Kv1JR/g87W+e7w==
=qm0B
-----END PGP SIGNATURE-----

--tvo34poxgfxcuzb5--
