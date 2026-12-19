Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797676095;
	b=qtxdmllxNmDedVCRMrd59EaZ21fm9EkQHbs+Xa2izEl77J5/vIZMVJ1N/1EvgzILTVTo
	 OzqJ1O/LvTzZ4Gjfb2kt74Bsrn58cF0L2A4hNof3MK9aq4as3CQfi9OEfChosSU9ZU7Kx
	 pd0xo/HFCFDrseUdqLVTRpO+L5ZDlPc7AJ1pyFOgM6anxo07X9S9/2hsURDb8eXH31MS2
	 GkYAFNlDGuI1lCnEAdCm3Rc6MV5WHURjjWoFpN377fhhQoX3vkfvJpoAVvV5lEiSJT4qm
	 07hZHrw0V1LKqe1FZR7f4ibvKPoSQxQGc6E3GUKOWswFBDNhrxrviZZmwW6wVyH62Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
	b=DskrK6wgZ11KKN5cFB3RirP5dkmGPBv32s3J7XJqUfulRmM2BsmanrGmtAoMOIFB+Y21
	 dhWlaKMh0gHidSXQuL8GL4OaJDUHxsHKJxo8BitLvHelPGfTdpiHrRd0DBCDFKNCR+CLR
	 YA0Beip1kdl8mF8pcS3w8fAB41djJ6stSP0VBEWho+1sJQ2UP7VmkRTF+TGzR0TbcwMwR
	 1V9EosRzTWZuabBDnQ3FeUvSxI9be3zLQgnh7A4gn2M98H+rrbKGIZL1z0zz2gLoA+WkK
	 btYhF0rVOOQjG3pQHYkPqNQX64hRhdPo50j/j0NCiG3jT9FJ6i6Hfx6UqiN/TqkEhzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8kNytep;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A459606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 10:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A459606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8kNytep
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a574bffso483059266b.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 02:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676093; cv=none;
        d=google.com; s=arc-20260327;
        b=jVO3C2yisa2fYU3wKQdlNLBMo5gqUD9eeLQVPtJrqeu09kz8IajE2NhzmB6vv0DOAm
         E9PtXg/J1oKlxv510dm3LbZUbCnL1Ma9azisCEJ0lLOs6HbnO5xcU9IHMFJ4k3dxWjFw
         A/9wUrUIsEd9n17Oyr2fz9e4+wsRnraqkejWbNMpQ7uJ4AohsDdt7Y57sK/TUkjPaxJh
         ZR6TMpytM2hkPHpt0scY07KqksnyXJWrA3u0U5cK/rFOeXUePmdAIxSMi3omoalMM/xU
         rMeZSr70WRnvz55p/9sMfnS4N5j3Kp8EtRTDZdmXXqeEOnHatDqZ1mX2Qooud4gRAOuW
         xkCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
        fh=soiAPYBrlYe9jnptB75snP8F0GXL5Ppk5DStv7fDb1g=;
        b=XA6CRrz0lV54gGiz2jOAaRai/RgqpqMAL0AI+mV+Pqfm3WosXdG44KgsB5GoKDbTdM
         iV15rAA6Aq/I0M28IsatPn7qn1Qju2nlCM9XwBUL+xUJc3OJ/GKxXx9rAnbAvoxzVfVa
         PgflvdfZufMbqnrwjQ+/l3O+Dhg158MHGTnLe6bPbroufQTwLX2chkCz/AvZjcCwriXL
         +gXb/fVPAgPS2fjsnnZJPtkNjmucK+UTBTz0FMFsYqAkzbm6wdd/JgPlqSLQhdUplY4n
         eTiqPVQoKdGWiLX/MkfrZK8CnTHIu+eLmUeWzSgrBK/KKwB4zQ+wQZpxiLujgrMCQRfT
         Wcug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676093; x=1798280893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
        b=I8kNytepS+r1iVJHAwvW1zSCEqpr1LyHFkKp2og+G6UEAUWtvwce+CdBJOn1BaM6Bj
         tQLZov8ys1NdINBHViWPLmCg0SqV1Cn+Rrkn1pjWlAuZq2LoBT8e9Ps1bbnTOENU/uFM
         kEaLk+2FGjxxUM9QYZVrBB7FUqUXEc5EY8Ce8hMbWuQr719aOU3dwUxZT72OFvCcEiWf
         BhKoXvKqpaBb3C3Pjq8uhWC9jDPi/a4p8sP6lOVTojujt1g1ePZIbNkoGiS24ZkzdgQg
         Wt4OhIOovCcTKQliWgOhN+CCvJ/AT13DUmKqX6VyThXoDYeWmkVn++1EjnVhlTzPsf9n
         WBpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676093; x=1798280893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZ3z4mOATMz9nrCEzYo/3MfwVAg4l8hywlZUttR6SFQ=;
        b=WOWuPuXH8MrdupX6OUCNc9B0hddFAzfor1m97HozX0LAlzXtGuzQL2OcV0VP0kNusI
         oN27fMCGALbRdQXvfX5wl29/D7wpT9LTNsLRI7aCRiYs3mT448HGZ1dgeRPTWgCuZ595
         p088DKuY0VGq34EYCliGgefRN/TYqkXjWHMfUXZ/DDuOlgD9SSwly0ClOKCvmCbXERP/
         FQkfbtGHOiZar/s86StJHdCGkS6kixg63aabMGt/6heLg/ElbDKOxo7B8q5NFxQQ9FVv
         fRno8sYRztlxie9WKB3vIO6SZ9DZMBKhGHdEDaVT0WNoLBmGudhYOX6h7hxzosGA27CU
         e3OA==
X-Forwarded-Encrypted: i=1; AL+hErEqx7zsRQocPhU7UIEjrB8KyH4ePuAAxPp20OyxJO/4MMr32Zp0M8qO+UvpxBeKjwlTob073aj5Pyeq@vger.kernel.org
X-Gm-Message-State: AB4q+uHCpO5V/Hx+syiIZfiJ8FMZJ3n+GeDXU/V8wxzW7MCnRoKMZZwl
	VbmSoGvjhcEBZLoFoevdQ4/3+7cdyXZxfZghEerPpl6Ja7cfE5NP2Tt7RmuC2lG/kkLIE+YkT4j
	/b4TpOiykVsQiD2vB+6DQeUXGrq0v9c0X/E2J9gqV3WdG
X-Gm-Gg: AZFdTZdglpJM956yTauJ3FIVvZEnWjgPdt5qTzHsyuQJ8Oi1yNqOAqxoKuCk27sJGNt
	hyWM/BTHln5QKzRPkUjrkfaQSeIeeammGKyJxIFkeh9T7XEmU3MjoIQ5mt6b7nDVtnvv3KQGRKv
	D3ETqAe49QYUNuo9eth0w3ROeVhNWrt8JsP8jXg+jFg4rXCfxjEru9U6IXnYdBJ83iv5DaxIN5w
	m+LqVkPHUfbVDEsYdMB5Xjl5uTY7C0QtJnH24fp7vMDlOyDIsd9iRK9YgknvGp8bBd++zzwXWCC
	1j78B04hCDY9OxLRMtzWzSU1x8/UJvLtuRN+fkIp7ddZLIE+BAdDouXvQl/kRqbGRbpo9gQhfue
	o3957S+xVJkKCLiIm6tGKD3Ok15xqrGFTT0NYOE7t9HUnHR993VSyxLP0+wslKaTPFykhvqkqHL
	Jc/Z192bESduYwIxN5dA==
X-Received: by 2002:a17:906:c142:b0:c58:7560:6909 with SMTP id
 a640c23a62f3a-c599c20aee5mr64844466b.2.1797676093289; Sat, 19 Dec 2026
 02:28:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
 <20261219095622.112833-2-jerrysteve1101@gmail.com> <sashiko-outbox-279325@kernel.org>
In-Reply-To: <sashiko-outbox-279325@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Sat, 19 Dec 2026 18:28:01 +0800
X-Gm-Features: Aa3M54pnsknyRtBhOXTMDkUrfnpSskcAMGIBaTXt42_2MnRcGLl6V8wfmscmxm4
Message-ID: <CADOC9A_ZT3+s31xwVq019qj9cjSR7CDGr1UB6KQfJCe_o1jqsg@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: leds: issi,is31fl32xx: convert the
 binding to yaml
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sashiko,

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8819=E6=97=A5=E5=91=
=A8=E5=85=AD 18:07=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: leds: redundant word binding in commit subject
> --
>
> commit 90fd2141c2b71b101a5acfa4fc1f4666476fb42f
> Author: Jun Yan <jerrysteve1101@gmail.com>
>
> dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
>
> This commit converts the IS31FL32xx and Si-En SN32xx LED controller
> binding from text to DT schema YAML format, adding per-chip LED channel
> maximums and updating the datasheet links and example.
>
> > dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
>
> [Severity: Low]
> The dt-bindings: prefix already indicates this patch touches a binding,
> so repeating "binding" in the subject is redundant.  Could this be
> shortened to "dt-bindings: leds: issi,is31fl32xx: convert to DT schema"
> or "dt-bindings: leds: issi,is31fl32xx: convert to yaml"?
>

OK, I'll fix this in v2.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219095622.11=
2833-1-jerrysteve1101@gmail.com?part=3D1
