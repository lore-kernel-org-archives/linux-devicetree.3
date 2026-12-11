Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990122;
	b=esCLsED8LuRrajAvB2uSQ3aNhjxnYPBvpd9KvwngdboE5zx5deFTfXUwa9eFc7dMQEVl
	 UKIM0GaIjQMXKCMZ931obcKiHOK4jr1XNyOaBUgFM/TpFHHC9InBnwapQmj4Fu54mixyz
	 ju62Cfiu/z419EGkocszkcsmlNAMukIhY3q509RicuG2Ocqf3HycWl/Lk8fOrT2w56PZB
	 5EopW65kqObbsGNtbOjW5YoM7NlBjXURARgeAdeb2OYWaMqKtJ1lsTKkJUxN7vBGaPgsS
	 DHxk0L2R4hpbx/UIM9TO8JB0kpF9l/KZ/2+EazSvXmIYHOLqrBBZdZz8urm9GPPcJtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
	b=snI1PTC9zlsFvM3VSGEPuJ9yKL6a6+ULqaMhoZGStFlbJo4eIcwrldeZBOhERP5Pv3MS
	 EjpYSJKQIHuLrTK/E63aWu9/iGq8DzIE2l6PN8TCdXMYjd3W1iC+7GfcTggsMcjK6TvFS
	 Yq+JLJ+siZsxnde2gEDxL51XL9t6xzp6nn/X5UQI+KAWHyZg6Lbd6otMPNS6GHNY1q5YC
	 bPcI9LIGywwSyLU3fhFkswvZaDyg+WQUJ4/XQqW3/t+Me0QY9qem9BhKydrcevBExn/mY
	 gnlEROyK1deFpXNGUZ31coA5Gf3yhMffusemCssq3At8HIK7luXSpmmbxfMUWoSEHwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qra63E0I;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC2B606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC2B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qra63E0I
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so5698455e9.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 03:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796990121; x=1797594921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
        b=Qra63E0IoVR+zvVFXPvHqgcSj/FJEpogmJ/SgBxL+d21ZkKnu6p8Ve8ZXZXgyTN9kK
         rs8PBq+ySXT6JH0BbpfXt7oSJyOqqnQ0q5SNMScofGa1eMJj33zH4WO7aF9Jp01+QymD
         1Gjx6sCuf9bhdUqbZ++D4DQIqYWzgU0oDWgK6xVE+xgND1LNUl5bIP3N8cpVa6mkMTeX
         B6AJQC+yFgm2Dh2eUjLDGT82SjR4nN7w4Jf/NQD+VsoZuL0oBIjJ6iQxvcnKlnwr/ooi
         k57VC5yzv/u+hAWlRr6LQR48KKZL7LEjqNsMLhSwwgJ12iK8yYNh/kSYfDGAUi4zCa0s
         I8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990121; x=1797594921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
        b=SJfheC/s1CJj9/JiRS+7jD0+a75n0cKFrgUOznxHo86GwHMFEq9IH5GPM1BdNtGol6
         CiwsZDS+MKs4Uhtjk+WbsrN+avlikItIelpWSJx1FMU/voMfihCoiBh/FDuGjx+ySHE6
         7c6wa6w8qyvZEK+m2eNdh2XtMODFemaVLktUCLYBVYgfyc96LMXOetL/dQbya/0VBdMP
         8lfVdCB1sWKY9XFUGANNWe4oFKHFQTxbjVhSwQH6IDKeyP5P6WWcVpivpcb4o3Zm7hf+
         zvETH3LMRnYJEQNdFA0uOXvfwbcBhfmJxTK/WwTs6wiBMj2C6KMsl6OicSA6a4NJMj+q
         wWWw==
X-Forwarded-Encrypted: i=1; AL+hErEaEdD5dm4rxMjuIoiAO+jzqnvF/6PFacb6xfVpWXMcy9XLFczQPTzOYRWYFLWqfCBCXn1kkcxW9XHk@vger.kernel.org
X-Gm-Message-State: APuU4Z+QLQaiYfbhvtc01IXmzYWfO+Lbz3p0t1nnv+FAI3Pt8pPczXjV
	HsJVIdcz4FFpfW/QMUVmptq42RqpZ1ysqGIVIWCv4VVmId2OBKxCRTE/F8WtBX8C1Kk=
X-Gm-Gg: AZFdTZe8l6xDw5QQr4DRb9sQicpf0owqwpkMT/6LzdnimZa1XPLL9kyy3QLWb1rCIa7
	V0qe5R/GWc+NAJHCCsnjAK3BxuHwjmUd6OXG6t2VPQnkpwP0sux7BFLzJruDvITxlU3JKt8nK3X
	vBak39uL878UUdbEuGbu4dwEDs1tLAqoZHvVMxRy3TzbXKmQt7LSE5VE4cmAVy2MbFRVtS6NjJ9
	8i3y+7sLFd/BP1SIxPnKF8SLGd/4Ck+CF+cOayKFGEy9vIWlOQAZgGf/wDT+zmRlMNieXGGrDOY
	l+IV+q7Buc/1O/9FCd+3eM+hkQBZKU6eVpE4p1xwnIx0cv3UJlpRQ/q5ipv+TSqljH9XMquUo2s
	tlmDbMp+/d5B4aY/HbXHdUeR+SGHkxMM8K1MfKphzhk97UcRJvcmCzWGxF/XlSmlvK41OiWFy3e
	sj2arZWprIOT74dR5sclcTsvgs/P4hvzMKEG0sUQ0J1fJaHQ8EZd8cKUhAYZ1TKcvvu2SGbrZhj
	z6osZ/e07j4Bdr/Itfxztt6wtLljuDRMRqJ7qsInxIcbLhxmJwYN5QYFof2eDwhF6HEcUzOaYPV
	QI17nNPLYyn4P/RIcHGBfrlXT9eaM9Igga51YBbwNL05TgyiGu0Oh0eCgkLg
X-Received: by 2002:a05:600c:6215:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bc27b6b4a6mr48968155e9.12.1796990120817;
        Fri, 11 Dec 2026 03:55:20 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm44366225e9.0.2026.12.11.03.55.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:55:20 -0800 (PST)
Message-ID: <c1f4e96d-8fdb-4458-b692-4f035fe2f88b@linaro.org>
Date: Fri, 11 Dec 2026 13:55:19 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox
 Array
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>, Conor Dooley
 <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-samsung-soc@vger.kernel.org
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 4:56 AM, Douglas Anderson wrote:
> +            mailbox@0 {
> +                reg = <0x0000 0x1000>;
> +                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,tx-queue-payload-words = <4>;
> +            };

Another optional nit, R-b tag stays:
dts-coding-style.rst only asks for blank lines before status and
child nodes; the ones between properties in the example could go.

