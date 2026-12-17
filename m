Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548044;
	b=HJ/Zi1K+CivxzOKsDKZfYbWHjlogIvsO7hRBc3AyvMFlT3ldjEvc7UFyaz2R4yxcGgtC
	 MlXrAZ3DQQm20ImMt+x6rgkHxQ6jgPf404D3ha/zrV3ad+LL+P4T5hyTOAObAihwqwFpO
	 1f3kz3R1vi4o+LJMkroOSTmrHBuVbM2rnlAvWTl/zDKn/yTu+YjE+TtfGBDa6c1wi4xLq
	 B1BtOGKycXZwWRqYy1Fu+JaHU4U6HmhxvzP5Ogx1BsxU2pVC55FiDetzC97233FpQP8DH
	 kVMz5Lj4q2lmojDnzkR50uZnDtV/8eLp/mU0OPiNiZJ0PEAZuB/diiymbLcnOUwlUVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
	b=QsnWelDMHgM4iU19/cyRfkqQCBI2CeOCFGoTLVN357KCpManYd+A/66da/HzbxxvGEh7
	 jML4rov+yI09GM5SlHQT0eF7QyPWnpkGuI0Jur5RotP1TlJV+GOe+zB99O4iohLj48oBk
	 ZEg180bCEGYWl9DmlB35UXvUgU3bF6aRrUARxfN+BxSs9G9P0Yq3txxfT8/1r0fgou/l/
	 aCnFomC983dgWb89CfyDSytxCRrMT0gZY4CLAsDj7fcJRtsgHpT+WzpRT8DkV1qcrCvDo
	 7qQkiUb/Ke814oDQY3bPJjM+8dujF/6qOv8ZDqmjkOkbV3OdUMsTurHizFg2yx3FPBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2939606A32E
	for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2939606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so1809432a12.3
        for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:54:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548042; cv=none;
        d=google.com; s=arc-20260327;
        b=cF5zPNnaqR4wCVMOMRMQijPEgduGRqAJYv5BgBP/aFqSakZRAdWlsirDiQ1TpEathN
         4XSSDoPVWDoS9ehcG3DEGiT4LwDkuTfUKJmAi2hVnYwvjz4re99zHcDg8R/OJwdLlRCQ
         kO4dNrglMm/CwTl1hETjQUY6zGqMySO17fUyfsG/f0NM/HsZHjqRWEMKNnMWmpWL8F+e
         60KJTWl+SIZTiP7QiyBnCtO8KbPSkbyU2i/LY38p6vx4s/31PEktTsa7+bumpzFl8EPK
         WgoJImVCBILYescrxDY7UHkHG+gAkrDX4Lfsm+THZq8SXndbmCnrLzCUhp2cR5ETVm0c
         x6mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        fh=A80TgADHLXWmgT3ovBMbA8Cu/pB6v5x8eD8h1hfH2Z4=;
        b=PswUnDIMpMrFqPgCSo/Py2KesY2PYTlBN8eO5osiN09z+mrajf8tnmWEs2XnONrKny
         x0kfhTTR1Q3eHWMes4J4SSrBWg31Y6Pnohcf0CL/jKOtVd6q9cGpY9gMvwOTIBgJ3fE6
         E0bbTWwb1628si6SxQLWlMerbz8OYpPOycX/+tgwmZij9JpuxdsSjd1sGsmsBl7TnVix
         MrDFm/9TmamuSECQkdLN5zsmJJuuj1sdL14Y5GSfMJjxVDzSqyx2L6EXRkFb40OTo10o
         LmBw8udFewIQSjLV1XCs39ZTvUWeHUpNqimTiIuiCrFjy0kAOs+aCTiiZeKjyt3z2VH2
         sSNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548042; x=1798152842; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=MogvpL07pnwXrKZFsH/KPgrHADCFei7Z6oskC8/TQbdcHBb1XZ1Vn72MHycqr/BgT7
         1GworE+8d/bujoZgzGjAHI0/uwn1WX6CO39yihFZP4JQy1k3S14TKK3VHiLYNZSb6+z5
         PW0HfM1uKF1KY4uq+qjBc5i5wPVGUQPHzGDzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548042; x=1798152842;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=Sm+H5aaCGXuiCzBrQfrkQUaq2j5F180YcZGsoajfQdDocdAsMrIbpwcoLUCyj6qZzc
         L9qI8fcYsO5sJ7Imyf0Kz38JCuWVONxQNwVuUxlPMKbvag0q4gC+U5qbdLhbuDLMrK+h
         SneILGVjhQ+s/2SxTZrmP8p9xycxji3+AnxJP9jFiQDeYJ8YcsZrZmIgBcrHyq8hxUjp
         E9/Ss0nfXnMRj87ax/UW78HrXFUh9hUJb9C3cDV8U+bBHWTyFNfZHwpIWmJJyJTjvQUL
         1p40LmL64X/FjTB9AGZOM1qnnfBsgQlEw7ub6dwVwneklAY+sJjVT/h75Kjual4YgVeu
         iBJw==
X-Forwarded-Encrypted: i=1; AL+hErHZ0F9BdLKSSyzPc42G3/HOsEjBj2b/lgmw0GHPT5rA+o/ntb+j+DLByY/+PJSnDS14Jpvwc62T0FnT@vger.kernel.org
X-Gm-Message-State: AB4q+uFIbuV+XqVmdqImIIFpPritqW2RzD8yz8ff0Qd1wNElHzgWCiuI
	jpZO8NWGRD+Mhxz70qh5e+GujtVjCFrYzcsEdXyIPoxxwAuVsJtmGl3vd3bjlhu2lPSQsDaVWA4
	xkU5WGLyVYxv6FSjw6B3suCg930BoEb+eaiBmU8UC
X-Gm-Gg: AZFdTZe+WghHlldBHJCGd+krZpbo8LHoGdQ7VSYtUNaBmL33YaF7403nQKp6o/Gs3y3
	mzXvIuk9OaIqazztAkPfeXB3vIcO+VHOtrZZUhq43roS8wSX1hH70skd+QDzCTqr70D2HkGEhfP
	KKbO61McKkxtmDJsKi38IsRqZx2sJ010wIWkEIospFICdkUayvS3yBXwt8ngKKjiJbq9bh5jy09
	IXSxrQqb4s4G6xJofvELbPlqg8FpnE7KHO9WOe6hgoUZT1DyyBhvNvymLXZeG77c0uoDChWZsoY
	Efz4lC+sRC2ni0eRzAxBefRirDiEwkhCyKAX/nsStT2dYBdNWzHBGUimZWtoqOlPWQUtD94KAiE
	zWr9F0Kl9rfEalogL6Vfe6v24esXtzCLjcOCZxCGncGAV1aoPL2KdXhKwU2yJTpyNNVHLOz6FRt
	6VLqEp4xRcrPDy+415
X-Received: by 2002:a05:6402:5d3:b0:6c8:6d97:e61a with SMTP id
 4fb4d7f45d1cf-6cb35865dc3mr1940942a12.8.1797548042178; Thu, 17 Dec 2026
 14:54:02 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:00 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:23 -0600
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:00 -0500
X-Gm-Features: Aa3M54rsxst6spubQHi0zkA_Ha-CfT9SmtXXzZI__pBEVzQEfAswRG5sNYCPRpc
Message-ID: <CAFLszTjL_RkAgyWjn0MuCkpERKsz4r_UCwh82aQ4x2WOpMbLmQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 3/5] kbuild: fit: Add opt-in FIT_FACTOR_DTBS
 support using fdtfactor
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
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Add opt-in FIT_FACTOR_DTBS support using fdtfactor
>
> When packaging many board DTBs from the same SoC family into a FIT
> image, full per-board `.dtb` blobs duplicate the vast majority of the
> SoC and board-family device tree across every FDT node in `/images`.
> Because each FDT blob in a FIT image is compressed independently,
> standard per-node compression cannot deduplicate those repeated common
> nodes across boards. Factoring the common nodes into a shared base DTB
> and small per-board `.dtbo` overlays yields substantial space savings
> (for example, reducing the 47 LZ4-compressed `sc7180-trogdor` DTBs from
> 1.71 MB to 213 KB, an 87.5% reduction). In addition, some bootloaders
> (such as the Pixel 10 bootloader) specifically require a shared base DTB
> plus per-board `.dtbo` overlays rather than monolithic per-board DTBs.
>
> Add opt-in support for factoring the DTBs inside a compiled FIT image
> into shared base DTBs and per-board overlays using `fdtfactor` (from the
> upstream `dtc` project [1]) when `FIT_FACTOR_DTBS=1` is passed to make:
>
> - When `FIT_FACTOR_DTBS` is set, pass `-@ -L` to `dtc` for the DTBs
>   included in the FIT image so they retain `/__symbols__` and
>   `/__local_fixups__` metadata needed for factoring.
> - Run `$(FDTFACTOR) $(FDTFACTOR_ARGS) -F $@` (with `FDTFACTOR_ARGS`
>   defaulting to `--strip-local-fixups`) at the end of `cmd_fit` when
>   `FIT_FACTOR_DTBS` is set. `fdtfactor` transparently handles both
>   uncompressed and compressed (e.g. `gzip`, `lz4`, `xz`) FDT image nodes
>   inside the FIT.
>
> Because `fdtfactor` is a Python tool that depends on `pylibfdt` (similar
> to `scripts/make_fit.py` itself) and Kbuild does not build `pylibfdt`
> from `scripts/dtc/`, `fdtfactor` (along with a matching `pylibfdt`) is
> an optional external host dependency documented in
> `Documentation/process/changes.rst` and
> `Documentation/kbuild/kbuild.rst`.
>
> [1] https://lore.kernel.org/r/20261101220224.1436242-1-dianders@chromium.org
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst   | 14 ++++++++++++++
>  Documentation/process/changes.rst | 10 ++++++++++
>  arch/arm64/Makefile               |  2 +-
>  scripts/Makefile.dtbs             |  8 ++++++++
>  scripts/Makefile.lib              |  7 ++++++-
>  5 files changed, 39 insertions(+), 2 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
