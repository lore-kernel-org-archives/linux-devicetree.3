Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521308;
	b=QoUGd484Z2ir+U0hWNs7OwhRDD019xFG0fmQTHOk452pTYkOml3fsxh8xW0KKqHxF4gs
	 YNo22dHZ/51oGeSBb3jodSVuMgckhtEvid1rj2BCr9ao/1jpdMnfwn4l2OgvY16dEdcnl
	 B7PFLR9jWkVrRpx7rVcSilNMrYUb2oZU8X9ilu//6z1aUHJZpc5rw6Pc2V7ixXOQtbrlM
	 u4tlwYZuw8rxJuIGnE4orUPd7cdHSv0gdz5pBZB1IPDvmA4szotbvgHvdKZDxgv7eLbT8
	 g9y0RaxfpFSIRPNBbT0Oy4IkmpAvWvWkz4Uaa0aJM95bd3qDStmqV5uzWumMjvBX8jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
	b=njSbLKm2Fsgx0XJTXVZqmVQEOxWPDZhltSFxx/sbrNlzWjyR/hY6M+Z0QSH0B+6w3IbQ
	 ULHD0yr50zIJMloW8kMglbJ86XV693gYAgQuVJCbwmJTkVLMeq897eQJ0GDmIgAGRaFOd
	 s6RUMwrLzZ4v+m8n30P8WohbX8QG4Zxf3bdg3g+UFuKXYiAZYu+sthOfBPXU6mnmGXuyg
	 BMLS4jL9UYNWz6Mw4d4B+eZgwto1vYn7gJcwGxiDphWXoBa1xAvtauY7QF9AbyGwF6FN7
	 Urag+ZO0YuZtaYEtJNO487F8oB0KwKd+TMnt67M3dFhnR0aL5OYCreXJQ6Usb93MO7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=evw1bKDC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523ED606A31D
	for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=evw1bKDC
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so537392a12.1
        for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:28:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521307; cv=none;
        d=google.com; s=arc-20260327;
        b=UgzvOTVIxWcwQrnAw4zJhFrbT1K+CgxTOJXjcA+hmAGBfJWNB+8e4xWW/XOqrXDRdC
         UOVF46V0PhmmervqSz+cVy/cH6PFc94ITkznvGU/fazU9lbfFGcQ66Z/dnIa2SM7umwb
         rENd73OY8df5ePFa1JD76gIhOwTa5ZTgtU38ZXAMbpmhyg1/DmZgbr1QDJTxgCVUAFVy
         TedRkgkSc5v95HalpWU4uwCALi1xKZ5Mjaqv1sjqDozaVYpiXEhRmDyPCvoibw3ghrR6
         futkHBID05m2gA2F58+qENlbmzsPrOqGMP5fKeAVrNn0XDcWbJbq18iNKbMeK9Dtt+NX
         HSkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
        fh=xM/C0/mLZtiqoJDD9xBH0NRftmopQ9aRuANGCrUU2II=;
        b=rKebgfMMjt3wWAwe4ZGN7puttO0uFTz++afyRd3+Rk8qYIRgdX+dEtogSEF1hLH7U2
         Atspg9ys0P4TtbPRCdoS2rC+zz/uoRGHEno9Pm0QZTLvfbN2O2KbzQe3ZFh5TGsQrkgU
         watfBTM7ZawS+7NEAGJplbnq9lbaLBfsy95/eC9N4F9DRGHj2BiPRF6O61o985Mr4o4n
         6mGXlLJVRRPSuOZwWFR+mGiS4zjiBHGOLdoXtbQX5xe1BqfMrV/CgdtTsR+fq5+ffiv3
         ZOnvlVmBYzeKX+CoGGjYraQKSa94RxY6e5yA9ravO+qNVW4FikAAeYf5mRO1SselBiyJ
         WIwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797521307; x=1798126107; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
        b=evw1bKDCiLpqWqxM4Ujf1Rsj0MgGRqM3pfb6Dgh71T3t9O5AT/Enp2Xvwu9kYpUMJS
         Rfz3X2UrKVt1ZDzPoXAqTm91XlYrIwdSbXcYVOZM9Mi/T+jSNjqAVeUvHMwTVA6sdW+6
         b3GmOyaO5bV4yqjWPi7h6/uQFj20N3jQX9gF0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521307; x=1798126107;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
        b=U/l37+/yTR+0zig8ofjoLS/t9Fvo1WXJR3ns2nXmhnsZ33X3c2SwE4B5sU+oDgrAjU
         TU0FaKbZu1OHQnU9bNEwSsTXkskbl2kQI0nD+nU9sMRwbu/ho3fJrUjWPj4u38HwjwPy
         AeG3sWSL1hNjfeazuk6f4PhbPoxf3lGcolJ4pGnLuJAIt4TFTf11Edo48sB/AV1fZM1I
         bne/j/vVY2p7iBcjsxT8zGPI9cmyqCHDjwnm19OWFtwnTpTEtOo9IgqALDaPNcgigKa6
         PU8qWneFcQtAgI9N8lG6POJ5Z5fPZ7WYrRM971SDiHOKVm9ej+0mbwliT23rXZQKPyVu
         nUIA==
X-Forwarded-Encrypted: i=1; AL+hErFtzkOHaPggsJQAEYk9Uzkus51XzAghttRZ04s25x2Y0CCxgGGfhoFRojdOWi0jcYhwPQDMvCjrjOnz@vger.kernel.org
X-Gm-Message-State: AB4q+uH8HC2cKoFqEIsnWa5WYdNjXPFGHiBzrpaI0qBCjD7DtqwZVFkR
	OE45ZogVMjrXbaRs6xQ+pOgcG0EjGa/kiB9bcltIabDSTN/XILFUIWOK5LbqrdLPrqu0u5ugwFx
	Ja5zthWIC3i35Nu016WrAseoXdIT/5ILWy2QI9/kB
X-Gm-Gg: AZFdTZcSRxFjVmj9VSKarMNYzZcb8jzDAowGisWeGn1eFbZdVyjQ+6tdC6kZT3fk8FJ
	pEWBXRkF8QXOEzubAgDsj91P3KDIDc0gKy60sCOwbp8Edvt5r/LdLFjKJSXLiQ86UE+5IzOkgpm
	DapxtREaq25dHlKHmeuwiRZt+y/mvX0KDO5AMm3Z/6jumqnDAIXPxA+4BqKU7enkFoe3tUNEKSo
	3Yy1Q+KRhzxhXQeW2dUElkERco2h1bBcqOYqVYx/+c6KGQH/xJZhm1Z+OWN9dDIF5+H/hYXbduJ
	/zgvCL08KigFwmWNP6mZ7EDTvHbaqY2hfAgv4NK5FrWH5gzXQE8Gd9GuJSVlu5mIADez2aLAJcG
	hcZ4uxCfFDFmE5z3cXucXD6CpsQyfTO3rEwkEJjFOlpYAk4C/dUfIO9iO0frhGEB8iKVVklAOQU
	b+rX6uy3WAJ+jrP7pa
X-Received: by 2002:a17:90b:224d:b0:3b9:5ce0:fe90 with SMTP id
 98e67ed59e1d1-3b97013de98mr1980771a91.64.1797521306623; Thu, 17 Dec 2026
 07:28:26 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:28:21 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:06:29 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204153756.1926794-4-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org> <20261204153756.1926794-4-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 07:28:21 -0800
X-Gm-Features: Aa3M54rLHxx51ecouPkq5hT8BNdNyogw0LIYOiHOm9PW0IAHRziFER0bkpOR7tc
Message-ID: <CAFLszTjEd4HMj61TXK8pr+pVb-KWDO=1w-6b2hZO_nQjCknQDg@mail.gmail.com>
Subject: Re: [PATCH v5 3/8] libfdt: overlay: Update base /__local_fixups__ on apply
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, 
	David Gibson <david@gibson.dropbear.id.au>, Simon Glass <sjg@chromium.org>, 
	Conor Dooley <conor+dt@kernel.org>, Devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, David Laight <david.laight.linux@gmail.com>, 
	Julius Werner <jwerner@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-04T15:36:37, Douglas Anderson <dianders@chromium.org> wrote:
> libfdt: overlay: Update base /__local_fixups__ on apply
>
> When a base device tree is compiled with `dtc -L` (`--local-fixups`), it
> contains a root `/__local_fixups__` node recording the byte offsets of
> all phandle references in its properties (for example, so an OS kernel
> can identify phandle cells at runtime, so a composite `.dtb` built by
> `fdtoverlay` such as Linux's `foo-dtbs := base.dtb bar.dtbo` retains
> complete phandle metadata for tools like `fdtfactor`, or so a merged
> tree matches what `dtc -L` produces).
>
> `fdt_overlay_apply()` updates the base tree's `/__symbols__` via
> `overlay_symbol_update()`, but leaves the base tree's
> `/__local_fixups__` untouched. As a result, applying an overlay to a
> base tree with `/__local_fixups__` leaves `/__local_fixups__` missing
> the phandle references introduced by the overlay (both from the
> overlay's `/__local_fixups__` and from its resolved `/__fixups__`), and
> leaves stale offsets if the overlay overwrites a base property that
> previously had phandle references.
>
> Add `overlay_local_fixups_update()`, controlled by a 3-state
> compile-time `FDT_OVERLAY_LOCAL_FIXUPS` setting in
> `libfdt/libfdt_internal.h`:
>
> - `0` (`FDT_OVERLAY_LOCAL_FIXUPS_IGNORE`): Leave `/__local_fixups__`
>   untouched. This is the `#ifndef` fallback in `libfdt_internal.h` so
>   that size-sensitive embedded environments (such as U-Boot SPL) that
>   vendor `libfdt` directly get negligible code-size impact and no
>   behavior change unless they opt in.
> - `1` (`FDT_OVERLAY_LOCAL_FIXUPS_STRIP`): Delete `/__local_fixups__`
>   from the base tree if present (~50 bytes of code), avoiding leaving a
>   stale/incomplete `/__local_fixups__` node in the merged tree.
> - `2` (`FDT_OVERLAY_LOCAL_FIXUPS_UPDATE`): Fully update the base tree's
>   `/__local_fixups__` node when present (clearing entries for
>   overwritten properties, merging offsets from the overlay's
>   `/__local_fixups__` and `/__fixups__` in sorted ascending order, and
>   pruning any subnodes that become empty). This is enabled by default in
>   `dtc`'s Meson (`-Doverlay-local-fixups=2`) and Make
>   (`OVERLAY_LOCAL_FIXUPS=2`) builds for desktop tools and tests.
>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Makefile                 |   6 +-
>  libfdt/fdt_overlay.c     | 525 ++++++++++++++++++++++++++++++++++++++++++++++-
>  libfdt/fdt_rw.c          |  38 +++-
>  libfdt/libfdt.h          |   7 +
>  libfdt/libfdt_internal.h |  29 +++
>  meson.build              |   5 +
>  meson_options.txt        |   2 +
>  tests/Makefile.tests     |   6 +-
>  tests/meson.build        |   1 +
>  tests/overlay.c          | 154 ++++++++++++++
>  tests/run_tests.sh       |  32 +++
>  11 files changed, 787 insertions(+), 18 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
