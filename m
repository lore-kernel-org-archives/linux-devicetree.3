Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450797;
	b=sBFCSaVbMij738uaol2mTsgdnlaZ7GqyDgvKO9G1qX86EUm8BWCEiS1oN2Zikwqv+0If
	 A2FLmefyVs6Z709ubnyoV46n/2iQz/yp0CfFJxcyCN6phqA/eD4TAwaDEpaCz9k5G1wgC
	 OYAP+2kf599VlCkR/4KUaAP47FTL2pxkwXo1kBx6qO4/ITel9zfFX1QueXWzpkO1JIPC+
	 PXGPIXlPy+w+1yHpkVAMIxhBJ7RzNJGZCgg+tlcaZzgi9AIKR3DLzoAmK1nW2TrsbgBZ8
	 H0FpJHDaHO+I7gjr0ZutyEdKjvcBJ3/3Q+AZw0O8AjYE0ayK2LL609m7fk/UiZxLq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
	b=FPrcKBPK3FcC3CeR/ZwYO8tlhkhm2kiZMdHXuZMwLtX7MjGc8ceU+A5iBqCYkPpDHdJH
	 Pcf2NvC73C5p7umspfZ93Pdd4LhOnBaswZR6kjztdWoqR6bv4nv1wTdMg85E9uOv3tF4P
	 gqkZgz6zFlwkw078G9ZEGEhp3o0XAdebch1vzCpdHg8RoLScTmlhe3DihGPD2aVXBDSd+
	 tvRecAOC64JzFVlnnuov46hfoYq1cy/74qZ2ZO48WR3aXatV5vt3JynFLACzIMBxOwLcJ
	 eZitr7MArhn9b5OaQyn4k6n0d4aY89x6ZcFlanqlFNSly/Df0CByKOF8vhbZ8qsJnCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NIHA+SJm;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA21606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA21606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NIHA+SJm
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1078078f8f.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798450795; x=1799055595; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=NIHA+SJm/AosBWwgW5bKGc01yaf6H82N65hsKPTi5QsVM805MUjD0kXZAi3Qdf3B5Y
         /MRRUNp3INttOZaBr3ny0G1RxX1CD+NxGk5+LbwRSZ09fBNqYdnEWKdLZPMVOv8cCLbw
         o9sAkjqXDY6MU2q33V16A7Bw1fNYWO8Xq7qIj/fEsojrbfoV2y0CKZP18gyz6RbFu0dX
         hmseg7EoffmM4s0xZX/iy6g/7IRiKSw0XtS1ncvaYi/Lu/tMYerXepGLY9vVOxqGSQ+k
         llDwCEjblHj1H04X73GT6zuDvAgkZ679fL8amI/pVlmH92IOFb/tOffrCtBojVAcgVRC
         Ctxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450795; x=1799055595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=1jaxOMalkr6YjxheUF/H2S4j6sQrRDJcL9BFgZ+CgDtXz+RV+hycCosJQ7Cjm5Rco3
         HtwsX99flsAadLsIeHcMAs03QS1OZr5V8ElDbbfNLoir3V9TOePCMVXtQ9eyIVyoHehU
         N9qzTiWsUkI6Ym8YmBZzBOchcX5jkqD2B2PqamRsePdWDtN3sAmgYGhT4C/tzJ4Vw+Iy
         eS1YSjx941n8ZNnlfqlmZ61lwp9O/lZC0e259NsIbVGJhd7WMuSvaQY4X+VNPyoeMoL3
         Uo4QPFKFEgJqCiMDFDj96+3hxcHMRnVFxfD7tS9kTyq3CvFeCnKvJpR8i+PqJoYKhkCk
         VsvQ==
X-Forwarded-Encrypted: i=1; AL+hErEAfUvFuYGq+2RkX6cQ+KRdMHjNmpZytNK1zP1n7NE8Z502xeaUUBG3IYS4jkLSUWDl5gLdVRd+DaXf@vger.kernel.org
X-Gm-Message-State: AB4q+uHCKVlyYso8ss4UpDKREVfN0LrN/4nB8lYJQGIKxowKSRj3X2io
	BOiUkennOe1GdESCg2dguwYZysi1d8SC8Ojrq9JexTdnW/X40CKBepFK47C9ubr9efc=
X-Gm-Gg: AZFdTZcoq/K3P5Hnnf8IWORTyaebUnT34tyl98+Bby1CryYbjahQYdAceq0IBnt7bS0
	ZghisUZ3NZ0xYxdKSw1H3yEGz0cPdERKizRoqaJ1+0xoIyhjP2ytTMbT/drLL3grZlcb63JhURP
	t+wT+hRaadGHsX0Ntu70E/tJz5zUcz9ee5D2+hfAMoQxq6awDqTHpfLq4+QJ/6n4+yWNzkDCi/I
	sSGUk02BlgkihWwGvfuKLLhMroJgLbRNGzBkCiksY4BIiQJeWFTRGEy8LbWwvIBb3WoqG/lZmAr
	2g7b8OLbOoG8zbErIxf7dToAmEKhb8hi72eUg7QLLWtAILXYOPjvfH8Ls6909ViHh3Lw1pBTx+a
	LxgMNFMiruUTo+n8EE7GYclNlaXOmr/uBYdx+JF9MEAS8ISza/nN+hD10L0wmSIGanOVPJmVsnn
	sRWKNZE3pcUBijbe3Q1/N9v0ZVdTkiwKb+znY/SRW7dZnUywfCkpA5knv0M9aln2lPDbxx7pKos
	j5HJXbjP108Wi/RzV7aBiH1anTSiNzFqwRc8ThGOuD7DFwnchX1oXNNw4QpCwczm2F9mh19fZcL
	j2rh7nlGlJqFnTnYhe/McXWxsdtzYoFNyRI2iyF3hgbfOd40fkKjiWSj
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr28859140f8f.2.1798450795465;
        Mon, 28 Dec 2026 01:39:55 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm33780540f8f.35.2026.12.28.01.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:39:54 -0800 (PST)
Date: Mon, 28 Dec 2026 10:39:52 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
Message-ID: <azItV8RIxpOd3SSo@monoceros>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="y4ae2uzs4oekwtnw"
Content-Disposition: inline
In-Reply-To: <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>


--y4ae2uzs4oekwtnw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
MIME-Version: 1.0

Hello,

On Mon, Dec 28, 2026 at 05:11:11AM +0000, Cheng Li wrote:
> +#include <linux/mod_devicetable.h>
> [...[
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You're only using
platform_device_id form is and that is already provided by
<linux/platform_device.h> with less build dependencies.

As I'm working on removing <linux/mod_devicetable.h>, I appreciate if no
new includers are added.

> [...]
> +static struct platform_driver phy_meson_cvbs_dac_driver = {
> +	.driver = {
> +		.name		= "phy-meson-cvbs-dac",
> +		.of_match_table	= phy_meson_cvbs_dac_of_match,
> +	},
> +	.id_table = phy_meson_cvbs_dac_device_ids,
> +	.probe = phy_meson_cvbs_dac_probe,

Only aligning the ='s below .driver looks strange to my eyes. In my
experience such alignment diverges over time so better don't try it from
the start. I recommend a single space before a = as you did in the
structs above phy_meson_cvbs_dac_driver.

Best regards
Uwe

--y4ae2uzs4oekwtnw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyLmQACgkQj4D7WH0S
/k4tQgf/fn7kToPaw44iC92QuV3nhnbSRVWxIJJ84dv4zQJhpyNUIaNwiJO7l1lm
wbSKZRAkMfDJhFgN/gmIxV1BrXWG4BZndGDwsE6+KEzh4zLGTRr8+vd5CM5FJ+RU
S/BnHi0jyb09L6QmH36aK5Z/gFtDZyooD5wE2v959TBVLMaQ+JuyifTav0yz3ytW
gB3o6VfqC1GJWoxVe5A6npVLKHvnhAvccizfwgYshTKbdpbX6PIXMteOW0ySnhVM
HC3fydp76VJBOo0NVXLMOIcoro900mowp+jRFp1UQIEP94sRnjvbAsJSZtnnt860
7xWiZr9rlWp+PxXlKrwy5fx51SMhjg==
=S/ZR
-----END PGP SIGNATURE-----

--y4ae2uzs4oekwtnw--
