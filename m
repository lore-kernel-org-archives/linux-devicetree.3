Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373023;
	b=c7Wb+3oCSgX51luqLhjvgVbxvOWGwFC51uFZPpK1/enM8lYUhsbLUmaGK9eRJBBsq/Jb
	 sKrVIUCOCsrzBjIJrW7a1btg+niqXZYvUeWHqbM2BI+O/QNHoWma0vLRNAY2Q1MrEvL+z
	 ZNtUSbfYotYpD0Dh16eiYYleOsJRJ+OTlOhSb06lyVlU70LeSeO5ysQFEP/AiDbaNlSJ2
	 Y6lGeUJ4sa27Y+jqFr/G2XjdeXFxBicy0+0iguw6vXsID4GWSgxkZxaFu42SLtP23mR/M
	 aUnxEm2EcVwhWCw0s1hAq1be4SSGQCnqBr7io5jLNAJOmaoXgMMoB+ZWHYttO55ORWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aYuB42u38nDtYTvimYEnYXOPkhx1pWWI21mxwwOSHw8=;
	b=b0Drr4Rkgw9/f+StdubGlEXqxA88guhwCgEkKrVKrsxyRMAW3lk27b2F2dAl0vd5EMNs
	 5xCDrW14jBq95VNt/bELsSo0WCvJZhEnoQKBTq7JWmqzQSObUcUxbRiPujCHih7autkER
	 vVWBbpxLLFPllYIApgl2IHnDWzbS3/N5wKDh9n9ra+ULB6D54Bl1znmPTi2qDUBoZZw0F
	 PFf87yRfKQ+E6WWKAfIGTe4rGjWhff5NChF9tVQlJEG4XzMvwpXiucaMhy88aCFQPXK6Z
	 arbg0zZMWrHwxtfysk2HNh6fif7sZXCHl81U1fbtWbbYPriqhcqmKmMk0suHWb3ApWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BGZPV6Cy;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9A5606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F9A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BGZPV6Cy
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492690dd5daso508382f8f.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 00:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373022; x=1796977822; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aYuB42u38nDtYTvimYEnYXOPkhx1pWWI21mxwwOSHw8=;
        b=BGZPV6CyHR2fq4V0cU7dGv0TwdKtQtW267IVYd45F+UihhbcrThdkRWX6PLnCemXrE
         4aUJPMd+dacuG+2XMIDKmxyqjkD0pXnJVTSS5o0n++cay9EB0PAbDIooT6mvSt2ddqoN
         JL3gHf8SRyzU1bI+NUat6ZW6dp8/q4GlbjPMYa6YXr4kah9ivGaRZgcOZBnQRo3URL83
         w62YCrfCzai9psp5nZvsPh5YIHLzlqS7wTf6/ypb96W5pG5GoWYkjO0+GbOxrHjpBSs6
         H4aQN4HoqjQux8XgZJIEHuxXw2KB8RXHC9k/YesC46mGhYCPPUbaaYCR8gPg4yMMCihr
         CjZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373022; x=1796977822;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYuB42u38nDtYTvimYEnYXOPkhx1pWWI21mxwwOSHw8=;
        b=QbdGqc4Bhb6XtzZeeUtGDPJca9/rQqCrKNyVXWw9TgYyazV4lQch6jQeXrazDYhS+u
         RziKcF6dYR+mdl0Ex+VFB5wpkQHyyWSCrfi+OuLbkVdM6R/CL/8KsGwp2T5zDhpGlyL0
         ZNFNL7k8//QFYyG/8dSu62AIW6GHXAEKM8yqSw/XIt97d5vLnNs8ZX6HWU2IShnj3jDT
         /9lHLJxaZaAgB2qMr/bgU8U8/FSUnR4izTOgibr6jmyzSVNhlrHhZt/2ZvwkRCBzTJ0D
         uU3Xgr41TqxUxplWA6Gmj+k+rQpLNTmiVCYjYci8x7nW58BNpzdgfKchdecODHuXpkQQ
         uOQg==
X-Forwarded-Encrypted: i=1; AL+hErETz6Eu8StQgpvWi9veCy/0bVeGKxxbWP6et8Vj3hsE8sLqRKUsJu1qeDoX/lz1DeWqlXDppOrePbL1@vger.kernel.org
X-Gm-Message-State: APuU4Z9+o623pxc0rBxFmpMtHxRTXFwXHz8oERwNXZf3CfYdRjtJlXyp
	M5hn+iasXzJMnASkH7/KIvmiU4CXclsQ2lRUbLxKqpb0pThcZgDkUeFpE4b7W7Jqtkl2eI1vT40
	Yn/2i
X-Gm-Gg: AZFdTZeuKWWimDmbdYLDQakTDndsDaSIrFKfDERgPrmgdQCmj8ZMdl7UxUQuhEQrrYt
	Vudcl5vgXQujVZArKF8O+UkOD0c6hz2z3ylZX+47kslYO9YPYMcvuOdYSlPM12t6HyzTOwwxsRl
	js+VZe9ImoKS2QPeozr/DdakspQajRuL0M2IKqbmQN05KlQIe4tUoWDDHJijdoPfcm16zqMzaIr
	R3ogfM+paV3ySWfBRgYOU+a2Ok+f0IH0fVuZIyvlL8wQZNAuGIT/1fRIy8kJJ5xpoobWzV2S353
	SoyVf86V6uJ6hi9B8gn402TuoE/EJWAkAIWlzIBXDzGKtiK/QDTd/oKkXivXFfbEtSqiaB6x56T
	o6C/yUv1kIq5Gf1qRDogD7QIrCfPp/2D3Rfi7oHMSXlxNpKXz/EwlP4ZivXWgqtzQNOtoFHCkul
	shKvdZDM7ecrBWQzGkWLI+5PBjNjr5hKEq7Mf21oc9ehKsA+nRTXA2MqXzfUKnh9IEevc1q1zM8
	qinjqtSgl2zs13T725rssRofxdbyqMY1T9GUyQVa1B8SWDNZGj+g7qhBZvmXCpw8e2iwj6OiciK
	ip7SMTp56WVgjUv6Oe7L8oRZvM00CNOSk2Vri8Hd2YQqqKMwjS/fH7x8N3j8QCYDn9u0fIBgoAE
	YqkV7tk5Tui9s2Ic=
X-Received: by 2002:a05:6000:2b8f:b0:4d1:8b3d:7b69 with SMTP id ffacd0b85a97d-4d1ebd96325mr1824990f8f.41.1796373021923;
        Fri, 04 Dec 2026 00:30:21 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1724ad151sm3930238f8f.15.2026.12.04.00.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:30:21 -0800 (PST)
Date: Fri, 4 Dec 2026 09:30:20 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Mason Huo <mason.huo@starfivetech.com>
Cc: Lee Jones <lee@kernel.org>, Corey Minyard <corey@minyard.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, openipmi-developer@lists.sourceforge.net
Subject: Re: [PATCH v2 2/3] mfd: Add StarFive JHB100 SuperIO driver
Message-ID: <axJ5xUOIotm8RR74@monoceros>
References: <20261204060623.2994008-1-mason.huo@starfivetech.com>
 <20261204060623.2994008-3-mason.huo@starfivetech.com>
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
	protocol="application/pgp-signature"; boundary="2m7dxo3t77bjsbmg"
Content-Disposition: inline
In-Reply-To: <20261204060623.2994008-3-mason.huo@starfivetech.com>


--2m7dxo3t77bjsbmg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/3] mfd: Add StarFive JHB100 SuperIO driver
MIME-Version: 1.0

Hello,

On Fri, Dec 04, 2026 at 02:06:22PM +0800, Mason Huo wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> which introduces many
unneeded definitions and thus unneeded build dependencies.
<linux/platform_device.h> already gives you of_device_id, so you should
be set to just drop <linux/mod_devicetable.h>.

Best regards
Uwe

--2m7dxo3t77bjsbmg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSehgACgkQj4D7WH0S
/k5fnwgAp6XTPPktqDOXeJY2tQCpMnSi5GyGh5cpO7tVEk3wIWUapO6jGF0WUGVe
eP/N/KYoYY3fPyW5GtchCizM2pMaj9Q5x8z+NIbnUq7chS7hhln+rLS0uyV7Q1HL
qWyCZRFb+RoTb4yi5tIOk3iG9ifht6KF9XI8zmlWk+oPHeXsSTTUZ8i+kTKFgXEx
e1rufikdi8Jsmysn1jFXLtAq5U9LcrBUkpz+DuyfQbbzSposdjnNMHf99nsIv60i
8O9exqv5hNhX//Gy/vh3MFjTuy2To7ioXqRKoIoggz+3D4e0OTiZma1TwzUj5803
N+7pmDs8egrjnyYd54LiwC0imF2rCg==
=ujmG
-----END PGP SIGNATURE-----

--2m7dxo3t77bjsbmg--
