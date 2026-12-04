Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372672;
	b=HrNouipCmsXaEQQkCb0iFtt5I7GwjcFqTycJs4KDRVOSA/f//1V8+cUxPIMb8MaBMZmA
	 kuLn4iCHxiGj+kyA1S3Qc1PfyRDDgB4h350VPac3WK17vsp2MTcx1IEPWTsjh1643jLET
	 d2N2ISsd0HTBACSySyFa+X77TCpI+4doR1zALOBaVNlAya4A+HEwS5ILUgI53CCEcpHEg
	 fLGSJg8iLJHPbnuHZ39XZvg6xjtev2yZ4PIQSa6hwnI41ULxiElFTSPQj5UVjvn8s7pKH
	 QmZd+DbgGTPg7aEB4u6hIXrt+08wN5uydzPZsiU7AHIOHmFQ9o05jI3RGpEfOiZzqpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
	b=Id+3RWdwUvEnq1BSRy2naNZg75qoJ/Bx6ii9pYzLD2krc5HFjLcvQhka8jsP9/Zo4oZz
	 wp2hshGyNqKHCmw4Cc2uUg8rvTkkris8FI5zo7W4W9UOuZlHRDOcG6Y+mH/LdEzpTyxth
	 JDffacEGYKZAvY1BSvgWlZ66E5M+fogcN3D78X1perckXB2tKaH835mXPxNNzHXUfh7sZ
	 mt+tpoZdrXw9DwbKb7jC+udd4O+TKU7yYCfjZj0Rq/xiRApF+wo8h0f70m3uJnY4Ye2pn
	 p5TQj0NoXfSfrIezic7So15AzNH7q0D4kJiMGLDh37fxOcL7FITcu4rueeba12aimiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KtoIQ+Yy;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F3F606A32F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F3F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KtoIQ+Yy
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491846221ffso543549f8f.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 00:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372670; x=1796977470; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=KtoIQ+YytFBwTGNY5XUFPqyGNTwBJ1HG+9RtDkcwnhkDPcWBGtBjqBqpnCF7JXtTCO
         JJLDuoadHcPpHS6yNe9FZjVehQHxLKequC3dTfTzhv9e4/DQGVrzU1gB3bW4KpusJGM5
         4oBb8Bv3w1UEUf446aQNgP/BWADGebyc1zES+aFLR//u5xaU3JrJ7chvwcCvMUewJBOT
         A44opoCIKxG+xsE9gcY/nc9kNRblpsxzcoPIVqar5d0G4n/rqgg/U9zwSml/qqHiRhJw
         Wt29qAnpLo4l+xV1XGgvnvjNhcfxhxzp1eP4rkJEKD/euX0aOgV4Gp9JjSvenAyXHTZ8
         B19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372670; x=1796977470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=jPZOjiwaVbOKlpEQ9LXR2NsDF0/VfkO+bwdgfBurIeTAUtmEfz4d3BQqKsLB+Pk8Ts
         d1ngRM25YYVUXpCxA09nTTMorVMzqha64HG2ztVBpKDOwRGt6XXMgY5IufdlvdRPEHT0
         0UJ3yxwDR7bgSFkGSHcpyHPWX9q1bR9ftR8U/vr8GmH/mgYyyz+Hfq8CuIgftfy7a9EL
         9pmdc1wSgTztzMA0NA/7ZTy/LioY72N6A/NSdplOUxPEtC46MHMGQGmvDenCJILSoCW4
         11cW5oiLRIpoISLih2088bYhXGljow3WdU2JwxOjdMdeywBNHIwsETdwPR309MORcY3b
         BICA==
X-Forwarded-Encrypted: i=1; AL+hErESdg5r1gHM0OJ7Cnqgg3wINTgjErFj6P+MZFxFZUT1TcspZgDT/xSxOaK6UcA6JYEd0oVQNKlb3VMz@vger.kernel.org
X-Gm-Message-State: APuU4Z8uFCJYn8DFDlcynUSCXjlaRY+6cL1CvcGsjQNFg0IQpTciNXjS
	qTiOzEIxE0MYQhClkiUs8VkYbJm0jzZrq/KCS9VI+TkSAEQ/iTEar+TBCeTNhOUNjwI=
X-Gm-Gg: AZFdTZdpe9Szi8OvLRcfnP85+eS9gajuc1/ZzLBx+AOYEAI3QZW2gO0wR4e1FXhVv8B
	GkbG1JfwGJ8eAkKKcklkwToxJpTSE4pllB0MJFISJOgyO1p9+FnpV/TtH2uurEC4zLC5jsaTY5R
	KfmtQ50BGgiVS5gw9DxlgBKbDEVLkuEEdsWGKcSL41qFN5trVO0C/HBBftlmP171cJ8IDkInw9N
	IZcSr6F7H7UqBo/DD8YcXWmzNqWVZMOn2eYhTH19JwAG5uuwLP/48KlAymlvN0dNfiDsPM2Tl2j
	C66MeygZ5v9/D4sRQVcTsppBP4tLXkH/PQNkqVvRO18nN311A/el3wD9fhLMbyEOs2Mfge1g1ES
	SxfWu/bwPbrODiEiRm0z17rYqBbKnren1ka3CdJF4aNNpy7T+i3xnHvZb2tpyZKGs2yHHBvrWWG
	SXn4yl6fXHOTmVIfG2V+Jd2NirQdmeGShq7MUi2s1M8sNlG/DG2F49mWjrc6DE5z5UlT/a8Dmeo
	O//jNLvoLBGClAh5k14T/FxpZ44is+QZEZ1GMNvQ+MClgz2uKe/AQl5ftDgcZ6GDQPqPKhDxTtn
	IJi4pxgr3uatrceK5jF/nZbF2iBXbHPwnA7dqgQBxUgJdjpZNyfkGaV1+R+jVA5Qg3yIksJy/Rs
	LV1CJyokcTQOUZ5EP
X-Received: by 2002:a05:6000:2085:b0:4ce:a6cc:18d2 with SMTP id ffacd0b85a97d-4d1e89e596amr2367381f8f.10.1796372670309;
        Fri, 04 Dec 2026 00:24:30 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d174c08b17sm3774617f8f.54.2026.12.04.00.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:24:29 -0800 (PST)
Date: Fri, 4 Dec 2026 09:24:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ0k6zQhVmXox2r@monoceros>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
 <20261203155600.3911447-3-jeroen.trappers@gmail.com>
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
	protocol="application/pgp-signature"; boundary="xyg5tsfxxgccy5le"
Content-Disposition: inline
In-Reply-To: <20261203155600.3911447-3-jeroen.trappers@gmail.com>


--xyg5tsfxxgccy5le
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 04:55:59PM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. That pulls in many
definitions your driver doesn't need and thus introduces many unneeded
dependencies.

Please drop <linux/mod_devicetable.h>, <linux/platform_device.h> already
gives you of_device_id, so there is no need for a replacement.

Best regards
Uwe

--xyg5tsfxxgccy5le
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSeLgACgkQj4D7WH0S
/k5hUQgAqA5lHv9o26mLcA1lUsH5u30KQmIox7Nj+/j6Nt+0XkI+WkoqyOGU8AUa
eI/VeUIh0mOkxu63YOn18mFK7bFNVur99CZIVSlxRtEIMkK2JOU6ZdTnhdNmOPJi
xu+G1ApPs8swAKfQiaewl1B/ESlpv4DNnkQoe5R4WimZbVTvEAVng5/c3peifNIG
pcfu24C6Nkozo2rKNyhjHwXv5xhrJYZIYt+b18jWjoItGgKUVSUx4QsskmUeU73x
A/TdjN+GmrOdY25++tERVf0ccVaMu9J+ar2TJTTuLPt26FQTFktW0uMANUDTrkWp
1dfeURSISTP3Lc0Wnw3c3LvnErAR5w==
=JyQh
-----END PGP SIGNATURE-----

--xyg5tsfxxgccy5le--
