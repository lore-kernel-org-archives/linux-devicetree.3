Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280408;
	b=euBxRttzoqO4o+3RN9bHrzayi1nvk5V8hLuN7EULiVzBwS0Imv1zQqMqW3Upw4rdqhXW
	 Yib+bin0n/xP6iGI4ON+IpBamKjwDMbbQqATiMj3y90GlG/Iu7A85Xjv771QZC3vqZgPS
	 otfVLU9Pe93IVsEMCgfqmvfTNRoq3mpnYl+ibxpiYfeE5jdQkHKieXh/OIAC5uGTOxLzi
	 UNbBcL1BG1lU7VTZ+4RvCVFwCZFbx2BIvxBMuIdULdFCQR72BVclaS8U/w/ftH81Q4qLX
	 V2+zFQLT5jKRqC8QZd6gtNXewWIWByoQ1uDOSVHMgKJZEIz0GIA4mBuY3x//gSck83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
	b=o+Ecw6VUj76vQY55zujK+ka+cWbdjovjwKfSA/zwCazYHJCtXMQJWgQpAjX80G8spQeP
	 klTDi2SwRP1eOd42uMRpDIuNME32HbCxe88fFzXqb/KK+5RryZThlCj+4UbTJ9Po8nX+z
	 9yNMU0pnf4Vrj9cqOfJFWU8NWJbMh/Z1caGvS6IoyV5VZrrvdlHZB4O5wIIBsl2m8F7/u
	 oDXFMDrwc0XUQZii2saWVEcMdHovq5EQhGsrE3jdNtJQmjmtPAyumbarI/jHGnHBmz9hz
	 7y3u1+eV6iw0NEWRD74Q8haKqGjaipAlUXACQZF20eQaGqQqt4VzPfLWaMkB07+KXag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA491606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA491606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a358881793so12171f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280406; x=1797885206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=Jf1if79gYhwFK3P0BBubo2pP6Xfych3iF8PW9hq4mRfym1SLeUQQFU83fmBa46GHUZ
         yCNiCfhgldQwJzZ53pJf/Tbo8TxNFITBD/z7uUGFi6rVhF+3FunzlK3OMZsRxDCoM1Yc
         zdipr9JyQvJNXzQ1VTFP8OHbJ6Q0ID6pm3FFZB9Sit3mW88SMaT/8em/IGif3F2axflx
         6hSG24ay946Xf7LVIRIcfyM4y8tJXLo/rwizUqP7wKumQhy7SrpWKsbE3ha8gIrotmDe
         BCIDw0E6oqn1/ud7FlpktDxc1eN9uuR9gUp1+DTk3eG8InKAfQef/QHfUWy5vetgPp6P
         0rIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280406; x=1797885206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=FjO+u4uQhFLj980xid/Hae4gHqPt46hhXj0hgDrtuxwgGfK10tczdfGaSbQdRo2C4r
         haDEmH5+XV/ReJgrfVlMxrP3DRt8K6ZS0wDPjtPTh+TweTaaIpR479kW/axpDj1a0xfp
         i4uqCi9oTOwAl8xXpnka4IXi/wEg9oh4KshmwcMNxgk1GaQv2Sqe7wMPx+cYP2SKrg4i
         H6yV8chElki+iivnBnJn+OKNIzPSlO7Ob2n261tdl7+NwO1CsSb6uU97nv33gN2OrXTl
         LC2znH3OvSkS7ua6hcTgYiA+Xjdv2fbp2RgW7pV0sXdfXZXP5Zh5Zzvk/jP7WoCz8Tzb
         8gzQ==
X-Forwarded-Encrypted: i=1; AL+hErH0GYVItzaWHduE8jRA52FsjzKCMvcWQGmp6uSPDF6TLDvUtfq4rmof0T0vpx6eiYwYx5XRL/NKEssZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGbk2QjzGINLa6V83JVDSCx/bzWAbwF4OyIus4I1x3K+UWXaWHi
	RH3eHXHLnV37/Nyh7EHAgpmU+CbhUMgdU9O+YabtOzVbiRP4k3N1gMpaQOc0f5pn0ng=
X-Gm-Gg: AZFdTZc7GiJMpiDrLRX5vKG/TDxF/BYtX4r8dVTaF6WhSB4OgR3K+RxP9AEontYm55D
	RrRx0K0qSVwfdsRFUYOKuCSo8dA5tMYJew0alej01fTgkH+VF1TjV4AWK2ogoFMPh3Eh5UJCUas
	SATvIzlF+95+ZjavzQ+cr1uHE9XBTQiik41Ijxzp4V/1ySePwR9uD6n0IJCwLD3AzwPMvo9XLep
	KZ1P5zSKzEp1GaratPmQZJ61bfLiO2fZPqG3pJj+gvTRccYBJJDNv/uSTu5vO4vhlnP4ThQh9LD
	uIu8ka/nP+hQwBPsHwh4DVjw8yK2+0wjQ1zJ3v/Q39Pufqf5SadtJTDnoSgFgDR4hAr5Cj4if2X
	oSmdc87ZdhYjVaO8+xGZ+1HIAaPw34YttucvSDcV8kU3OGNLxZiI+3qBuyxL2K8K159MrXDm5yv
	nlGfCbpwXO2XdM95GAvDMDclsyMpDeOBktvrf07B43rQXjBaIEItt6OY2vsmpCbY0LMSo6tmhSc
	m8X7ADO2yqCYaGF16ORa0kU1SKh/8S6GZUSCfYgRyZlTkEczmkQpM48wbJdH/BtWirKXEpWhlZx
	vHVdVEA+HwuQRAn53/qkyJAo/OAVJ5WLrHD0O1H2DQbWWatZKozPIoQ=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e4e62ee3d3mr14340965f8f.49.1797280405993;
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90478808esm235895f8f.45.2026.12.14.12.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Date: Mon, 14 Dec 2026 21:33:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Message-ID: <ayBSESG6r7Yk4n3y@monoceros>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="vvgclze7rhwsdya7"
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>


--vvgclze7rhwsdya7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 10:20:56PM +0530, Venkat Yadlapati via B4 Relay wrote:
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>

Please don't' include <linux/mod_devicetable.h>. of_device_id is already
defined via <linux/i2c.h> and <linux/mod_devicetable.h> pulls in several
more *_device_id that you don't use and that thus create unneeded build
dependencies.

Same for patch 6 (with <linux/platform_device.h> instead of <linux/i2c.h>).

Best regards
Uwe

--vvgclze7rhwsdya7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUpAACgkQj4D7WH0S
/k7/mAf/UmEYa9vNIk8qJ8D7gnmxxO8CA+7bIfXVMtqcbCtwZRp5LFYTRNtv52yr
UL54y7aDeU66D0r1TbHDLNUQiQGIVaNI/njCqH1/zQLAWbwfATFHGZp4khl/773C
Xtd/S0zsiua/EdeqA8b2fb1gxF+kfa3hM3W84l/zFIsbS7p6nG/4nHizZVT92PuP
ZnaJkMxnjaYBZhsgdnKbpeO/2VVa5AVjSHvEZWHsAhntejD8Z5yIgS8e5NnW/7rD
FdYBFpMMFXrIl1igena+/2Fw88dTMVrt1weYsIpAQhw/awpNeFdzYEuiUdZ/Xydh
CBxLI8lOh4bVo7rs13swO6iVZXme/g==
=UJ5+
-----END PGP SIGNATURE-----

--vvgclze7rhwsdya7--
