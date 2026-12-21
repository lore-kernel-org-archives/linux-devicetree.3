Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840714;
	b=PJzMC9h5Qnh3JJUSc617Ki1p97xH1eTuTfhA0eQB9vf1ZEHL6EJ7WSVJNjbjGGCeK5Fb
	 XztqTI3t/j3QuBdEpYPljRdExIJlKBu1Rzs8jNEeIkfRgMkRyU56nbCgsSdZn0dz+55d2
	 3a+vmm89V7moK1GWVhlN0bxj65n2ZUDNe2QIFe1EZS7UyodmAJnLFbniv9ML8LrbIDOch
	 4Z45zIrbnN3AsfcISfS8KfNySffTVElQFbuKiZTRe5EClz1svHNCUjhiO+RKqEfHD155f
	 5dZxY0SZyio5qZfsBni73n2lx8zY9JjKGwbxXXWD4ChYcsHhNPMwVeNajxhzO3MbGqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jeghcJACTix0GzOVbwuTyJvMf9ydbf4Ttj739V+lGKc=;
	b=dm1Yu6tg+lal1a42VxKkuXRS9WHXJ4+QHvo8XDPKE3VhSzLlvb6se+jLb9naqP8WvwCG
	 tp5vCtDMPJmknDvFb8UXJpVnt4AXcxH2I/ETsXOMXYmDPUjplQkh0pyblWFBl0jRgwesO
	 sFQEZNS2lniMkxpZsV92smz4O55JRlKMNShTx2j4n4F27EOJ4lDD89jalubcXr0YVA4yA
	 +YRJY1Y5o6GP7UNXy+kTOWfWEoPGPVHKIsz7DP0mMzU7nH+oQs7AJKKS5wfrhjY1LVP9X
	 Grpzrwi5QmCsrz0tyhiC80Hhao0yYrFytUOz65GlqvmMEgZzIv8+PIzO5097zB2DFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jtbnuPWg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0EE606A339
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0EE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jtbnuPWg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso927857f8f.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840712; x=1798445512; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeghcJACTix0GzOVbwuTyJvMf9ydbf4Ttj739V+lGKc=;
        b=jtbnuPWgoGMM5TrlmDqZbKKq3tbr3XqVAzbYNrx8N9HdfVncN65vkoHXUJG5nuE6c+
         Ik6vk2FhBnEHw3PLCkY6QJLh2ZRCypnGvfvToSDleNofm89EUlWZ9WQXgYHLbUFWQk+b
         FyUIzjHXnKhYmrCs2yj06iZ/MzodeWGgM7IXFTOdy/q5eOzLJns3GoFxuVGjIpDQswk7
         9batiWjhlCvdGF1F3ullolIki8cpoUnx/LjndNh9Y5EW6V4Oe3VZne4L6CHXldWiMPwM
         JQ1CYonoX1s8lTBmr+lEWX/rF5d3eikbBSknfVbQAuxXd2T2D3G2alDl+122mfsRwBLZ
         jjIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840712; x=1798445512;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jeghcJACTix0GzOVbwuTyJvMf9ydbf4Ttj739V+lGKc=;
        b=Fpf1Y44WOvwPqKSRyIfFYUQvwMqwUyjp2MypCFICatHMtmQWip90LsBLKLeHfVWCrQ
         5gtg8PdcjpvplOOzdZe91IfZyOOIFuvfvBDORrM5lDmqTt2jm1jdri6dZTdiTUHZO/0g
         JdrrLpz9izhjVlrEpTpKTeGd+i8OcTdFQOWFA/sdpnLjX6iUtw1FyYP0RVOqpPsjKFH2
         CB0EVD2xBcTSaDaIM2d0IXIYrFSLSprO9rzFItFIk/HoPoCepQ3kvk8dwhaU6s+bfy6Z
         OCfAVPwn2Yc7nZauqlnLaj02lPdipd+wDZTgaVdv80Ofsocb7K81JTFDvYRgWvlVTARl
         OrHQ==
X-Forwarded-Encrypted: i=1; AL+hErGpDEyFcGxApbWgrxO0TX3U9XKJVSA3iKv2aQDbQeaoevKvorxtBn30mKCbeussxNSWr2pjM6MLFfDK@vger.kernel.org
X-Gm-Message-State: AB4q+uHc1biu3icCEFO2uxl/nuxHUEglQ9c8hvSgA6Db5uyD53x4SVk4
	YUSuoKgGvVDLwXeZqQNvvRS7KgTqLvv4UXcJWiwpo44VF9erm1ioIFdAlvz0/qcjfq4=
X-Gm-Gg: AZFdTZdzp6/1GlVEJKmkp1fr5qYCraXr5kxo0T4FciVdqdbVu1wB1i7SzfpumdGLwaK
	E4Jc8LlLgG1XN5F1bJR8Udl4bir0mZVADPu5YKarD2oBOnEw1VPIKJrXW+tVn1zkLuJ4batZyEJ
	m8UWGFHtutz2XTv4fUE6U/HkJqzvqXpxFchpiK/tuozPidWAdo77Yv+tkRY/wtCiuDPJ67o+CmP
	nUJZ+IOYfcNKI0CkzvUv7A5IzKYeQacSDwOx2xIZqNUGvGphCD9uXD5ShRu4KkvESU4dRvKJ3LT
	b8yVSlMUF0Wl9DKhZcv6/wlg7Yng6xq/Sirkl5wN62m/jz+MPxDW2gIT1tuvsBtGr++XVlRLZto
	bcYtBGIvxSKjA7iLaI56FvdoOk4cpxNGUOcgPY9jmLiZV2eHv17qd7Jq/VtInzgUZQZdh8rhc4X
	Iwp7nGV9bX3MXmrdnJFoq1IIIdJFdIfRMwGUkAFIadM22rzPw57CxVukIue/NC3yZYtr1J7QKRQ
	K011mFWw81HALVp+yq3nzFRA9aVDYYq8UHfHYTgv5Aog2j+XjhUqtifs7Ts+92CvJGUpofJk05p
	Hsbxq4Sn3plkeSmw3JdwlO1uCOVwVbtTiIyaPBtDTC50jPV/NScvOlXloc2zdNFtkL1CYcNXaEr
	c4TBtTPGwK6AmHQORD1TZ83ONjjPSNQJEDXCwIg==
X-Received: by 2002:a05:6000:454c:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4eee300ead6mr7098429f8f.16.1797840712430;
        Mon, 21 Dec 2026 00:11:52 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm15892303f8f.17.2026.12.21.00.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:11:51 -0800 (PST)
Date: Mon, 21 Dec 2026 09:11:50 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: broonie@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	lgirdwood@gmail.com, robh@kernel.org, perex@perex.cz, tiwai@suse.com, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
Message-ID: <ayjfFXHJhty0ZD61@monoceros>
References: <20261220-asoc-max98505-v2-0-a411258c5f93@gmail.com>
 <20261220-asoc-max98505-v2-2-a411258c5f93@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ohs53ejerz6lfydk"
Content-Disposition: inline
In-Reply-To: <20261220-asoc-max98505-v2-2-a411258c5f93@gmail.com>


--ohs53ejerz6lfydk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] ASoC: codecs: Add Maxim MAX98505 speaker
 amplifier support
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 02:54:15PM +0000, Jiang Tianyou wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> is good enough to give you of_device_id and i2c_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe

--ohs53ejerz6lfydk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso30QACgkQj4D7WH0S
/k6HKwf/SW6wmZpkJLNGNy8m4VTDkH8i7KvvDG4qwWNgJMCeztSLzSpAR0Jxsgfs
p5LRw4ZUZA+R4WIWSiFwuAMNevgBQU+n6gebjO6b7of+fsDuQ1B8CVK+OE2c3dsr
8BDVAcnzjZqj7Tbx9gNBrILtz8Q3s7xOhw5Qn2XvCNux3wVrtGCekhJXzEmKvX7J
N1j2qJzVcRVzCV7xxVD2nPLpNOYp1EpSIvWWkj97EqXgi2mzUuqlEMrcRB27Jw/E
5dJIH6B5tYrgvz3dhwseBQdic812FO4BsVBeTXIGNvWDJpgi3qH1eyzttVmKalX0
IrtSLQS6X+If9nsRDoF9O5scXK39uA==
=rQ3C
-----END PGP SIGNATURE-----

--ohs53ejerz6lfydk--
