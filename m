Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777889;
	b=dkrg95nmYp3AP9Smem5PI4jvf6q/zV9W6dBIYfrIiVPZDhPXCMYKuIRIcZcT1ZmHlECo
	 54/uukQmiyaMsDy7RU1JcQxnUumEoWW/pdxh3F83rPctm9AXSvfWi3/CxBZD3yDcvx5qY
	 M12Sb1xSMaYc49gbT1W+B6843lrGTItISfOIrn2BG8/94i1sf2l5QtHEI1uURH9Qzn1/I
	 RczZ/C//WustVzwOkRbGOEYovjLhZIFP+G0irknjkYXGEvUYV2DP+r5aHa2woZqjjjs1R
	 vQy3g56laSIk0YvSQk2TjlAV3yldeqynLbThIl3zwhhWgELCOyJfX6GW6ed97E2uQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
	b=pbV8O8IMqKTb/V3x5nzukne9yHASoWEhJAVLzSCBlZz1jSWSz9QbjJRppELi+/D8Uwyy
	 X/hl0T6qoGhIR9aQcrVlCZwdpbJjKpo7cHGqv0Ns97HR4OusB0GZvhyt8+PaNENNUp+ey
	 bEsIZDg0xqfVgu5G6u+2QliJqF8IKoqpBDyL1RmLg08RaFA37P9kD1uN/ZBu83xV/IcxB
	 LYewvz7snYxmj4nLRWLanYQFhCdpBMt85Xq49acKBsUTWXCJmqMyy7u90tq1q+8B6G1gd
	 QNPhlbdzm8jNh40aQAXW4fmI3qfgl8DUtR18PNsIETbfedkz7vrA5CcxME4isYGK4uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=igEVNZlt;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3A3606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 14:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=igEVNZlt
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so29414025e9.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 06:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777886; x=1798382686; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
        b=igEVNZltRZHwEt7yZmQAnQU4K2Qxu0nY6nxnV7exRC+9AJROoFqFfMeLQQlC3LNX/K
         SKhYRafqBZoQQRR5FiZubiGKN+BRu2tHozYFMzMl1TKph7WS4bAWpHZtCgwyh1GLVSeW
         xKtaONrc2epl4bV4JbmUde9kw3++b8xS1196aSH8MX7BXxI6w2OZbL93VWz6tDEY/wpO
         D1SiYisTMbtBALyGHmMqtI1IJv50nwnxe8t9qXMOnebnV7+8/D1+a0vIPDM/VCA43FTe
         qpyQeNkhhPjPBStNZDy6wn9HoPsShbwrsd+9K6HlMs26GZ9w/EH9KwQkkloQkYK/4+JP
         sN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777886; x=1798382686;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
        b=PB8PFuxSaRjjdyqeq3vBVgksX4SUQQjQ5bg2M0s/jhunrR1l6h17s/ROTo8UxzQ+ba
         JJeNOVOmHmY/MNnhvXdt0N2lmVm9Wucj9HKzomg0P1P/v/Jo/YERMJdGVXc2f8lSRmnH
         MxKeTCVXqb90zJ9nxAXqgKHGQAh5Z7iOSdaqwC0tfdFfqlqyOhfwiA3p+gi35JMB3Ki4
         m+uyZfeJrGfVHlsrmTpKm97GF3UfrW18o59mZ/UG+MRy1XR+Ja8pP4G8o+vr6/TYDQH0
         7sAgdL2ctdUFx4Zb3ENnY5CWkuv15ITNXPqYMHIQbB8zj32ckv0WHYHdL6sl8Qj6Vpwj
         oMfw==
X-Forwarded-Encrypted: i=1; AL+hErFuJe+ZC2rmItUEmX8gYWn4m0DElG2MkL0VdRPtpoRN5VfWweF94qMbMKlLM9lvUoI5bGi9jWVWZcty@vger.kernel.org
X-Gm-Message-State: AB4q+uHKZ1pCaRV+Midv/V5fNbmY+oaqz5TyEnWafksTdsun3j92w3d7
	Bcg3qbZsHyuB1yAaj16hfggymLTlHV8WksJGYCcSFP7BUy4+tf7DSnSTRFM9ZVxi+IM=
X-Gm-Gg: AZFdTZdSliwwtlMGZXqiEIb7y84ugQl45x4HyEyyRIx14foDeLQd7Grne5mzqSDUL8Q
	B0fZQti85IxmHj5v7xajC1RLDBlggtfqPaEnsxj93IrQywr+bxl6gnmKKEUWE3es8ntOg0Wq4QR
	Ha7v8eRWHKCO1UMn+maXEZrT408+mwcVntWbvHq6qH6lm21H+ENJihx+Ig6CgZxRdTnj7Idnt6E
	Z3IbveU4loqqQUUjLdPm1S6CjyByjkmUm6y+/NXpSIIb4dct0oedjVNw+M9R7topXoGCOXORH58
	nslLWoH8Z9DDw3hYb2LJex8qC/sSg9HrTzFvAZyvp1w9+LFMe2Mr5xWcGtmk5N8Fegby7pZnaEJ
	DKXHJla0sySSO4WQoATzYJ/Zi59yT3JuvF4AJ8pu90v02IBhYVJYOvqUnln9k3wdmxuAJgEcdrH
	pD0DnhsXG6I4yBBT7OplrXYYkpL/1WQfwbadhlwWNqX9bGUKLGxlkUonP2zfqzrur2BvUtR2Dh5
	b1Xy1mkXo7Gb+L1BJSmF601db+u+MrreGrzpzfLCreuQNS4NRNXECabLdsRCIehJ9jTlkEpXwfF
	Fh1K/pURrempS6SzcVgFwIjueGXsj/vY0kjS73Bk3FU4QVajFcQdC2a3Itjd3vOWvl4zUQ==
X-Received: by 2002:a05:600c:34d6:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bdb24f089emr79769485e9.3.1797777886654;
        Sun, 20 Dec 2026 06:44:46 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm117707465e9.14.2026.12.20.06.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:44:46 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Valerio Setti <vsetti@baylibre.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
 <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
 <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 Valerio Setti <vsetti@baylibre.com>
Subject: Re: [PATCH 0/2] ASoC: meson: audin: extend register range to 1KB
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
Date: Sun, 20 Dec 2026 15:44:45 +0100
Message-ID: <1jmrq02eqq.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu 17 Dec 2026 at 11:53, Valerio Setti <vsetti@baylibre.com> wrote:

> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range, not 0x148 as it was originally
> proposed when AUDIN driver was introduced [1].
>
> This work has been tested on 'broonie/for-7.5' because [1] has already
> been merged there.
>
> A big thanks to Martin for the help in gathering this information from
> the Amlogic team.
>
> [1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/
>
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
