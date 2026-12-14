Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234616;
	b=g+jWKN7/Y3UmBI0oQyNLAq32gDhW8AQr87KNbB6YtqMFkiEv29zmPHqWj86MIc58DCWC
	 Ymp/G1Y2g9DcJikJPVave/pq4Z8U37JGJg+V8cLRCjb0t4k/XxF4qRaOye4Cf0smz6vjm
	 UPhUahfj8GmdF2Iu3lSjIHWgOwkpdFUcdjg3y5ArquCyFyMhiURPLj/GWNstr8aVUVQBx
	 hBLtLJeZQGRJiNFDYbbjXYAU+elK2HObf9Hmi/Vhz8CE8rUoUDi4/HHpRSmD24L6q2mxy
	 mBWM2Qo4RdVA2kuvJaQo5TPq4aKV8pzgCkV8AbtxZb+sVfkxw7rhoOyPT+nXfBkRmig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
	b=pBRowr981wb/60ULYBTlp+es4RQ32bJ1gsp6q1OG4xjzhhsslT2lWU+k3N52VcwcxKIG
	 nCftHlJZV+ctR9C9mWwCH7HcOt4iMPfFx3bKcPgSopUzpGu3lnKQyhRaiY78zn7fZR3pq
	 vfB8SQncmIAw9CL7MOtBBZEj41nXuTHFJZToNOF6scW9yBU9WQQ02OeKENkuaQfAPJwzD
	 YCA64GsCcr10qXBablCeY4aVs9lKhQhC+wDho6nufz+KijKmYgDDTKu4DAKj+faAJVYix
	 bIweMn+rrs4fRLKoTANRctFXRy67Fy9FEqbLaWPswB6gbcT7rxwQfY1YsuayhVf7ThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mh3DTH75;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C92606A330
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C92606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mh3DTH75
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso1432935e9.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234615; x=1797839415; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=mh3DTH75H2aot69Byb9lKgwRDc/KD1jWlxSu7qKaNZzt9C9Nasa6+qpB1lqOBaLyRz
         iwrkpBerBDrbUpm115QZ93MLsgqezonlNSAdwCwX+8uJKOzlR6jtAW77wsi9gyvhjd6Q
         IWV/aIKg+as/09mINSE6cnRevFCZVCHb73Qc+blUKd77jGqWff2YeE06p1D21Lg63jSK
         cug1XRr5YJgojfhi5g4lyoLx985Ilv7hs31o2hWQST27XaurS5cMobE7mSdE1DaM9jDz
         8tXcT6E6znY+f6JYA9PRxmZa7oujKOR20hsGJWrEaa6U4w4ehtlz2U2bKMwXkglLe8QS
         2xsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234615; x=1797839415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=BETf3wbwAMPqQRLcjP2iNkgjBh0+melQmVpBxyki+iulvFS5o2MBNpflSxrV03uFIB
         Fww3QE2YUNiyTTW4NtuPp1Gz9yETPaDf0ztQe96ogUNUrb9GOA/s1YjryL6w494vjf6Z
         YZV0zK+EwkiFNTuOKnkZg+as/TtkW1byoeKTD6Qm32mevxcAlI95f51mNv801q16t7NQ
         cjfbQ3wAeDUv8KGE/lpOk7HEP3CIJfm5LQ4bedkqO7iL2dEyeFaf2fh8q+WrysGunoEB
         Zlt/qU/5S7zLqbuzbhyeqRYkqcMlSrEUWmbBgOlIZDoh0hDa6yXB2++dmXsBuHgut9xF
         RaPA==
X-Forwarded-Encrypted: i=1; AL+hErGa/xspgS1NuDmy3ck3klPJJGdroDBm+nbU4y4/2HUQ8PeLc8pZISpKC3h2WZPa4A9/gft9fTZbAqE1@vger.kernel.org
X-Gm-Message-State: APuU4Z+q9Auzm0LnoFCEJcEYVDinotHi3Gn/Mp+Zt6c38Pbl2sYRaO1/
	MQF4Un2NJG9v1RmDpvAnZMzO/KPLPEqyEo1a2NHFv0FI9l/GZ9kfLqz3B5JYghLsIOg=
X-Gm-Gg: AZFdTZczgogbm8ImN7QPqkvfgL5kS2jvBHZN/nVqo5WktWh4yd76duFYoE1ea+CZb1V
	871gcuBo0mkMre6h8VWj5dL3rr7gC6gE3bcvPoAVbPL7+nmo9KxGgzrvVtptOvPTFoM82nMoKQ+
	SsGYVbNYjoQT8Xg09wjKE/fUNcrFB1j7BVVZwlwayd5vBSrpKTbN0jzEKJyOXxQvKKuweKbpokh
	T0aplhm4tckAH1CwDVkFavzsii973tJGn8Xm4XH8wCmWPT2adw9FIRsN1jO495lVGb0GZT1EkGA
	illRE+tb2MkqnuuwIAzuyRun02wDp2Gt7pW6HqFwMwlJZZEZUdgoVrpDinGTH5vRd3ZCwPlKGqi
	a6XCQeHSthsv0cSrRtXWtEFvjE3UNEmavkqmzOHOMAFvKe41N4Bafb0IH9rgk76GoKREDQB3/Of
	PG1hgn4JnTn3qRv3icwg/iYX7r9Kucz4IEYFWBIiddv21H2TzJzq8Ka5OzvTr85C8w3T+hF+lam
	LPH724EGUo+nV/DEo5KEaM1Kauoglu7DgOjJLeAtR12fkItTLLOf+GRLq/ph1Hkzy+5h80kYWWo
	QtGLvaNoL/K3s22NLyEThvMH7SP2BwO0vCRZtfX+CZNcdJBuOebo0Pkm9NgD3yJ7x6uLrHjqtGg
	mpLPJZmBd77Bii6ClDa/PXgtj9HlEhr3Jp4IYcg==
X-Received: by 2002:a05:600c:e548:20b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bc39f8ebdbmr44643465e9.30.1797234614863;
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm247573985e9.14.2026.12.13.23.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Date: Mon, 14 Dec 2026 08:50:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jjian Zhou <Jjian.Zhou@mediatek.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
Message-ID: <ax-feuhKmIGi6P5O@monoceros>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="xfzwolfmk46w6trt"
Content-Disposition: inline
In-Reply-To: <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>


--xfzwolfmk46w6trt
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:04:57PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

Same as for your clk series here: Please don't include
<linux/mod_devicetable.h>, <linux/platform_device.h> already gives you
of_device_id.

Best regards
Uwe

--xfzwolfmk46w6trt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn7EACgkQj4D7WH0S
/k6HjQf/QK/RWKTqwSeuEaHulwR1NwhY2yIydR03UjPQ5oUN2+/67KISvMGCCtzt
wBQwjUzzOZ0gJ59zcNwop9nGNiUM2ck5HWcQlpdmoZMf2LFrX22Wf7dYEWhmjbeq
QB8hs2j+rqyfB71YFokQ3TvY1wYs0BzevpBM3LF7kuiY8qEMRUaGZn4dly606nGv
5p/rK9cnjk92Xmu1FpMoIJg+MDXfFS/I8z6wmzwws12QTv46XTrmz5aM5uAwtR2G
PnBtIpQ52B1ri02YnTAzFMci1mdO3G7tJdkYgSYQWb21stvQTWSghGvC3FQ7W63A
lxY1MPSJizcQj2GudrLXqhmmwRVaxw==
=bvda
-----END PGP SIGNATURE-----

--xfzwolfmk46w6trt--
