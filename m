Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798104544;
	b=j9uBtO3sJGcqEAVXoAch13IPnet8sjkH9DceFVKo/c6kVej9baJIumUL7PBlHDkAtxg8
	 4lu86OdQC2vmLeo/yfu7Ric/6Faw+k77h+zF3F3tE1vii/awI4SArH6PV++hjxIFQpe+Q
	 7MEBeQUpbzUq2y3YzrTdEzKZlzJ+n6m1y5ijMUL607Wv31omAcgvz26dSTcs0RKxeh8qc
	 NjaspTRHPIOnj7+lhQzvWFLb9/UiCd2uF48GrmJpT1P8Y3W3S2e9cbOTio+WMNTswdj3O
	 BYW+OQPbV2i1xZrAEmYamQv21mcIU2ImvVwJXRQ/ZynwAg7O7AVaXUqNGioi8NJuA8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
	b=4HzxkIdaqWeZ1fWyFJun7tEsSxlL5WV3xp/PvhvWR/QtsXMIeT4wrD/J4IGJnMW/gTQs
	 k/8cgnrHATD36BpZbdNHbhZGDRMlZww8ED7FwS/3fWgGzkdwHgaRV/Olg+XxcKnYxM5iq
	 qn1c89vlPz74CzlT9lNse8PbHFJDSzCc/uef8BkvsMY2/XqiM8dkbu4yd+lzqFNKUeZaD
	 ARkW+tPKepPTozbG1Xj1uWlNF6XYNLnGMACjrSJ4uwb43jlKqBZX7QVeA8JMyO0/sb13T
	 RxXIi1Nhq2aK5PE3Ge8od4jnoeGZx4bYUxGkHdW8/pVp0sF2MEQygmjc9VCxx3osmTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9Hx2l4Z;
	arc=fail smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C617606A322
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C617606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9Hx2l4Z
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92488ddba94so2479736d6.2
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 01:29:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798104543; cv=none;
        d=google.com; s=arc-20260327;
        b=h5WSIpjqCH3jPhZC6amFUgOA3c4eHxcuSfdVqZd5E0RToGHQEK+oBD/FSjrI59N7eI
         go1knTk8y8CebvnxBr2SVAKu1rYlnxl8uRM8bhTS7EnNjhkTPIlx6m+cTeM4LH0SfxNH
         GehbzUa3ndum5NlY5gjCQxKD6OAYoIO2u73cJVyllpdxaG2xQJYD7gamUEvCgZ763V4X
         DJzD3FhGU3Z4KRLbgWq0hr1g4QyLUvOgyk4EN5cXfiK0TuanUxGZj47L4lIc1gbnmduS
         WngmXo8XuWxo7oVv2U322Tn1vH0UtsZre+fQB7GlhJf67Y4AjkGTwJcA0UanSiD1KZLB
         FeVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        fh=H08CTwVGF7RohRQrwNaiB9hVkl1l4bLPJjHocKIs9jQ=;
        b=Z70ZNZlRmw+dLcpOTsW8S5mYXSeyQyaWOMc/RsjMLnJYmUBnSqLjHCMEgTgz2/fHJx
         2cebN6dsmLKAoGw0XvafEoRDtRWybmBF/89AX5Wp4HTe+IiNI673kT7xh3Dpdmi5R+RU
         Ft7lCJc/yi5pWePMNgi1JdpKjmYXqFzJByuRhcbRh1bddunp9Cuf9+LER4Blq/lttnwU
         /WxPHNnnveNKiNBDllynROsEHKOzlHMV9YYQatJlmyUFDwXbowve169yZk5wyp3FBapB
         6K4rzxFApOPzDaRJ9HsyvS1nrt/cTkiQ0M/W1jl1farkdWpmaxNzXfAeAXLDZmEnhSo8
         UzVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104543; x=1798709343; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=C9Hx2l4ZBPHqTDfkSLCUYmZNrU3NQwXVQbX5XeHLtpUIAMVs+J/4kpFqyEqLwq5er7
         QOry04uOmzCxdoVDlp4C+A8nAo9Jg7bDcW3+DzkLwOksAzgJzMQY56ONcT7b75SwwYy6
         wFwtEI6V737Ak4QQE6aqCNoBUm7RYpLQviKd6C0+kkANqg4qLfy029egWqLFp6HZetGD
         V1J5R03rIRuK3LqafqtAJGp/okSIGF0kVpsNil3Wgqu+F9w6fKO5+WB1tepofASqea0n
         /px0ZmQOdcovgYjLDsKJdV6+lmDrBO9Pop4+LFWFB+HTwbl0ffPy+ski5pUa0Bz9OVkS
         xtsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104543; x=1798709343;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=E0VcUPCYvS99YwMBHgZOH6cQiP7X/4b6H2stHaMtWNW+YdPoT6WJ9LUer8GH2RoMxg
         wxOmX4U+yjHQZIbyTKrD+U92CxlLFcpiGyuLeZfFReHlk7Oo8YXORuSv3ndpzfpYPnwi
         kcMBhXAaVNXAQIfPC4H48kz5Z1Nm4x1TJXx/vj191PUwUIMLd8KZPl1946a5lqeDBiXt
         vldSwjL1xGkL1i2HelYEvu309KtDy/U37o8YllZszj3yQkUm2zom0LrqTJ7luz36rBvQ
         skn8lrnk6mUx4oGSE7vOMZu082QmqD2bM9UHhVC+mWLPH/d7hLTo/XekuQjr6Iexr5bq
         Dq3w==
X-Forwarded-Encrypted: i=1; AL+hErGlQl92y7kaPqKtDLKWLFkzKbUqasoc+1UbMkcOOFbeltW6jMMAfNXeGAefLHI/bBUHIc09t60+UQ12@vger.kernel.org
X-Gm-Message-State: AB4q+uFsTpADhIP4vVvm1bbeLYBKbf9rnJjVoQM4Z0HDjwBksHyexzvJ
	ryTNX9QkZzAZ726m5b1VXftM2jzoHVm0icxqFl+4AuKrOM74GVkj6EFIy8g9yBHk70Tqqy0h1Tb
	6Wcv/KgTvpNq/BpHBl0X4Il4AR3ejouc=
X-Gm-Gg: AZFdTZd7m9ujItQvtR25kZHq6BkPWscRKX/EMVNdyFlRUIlJtPbCRb0WfK/C86RaObZ
	CZ3fSaMliVfIZXlTuDxFhbVisIGJreiKfM1QJGZsPNbtp7lqTs5lG55jHu3SQLgLn3S6+oRZkrF
	jhQqzpkqA8s7JOyletUolrhDtqpZYgUYzDeEyjLl5eVMyyniQG/i6PzUE6ElVTTMgfjfOPSl6L3
	h3o65FSgJQ6mAlqq+CunvUntQB4VoXTN1Y9U2u3bsUzzMJ73eEOziuzKZMhP7kBXuq0FM1vAnSz
	qmXTyg9gu7omID5Ao5nUuCghFbwJRQpzIJy50hmshwRNM4vd7GJcgamUnq/trQovn3DcXbm8NMl
	0ueqRtIyy6CS9Klfl0wnRN8PjzG7lutyyOtakcBbi7K7JITFyTzUPR4JwcA==
X-Received: by 2002:a05:6214:1313:b0:924:8a27:beb4 with SMTP id
 6a1803df08f44-9249fce3551mr202206246d6.5.1798104543125; Thu, 24 Dec 2026
 01:29:03 -0800 (PST)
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
In-Reply-To: <20261223-bazooka-mantra-61d57d5ce88e@spud>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 14:58:52 +0530
X-Gm-Features: Aa3M54ou7DlafUeafgGzQsrYouYsL7xyd6-R1U0Yx_5ILqjiVD6qgBfJ48SqKKM
Message-ID: <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Conor Dooley <conor@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 11:10:07PM +0000, Conor Dooley wrote:
> On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrote:
> > +#define GPIO_TEST_N 86
>
> Is this an actual pin?

Yes. TEST_N is a real pad on SC2. It is the last pin of the peripherals
pin controller and a one-pin bank of its own (pin 86), with its own mux
field (bits 3:0 of PERIPHS_PIN_MUX_F) and its own GPIO, pull and
drive-strength registers. Patch 2/2 registers it as the TEST_N bank, so
it can be used as a normal GPIO. The A4, A5 and S7 bindings describe
the same pad as a one-pin bank too.

Mayank
