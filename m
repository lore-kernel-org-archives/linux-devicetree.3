Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797432480;
	b=QnWB6RXdYv/3pHtvr5jmpLG04FUMjtyBlPTjIatITx2yauNDtuCFV1EIufww+AIjWHsh
	 JutagJdchxeCNBKOYt1WVzldDOEmhF2DuPjDxE/1gfdKAxheaX+Kl8va9FXbwTeSadctz
	 JavSuAlo/W31Pf92gWKqam0nN4WlZiZGsB7Ho2CgIjXiHTHoM8HBAX5Yzi89NxAeJ8twl
	 Jm8Ia3jEH29PAOIXNoYKIP8VvvDp2ktJu42iTF7FDcr8Qdl5mcLWFsXKil7fo761bzidv
	 oJpYhpFX7HS2qnUG9miTawA9rxIROurcoJUpKSBKb5g3Wkq5RfT/11AQHqKVcXkb0bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
	b=hHb+eyTe142Tg6ECGs21tdpnjyIWG8bQb/hj+IXNy+DoI2QzdOxtU0NlyYh6hH0l0vvq
	 zrjTmQ0fkG80xAdsOgvUYENAbQqH51xvbVg7KUAoObLs/ig3AkncGmh7l9WBNO0Djwx5F
	 chFohrWgFBqQMfAHazJl0j+w94kQ9e08xq8UfYIbrSnxAdd5DcW1l5CNzJ8IgE6C86fsI
	 nWI2prAIXnJxjdR3sAwVo/R1u+YGaaspfzuH/74JNYzOcA5c1m1thhVIA0HUtFHwEB7LN
	 25qn/JWnKEPRXS3C7m3wlyHuQ/UxYYlQe4a5Lvk6YrpFWrofHxI0QVC/iyfNJCeZfOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Y11/J1/3";
	arc=fail smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E5F606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E5F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y11/J1/3
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b5f67966adso21047567b3.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:48:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432479; cv=none;
        d=google.com; s=arc-20260327;
        b=NYdZbPou/jUCvMm/9982SygSm1ywFiKC3tbSqoT8kc0DRn9gDqfhGh3hWwIDTR3/wx
         ubyp9nuyECk9r9nPh0T6hP3MX9piiLDKKzeP+tR5kBWED8LM6RZrjYF/MwBdwvF0QWlt
         jbVxh6WDqSR/ofW76REVZaNoLJVdPnXqE7twM7LOA+oT/qsk/sJqkElh0UWsc8GD1+13
         llpyCpirfVzQDV9viuBiDf0OEuZfK2KKBTXsOjEFTVabUDx0X3bjgaoc14OeQmrCFZmE
         mZAva48By1RtMPYoyE54uVFltHJb5bohKghl2w4SUWaM3yUHfivgqppahHXDW9Q2jFv6
         TUcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        fh=3VZ41C5SQGIdX+9BLjnJS3Kl5aR0F6QddgQzVI1v0Es=;
        b=B14CGWVNrPngyjfLJyVT1f2oLfBgFlvy75VTqt/CFUXw35PON3WAqFVypfItNnLwmK
         wvko3SwPJturMt3i/9dvRPv0hBGB60jmLOzIc7IfoGdnKCHiTy9XmNRnCwj289j1Z81k
         l6w4aoYxw/NhGk/5ngbXDn6j2LdIBcjQxvteBdMnSVU6ergJlK6r9V7cT4uNPcmxaqE4
         Ahgqbw3Hd4oAfDVx14dgKKNcveYKMci/XQcGpvPqe+J79iAqpdMTyDMxcJaf3zRC/0Vk
         NdmC8bKPJr61jNPObgRPgFRcP/5K5Cd4U8q/WXqwmMjMooUjvMYrFQeTcmPwc5HBj/et
         qwNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797432479; x=1798037279; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=Y11/J1/38htwynemGcH3BdNh7bqMlha2mr+cbFxlPA25yd+eIkUdEhHunvTq43gm1m
         rMTkdNF5175oOEVlNzRiuYh/rW2NR6MqnG7OOl7ccTu0YghlgfK24aAnC/wT5ryQ5e2P
         PdxoWntS7p8n0c1CIz/Nxuje0tlX7fmoxFXkHzkhcW+uiRCg0MyOuJCDljLxvIECiTxA
         86IugdNkgyIXwO4tpSjAmqOUIHj5gXXzox9c6J+3J1Xa7zsRqpb7UY5P0U/IzG6SX+gg
         XI7UfZdqbjwJpC7JEamOUGJbq7VdeuzywR6EcnXbQ7aeEh/5xDf/e34OAaPqmNEUFcse
         42Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432479; x=1798037279;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=ACGn2pmN08dVDCIOALm6DL6XorK+4cHJSTi9bqRUaFFwlh96+Gywrj6yJU2Scp8eaC
         uvQqTtMzXbuULQ6/Qfe1X6FUqACdFdw2kk1tYwumkntxdh2swl5UoTYRj3DXRdMG3D1M
         2IMejQ82IbgMCUe2sDu/6NSME/fhTzf44WREp1n8l3V8ZhIwlaUhyWNJ2/bsWkPLj3Wb
         jhnHloTNovsAtgmO5y7IKnx/fWBwlDBrhfYV4wm6oNl0GMx5QljxvFVAMyVIwyF2LgJB
         FD4j80mxOt/B3VdV5+NJyvdqqhgEWRdFxBFCI1rpKlv8xhI8fl0xVeYTIwwNfYZhq2Gw
         YGYQ==
X-Forwarded-Encrypted: i=1; AL+hErEI62VHCRqfu7fnDOyYQ09itbWAIq8JA2rS3+W7siww0lJxk3kKIYI0lCZdO05iqYR9I7aE+Pdfn63K@vger.kernel.org
X-Gm-Message-State: AB4q+uGq/8N11qdIyF4cssGc+HK93BNnSbfO1hT5q4H7ONCoAT3qdTqW
	vdp2Ov6yffA3ADsR0DRQCxM6Yuu2IHEROnQAM43Bt5eY9PKTkl8DDu+cGFJ8BdIqEV0dYBYkbnt
	FNFAEwY4OXUnk2SLLmTazNPexlDGinnB4VWWAU2Qu/A==
X-Gm-Gg: AZFdTZc5Ra+pTWco3IxOyu834DEJpGs4g/E+zCuTVxOijUUJMj8ae1Vaj4hqeKByZ3E
	wCX4yhv4BYIQIf+AKkKbuR8B7+d6YVYYtJItigcHG8IBKy+7Yhk2hEyLaOIaFWhC2V3LnrmsuBE
	5AfuUnIaXd8iakltqCCl3oJ+Go68w66h/qtZUZ7D8iiONUSwz6nYLd7OJ4jl+ORWrbFrWwXV03H
	PKQJSJCYLXtRSuYYOIobdG6+tEMBzA2sMVVW3UPUiF6Lso+YZWMhuLYmG99bWAFsTAY4cS54apN
	eWBDmEkJAJT8WaTtT9oiSK4zXTGBzfPiS0GBWer8AR9FDZo6wzhvy4KTbTTb5p13VIyEjf1ljA2
	oOOX63GOLysplPXjc6EpDZ6tFQ+13CEd/6fhG8RK6zNuBvyfY6IPO0LTwnaxxrprHU/+qneHl4Z
	tarQicYcgWBKyxRVFW
X-Received: by 2002:a05:690c:6602:b0:8b4:c9f5:522a with SMTP id
 00721157ae682-8b7bf25104cmr11641397b3.22.1797432479144; Wed, 16 Dec 2026
 06:47:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Wed, 16 Dec 2026 08:47:47 -0600
X-Gm-Features: Aa3M54r84s5k53U1EBg8Uu1GUvH6UT6xuE8lYxtKafw3RpMN0bAEC7Y6cRB0t7g
Message-ID: <CANLsYkx4KQyuW7G7qN0qRZjPTXTJpvNzXUAAk8aSTE57ikJX4w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Although your work is currently second in my queue, I likely won't
have time to review it before the holiday break.  As such, it won't be
until January before I get to it.

Regards,
Mathieu

On Tue, 15 Dec 2026 at 21:37, Prasanth Kumar Padarthi
<prasanth.padarthi10@gmail.com> wrote:
>
> The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
> (SSP) that can run fault-isolated OpenBMC offload workloads alongside
> the Cortex-A7. This RFC series introduces the Devicetree binding,
> remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
> the SSP.
>
> The SWVIC mailbox controller has been split out and submitted
> separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
> which this series builds on.
>
> This series remains RFC because firmware loading and start are still
> gated pending two hardware clarifications from ASPEED:
> 1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
>    reset / clearing enable), is a bounded settling delay (such as 1 ms)
>    sufficient to guarantee in-flight SSP DDR transactions have completed
>    or been canceled before Linux overwrites the DDR window, or is there
>    a status bit to poll?
> 2. Does the SSP have a separate SCU clock gate that Linux should manage
>    via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
>    currently exports no SSP-specific clock or reset IDs.)
>
> Changes since RFC v1:
> - Split the SWVIC mailbox binding and driver into a separate non-RFC
>   series.
> - Reordered standard properties before aspeed,scu and added a complete
>   example to aspeed,ast2600-ssp.yaml.
> - Cleaned up driver headers, Kconfig wording, and probe validation.
>
> Validation (Linux 7.4-rc6 base):
> - ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
> - aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
> - scripts/checkpatch.pl --strict reported zero errors.
> - A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
>   boot and bidirectional SWVIC doorbells using a cooperative-stop test
>   firmware.
>
> AI assistance was used for driver revisions and patch text. Hardware
> tests were run by the submitter.
>
> Prasanth Kumar Padarthi (3):
>   dt-bindings: remoteproc: Add ASPEED AST2600 SSP
>   remoteproc: Add ASPEED AST2600 SSP driver
>   ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
>
>  .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
>  arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
>  drivers/remoteproc/Kconfig                    |  14 ++
>  drivers/remoteproc/Makefile                   |   1 +
>  drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
>  5 files changed, 304 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
>  create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
>
>
> base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
> --
> 2.47.3
>
