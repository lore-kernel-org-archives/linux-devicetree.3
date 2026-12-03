Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287186;
	b=HnK09jUwkfuUN4+RvpFCLyEwHpAVwtG+oXxlZnnF2qQ/UdvSQ8W0gQCUD18qb5sSelA/
	 D6vPYRJw3j9FTQMHD6uhVZKIxe9o0Odl5+JbY5tiEVlqUlI8aE95uSdnW1FB5vrTl/rOJ
	 wIO+Koq/jrkWE/2GcEeTe7W8Z7dcDxy0vM3CM6Jw1F0D4WM4uUa4XYXc7HSSkXc39F9qJ
	 awflmeONpYY1/wkq2rCBvZgY/MQnN8IaHNPpcQ7l1bY/CQArdB7f7Wv1TDtdNs76dIxPK
	 +LbzeUm3IJAO7t7qqeRSFe89pibuIB0KhcvyLvW604Q0wrlYaDWs4C8XOW49J3a02iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
	b=RVOmuKQbhuy7mfzJZtmDBfz1Pp5R05Vy/XvFsJUirYUKZdV6KtXEe0DU1QPAaq6ockQy
	 cidwyhuI08YIo6UXHiAaezLLtMkcx1c07JK3dUwGJK3H9uFv4CHDMv6KPDX5CtCoZ1qUU
	 usMGCUJq1LTQxHGf1TGQru+TGjiGB9Z+8bV9M0WzNtDJqA6tS31/oevgK9tnc0gzSaQFS
	 0RsTwk6au71bFqnxUwLj2r7kjkQFTpVKxk144Jqc0taz9RsJo8e02lE1HGE7lMVBP+EEv
	 EcnJJZ6RnPZSq6Y83ScV48a+OnY5NLds8aQxrTXO2wTDQl9SFSpYLTiQA91nqzmvn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MrrKaajk;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1140606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1140606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MrrKaajk
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3308085f8f.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796287184; x=1796891984; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
        b=MrrKaajkTZFdOip2VZTpdoxjcKnMTorILa34Rmkly1pm/8uzeHl76AcKs5njNmcENJ
         oUUauc/IqHWiXmJLI9OD4OjCsgxB0LXA3R3prQKu1o+YoMVH3tioPTIbb06tYzUSe6S2
         ern88jwXKVK7/ZmjmtteqPa6pxXsBOHKsu4BoTG0yBiyeHLvPmtLDKJezy9m9Nyi5I5N
         fChhGqdDVs0ZTpAOBf1qoSkERPh+t3p9APgyRvTzpSnnJfi8N+LJNSe3gsGp4AgVVWJm
         QSRQJZvJkZ65zKXnUcm0L90VzBEbigijJMcFGbObc8dfLOQ8UF7eQA/uAEYpSSPHJlGm
         dNNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287184; x=1796891984;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
        b=xxLTj1ezjqL8E8XdxqFY78NrY1VHw/eBvwW1aux2ymRWhUcuFq3/br9uWnHkN8wfnj
         LC+sJyyBlz5v70CwGlRRyC0UiY7VPdH31bKNo/rE8+bz+12PS6RGfcL9sfczD3Gc83wZ
         LqWTqneb1bb51JzBGpYAJNeqgs3C54z5TZHvVVTPcvGwJK4SC0e1nfR3THpD2eaKI25/
         9l4BY1dw3CEv3wuAG2TaO39afjXog3N3VuGeHJw/kSZfUzo+IMi3iZK9itm5AXB7wrwp
         Lucel4xhshhPjuhthKmlKUirg3V6y5VHcid88kzhKlkZflsqOU/ZkLNxgPhtjSo5Hi7a
         bRkA==
X-Forwarded-Encrypted: i=1; AL+hErH8o+/+hp+JfuuIYIx2VSlRzhUo+xztkYYBUob1qBFe8y+wcIT8aEgXckWuSWijJy0kQlzGfnQblCxb@vger.kernel.org
X-Gm-Message-State: APuU4Z9JM6KBK2RmFaAAeeNm/QuBUO39C24RaiplFBR/JYQaWWqD57fS
	o1LVtHPNqEDYMRJfe/eUSEXuSAq9GevlKrTnfGcT8eK7Kg/hQ8NBHrly8JYNHMt8KcI=
X-Gm-Gg: AZFdTZdMDfoEa/XbPynHVXc+lAWnk3Eyr1RvUB3z9hCz3rE6wwJMwGsWnuBraN+qicp
	vWrcU/uZUpphXwiA74K2gRuE1aRHOTvTMGI0aApMN+jl8yLz2ycZOEu2jKDxPDj/LIxu2UXuSay
	C/DjxJxIOP9rZNrGzmhB3dOcc+kaBbnlBo+2TMl74l7xsobrGY3ngyHssf5sb4brsObWctQJFPw
	G4wNX0AQIDAtKeMoAl3kM8euKfiTXJ8z7PSBa8+yRx1SX3XT4Iqd8Jh915jQdZDSu6pj9v45ELM
	iQsYVfRn5NI9MXs8Ru0XPfwE/5PZgbUanXsSuGISlIR1cyizR6tVed6ksushNBA+mS4gFN2yy2f
	AEAUlJ1HE7E2SpvN0WNZcJKc1x6hvH3o88n41kSjUTJborL6B/+L8XgdFfjVD1IYD0W5CzzWdGs
	VXAUdeM0yj94D2GWMfweVsDq2WwVqv3a6i0Oku7ZLUDWReKoRsXT9lal7Hlz+h2htgbjGQ5txT8
	TmESPxfXTL+C6dewBtH7ujtUhrHHRHZP/naiqBL/QsSb7KXptMiZk2+mVTl8E8wzbceXBtfmKb2
	t3PaUvEssPdtQEzHbW3JV78OwAjJKNgWWzl0pSr4GBSs0uCFa9Yr8DQ7kYRVzyJvQ7UJRwgWs7O
	w7PyZ3/me9qot30lxkjZNZmnK/VGfEuoc74M=
X-Received: by 2002:a05:6000:60a:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4cec7f28e9bmr3290029f8f.46.1796287184324;
        Thu, 03 Dec 2026 00:39:44 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4b70c05b9desm58932608f8f.54.2026.12.03.00.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:39:43 -0800 (PST)
Date: Thu, 3 Dec 2026 09:39:42 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Message-ID: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
 <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ij7wcdqvnuenaoqc"
Content-Disposition: inline
In-Reply-To: <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>


--ij7wcdqvnuenaoqc
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 02:33:24AM +0100, Gianfranco Mariotti wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id and does
that more effectively than <linux/mod_devicetable.h> which ships all
*_device_id structs and thus introduces a bunch of unneeded build
dependencies.

Please drop the latter, also because I work on removing that header.

Best regards
Uwe

--ij7wcdqvnuenaoqc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRKsoACgkQj4D7WH0S
/k4h9gf+IlIsuGdyjRYqoEKc+uXCCpEn5llQw3qqecOFV5KmHh07FhkoIZkhwBK8
aMidWIiTEulis6aaOeXTMha2MhNvAFfZoKTJIODpX2Zo/Q9EgZt+7jgjJucTe/qN
iqU7EPXwg12misgANLejFbflGqruqnEr6dBMjNmd8/fGgzH36EZfNYvkxO4kW3yH
ch+23kKULc1lEkY1Js/bZlakvkduTvL15fFt6vf3sNNnzz+VuYHUwIZIL+o5WpsB
lSYqhti1uHtir9JzyYASk1B1DSgw2sgYHABhGwzzdt2ZPMYQrUkT33ys6PKuUGQN
zvgfXuahWmktk86KWL5KSfiXBfjghg==
=RUU7
-----END PGP SIGNATURE-----

--ij7wcdqvnuenaoqc--
