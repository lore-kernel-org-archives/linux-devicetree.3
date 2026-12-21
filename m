Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840585;
	b=vdHT+8BMtSL1IYkGVGywEXCbxCmCKfjJpV3bUOYtj3G0I6sUUb3lHtpNgR7k6CyLwvRo
	 evXpI3mJbeow9wgO6x4uWM1bW3+rtccNNDquMkOZbzFYGWCUA7uQZ0nFISTIx+CD6S6sm
	 86En7+ISA7wfJsTtarKtJ7kuQ6r0wf1SkCEpixLyFqlaLVgprqzhIUEoZ43XylEZ0x1Ey
	 6LBLvrakgYFgskyPXfs24TCcjaxno2L9JgH7fnkpNKlsEqg4EaAbNOZxdRylW/hTUKAcB
	 dof/KccWz0zTeBCk3BOJkUS3HXQuztjBX9euQ9jbCMGbgqZVz686hZIHSGRR2hFExwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
	b=cpgorfGklkbDnqTsIs6Dp5+00oG7AdGkwm213m6kB2qWWjIwqb+7LZRcyGr2js2iHMTA
	 9XwGrtCYCcSxyizB4y19hssNTBjlkiXINdx5mikX7By5L5SQqD4Gc5My4MkwoyFNklLPv
	 F41BZOV4gyrteOUUMsrbEM8YCFQCeT9zeTTVY4620gf7BwECnfMU12ULwvyFzpd3bTA5G
	 XHVPVVLQoVQLH8K/LpBExq0pgCVo6HZxzwFESMxhBwMMndgl+XIIfkJIFfAVIO6RHE8Of
	 jj1kCDvoyR46dVl2nqbeupF2g/VdrU6VDrGGXtiIzwFLJTIWW0h9xpTJcgym3GPDFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkeSPrUO;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2482D606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2482D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkeSPrUO
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2270921f8f.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840583; x=1798445383; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
        b=lkeSPrUONcqhzYVyy4hXYhgzYZ5tMEsf/xSkNZVqwDRhP4cdsbRnEA5o46MfKscTcR
         T8JWphv86R1eNPm4PaUX+22+mBDCLUUXHduNZzEqmQitSQzr80DJ129RwzjpEyv3TiST
         vL1XIpT6vGEmT5+0LTdz7BOVeqzlgD/gRzyE62836mp4KMgAsedgGrR66lgaZtLpafVn
         vzkDr5WhN/JzICIDAEhHQGeENanzBUcnNrfK2OGvnIw+WQZsw4r93aTUQiKLHyG8DoSA
         OOhuWt3M8VLmbFx4xn0ta34U8533bZnyTP5ryg2iz/vQvLFDIC4ya0psrDXaiX6xp364
         5t6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840583; x=1798445383;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
        b=Rt7gJ5dM/bTPEcqXCixVhqa6xuw0wM5Qjdv72zvG4hV1W4I9tSPCvUSXfA8lZt5Z+v
         2rzt40G6yDT8YzX6uJCPDEQkB/b68GXvTL3X8oU4HkZ+9Fu/6KHQ9DkZ9lCG64DTLsGH
         EvuD+LpcXriYoQhQT8cvfJPYOXafs3uK62pP8SNStBH5waT2MVNe7pA3G4Bc4n0qR4my
         CnYWhG5udZMWnE8V560FOBXZ8LrvSvGSHC/UcDNI7NNwzBK0ec6XJVZ6mVRQirSeKYam
         EhgEVPhONNhj+I39EWe+geeWCRcNcFotNi7LEO2nlCPwrbnlW7wkuq3fFyNPW97tKuAh
         jKfA==
X-Forwarded-Encrypted: i=1; AL+hErFp/EN0554YyQ8OXLXcVp8+Uis2z3KDnKFRA4WtQgGPp75ywUlKkJ0126Q2cgYCvqagbQIagtdPMCrg@vger.kernel.org
X-Gm-Message-State: AB4q+uF0olGWgJL5oNpPEDlJ/n+KLuh7dwxj+EE5AHlbIo5KFuw9B8h+
	kWK7OBGXSa5X9+wUkB5GbEMe+J20aqqtIc+dStIs3QYD9KoY5gIdYR1pvc0Jra21ZAM=
X-Gm-Gg: AZFdTZee+p0PyJV0CmB28pJZcQO0SGdjQxhmgC3UE5qgtQ+TBxWuq04l11IxrLjJ+JC
	04rpAgvZRBKzuBPRn2rL7oML2JONstD5v2dWbc4EDLCBKtcbiL3pVGQWEKbjbDUX7K2E9HxOnSv
	Vo0LTt2gWm6KYSg8wAUVXycOsv2YAzZ01ldzhFe3ikf3MvDvjfgO4UerlBDksv/lvgd3hAgv9rU
	koTowz/ip+PuB98BobNFZusbjHvgYgJoFn1QoOa8sc/hS8hpVUu6pWyw/OTyRvHDzoM3L4MvKJD
	3zvzvVVNGWgZc3qovqrUrVue91w1IGdZSDxMVCJah4eEoySsPIFBWhb0P8o/VY6PNHzDxd+Z6fb
	ZmpFBiSMAoQ+Ar4ozahuRqPqc4in4BJb91SeDcCAK8pYVT96myFdp71u+fiqzqvnSIl5EEA/PXJ
	1JKBj/fJbnX+Irye7IqYdqKBlywJizOb7bEEQRjpZEBeFvgRK+LnmeE0xmRDcmabcEwPCrqpg1u
	1MUmSVXVfiXWA55yIKzEeYAdO/wJOUBPk8ep4Pp1gUn3VHAXhfupkKn7V4+zdFyVKBcQlt5FoIL
	El+OdXA9VpbiCjtTkcbugFyRm6ak3ElHAx7a2GkZu2Ce7+2+gHV9UNmzfpC2VkSGtDKctqa2IFP
	2md3jhFdRci1RL9XuFLYAU/v5ueQPWV81ZWmAHA==
X-Received: by 2002:a5d:5f01:0:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4eef5a465cfmr9110453f8f.25.1797840583629;
        Mon, 21 Dec 2026 00:09:43 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm15477990f8f.33.2026.12.21.00.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:42 -0800 (PST)
Date: Mon, 21 Dec 2026 09:09:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: jiangtianyou189@gmail.com
Cc: cw00.choi@samsung.com, sre@kernel.org, krzk@kernel.org, lee@kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/2] power: supply: max77843: Report wired charger
 state
Message-ID: <ayjeb1LdtSLx_-5I@monoceros>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
 <20261220-power-supply-max77843-charger-v2-2-d84ae3806cad@gmail.com>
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
	protocol="application/pgp-signature"; boundary="du2je3b3p2ehabv6"
Content-Disposition: inline
In-Reply-To: <20261220-power-supply-max77843-charger-v2-2-d84ae3806cad@gmail.com>


--du2je3b3p2ehabv6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] power: supply: max77843: Report wired charger
 state
MIME-Version: 1.0

On Sun, Dec 20, 2026 at 02:54:23PM +0000, Jiang Tianyou via B4 Relay wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> is good enough to give you of_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe

--du2je3b3p2ehabv6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3sEACgkQj4D7WH0S
/k6JUgf9GeaHqwChZEE8Owo8X1ecLFBqbxajS8sTbEOyPv+qSO0l5LpjpL6+RqtI
IUKqb4ajgpHcu6v1rtdG2I2RLO4zl4RrUFsFrqJ340+uxsf5sBwxC6ndCLnAosBm
GI8avrQOf3Ja4B0mEc9mzEoJ5vCzPxyS2iFbUZRS8kYd2gbFtz9imrnAPpy20KaP
/Jj2nS7ogbZyS/8pK0EoZa9Ax6eWHjXR7dQz1EMgyVpBZSwMBSXcrwkdTe2rX7MQ
vdtRln2oWku8GPxO5SzNIx89+QxxGjidcmjD9uhWKtXsg6GihmZ4OvYOPkXC0w85
+COdBw+iezveTTyID85w6TWL8BOWIA==
=uDV6
-----END PGP SIGNATURE-----

--du2je3b3p2ehabv6--
