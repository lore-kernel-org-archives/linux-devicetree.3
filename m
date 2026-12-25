Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199082;
	b=l/d/XQxwLrPKTBNlQGcZct/Tm0c4FWPGJTXD620R/UT2mkh/56VStMi3PXg3SGUp2PGV
	 Qpg+ctxvtd5pwL1im7lDxncRASd+y6GUsPniYJIfNziDrGSa/1k0XHMZqIjkx9zvDew9X
	 g4Z3bO7kETSD48twsQb5TrqULJrGo5rsHXw03No6SQRn7CUZ/z+GxWkaX2MoWXSRyxDMb
	 rshL3qYLiPJhMS+NT3BUUM7U0Zv00WQ4b/Z9HFGauhXAzS3vaQ2U2KsRxZum4v1hyAu/t
	 ovZxGER0Oyz4ckoqvU/V/mBwhziZUX8d92vArQmWeAZ/xG89HyFc/brwAa6Wr5kN9VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
	b=MbAazLJG1nsOxEccD1j0QIqmFYEHQMLR3GsItxvOiXtWERCXyTOoMpxyz3OXOIhx9vd8
	 6oikFQulh+mwxjNC4Hc5qawC+MDY35qG4EOioKYHOQToBz3MJA3FqkElz9UsNf7o7W79o
	 5iikGnhhxwdC6FrSJ1ZMUWW20duDtEO6XyUzrZhppBK5wLdVyGmc6LAMtdTsR/c1Oqd1e
	 +QoteJypd3UEKiGIiJFIzGXM3EZ1951XvGeNbaNxjjICzmVRqQhM5a3UoVicUCgTO/G/B
	 OW4mAM9Mqbum3oWGlssmAe7R+WP6lPJZix9fQNucH8KaOjsCjWK7nnDOTtVYe8ssgHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0kjXERZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F9C606A31F
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 11:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0kjXERZ
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952461c2ccaso53664885a.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 03:44:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798199080; cv=none;
        d=google.com; s=arc-20260327;
        b=ZYndXlMZ0FyYAGdyQUn142nyzmjJMBONXmeE3Aoamr4PUonWCWVQYaqzXz0LpVcia8
         xCwwNySLt35dz7uW0HnBfZ7DUVcs9NbzUIMqyy212OB6y99cBL3TrrRtDN0mli9W0Nov
         wr36wEM7bSCZ2DmWhl4RNv8a5FCYNGCptnOYx3RJcEImdWbYdvRPfm+JoeniHwHYrYo4
         VK+tSA9OwK/BGI5K7Pb9Visrk55CDqhz+weYInm/38Fy8X9NlYkHLjsg28Y1XO3vZW+p
         9NUkDUGZYaPdXxm9bjjNJ+/34W7d/AWOkvHdsdFzRuFPfbrvwwtBNTGSYrz0yxtJrQF8
         mFPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        fh=O9vxxjgrq29cEKTyXD2bSH3DlzFLhZl1w6auk0BGsss=;
        b=o728KaX63NkVZkgG3mk/cN5mlr7M+KGfO+197UjzlXEe09AWdJbNl3YleZjv6c/B+w
         tr8X404wxqMWbU6xTMJp15uLdAcNZGnDQGmtYoZsOjFWt/NrUg2+EzsgN7Umf/DLHMJ1
         cZ0N4xrF5gvBN0gIPzSkMGlLiRivqjCtt6lpsylK6bweEFK6GLPvwJCdy/sH58kbWCrd
         bbPZmI5FdQwa5Oe10JalN/Qd8NlTrJBdnK+hR5r3WCqjgoAYa82U3A6SoaZ4gXjFKlbI
         y9JrBRPImb0sb+PERHTOOI6bbFNL9szB5lgGDJVTFNzmUhuGt4sscEoxih2YpNZ22AcZ
         YaQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798199080; x=1798803880; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=t0kjXERZ8yBI7OoNd1CF2Hqbx+LcbxTORAsT/7sWnL7O073OBpldq2YfEGNZJkEcBR
         p7Cr41QozwHbnkDxbRCxzNxiHwAhOp+gtfCOMoN8i2Uu19Ndu83v+rFprLXhWRsb3vUs
         94k0w47WRxGD/6LLipDUvB8vH9UVDP1ugnXMOVSQQVPsL7OGDP976c5O3SOd8CWLx+c9
         fienc4Dd7o3Sb8CmPaW4aQV/InT+sVc/fZxF2Mg7cwEC5piyZE28DwhLRuKh8XYbcPre
         UzxB54r34YZ7NMcu3WeiPhgDAOZOxfPPOmHiDxq7o2V9uZCt0iZj09fhdr1IlFNiyNVZ
         EfIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798199080; x=1798803880;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=LnsQ7972EcuzYJMEmUxbk7+U0nqejmzeYAbmsaIRi1OxvKTGskV/fFR8TGgU4GXFTG
         sjLrbvaVdq6jR6N4MJuiKVKkqq8NdBMyA4sGW54TXE0rwNACh/tXMuOEA3OvBR8ph7dJ
         vm1zOH72XEvyjZD5pa5Nanxw0K4IRmnqrx9H1hmuktRmyaifZdYG85dLnIaVAV+Rpw20
         RVMbi7hYScheVuRV2zCgSgoV2PnrqyM90MXOFPvzCwLPXtXUpMH8i5/J0+M6ue1gSv62
         KpJG+MEI4LzV8N7zTbCEZ9711RSUjo62MxEOxl/vbL0iBA8sqRxg6udKRXJOKPLYAjFS
         kANw==
X-Forwarded-Encrypted: i=1; AL+hErE63jOvmdIUzyJejuZthkM1RvyPUzMfpTNBmfJA6OZipRCOT1Tp3kHbcRkAC9oQnQcczAnYTQ4BEjWT@vger.kernel.org
X-Gm-Message-State: AB4q+uGZK3fh90ijwEV2IcxIA9bRLy5nIJeV7XyhjunoUKsquA0217yj
	U2RreRXQcerlX+mrjeEHbBECAikxANBsI0oBQLqoyGhb2J0KCnb4Nwnh/Jp214rS0StvojPiP/A
	bfbOJ9xWFlsgKv3DXGAH6NRAlBSfwJgc=
X-Gm-Gg: AZFdTZcJYXF+wkVTt/2Z5lcui7wi6Ria21ocllP1SaYvagUac6K+ud+ya0vmEakS4CN
	tnfLxW8yq8iqyCbg9hp86oxNDA5r1cfRmxu+hKYqff1G+Byu2KYbn5Oq0Og8Zlwp1GlKXcf7e66
	8R2W0d1fTL6urMs59XI+J9/yuKjGT8uemZg492uRPv+3iivYE8gU5X8WJMvBztbNzP06EEHg2zJ
	zBN6Rc64/ifYhwrDp0eEEBxREiGmiS+3/1CUX5j7Q28Hh8qx261K7CDgtMSfwnAEnDdT3da19YI
	fUy+QGQCsCHkPr2ucsARFW06WkbF7eEOjG3ngqLP0SVBgE1QoDZIGnBgs0/00fv1ktNfRpsXTcm
	uipmKfQWShTFdtClhQQmJ9p8AaQ6gpmckgfOPVui3VFxodO5Crbq2GjgPZA==
X-Received: by 2002:a05:6214:c89:b0:924:9436:54c2 with SMTP id
 6a1803df08f44-9249fcb1361mr284185596d6.4.1798199080612; Fri, 25 Dec 2026
 03:44:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
 <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com> <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
 <2263aff6-6cac-4bfd-968e-fd695f9c3f16@amlogic.com> <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
In-Reply-To: <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 25 Dec 2026 17:14:30 +0530
X-Gm-Features: Aa3M54rL_fV2zXcvSHLxbevE2UxNM-GfBw6TYtcv5jbtWUtAXa4buq811ECYwds
Message-ID: <CAEsGsFkyTuq8BYta2UGiQ4wYDUE9YiMcbvAHp1xBsu3OyAaPew@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 25, 2026, Xianwei Zhao wrote:
> This brings us back to the inconsistency: GPIO_A14 would use an offset
> of 14 for pinconf, but an offset of 0 when used as a GPIO. That's quite
> confusing.
>
> Therefore, I would not recommend making this change. Keeping the offset
> starting from 0 would result in minimal code changes, and we could
> simply add a brief explanation in the DTS comments. What do you think?

Hi Xianwei,

Thanks for looking into it. I agree, offsets from 0 keep pinmux and GPIO
specifiers consistent, so I'll describe bank A as a 2-pin bank with the
datasheet names in a comment.

The registers still need a shift that the DTS cannot express: pins 0
and 1 of bank A are bits 14 and 15 of the bank A GPIO registers (bits
28-31 of the drive strength register) and bits 31:24 of PIN_MUX_E. So v3
would add SC2 match data with a multi_mux entry for the mux offset (24),
like S7, plus a per-bank GPIO bit offset (14 for bank A) applied in
init_bank_register_bit(). That is about 45 lines in
pinctrl-amlogic-a4.c, and nothing changes for the existing SoCs. I'll
test it on the board before sending v3.

Mayank
