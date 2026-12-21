Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840273;
	b=SUbWirlSgrHaOHcrxpVwpwOwGlS6y1DL/3P0sgv1wVpp84/a00Dh/td6WdH3JiwwE/Qz
	 5zKQDlW0grE6azCxUCrVbfaELuowfI2YntE7vP26HRxXtP67KI3iVydIm9SZeWcAnflhs
	 h22VVRJqyO7QMem6Z0R9RsPJD+93CkU8FIxYVbGBTSJDARdjU2FLFVaRx+hVH8xupF+dM
	 LQXVHKKe/6/+OIsTutMXcz6qFIhlbGrbxlfdoDeT6zcVKuTpQPqj6uoH6qT0d5yjQ4os9
	 FNS058YvsZJZ0W8s8sot/tsTskLuLmb3rEzS47+zmEoMWPZbwmJTkUTtwNbkEf2xrsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
	b=e5lAdvnAMFa2/eyF9MwvXQ1cW7jVuXRsLQjmOxL4/iqzGCW2+RAPh8JuupGSc8GL4i9J
	 uq1q0vg7q9/VRlOguXhuPjdFLzG1MTHrUKi54DMZAxSbmb4ZIo/Dvl0AEY5lRzdjFCG+5
	 zMlmuEPuGDJTiElyMA/bT9ZEYkdQboG64elaMQDiXiRBTqBaoZQlEwGyQiLKmJyfwUHMl
	 Bb7dDgSuT+sK/jTfu6PNc91KBTOyuvCWrgO/lxIFyA4QSl/2dSsJVg+HmerZp5grT7L6b
	 Fb3GWlBihcB7zm1R4barWJnbKUA6AGmbSrtvrgZsB5vvTmCaaVAQoL0L9Yf5gjXbHHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZP+OqTyD;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9CB606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC9CB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZP+OqTyD
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso615923f8f.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840271; x=1798445071; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=ZP+OqTyDccrVPM1tpTr4wyeiOStw6IsThkLhLnUkv0vKmXo/CCW29T0MABOh/xmyFu
         ekVhkuXlvdrXvPEcUUwUE/VH5XoM8ugp3fxvu1PdLqbS2gbkE2um+NxKSeKx+faLDM1Z
         qaSXxsQKpEXdhQDWUG3POQBmAUrp/wCdDF7XBm318Ua8SaFSoYjamcF1oxULc2OdtGDw
         lnmQlJzy7avwLzKc1DWZ1j2dTd1NoG/MBiF9pMnyONP40+EPYvXQQsmRmr1RJtMAREdb
         ee4zvVZvRZP8pclCmTqPJRaviFwSyOFA8uJW0c6RU14e6W9I7Cdc2S8ahl380BMzOZB3
         UjNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840271; x=1798445071;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=jT/bz1ifXLl8ZpD3PF6zQ0aKxyVEt1JTAkH8XuFGpjQFQOeoG4USjPoVQ8UfJC3YZm
         xWPseVfnG1dgUtNkLm0q0KmUTTCawSCmsVEy/pTjnfljvaOwQKNkTHtV6EeUt0+9AWM1
         U6ehvSpwlzEXtgEkIFOmNNmH5SFEoLZ5SBcKZOi8If+8YmZCb2nvLQkg6jiyIWfOaprx
         KfOM8ze5L7dNdJAZG4ROEAPkEmD1PqHr+v9xByMcBira1VEnfvKZzQJ9++ojQ+Nwj7mM
         KToJ/gB5IpDGuDRnqkhG2lME2mfR0h+Ub7Sgyp85s2x53cUnbqD0bNqdrfMB0onUFgww
         /TDQ==
X-Forwarded-Encrypted: i=1; AL+hErFmfHbYbjsX9zwtVozERaqV+VysKEJRfqLPcNAqe5hrwcLDwMjaoiVdPutG1l5T0gV+4ylKW9XiwP0d@vger.kernel.org
X-Gm-Message-State: AB4q+uEyTL8gXOxPrmvRq+C3UYCiqItRhMr3sI84m5a/x1tChcSUdIST
	dmnLtIAN3Z1xAMpB98M4w2NpU29vXRGkx1Sideo6uikF8AxaQgYuKyo1ldbLTJUqgDg=
X-Gm-Gg: AZFdTZcRgYd5tFvM9j5KT9B4ZUsbO8/4BD5VXRQQH8xHfaoYOvxiHPtQq3Vu8jG6oRm
	LdQ9mdKzECCc25LttTMOI3eFi3CfyhNvIS64Q7FouXPMU9NifrZ7m2hZdYGtYQmB5M9/nfHYWW0
	dy5+K/xzel3zrsRVtT7+i4xb6septjpRvJkC7W+gW5wRaub9og3E9La3j8KVVkgM4dY4VX8QEsE
	RT0+tqbTHVI1pCGZEdYSTakb4N0Pz6ysSAGORSOVuAyFuHuVyo+U5+Ic3pVUn2ndCNl8QOyXBL6
	HkpztVjEkQs7U1/PDFBRdWbEJGwhScfTwxQK8PVNQE92TZnvvj1QLACtki2sxs4VEv0lZw3fyft
	7bbWTxw60S4TY5MqF3EetQb1CwtvVtWxAUs71DmgphnHp2rDNdtx4HuCpgfNYG5Cc5aC6gavWCH
	Vz3CFVNJ//kThO5wZghMKgzniFMxC/3k0Zc/YxXEVoK2FngZDK2Lx21PevTDfIGVrc+g6hict29
	YPCSA32AScZ0eL/EEy98aG+nRi70PrR85xplCaTIrrNUlNGA5iuU0me0DFAlwCReX98q6SsO5Zj
	PU5COUpnkMo07/cvfxv1EteH038Kfj4lVBhDM8iWgT/VqM7FNMsacaq8X2sgVV85Px94dlep6it
	iNzN3rIhmOZMKDgYwiDlsNmMUXnCS26gTg7ZH5A==
X-Received: by 2002:a05:600c:4ecc:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdb28b8133mr109556835e9.31.1797840270825;
        Mon, 21 Dec 2026 00:04:30 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm159001695e9.3.2026.12.21.00.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:04:28 -0800 (PST)
Date: Mon, 21 Dec 2026 09:04:26 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
	Konrad Dybcio <konradybcio@kernel.org>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jordan Crouse <jordan@cosmicpenguin.net>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Jon Hunter <jonathanh@nvidia.com>, Romain Gantois <romain.gantois@bootlin.com>, 
	Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
	Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
	Yassine Oudjana <y.oudjana@protonmail.com>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, 
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
Message-ID: <ayjc6_HlCSsanj_v@monoceros>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="u55gmjnuyawbpbtd"
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>


--u55gmjnuyawbpbtd
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 01:12:07AM +0200, Dmitry Baryshkov wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already gives you of_device_id, so
<linux/mod_devicetable.h> can just be dropped.

(Background is that <linux/mod_devicetable.h> is a dependency hog
pulling in stuff from several subsystems and thus making your driver
dependant on all of these. I'm working on removing that header for this
reason, so it's great if no new users pop up.)

Best regards
Uwe

--u55gmjnuyawbpbtd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3YcACgkQj4D7WH0S
/k70JwgApyHg3tqEyrmJtYi/TsVYE/BgAJLdXvSHkbXf1BWTul7nz7L7YHtnfccT
+mkMVRNQDauX/zR+Jjo4EessxwMOo1205VxodM8EUunQEFNufato7ArsNi9svm8k
CjCsla4tGswXrB2KpeVP+lQVn1TEelB9WCZ+mQVQ5Ga4BIyd6UZnpQoYmYpf8wdE
Fw8a1CQR75Om6tWoDVb4e3dpyRkJcQmVccRXZLVaPvvxQFbUVX09LW7FZ4x847++
Zuw6zlzfpkNQsZpUUKvY4uZk6mwY8RsP75ZrFJRsQclgmhiKBwnpKwDbJaM+7Ber
1tAHM3Ck0CvOhtrxWF2gDawHdeQOnQ==
=V+Ar
-----END PGP SIGNATURE-----

--u55gmjnuyawbpbtd--
