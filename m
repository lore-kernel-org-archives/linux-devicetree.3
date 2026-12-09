Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846241;
	b=enzoXtcZpGDdWus5IehxVIPKg3dpZyX29AVGjmnHTmuLmZEzfewdywLdcvt0emx0onPy
	 mjdWT9hDx91u34qNrdzV7oE4N2514YXXGxsFskAa5Vil/KUPRYKswzrVbVH7pcAWvTo4b
	 XXCEtynRPAoupdnefIMxiWzzX37GjfQxt60yDgfT6GJ1t9omhR5h/ZgDonXdY3/DaSz3l
	 jfMH/Laelo+zlbktDhaE0VAmb5rrfNBtYlIZYydd67ocwmUICnMV7lQ3PIt5qxY0ijNIX
	 KnQVNuf5gHtokYeP2UwaW9Z6GhRy9eeXu/GHFPLE//Jkp5oiUtH2ir745dmRkVg2yaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zRJm5SNUhk2ALLZvaD0m1JHIQHp5tQde3twY0hXj8Xs=;
	b=y9NSUR+l4FwJvw1ffs/6t3dabbJMUSEjNj/1JfsUtLd/eJ6EW3jNwr7n2aJFGyjDcN4C
	 ZbOMeug12qm6R+MxN/wwiCurzkgUiUM1HU/C8Ed+Fv+UFjYSDg+HDo+0KO1Bxt70XpRm1
	 j/IGYOxKaU1L7QEXGzFBVYIYbf91ZErYbNes3e91kNTHOgdYaDeBV99tZsOMfM7oGv1l7
	 U8lpAcEi6EHrc/MohNuqSibt9TB/Udklr6K8s6kL07ko5C4A3pLupRRnoqUkiEOG12hpw
	 JC0Cn4RYAKb0Q1qLxForQy92VpyGje9zLS0bpF+EEHk/rsHuov1W2BmCKvN2FvNKSew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AJa7DusE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5E1606A32E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AJa7DusE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6842165e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796846239; x=1797451039; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zRJm5SNUhk2ALLZvaD0m1JHIQHp5tQde3twY0hXj8Xs=;
        b=AJa7DusEajj9i7H9G/wrdMYlkJcbBG99Hw0v+E5A7PNpijIO8gOOi03dMt2GDjMLDo
         SCbP7bTagAc8fAUa3nxURFeSgLw9bVsN85wmvRq+AcoZGgwnkqjtH+sQFyEnz9FuEM97
         Ve9Z+6YvkBRRTqvIcTuVE60YQZeaK1aOxXUszOCJHUwhkExsoydToBG/MlXJeuMrF93j
         8umgOvsVeuiVgB+GMzjUTuFOCkE2ASPZMw41SVD4tZh49EQMd8JLTkoF8VvHhzqiUnIZ
         EOv7V6tW6QmtcJtHjeXVvXAmnD3TF5opQ51lxsBsOCOcfcglD0AAJKgciHRUZXddzaIu
         DM5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846239; x=1797451039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zRJm5SNUhk2ALLZvaD0m1JHIQHp5tQde3twY0hXj8Xs=;
        b=m+BY9xPTQLFioCAubvFhbAaM557SolPBJS2+6tkErYfxHkyTVxoHIuJ9LvgwUBACYz
         ZvOlFuvsVqSClzjW1hXCHasuKfeUfnof/akgBlDNsJ2GeYvJyZTyxqNPvP6A1wm1634O
         1vSm9aeJiar7WSJ69Lvaj7gekgpsHXtNFo4YojXDf1Y5LzBui+YTyhNmDiv6uTkp+EmZ
         hgrTU63jRaInA+MSsFp1yVZaH35J5cPMcHwcv6JY2S4CAiSks/sVzGHU8y8fRfAmNtTz
         7mZPQeOwkSIRG1SON4WvY5XMMP4eMnOSgE4To1gL6pRfyzTqUwl5GdjK3KOMcV8zMLqu
         CUDA==
X-Forwarded-Encrypted: i=1; AL+hErGE5t7h757fzuj2GMOnPFccgJtXXw7Ym659EuhDNk9YGP1blkCvACHxcWkWYFAh1W0kNavepw0TNB8/@vger.kernel.org
X-Gm-Message-State: APuU4Z95m/YGc+ziNapdqm+fOnVD4dHcGgOEz93fuqlDSnW1p1rDHWsz
	yNB2YoP7Sy3ZiXuNtfWSku1FlYbPPPH+fOJxhqZANgdrkL3YuhIhkSKwpniaV4YNBAg=
X-Gm-Gg: AZFdTZeMeExNqdbp+STfS0+Yjqm0OpUuv9tJDQGvz86tkcaJ8+nVKixsEml4IDcr6jM
	xTEdt0jyctRhUhZr71cDnlQgf5NpLlg16WBtuQLo/JaADBKA8UUKapgayDWXxER8Qj579ZaqN11
	q33kWTY+u3x1gDfK0bgfcsxjXywss/IIj84zS5+aJN9Mb9Fwr2TUEVcoTCe2lwxRrUb5OY4nx6c
	1HgG7UcqxB6BwqIhILC3XsD/AeW/ruIW0iOQwULyVI6q8yTfr7cUywnXh26SA2Mk+x08Rh/BaQ/
	mgpHH9wt6dj1Xl7ALmcdwxQbeujtMYqC7S3y5wt4XPv9fzrP3t/FRGv5cXGLaAqIndXlMU98i7X
	1MHNW0faQKqgQek0Gdcldgm3sKqGq8abG+KhcC5gbzDN8Ven7VW+eYD6N/3pXpS2qiHuGferbSm
	VsP4Lg9Nlbu1o/4XyBqvGipSkZ7EmhJT0g8JtxuDLEPL/QiIngJjp9DAqJQc6kp4tX/YAEdYVfs
	AbxMvvZcQQ5t2yeyiZjhsFDFYMaCfulhJsScjrsO5ed+aMGXyMu3Jn2I89fVFPih5Rvy9Vafjhh
	KEfXDhJzXDxeFZbvhZgrY2L2NhaofvN3
X-Received: by 2002:a05:600c:4f4e:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bc0ed12526mr80981815e9.8.1796846239357;
        Wed, 09 Dec 2026 11:57:19 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e02a338d12sm8198839f8f.56.2026.12.09.11.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:57:18 -0800 (PST)
Date: Wed, 9 Dec 2026 20:57:16 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Petr =?utf-8?Q?=C5=A0tetiar?= <ynezz@true.cz>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Petr =?utf-8?Q?=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH 2/2] iio: pressure: add driver for InvenSense ICP-20100
Message-ID: <axmyIM96pUjpxp6i@monoceros>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261209165318.3819642-3-ynezz@true.cz>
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
	protocol="application/pgp-signature"; boundary="3b54tjgun6qdocpx"
Content-Disposition: inline
In-Reply-To: <20261209165318.3819642-3-ynezz@true.cz>


--3b54tjgun6qdocpx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] iio: pressure: add driver for InvenSense ICP-20100
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 05:53:18PM +0100, Petr =C5=A0tetiar wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id, so there
is no need to also include <linux/mod_devicetable.h>. The latter pulls
in a bunch of (here unneeded) other *_device_id so it actively hurts.
Further I want to remove <linux/mod_devicetable.h> so by not adding new
users you also help me.

Best regards
Uwe

--3b54tjgun6qdocpx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZspgACgkQj4D7WH0S
/k4vOwgAlxYfsaPkwPm8n7TxIgdV7dZ9gJO499qcQN+k4Rdiy484c5JaCvu7YPTG
44ItG1GLxwGn8N+d5a5Tk+B0E1iFQqv5uqDgQ/AK0r5CchPy4p6jg6tSn2RV++82
vo1+T9R0dYxkSHUG/NAawEdZWJR5MUwm3L4TwqnbRfGd1cICZJkNrji82Yr6DOaO
JlAVarZ42QoWF5GKIxPNx4ccQW84HyhDPBM+qez3Kfr+/UMeOxrOaVkdNsec52Zu
fQpB5tomFvIMTXgpvkRWU48DpvQK3Tqw/svpw4i2dJLecyVgdQuYP3SiT6UOz+Ix
Jm02OfvxyORNg2qjcvfrkMUrbXK66A==
=PmW1
-----END PGP SIGNATURE-----

--3b54tjgun6qdocpx--
