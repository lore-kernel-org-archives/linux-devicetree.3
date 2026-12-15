Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297875;
	b=TpvtoBuQNBIHv7Yg2sqSSL3aJo7rFt6bgagg371kG+bTDLFjEL1Ku6n6sj1mhPmep37Q
	 hndJXvrEvolwkNA6vkTIxeDrKKRUJFu25uR+UQ18ALJ8g70ciE7xJ9jXq3cMwhOQhBqZI
	 E2yLdV0FEDRyCtntAKPR/TcpJXLUZjzXd2QtfFQRMKmaCB6KRlV8XBuVsx5nhVWl00sh/
	 o+tUFlpM3K5lTkRFGPhseMvkTx/3KKjGUW1QhTIFbRGOs7Ryar1Voes9eNOOkcpgFYFRL
	 riTP26IddeQ/7qB/U9cXUfNjvJN7bCAHvG2dnjvgM/fZhCTlQ5EppHCRuvFbkMGzHAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=DGPg2Xv8q7aO5h/1tq85J0DvHHEx64LWfa4+Dh6XwFo=;
	b=EIw039wVuwY5Zlr9EfhRIyBdrGoyjUvl3MO/YN715pLAAN4CtaSnQAdddwFMHlNLizk1
	 7zLFf/6FGYhWe2S9ZrJ9Bw/YtgreCZf2F9KmaLexkupXVhYmKqTFZuX85yqB4RiyX0nZM
	 11qjiGQpoEQZghnpiTIUDDeT3z+Y271OFkTBHgEfZim5RemAMbpJNLPuMC+JMdAWI0NCs
	 5UwTM6mo3HlSBZaDx8PI29aQ2nf0fGCr/fbyxKc6DQQGj04Pr/ldvIyvh86MD8+YqO1RI
	 LNriIQafCMAlVFYiQxjjFxdogSaH8v0jOoIRGuEAtOaK1rdW8ADIgw9rGzgq13pZ1HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPOUIWhO;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF82606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPOUIWhO
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso25734241.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297874; x=1797902674; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DGPg2Xv8q7aO5h/1tq85J0DvHHEx64LWfa4+Dh6XwFo=;
        b=bPOUIWhO3ISZMmIf0bLMELdDryODGvlQv48eT1QCTWlx0cSTuvT+ms0+hZ/jlPCCUc
         V4i6umnNWFr2+fTDNaKt5H2kqQJlCu1bLbq54K0monG/61Yy2eLwjJaYekrJLWZFKdbj
         y0/11pYfx5L0VFlXqke0J1cXQ68cJrCNCPqwfYNAnjzgNEn0aVZnHHaloiD0yQi3b9ZU
         5TH5nV74PjPcpQuR2XmJLHb4pAP1BHx7R8c7q6mse+zGmVtnqlyNkLijV9vGkO54zOuw
         qHaxGYEE4moCceIS3LwpCyAdEhBN+6OlUr/3MFli+o8JlvDu5SftluLqMFz84LT9slkL
         fEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297874; x=1797902674;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGPg2Xv8q7aO5h/1tq85J0DvHHEx64LWfa4+Dh6XwFo=;
        b=HL9c1RcvB5fGugrbiB4AdJjGNZiFfB+9ThNolo0XTSYma3LyXUwchALVdZj3l0xdZQ
         HeL76RUorp9La7qpsPFPpx0JM+vnNpO/wCaaa01zPDwQvSOQANvdfLGiwsZZIMoiCrle
         Jau91Eo5Xp62OtoZG92dOOAGkyVzqUnCB1PqG5HYgeB+FUISXv4Mrfi9bfw7HnpTZHY1
         D77ENMF42Wsbi2w2SlOpANEE1U9jLmaKK8WqhzGEFvLLnyKOZ6qvks/PQxPLLLJY5vK6
         Obqch5BOYWQJeOpIE4hGaGYZQSORrKcp8LA23xb+Mp/7KWaZQU26CqaJj9lV5v77lk3f
         LPvA==
X-Forwarded-Encrypted: i=1; AL+hErHha71XN2LyGJSdgRII9x+6fKC3gDX+ilbzqJgd38hltPErtnoL+fXe0Qsnw4zFlYEgYNA71+LuiBkF@vger.kernel.org
X-Gm-Message-State: AB4q+uGePFvOdiicfWlTffcV7OKRzdt2zUBt37d2xKEe4wFTQRyJEZm7
	nucNZvZ+FoQdCi/UXif4jwg6Q5IKhnhGBFV+8rZ16SF2sOqWhmtoVgCY
X-Gm-Gg: AZFdTZefHcLkUxX0of6d3K29L00hXeRQCyc1qAKcqKJ89GqIXJDF+Ae2yTyxChxWBY6
	bAN2CiUfjaOh7vKw99r80zvec9+8tM/qLZt453w662VnDcGuJ0rnuyj0EV+YmNQe8PzwwtLJojL
	9BrkPRIQqJdQmQZzTnqGL6wuUmSKpjfgwIZdkqEgLzVfYW07SIP++ey+fZH05dBrlw1MT+gNyDv
	L5WjouoL8/QO+REknaQu15CpWClkSYGN/SU+Lft5XGp2oDuIPDMcJ/lirEZZP4yNv85KxsKsRO3
	8TcqMHnQFUwjkeEtiXpdI3VdXdyg7uU42UbNCJ99+gEY/bdHSUxq/Lq1D6NK/mER29X19Taufpi
	Vw74Ua+c+07CAMX/X3bLPJGJG4I7ol6ubkhcRuju7bIcy6c1RukdyPD4P7Y3W7JJyX+W9u8z7W+
	1lSqPlLsXZPcGALQcUvLty8cgZHyRdQ0t3YhzfRvd7EkADS2tKAg8Zwc3XMhT/4T8QCs9jOryKY
	Z2ZiuWUYGyayVwT63ZX9TIbaqIL/WZnl1HjEyd6S7xkeXm/NNOUeMyCfTpf3ZMezmy4bDHKujQV
	0mq0uWPKs3Y9AgsN75SmzfSaDOvnEYGoyPoSlVa1+GGh
X-Received: by 2002:a05:6102:689a:b0:7db:22d8:bbba with SMTP id ada2fe7eead31-7db8df1f501mr3720119137.11.1797297874073;
        Mon, 14 Dec 2026 17:24:34 -0800 (PST)
Received: from localhost ([2800:bf0:458c:48a:6bb8:e2bf:2c5:d7fa])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a170204b17sm118148241.12.2026.12.14.17.24.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 17:24:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 22:24:32 -0300
Message-Id: <DNKWX7XXP9IC.3PZGJTP71XML2@gmail.com>
Cc: <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>, "Chris Hall"
 <c-hall@ti.com>, "Patrick Edwards" <pedwards@ti.com>
Subject: Re: [PATCH 0/2] iio: adc: ti-ads1018: add option to disable DOUT
 pull-up
From: "Kurt Borja" <kuurtb@gmail.com>
To: "David Lechner (TI)" <dlechner@baylibre.com>, "Kurt Borja"
 <kuurtb@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
In-Reply-To: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>

On Thu Dec 10, 2026 at 8:12 PM -03, David Lechner (TI) wrote:
> The ADS1018/ADS1118 have a weak internal pull-up on DOUT/DRDY that is
> active while CS is high. It is always enabled by the driver today. Some
> boards may need the pin to be high-impedance instead, e.g. when another
> device on the shared MISO line drives it low, or when the board already
> has its own pull resistor on MISO.
>
> Add a ti,dout-pull-up-disable devicetree property and support it in
> the driver.
>
> Since this is the only configurable pin on the chip, and pull-up enable
> is its only setting, this uses a simple boolean property rather than
> making the driver a pin controller. There is precedent for this in other
> bindings, e.g. adi,tmr-pull-down-disable and cirrus,tip-disable-pullup.
>
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>

Thanks for all these improvements and fixes!

Reviewed-by: Kurt Borja <kuurtb@gmail.com>

> ---
> David Lechner (TI) (2):
>       dt-bindings: iio: adc: ti,ads1018: add ti,dout-pull-up-disable
>       iio: adc: ti-ads1018: support disabling the DOUT pull-up
>
>  .../devicetree/bindings/iio/adc/ti,ads1018.yaml    |  6 +++++
>  drivers/iio/adc/ti-ads1018.c                       | 27 ++++++++++++++++=
+-----
>  2 files changed, 27 insertions(+), 6 deletions(-)
> ---
> base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git to=
greg
> change-id: 20261210-ti-ads1018-dout-pull-up-5a7eb8afc6f0
> prerequisite-change-id: 20261210-ti-ads1018-vdd-supply-5056ff5fa922:v1
> prerequisite-patch-id: 68645f0d8f63c50ec5e774737443895585fdaf4f
> prerequisite-change-id: 20261210-ti-ads1018-temp-mux-e36cc8d9b72d:v1
> prerequisite-patch-id: 116756deab45f8b74385b44af484d97532fd98d3
>
> Best regards,
> -- =20
> David Lechner (TI) <dlechner@baylibre.com>

--=20
Thanks,
 ~ Kurt
