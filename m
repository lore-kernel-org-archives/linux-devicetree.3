Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373420;
	b=f2EIqcfe930UGX9/tC/Nmz4adrgiieLZcDBiNJ7AVlrxnt0b4QNkwMxsYC82Qh9w8FS5
	 jnHa3lOZGA0HKb6o1clOPzQyc+koJOb8+XYHRxa5KmrwoIJZO2OwMOW1Sk+aVZtUZeZm8
	 YzGEpq8EMHpb04rtZxf4hs02vX+/+LOLFEgozvoaOeSNpX7RDVxTZ5qnhmtXIpPZBgMez
	 Re/OKArmgGGCMY4va+TO7/tiE7NINJBslVTkkWRoSb4ugWzNlSKHQ96yk7kcnsICm3xkk
	 7kkJtYFn79JnEt4q+td6R39YqCEpzRUksyeRfSl5H6AbJBnJqY6NbQtqkwWd+K9PwRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
	b=bie7jMQ/9081ApWNHbsJJsrtx+lJ4lFR3pTmGG8uuuBT+vq+RmphwJG9SxIUxEXpZR46
	 mHR2XkY5CmgbrqCVHa8nmPgufdKeTqgj7qTqVkx3JjnTX0xOaGNb9w/5nOvLWy9hK7l7s
	 czqItlfHT24KhzgpJ7BgYNteX6d0yRiIXmNxJN78s7AkeFaGW0fZLzuMGikO19C4fVHro
	 6Gw2HmOJRM/5B8PzRGcjM9MwsJDly8HVffVoSi/0EypbKhbJKyOPAcq8N9xA2i6IH4bfF
	 zwE5C4ylbhKEvOzV/KAdmvpCfvQRM0lUzm6MR3m3F5pjSkMpJ8eXTUCEo6CRHX1fDOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nb07k+YX;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45052606A33F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45052606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nb07k+YX
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso3380515e9.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 00:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373419; x=1796978219; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=nb07k+YX+g+SCtN8/fgQRtyzg5bvPLpkaoNsFhzMlimwkhaSwrYC+fs0X3yLfV+f7c
         izUtHpGsaad7B/Yoaz+TDWKO8xD1y3OLYqNP3cvNkC2het9bz+btOthG3obdP1cRMQUc
         +xyQESxgGXNfET8FjzUlSGeL1rqqxH0VKxmhlEeQFuvcsnCG+On31YZkRoZW5LpR8Ln4
         HMu1KFbWlrsz8HC9qIVMeQTweqXg4zHIsJM4/+qZNdP9dN3tWAeDSf4XvV1QXXQPIC+q
         vP2iL7UiJPybLCwjBEdvNuBAZaaYu/ae80mRc+Ayt8H2AVVS9WcC+EAH93OcZmATT+hy
         3YJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373419; x=1796978219;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=dwPRG8xAHCNJUbsO9x9x3KppEBojRUFyvbAhxad4E3tFZhlge4tXgOoYGNVn6kBnGn
         Vw1357EC/lwO9or6Ufyeas+bXsruSAJEQjEjRuKaFNbkKXtOu/C0cUXLWMJiHXgHI1du
         A4Qw5HsZgqe3Jx+YthoqeHJIa4jni8wZpAxTZ7zQGctrK3QfVhpyeGvNR3iznzYmCmrP
         iJM8aPGXEJkoHMB1ancTOLhjbDqlnSme7r1DOFQi6lReHkxJU9Z6QCcEVI9WUgmyN69w
         OiUo/gcYluBS5tqbKx6ofw2yaH2rIs/TEduPctttfqy07qZ+TK2K1NsccFYFFaa5m1gd
         u5wQ==
X-Forwarded-Encrypted: i=1; AL+hErGPo+omPd/gg7T31N4YpZYw+NuXqi+6Vh+n9zV/ftsl3TJfRK+im+6PdvcJszFfkOyC9AUE6EJ6X0il@vger.kernel.org
X-Gm-Message-State: APuU4Z+tHNUgIsAcACNS5FQNFt8L/8psX+qpBusJDArf6mg4kixsdUWo
	KRvpDMWxgf4xkV8bnYUnJJAMWUrgdRU5RRK6XM2syEko42TrMT7oxV99aVWgEpuxt8c=
X-Gm-Gg: AZFdTZcBbI7LfTbCgcHJnC+QRdTfdeKmdqvYq5uDKkrGm2wnzYECnq2m0th9RHwIo5s
	z4gdEFfja+UpVPLhKfWFshpbaJqB4BDA6TQmiLsi/DgEquGCCYrpa8dNWvoxVRMr4EdziMXnIIE
	MMN2Xie1RsAQhw/40e5CLmflsjtbibp1FWQW/K1i+JHDygmtz9GaKygcgrDEb0uKwkcmdJL8Ltd
	ERYnPhyI85D0ME2ptDrRPsJ7f589gX++M7bP/gYmbByIo6Lxq3s2ptekCnEsxQbF3bMAxCMqOkn
	5WyIjA7F+UIcglDHyIZkiqdPY0gx56UlDJnE5NeBIdyeniHvg9sdshHCljMNOxytJoSNNjb5HLB
	DO7JbZbZwze9PZMUoCcLQKq9uptDRSARnuzbbOhgDlizFFcXCvnUdqCO0FDFsED77ze9YgvgjVi
	JEh2q+lgahrUN8Deu5KyOTr7O7FVCfLErU+q1dZYZ+3oyrIu+T//PvvxzSlMWGAQuGnrMRB74Ei
	LPNy0KSqFZowEUnF7DPiV6jD8XOeQzGyqU92AFjaG77K5uwrpULr1zyUpoHcwNmqg4DUf/SaHJV
	byt8Yz7K017B3ECAyGMmcEVVoY8RbIG3Z9kbMpHMrSBZD4DtdYkPhjKDJvPNwL12O1zOU9HCgQw
	QlvtNF9pju+Qmc9/oWJEj8IfWfOnBnwVca0FO
X-Received: by 2002:a05:600d:6504:10b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bbeb8f5c3amr14296405e9.31.1796373418874;
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe008d0c8sm148663235e9.6.2026.12.04.00.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Date: Fri, 4 Dec 2026 09:36:57 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ6qLFJPySgt3mT@monoceros>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
 <20261204074328.3741080-3-jeroen.trappers@gmail.com>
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
	protocol="application/pgp-signature"; boundary="uemn5qygu43v35ps"
Content-Disposition: inline
In-Reply-To: <20261204074328.3741080-3-jeroen.trappers@gmail.com>


--uemn5qygu43v35ps
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

Hello,

just after replying to (implicit) v1, I found this v2. So I'm repeating
my feedback here to make it easy not to miss it.

On Fri, Dec 04, 2026 at 08:43:27AM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

Please drop <linux/mod_devicetable.h>. It's not needed here as both
<linux/of.h> and <linux/platform_device.h> already provide of_device_id
in a more effective way (that is without introducing many unneeded
*_device_id and thus useless build dependencies).

I plan to drop <linux/mod_devicetable.h> soon.

Best regards
Uwe

--uemn5qygu43v35ps
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSe6UACgkQj4D7WH0S
/k5awQf/fKLZI1rQNt0/iQfSA18Nz83w3xdUGv9PSVONfAOGqri6De9g7RM15LHe
tJGsBd4ovAxL9NURvR2Crc2T3LMQKxEp/jovKMhhZyEZf9sNJRPatz8AnaR+WIRI
wDV0MFg8IkwwH4N61Ky9YzQPmu0z0sqok7RpnyillP9OUPs48STbUNAO/gVjppxm
bWSVpZvXDZzJtRNrEh1+pxb6VC75FPpynZlSG5LOZsDKJt5moJIA9FcMpgEiEOL3
NVH1zdP7uFfXM3npb/hoNzy2mdOD159re6SpoZS2IMMXMVIPXUrG/hFv/urIv5yE
CGJBdupq9x5qJ46NbYcWJk2q5135CQ==
=BwE5
-----END PGP SIGNATURE-----

--uemn5qygu43v35ps--
