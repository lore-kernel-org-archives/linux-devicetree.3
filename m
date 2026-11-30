Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076199;
	b=pdrLsu2Vcm3eFpa7tGknNh0XF/lL0SV4x+OjRFFGVogxF+3l7A+j57v3Th4bkbznUYel
	 /T+GELjdsIpQGWqU0DulFM8ZHgEY/RPziL9j0EMv3ReZmgkqURxQWcqe2PE1xO+fkjiGX
	 59F4gTZ8UB/KKj/82PQFvrMJGr4x53kUgObxjNxWwcqWquSKFJ3QIhbPIEpNfYGnvHtfc
	 WKe5SF3QZq4CnWPEM1YXlMZrhTEeMToU6EdTFitH7Iz10uy4pQmqOpXfjIZLaXt2jzPMZ
	 KtLF4/uZX749mBjQFoR5zPL//Q++aA+/hnoliIrd1eVvj9HjbpWE0HRTkRYaW8eH2tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076199;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=z+7Vy8ETYn9TAx79GFZxfypyRT7xuuib7y5iGyMJ5d0=;
	b=dZjtO8yRA1gWlDR2g8sP1fTJxqDicW4lk7IwJkG58+argXKg72g66xt2GJsirP3kSIwU
	 yHF+pV46gcVaDRjUCReR7xOP7FKxbqBEjak16v3UJPa5umIw1IgLC2XvSKTz2WnRsbEAM
	 GZ55PhbCEDwUaavQAAeVzCO7jnE35BWRV8gBNc8X0tlUfZsle/k9oOs33kwB9pcV73hBP
	 NbD5Iu3pp+8NoKCQEDfVbCqjNv4xeN0ioHKuE06CdCVGFD2xWVlSIVMZROrFeAjun8+xO
	 +EV4qH2lPj2xprF3SCJCqx6w62G71JPlWehSzhzCNwUgBnKwKi7wRvOWJVLooC2NZBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC74606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC74606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso6332413a12.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:03:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076198; x=1796680998;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z+7Vy8ETYn9TAx79GFZxfypyRT7xuuib7y5iGyMJ5d0=;
        b=dtWIUKz6xEtsfJKGRDMIWUSW0Ixu2EnmjgEoXFrmaWyici8mpaEIQ5OJ36pthDKES+
         GPFLiF2IUGWTCslFvSvTOC4np65bTSLfzTXHG3onWqy7HiRgLkxFfOSbuK7VQgbKRphQ
         aW68ErSmStkPetG4ff2XirBaOMr/Td/eU6HL35X/QUNBRT7WHyRkMCT9dBZVOh8yl45d
         PB6cbEHNw0NiKKyIteM3x76332jMBsok1rJaOdxk7maqiNTZX+AgZk6BkqlyLXuQG2MG
         qQo09Elx07m9CFSrCaU8tVhTxxn+Unvh8otYwuuZ94eXGuZ2SdZ0WDa0u9VhrDYxW2Vf
         Gl0Q==
X-Forwarded-Encrypted: i=1; AL+hErH8EjLVNUwCs3oYACwXzcg7axB3QJE87JRqs+jqVkFRqu6cS8XqM/Au9BNp6rAITb1hnXbRq4yO5Xzq@vger.kernel.org
X-Gm-Message-State: APuU4Z/BF+uv+rR8mAZAFpLx2Eh+3ugANtDx0XINGDfJj8CKVTH1CCVd
	IQ/N6q6E/C2hwsC/0b74RrbJuDRbEjiNi4CEykoSIU3rhpdQkd5Jf9FuORLZ/eLu
X-Gm-Gg: AZFdTZfHRFxadBspx7xdfknJucDTUjAC2IQDuoVxa17rDV5nL5bV2AHO8SbOqgXEAp9
	IA9+NPLuJUlb9p1IYT/5JqCC6Ic3EgNoKn1WMfCGt6YepzfZCPzcC6eW1Gd1yAQj7kqxr0SdOhL
	O+MaMeg4Cg7JNT8majKJZyHkNDkp5jQZXTLBO/srnZ49N7TmOFX84JDKkCGepGH7rjXdnSpwzB3
	HXRMLoDn43tkGRrzwNp8cSi/N7EA1cQZiQXgkAW8n+hzuLKJtewKlt912AKR1AP9yIWcjz7n8qD
	0HIGQ5LrIE//iSBXIn1EG4mnazs/LMazEzKsi5gLO2CaRIb488Seovf8V58hOAFhhMA3K9eEF2f
	5p19ncvTCPswGcHqNyNBTEFXjmMGQX328NxThydPss6caWlrVp6Rt6AyI9wmcyjL5bZtlnXS/DU
	sPN/bxA40M7gp9bTzhlVkABRVEzoSP3xLFQX3szFtTyT5Up1Ix+HLZit/OkbgSTaSXS4h7tqVII
	V2phqmOyqkpmlIw7DWX80aBJ0/8jkCHx0zJn5j6PC4bkvERhtJYBKxA0qNSTo5GBMLPBwbLc0yY
	n1SRCMoC3KJUD/aTZkeVvaCfhyC/NYkyPqzJoakO2tRWFehBYqRwYDXJh7vNExvuFnh6g9Elsne
	da7U5QbEq6vKs/lydCYe1SUnbajbU0jENG3GcKBQw9EWFi4k7cXI=
X-Received: by 2002:a05:6a20:1605:b0:3e2:3392:53f8 with SMTP id adf61e73a8af0-4014b65da88mr38305912637.12.1796076198479;
        Mon, 30 Nov 2026 14:03:18 -0800 (PST)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com. [74.125.82.180])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d002a77sm18168505a12.16.2026.11.30.14.03.18
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:03:18 -0800 (PST)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38644aedba1so18602516eec.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:03:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF5s00d1o5buBf1r4LFaA/s/AJ+w9Fxo/FKoPBrzgo43xZ8XY+H3nLZekQFj9NG+vCQx2s3ancjkGDK@vger.kernel.org
X-Received: by 2002:a05:7300:ce93:b0:36c:a44c:1763 with SMTP id
 5a478bee46e88-386bbfa6402mr20853803eec.32.1796076197595; Mon, 30 Nov 2026
 14:03:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <sashiko-outbox-228534@kernel.org> <20261123040142.48880-1-joseph@telaak.dev>
 <CAD++jLn0uqJvQPb0ZTZsuaVANe8GqO+jADj0fSFK2g=jf8cG8Q@mail.gmail.com>
In-Reply-To: <CAD++jLn0uqJvQPb0ZTZsuaVANe8GqO+jADj0fSFK2g=jf8cG8Q@mail.gmail.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 30 Nov 2026 17:03:06 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ7ycP8GzvC9CWtnCkro_6eHavk3fUsEmMy5qE9nrkyNjg@mail.gmail.com>
X-Gm-Features: Aa3M54q-IKdHGfsDYKG3ouSKAkOC4_pZoW-333bMIkmgAV1kOsh0N1cp-93dMEg
Message-ID: <CAPY4CJ7ycP8GzvC9CWtnCkro_6eHavk3fUsEmMy5qE9nrkyNjg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] gpio: Add Siflower GPIO controller driver
To: Linus Walleij <linusw@kernel.org>
Cc: sashiko-bot@kernel.org, Bartosz Golaszewski <brgl@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026 at 10:49 PM Linus Walleij <linusw@kernel.org> wrote:
> Does this ever happen i practice or is this Sashiko complaining
> about hardware glitches?

Not in practice and it's not a hardware glitch. It's a probe-order
window between the IRQ domain's creation and gpio_regmap_register()
returning, which a consumer would have to hit by requesting one of
these IRQs in that window.

> If you really want to fix it I would say approach (2) persued in
> a separate patch.

Michael's IRQ domain cleanups series adds that as create_irq_domain()
[1], so v4 will create the domain from that callback and depend on
the series.

[1] https://lore.kernel.org/all/20261126153600.299724-3-mwalle@kernel.org/
