Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038616;
	b=q3t5flGy78WzjKcNIx0+xAoqOwkepAKDXUNy28dPKwh3h0s6R85vzyd6hPHka5SspAiq
	 3LV3LNz9RXtPkcOBkwHqUa9CD9vDMbgg4XGpPXCHaYqV/pEmbVktqet8OB5SUVslbOGh5
	 fX74nWTvU8esI886eaSwNr0B8S07VFOKPSIk/iPUzrPY7fUebR3lF8ynmn7GFEfTEPgX5
	 O8IjAc0mnDphYQLbH3mOhWuJPTNh5+Vd+n8k8ki6XrRCpia3BX3HtAeRkFIytC1XyJTGj
	 QTeqNfv2wFzXhp8UTFfYXFjdnToR5egiZJC6i2BXLVhjPXg3vU65PVNcjrIvX5oBDsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
	b=Zpt7XoXOYAzp3kXsrBtHoQSCeMfK/BcWoGRVPsFLVJqtDNvOpbgrjlhMoBdr8OLPx9zZ
	 bz9LT32qWdtY2rE5tnPea4ffsKvg3m3FEn3wEQ6fqkc09mFCDpx0dI3sGKya3aVsLAwru
	 w77TPamuQ4ZFMJYKPDKtA/chetbeQyCZfJwpmeMs2Vyy2WtneZed2LDt2BovKxNX/CWAA
	 h4mLkbtysXTvFzKeXvt7OQ2dI/Qjop4SgVUGnsWo0ydyCzTPFFIRh0wNFheJQmycPzmLK
	 Z9LQdkVOU9tScbJ8qde543FKbYz1y97B1ULAL30qRH5/4CAPPSWflq+We21rzVhm6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F4D606A690
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F4D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso79305265e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796038614; x=1796643414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=A+mWuGbDASlzie8GA6dU2lhlX7gW9v0P+KF+v+e51TkuqZWEu1FFCBU9dD26LggQKc
         nJfjRBY96dm43w9kHuiwXDoJKW22wdYzq91QAjZRD9pwtEGeSoisDxhLKkVYKwWug4Vh
         YPnC8bgh2dHdggODOdyKWzRrjA4T5a5AWbIwebY2Kg2G7zK3R41wiz0hGIoyCcSG1a9X
         GtVvptCFwNdnEjgEkddn5+p3swM72DDDFHEZkEj77nQKISnTw70nYdztVlHsJAB2l8Vn
         xBudalaj2qST5ZfcIam3biTp3/8AUr8ZBO8Zd6gJKN0EtbXgaKYNa+Yb/tZPcDQXGTeN
         vuGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038614; x=1796643414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=PbRfrSVMw1aAcPeXrytyQyqAXsv7fzieh8zPlGR7nX9nKUaELok9IJ+50Yo2TeAw2C
         OG7TcliUbTszVaFCahNBJ/WGJ+ZWySNDvXaYl0lfMarxATjvX8iY6oEuGbSR3pW89pqC
         7sP6+tSBDyIZh+a9+Tf/++kjziAePkj+FSXpIfMY6uAjSQCT7J2/gKH7C1QryQjvyab4
         gCWNRuT+pE5onWBMP0L4FUzYo5hnNdQXeG9ygrjn39Kb8Fpa4LjWM5sG6XiS5sKLbZfP
         OlA/OyqEl+CenF95r1MMDXTpsbR6iMVK7Sik5S/S8yPIzkwhfgAYG81J/afgpvcM0TBt
         ROng==
X-Forwarded-Encrypted: i=1; AL+hErF0AdlzkiyAZ7i/y87NhMiIoLZVteguUUQuoF+QPWjeV2hNY0AXD7SKdL6F+RgjIBzf9I+nvuU46rzI@vger.kernel.org
X-Gm-Message-State: APuU4Z8HPuW2MsYifbXWuy8v7YGK84e9cXtu8C2+bYszgamZ1uf7FM+k
	GR/CJEljZ2O7B9k3Uyq0zirSsa+lGI8ZS3yhRYrkA08/FcyReR/UAxZe/td+SKl/bbc=
X-Gm-Gg: AZFdTZcoG1ie7gVyRpaDSiC1slrSizDVO850FI4bcn9+9BR9SC6PimdukabjH1ukntD
	YFklh6pzZhVZ+m8fOcQZC2TET43SNk1vP0skY+OE5lynMsMJ57CT3H8m7dUBFVK6xVWvHNcsrEV
	ROiLl58FJqTp68AgZmslQHzA/Lkd+1utG4fj+UdmTf3/0+xrps9WWHDUimxFaZmh7WeSQf6nlVF
	qUk30/Dk1J+216ie/Z2BaPdV3LK4ST9gRqHzlHTJaCmUifXLFQCllO/9ahyGkAeGWadUSCof/Xu
	zecR/i2EfQFkN713ZMuXfaO8xrixC/uZUed5gOIcnJ4BSB2Ud5zBO/rDHS2xYhYoWV6jgvQgB+f
	Qs0H4NiH539MXofp+R6dOx44tF523Qk2sIQ86dU9dixD8ZkS3NDic/5HFIqoD5IzZDieW5YOmGU
	vtnlTvO1n9Q57ijGCu2sc2UqIurjvdB/8i0zLDVqiO7v9JxjitScsMNWrmtQQIcxp1/5VX8kSGZ
	U5ZoGigmSYxQc8hmWmDU93F5AcSVDa5/1y0L9v3+cs5C+/MRfoxqmIkIRZiai8S95qtSih1DSIw
	LeTHi5TUk+kJCxjYheQkPKfjPWf69wjfPRmrgvfAnaGSstnbGABieKDKnOlpP59NYNQmoYAohG3
	Onp1zIkrdniZF42I=
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr707595735e9.21.1796038613837;
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab65cb42absm63730491f8f.1.2026.11.30.03.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Date: Mon, 30 Nov 2026 12:36:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: david@ixit.cz, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1fLOwUFsNHaanb@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
 <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>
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
	protocol="application/pgp-signature"; boundary="udh3pwhezvgxghlo"
Content-Disposition: inline
In-Reply-To: <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>


--udh3pwhezvgxghlo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

[dropped David Collins from Cc:, the email address doesn't exist]

Hello,

On Mon, Nov 30, 2026 at 01:36:27PM +0300, Alexey Minnekhanov wrote:
> On 11/30/26 03:13, David Heidelberg via B4 Relay wrote:
> > [.. 2136 lines quoted unmodified (I hope) ...]
>=20
> Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru> # on PM660

Please trim mails to a relevant part and don't make every reader scroll
several screens down just to notice your tested-by tag.

Thanks
Uwe

--udh3pwhezvgxghlo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNX9EACgkQj4D7WH0S
/k4hzQf9FhepQxtQmxB4UXyJ3iBVl3mdGVXKptvHjnwKETjSMblPGWAloQpdgi13
KrVQOOKLmM7jp9xzyQW6mdjO3L35ic4f4uDIJrCwNBkdaeg6w/JomcN7P+rOH0Re
1rdfYGYjLQNY1dYy/2MW+CHAIE+0hvY/1WvzRkKUTpQHhYtazp8ij3kQaz7E1vx4
imGkwvZCMdqlgAKYmM7rP1f4Bn5c+oU7c3E7XPApiH6/0AK8Au3PAq1XaEZ2Sta+
ZxRJzA9povvc5pg8lgMuRRXl7+89pOUuOQ3X4LzHDYS6B9EuWkWQcGfsmDZ76+ji
lT67C/zjNUHfKKgiwpF1UZy01oVYvw==
=+H60
-----END PGP SIGNATURE-----

--udh3pwhezvgxghlo--
