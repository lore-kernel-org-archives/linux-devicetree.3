Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630663;
	b=tBCiNtPnCpsDyHvou8gYIX+4KQYOaTujwwoI4DQiPF572oqzNlSaOCA4gfrragiKKfV/
	 V2ccLUzdQVcwP/uX49evQRhCzRF8njXVw8GhVkX+1vCKpGqUyjE5C45FVZmczuzMO39LH
	 Z46p8pzjtHE9HYwlVj1mXXBsYWBzlAiR3RZgxuhGn4DJw66YnjgnvhLXt5UXVxnuQjFSf
	 iT6DTiwWPvCysO0TDJ6dIKJq/SKcx+t5a1TvgEHFcl+Md2gIdZ0iYajWMBU2uZv3Djxc0
	 6GTXXwHUKDyCk4aDxKcSwpJz2QmAMb0OFRLx7cR9raUlAeON/iBGtsIScW0d61TnIrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
	b=crqwJj7nLUwYmhx+eMsCXBupFUalRRM8fR5lBAmqni7McA0ig52YTNouHvp4lrHz2JcC
	 /0EHyl/u1kM9ayL7HrX1116bYkpCnuknpuAoqrv8iActbjTKSdwgWRA40mpigw0DnychU
	 si5jDJ8VLuVtYWuOlCMrf1wQ3O5E/vwjG3uQKfSRa8PVSV70uto/hfxylxzi540cmgXY2
	 KUmJeerTvyOiq7HFestEDX/PTVmrnN3RjSsM3BQ05av5ZTZ/reBMw59qiEoUOhcztpISa
	 badJOblPQQyqWDOikLqQ+YF5uiGXSA3HVs5cBnD5XLxR3/itiY7xdYJ00htuoXpfa6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M1PDaLPw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
Received: from mail-ej2-f6.google.com (mail-ej2-f6.google.com [74.125.228.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB1C606A331
	for <Devicetree@vger.kernel.org>; Fri, 18 Dec 2026 21:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB1C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M1PDaLPw
Received: by mail-ej2-f6.google.com with SMTP id a640c23a62f3a-c5582c2868fso108159666b.1
        for <Devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:51:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630661; cv=none;
        d=google.com; s=arc-20260327;
        b=hfhtvesWyHm7m+tbAR8kxjp9So+mCNT74Fj1vlkZjbSeOa2WqQQ0RhKjOl4O13mYQx
         zeD/SvctIGdqV0QsG7pJ6dGby4uptJctKMKyVvf3zrNLLj+UQP9PlM6l9PjTV6GFNZKS
         PDJcHxc3Z6ADGMwV5d/AfwlMgrBQO8EnGhQpFDnZ7oBYc/Zg/JQvBubXaUu3e8nkmlOu
         TVokL+WfKM8b6xctb4YFQN3BIdsgjCYAz88ic0drHa75ynAi9wcrFjYS9Dz5ipXiVAR5
         Dy46k4jIE/b3etLibJ0XeB450nqY0tlGNzgzUy4O0LPr5HVcOodTLYkjmGwkogxmTLfQ
         OxXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        fh=QyWZUKgklRO/h86VZTLKVg6etHhVCAD2pNaqynY87HA=;
        b=Tr3w9Zezx7gAkoEUzHw1ibL0V9NQa7qEoY6Pea4z7j+Xgwf76GY/XdYx8Of6SvO6Vl
         s/r9+oNybrmI0aA9j9BVjc7jBk88Xh46Rwe6VRrr9ompMeWFAGocqo5ppXUn0x5C11sK
         9p6yCdlkVSpo81KU6ipP7ruznJdxFrzykR1ORveoaSDy1HId7q10VV6N0f8JftJ5Z8mR
         01RkF9ESbci7bs2rq3bpK74+JBvpkoMjglyLaQnFAV0G3WpmHtSU3x0kX0Azgjg8gvv1
         UuttBpkM/WqRonCqP60PKW0KH0gR5GsBmP9FhSphWHElRO4x2EJCVLh75swjORmTeNLG
         91XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630661; x=1798235461; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        b=M1PDaLPwYf5ZG/Xv5gWbqHCeV49ryucVYVSHy3i5m8qNj3etJxj0YOEvazVEqNXP49
         e+8Vpkc2eOY9cibwdQh8Cz4Y0YSxK6g2+yd+Ev4qt8wNQP274EkFE60elEegxBjB9OYy
         213F35xpjBBr7nqUMIElcKJ0VHEh54N325inE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630661; x=1798235461;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        b=lqfdR3mnGXKX49yu2mxPvxs57lQIZKh4VrR2QtQsOcdqWbTNex5GrJZZ5UDNzYMS7g
         uyDI7PpuhTrj4RtOAb9JFZzdYirmxFMg5Hmh3uizjKRtJUyP1XkKInlN2XEWFYdv2r28
         aTT3jxrDsfeAbCKNCuNRvlTaTOeMJUSEDho8z6Lu+Yz2LrYlEf+ez5vIInen7UXfO/ZY
         bUOwNMFcvhHsPZda+E7MJlMg6E6KIh5ZYMP8bQV8QjGIxIAHd9VpfDWbUo51rYcku5I9
         ku21MbeBy9LVwzx8KarVyZw0ETNYJvJflChLGUiMTxokehBRFTbDcep2ylzZBL6hNXkr
         +Sjg==
X-Forwarded-Encrypted: i=1; AL+hErFcl41elpGE74UCZtGCVPzr2dtCwBGx5hzss3FycQJzTe/6JOJx6o+p0aJLDxPIlSoSlFBqX3vJJFAg@vger.kernel.org
X-Gm-Message-State: AB4q+uEvplHhMgUFB4QTEZ4Np3SyQ11GJx6PrTd3UcQ80OJTo6xMy6HX
	AEm7Frr4YJUXNInLdwQqBKMCzu5DhXJG0PMDcP0FkgK6elIZs5L7vprFFB2rHmoQZnY2PZFLtCe
	ly0D9ALusDAfmnEjdHLhtmeI0SA0l0ROCUk6fJ5tx
X-Gm-Gg: AZFdTZdtRqQWPGCoduHvjDrmHqsWZrnshcrYrZXN8XeRpgTRK5cNM08HUAEi07OSXwn
	Q0W1uimuwgl6gsK6Ynwd+ORQrZ/5FAmtF3Ud/VAHjZwWi2bA62u6RZPI7KpzymG+qIdTptz/f+E
	Ah9Z6pUdWheqXYvjel+fkxWeZqJ6/r6FPtEehI+yMyDz92q3Fla8cznqu8kK9UI8GrwNzBSC9u5
	59WcBswOsskObgjy0m8A04M1sYWd/o6TDwA32/fP8ajGfzeKdyCGeWAj4BN6NNJqVrGK0so94LO
	S2+BOdVEUyeQxbI9u7lYDSZ9mXjXMKXW/m2AjaqUYtcUbKS/OzCSxROxh8/Z1w3tomvZUo9/Wda
	EfI/8hE3BRK8s35GU5rRQUAmJ+R8jw6jOMCi4wp9591ugx7+0wm3O94ybYu2J4WSi54cvYEyPZZ
	lQlP2E6HGkEEL7LpkOODC9OhuavR5L/TPGpyYcEQ==
X-Received: by 2002:a17:907:519f:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c56a374d79amr481636766b.42.1797630660932; Fri, 18 Dec 2026
 13:51:00 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 15:50:58 -0600
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:22 -0600
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.2.I5cd8aab4380bc4cfd302c4e4708af58c43370715@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.2.I5cd8aab4380bc4cfd302c4e4708af58c43370715@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 15:50:58 -0600
X-Gm-Features: Aa3M54q3DV_jKi5-CgcnWQULi7ZUOnorToDPh007IHvPH032sxAVjHAE3IyfswI
Message-ID: <CAFLszTh4v9zSwuLivm+QKWADWH5YhUxpLZoZSOSknWpAimbYXw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 2/5] kbuild: fit: Support selecting DTBs and config
 properties from a file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Support selecting DTBs and config properties from a file
>
> Allow passing `FIT_CONFIG=<path>` on the make command line (relative to
> either `$(srctree)` or `arch/$(SRCARCH)/boot/dts/`) when building
> `image.fit` to select which DTBs are built and included in the FIT image
> and to optionally set properties or subnodes on each
> `/configurations/conf-N` node.
>
> The `.fitconfig` file uses standard INI syntax parsed by Python's
> `configparser` module:
> - `#` starts a comment.
> - Each `[<dtb-name>.dtb]` section header specifies a `.dtb` filename
>   (relative to the directory containing the `.fitconfig` file), starting
>   a new FIT configuration entry.
> - Optional `<prop> = <value>` lines inside a section set or override
>   properties on that `/configurations/conf-N` node, or on a child
>   subnode when `<subnode>/<prop> = <value>` is used (for example, adding
>   a `match-1` subnode with board/SoC matching properties per [1]).
>   Unquoted integer literals (such as `0x070406` or `123`) are written as
>   32-bit integer cells; all other values (including values enclosed in
> [...]
>
>  Documentation/kbuild/kbuild.rst |   7 +++
>  arch/arm64/Makefile             |   3 +-
>  scripts/Makefile.dtbs           |   9 ++++
>  scripts/Makefile.lib            |  25 +++++++++
>  scripts/make_fit.py             | 117 +++++++++++++++++++++++++++++++++++-----
>  5 files changed, 146 insertions(+), 15 deletions(-)

> diff --git a/Documentation/kbuild/kbuild.rst b/Documentation/kbuild/kbuild.rst
> @@ -376,3 +376,10 @@ FIT_DECOMPOSE_DTBS
> +FIT_CONFIG
> +----------
> +Path to a ``.fitconfig`` configuration file (relative to ``$(srctree)`` or
> +``arch/$(SRCARCH)/boot/dts/``) selecting which DTBs to build and include in
> +``image.fit`` and optionally setting properties or subnodes on each
> +``/configurations/conf-N`` node.

This doesn't describe the file format, which is only explained in the
commit message and the parse_config() docstring. People writing a
.fitconfig file will look in Documentation/ for it, so please can you
document the syntax here, or in a separate file referenced from here?
That means the section names, the 'key = value' lines, the
'subnode/prop' form and the integer/string rules.

> diff --git a/scripts/Makefile.dtbs b/scripts/Makefile.dtbs
> @@ -5,6 +5,15 @@ all-dtb := $(dtb-y) $(dtb-)
> +ifdef FIT_CONFIG_FILE
> +ifneq ($(filter arch/$(SRCARCH)/boot/dts%, $(obj)),)
> +dtb-y := $(filter $(all-dtb), \
> +	$(patsubst $(obj)/%, %, $(filter $(obj)/%, $(FIT_CONFIG_DTBS))))
> +endif
> +endif

Since all-dtb includes $(dtb-), this also builds DTBs for platforms
that are disabled in Kconfig. For example,
FIT_CONFIG=qcom/sc7180-trogdor.fitconfig with ARCH_QCOM=n puts the
trogdor DTBs in a FIT with a kernel which cannot boot them. Is that
intended?

Also, this filter silently drops a section name with a typo, so the
first sign of the mistake is a FileNotFoundError traceback from
make_fit.py. It would be worth having make_fit.py check that every DTB
in the config is present, with a clear message if one is missing.

> diff --git a/scripts/make_fit.py b/scripts/make_fit.py
> @@ -160,6 +177,49 @@ def write_ramdisk(fsw, data, args):
> +    if len(val) >= 2 and val.startswith('"') and val.endswith('"'):
> +        fsw.property_string(name, val[1:-1])
> +        return
> +    try:
> +        fsw.property_u32(name, int(val, 0))
> +    except ValueError:
> +        fsw.property_string(name, val)

The typing here is loose, and anything that doesn't match silently
becomes a string. The commit message says 'compatible' can be
overridden, but a stringlist such as this one starts and ends with a
double quote:

    compatible = "x,y", "x,z"

so it is written as the single string 'x,y", "x,z' instead. Also,
configparser does not strip inline comments by default, so
'match-1/board-id = 0x070406 # blazer' silently becomes a string
property rather than a u32. In the other direction, a value over 32
bits or a negative one gets past the ValueError check, and I believe
it then fails with a struct.error traceback.

It would be worth using dts syntax for the values instead, i.e. "a",
"b" for strings and <0x070406> for cells, and rejecting anything else.
That matches what people already write in the .dts files next to the
.fitconfig file, makes the typing explicit and allows multi-cell
values. What do you think?

> diff --git a/scripts/make_fit.py b/scripts/make_fit.py
> @@ -170,20 +230,35 @@ def finish_fit(fsw, entries, has_ramdisk=False):
> +                for pname, pval in props.items():
> +                    if '/' in pname:
> +                        subnode, subprop = pname.split('/', 1)
> +                        subnodes[subnode][subprop] = pval
> +                    else:
> +                        write_prop(fsw, pname, pval)
>                  fsw.property('fdt', bytes(''.join(f'fdt-{x}\x00' for x in files), "ascii"))
>                  fsw.property_string('kernel', 'kernel')

If the .fitconfig file sets 'fdt', 'kernel' or 'ramdisk', the property
is written twice in the same node, which makes the FIT invalid.
Similarly, 'a/b/c = 1' creates a subnode 'a' containing a property
called 'b/c'. Please can you reject these with a clear error?

Regards,
Simon
