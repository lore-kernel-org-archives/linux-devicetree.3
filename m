Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236448;
	b=x7qn1Wobvx/u0UdIK+0k0Yzk7gdFoZGL25x3ecdCQHtG1knMz1na+Sd0478av/gbJsM7
	 zxq/fJiiIDdGNf+16owxbj550w3G49FWJmBwouo6WZCHS5OTADu4oFhP18+F38lk7mU4O
	 f/iv90/tuYT1fgeskhkK/H5RxOp9jEVwLl17EmmBfwG+sqVV3+/03ydPvr+ce2vo/0dXP
	 gPJVMzNjT/JpIrlNi+XWTG7pXwYlp6CcpbRUsjMky+22yfsG1EyQj25hD/jWZWgzb31K8
	 Nu7AtuksrzeqoyWfYX68Yjq4vaZidphLT1MIB3Lu9ukRkT1n0EM1y7Pdg8xocSYwCUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
	b=Eqid+C1+tXHOgSqpSMXbhf6YrrPu0BLuiwJuGTdbS2dkHhdctWj+2Xmnsnf8N0jw2oMW
	 Rr3jq8P+UJ5WJgoD88JFuroAS/bJTcdR/0MSrmlylMwz0R8txgxo0OkRszEKVPyIQB9e/
	 8FDM8Gv8rI8gsyEGNQFhdLzCZDTUuQWxTaSivb/GRLnKjapHzUFYq2JzgXqFiLzgu9thW
	 db1fWpKX+IdJwhzgT7q+osTJgdoanykejIPsX24lRTwn4LeHPQgRNskpc5qEx0iUg0+kx
	 XdE0riEmkN+07e8pnPd/ghdqYMnDT6FodVaH8n2G5pX7vEr+BqLeJQKkRIjvMy2c/FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNsfNiUs;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72382606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72382606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNsfNiUs
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so2378980f8f.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236447; x=1797841247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
        b=kNsfNiUsMB8ZxeCF+hNaR0BaSHTWCmC0Ps7Gp/HEIlul+8J3SZkYQtOfcXak1HPPZN
         FqDtmR2/+Pl7iTdwDabX0lnGXjI8WizYJWKyMhZfMmgtDB2YL9FcEm3/ONtke1po1prj
         k4DBuwEjP5MtFHMERy33yyBPFzhkfKQ/awZQBulTl8c6NI4451ctFLkg1swsuANb0Mnt
         Tm7eoMfzUNR4ZmRcPGw3jjJv3eXzogwNGq9kQohROnWcrGuaeBrQlCBo/QqNO17EyTMW
         0ArDzr1bcALAZbPjWFprhpQUkkXZEujT69Z87cy3+w2yRFItFMKPEkS9/OVgILl5kxQQ
         9tnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236447; x=1797841247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
        b=dKiOJJDYkBXSF7BMtDTEcL3AqCDRrsXUSqtIkostMvvmfRCV+WmtLLOemBc7DSEmad
         z4W66pPtocnefeGdYq3S/L3ulbGkH4se5Xxplka+cPnxgDa+CibnMXjdoE7OG9KCaYha
         DpRKdPQ4NKTtJ7mwGloQpj7wBdH2oAztUwS22fHuGap/IT5hRe1qX7mQEJqc6CJ3YFAU
         SYPzrEjPUENPpNPRtyZTE9196evRg0lbw2VNdB80TwX0VnsBsSlIfJUH5JU9Dx8Fcykc
         Ix2HlQol4G1Q/Fk7/zzw1bElaJ2zs1I3Jt64TTn+ZdWFMciBgKbCyOJNlnuT4O3ZyG3D
         8VIg==
X-Forwarded-Encrypted: i=1; AL+hErEJvZuHLCsUhgPoxbSdZ9mRzemh94fjE45r8pVHT89FImtK9SGRYXlhPfyedQ5iTowPXwb7zjnh9aBB@vger.kernel.org
X-Gm-Message-State: AB4q+uGh7+j95z8pVrUUvIt7vK0Yuj5Y9ptSalvhkqdMP0ZmZUHbAN7Y
	JYHVbqMMZ4EBI3HQ4hRGsi9J5kYIIEgvwRiLGOOncm+zEjPxPCQkIvViRc5IXJXpOSw=
X-Gm-Gg: AZFdTZfARxQM2TDcgtj72R8kHL5ArSdoWdhFAZ+Vy9LTDujhFO4y1fV5NIMvn5g2Lc0
	oS1Lgz6KHCsPuCx3dwdimR5p7eBCMZ+4xlIf3q0k1ggHF14BuJYelpB9j5kHpR6C20NNc7Qdm4A
	Dp8PrfzMleMM6Df0GVOr8ugwLqKr3YrivSWPjqPki4ywTdwHdOFwySAmYMx+6dR0HUCHkOxbYqk
	kXfIzxd/jeEtrIFOP583sBkV3uAhHz1q1x5rgogZ8YHLnck9aaDJn2c3PsXDu7t6rNzO8IS5J94
	Yp4jWHSoNr4OYadPfFFsDdbr+3frzxySBep3Z9pP4jtmsp7PG9auCR9OpQflqW9OJkDkpBMi9sm
	GNJAEZONXV0g8kiyS1/++6bLPyqPzUKJaB7HKJctv7/JKcbcFNDaztRVodLXHwLxGJJvPSMXrfD
	VbbTk0fZyWSAvpe6N9lvCwjvR+Q8BDwI5oXlI2qteCsaOQBNVU8PHeHjpU7RDrQXonnxxSs2zrw
	SvLQEFXzB5F7wQHsz5eFVQTbSTVVRHvExcyHr2kVRZ+FzSQpUCl8IsyN01Y7Sdyvg2UwtXcshwR
	KXcyA2zigvURLuTDeoylF65CiSPiYisiYssEkj/JangTUWxvZyLBWigDggHYpRsX0D1s+KWNzDO
	sk9zl6A4+U8MOIzlrrFmNBsHakSKWL1d8dJ7FCLc2L5+iojKU3yqHiv+6+Os=
X-Received: by 2002:a5d:5f06:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4e55b16f68fmr8661982f8f.57.1797236446801;
        Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm8561428f8f.16.2026.12.14.00.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Date: Mon, 14 Dec 2026 09:20:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Vasiliy Doylov <neko@altlinux.org>
Cc: Frieder Hannenheim <git@fhannenheim.net>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	David Heidelberg <david@ixit.cz>, David Sultaniiazov <x1z53@altlinux.org>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht, 
	Vasiliy Doylov <nekocwd@mainlining.org>
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
Message-ID: <ax-mKmMKs_F8lZta@monoceros>
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>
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
	protocol="application/pgp-signature"; boundary="5we7yi4sjrzy2e2d"
Content-Disposition: inline
In-Reply-To: <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>


--5we7yi4sjrzy2e2d
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
MIME-Version: 1.0

On Sat, Dec 12, 2026 at 11:04:07PM +0300, Vasiliy Doylov wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>, <linux/i2c.h> already
gives you the *_device_id you need, so just drop
<linux/mod_devicetable.h>. (<linux/mod_devicetable.h> pulls in several
unneeded definitions and so increases the amount of build depdendencies
for your driver without benefit. As there is no good use of that header,
I'm working on removing it.)

Best regards
Uwe

--5we7yi4sjrzy2e2d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfptkACgkQj4D7WH0S
/k6INwf/dB0znEmSFc7IdIctQCafgGZZOtTndj5vZzigoIgRcMAiAq/ioakko8pj
uKDE/LAIdlgeNP8gU8IL+iQhm9EtVBclAPUmMdi39sWZ8HhBgi0/q0q2ug2Z82P0
Z/2sYUC4WfYP930mL4LdjcLEDyMQfJQZCsEJGdtyFLqSVdxtZ5/PVNUPF+uC2QTe
XKdfVufYoeeheyaRmG4UyX6NpweYfK2tV0gh4SWFoyGIFnl4vr8vKXshRCCwPGo5
qTZFcxzf0v8/fv3gynFz4fU0QlDHQohW4KhFSxwTrfsglNFV609VQkrNxmb+hSbH
d0XXBuqXAZZ5BQo0SFH34csjuQQzNg==
=rZdv
-----END PGP SIGNATURE-----

--5we7yi4sjrzy2e2d--
