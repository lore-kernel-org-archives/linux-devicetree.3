Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008682;
	b=ya1CtR4MVk4eXuSdfa8SWNzO0uBhKZ4ATHZAwmvZcFkqkrXpmElZaVZLn3WSw4NIt7MA
	 pialaKFV9M9AvuW7Yk2hfIOZBc+Ak3QbSEJNR4Dvt6gg2m2JwC7oHazOH3S2X3VvwHROI
	 oBiGn8MO+fph+BoJbm0G4s1PL5RmtnZExxHe84ZI0+ZTuUB3G9P3M25FwEPqsfV+h0qdl
	 PO8XMxGsrTK75kM0W89bUiNtIpgfuIMxs4nrjr9f/u9sRMqsSOsa4ivz76skbkA6yucP8
	 taV3nEcUyoHgALj0qfRLekCSxuUsCULG46vO3qf8da0VBkhR0qwCLsJ3sTeEXcCagHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UVZjlXGkTxAd1Wg0FV9430LaqoNxpSe0jB8c29Rj8eI=;
	b=46ApH/Ci9CmLIQpxZEdIwhSNTlkOhEh1WuW+JXFHLD5UthLzaCY2G4j+qsViX9AQE7Fu
	 YNZ/o6Cu/h/ITX6dpCpaWp/GQN+A8SW7JBfEBZrgj2+7kPGb294PfonUXbWyOytgzPGoS
	 fRKscBewoPbNVsioijoq+8QgR0d8X+XTaZ4WV+nRoeOQ1OB4yWephLKcX/LGYRv9tNyaX
	 d4nvWhKJVOkNeJHXYXkbREXrx0dcw9g8wkjzJv8lDS7UiITtlbNiIWtBrlzGiI71OrLME
	 b2Ur1/pij2WqyfgykcoKZLF0658lk10Qwe3015MJR8yqyFDUM561plDof2osJEcKwcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uo2oL949;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0996F606A68A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0996F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uo2oL949
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02f04a426so10214505ad.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797008681; x=1797613481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVZjlXGkTxAd1Wg0FV9430LaqoNxpSe0jB8c29Rj8eI=;
        b=uo2oL949Cnc6ipRuqalvv40qeF4iL/oHV/rzg/84pMQDHJQA7o6aXCEvFgPWYLot7a
         +7t7MuEcE41tUeq9Bmus4BzU06SYY6mkOK/9d5HC73FjX2UaGp44qFwMKmF+9QaF0V66
         /JB5B/5oROENapnCJZV3J/Z66lY9wFJuTL09t9ROSSqHa4ckQY9XHdRfy6XWYKc9eYFe
         K3OfwGak27HPsqRXNX1EGydcOXCW7lYQHG3mlVBnGCgTxFquVwl6pUYM75eI/f65ORzE
         XwVD7I76cX9QztISXfDfqUnWftEmeI6aS0Cz6nWo9o/Ubn1Mxe53iNV+KZtBZNKfYKCg
         RRDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008681; x=1797613481;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVZjlXGkTxAd1Wg0FV9430LaqoNxpSe0jB8c29Rj8eI=;
        b=La9ar7CAB45m5CJNfQALAilvnjrAIAtqq17ogWV7gJzjm/i6HB5rMuOsMTPulRhJFs
         5EcrcXaOerLGpark96wuMrA/5LbiVQwf8zGfkt9B4i7IypMfg4M7/LlSKG30wjaRlq6a
         Eu01ebpJnzjfqwvupFiptO4v1OOaZkxFp4Aiyu3ieT2vgSwd/e9EGoP1k0Iu+8jJeRGe
         t+rCPvoCqhIEAhB3sfD6itj+xXmSskD5//N3b9yr/U6pIfpO6FxdX6yiDKzE3unYmHIT
         PnsWdceM9X15E6DZI+8D2rfD2VMHrI612r7rieF0gmbtI9KDMPx6P5C4a6kkLcFhx4nD
         nN6Q==
X-Gm-Message-State: AB4q+uELvIltTxodKaoWRZ3ZloptseSUzLYkQ+D5iU5b+h9GanV8yS0J
	7G4ERML3K/x91VnWNqx2CcitcMDkOKOIHs+wWY36avPE1ICXwGmKaSVQ6uNAkvgWoQU=
X-Gm-Gg: AZFdTZeqBnbhO9+evA2k34Ev8UC5nUb5IrhmKSEkYmZkeSF7pdbMmndaBXyoMMWb9Ys
	cHExoLk7MEtJo+zwk06PHZQnqmt9hHlGByqoNJr/LD5aE0gkcgOzM8f9r/fZk6En2IF50uw+dHw
	qp5R9A4Xp5bqOqsd61RudjerGYXqKJXXOY3NTJTUw03BMDVV2wP1p646k5dTYQ0qGhwFtrHhEUQ
	wrnojwfwLomh22/yTP1P6oR96D3crffH7lzd31XC7J7B55hfhwnUf85BG6SKah0gNWAXqMMeMqc
	U+x1U9lIQ2Hl664n/CDaPQbq0GTHVSA/pw51vqxiAZNImwHXDjFY9z1aEzAknDIKqUbMiw/8B/B
	OrW9YZFgugMlqfP2B3oen3LqB31f1f0iHQNEZdPT/0NSgFF7r8KqvwcuCWhSke41n7ufbbAmU6u
	abs7uV6kfpBe+t0MRtvSBRLkSxW6MeOVNXaVkwVmo5qr2+2Lxq3bQfgSvlphLL4qTGH9lvs2PBw
	2k38s0TfaDFuRhCMlYkpyIEUs5CvH9NDUtkIhjeLFGwhbbdLTsvn2BCVe264apQAIVMGeO0nXGR
	1faVnNbg5oShU/dtzvhC4X0pwPtfIkqWkrjvvKytinWqP9gkwY1DWA==
X-Received: by 2002:a17:903:88d:b0:2ef:f37c:722 with SMTP id d9443c01a7336-2f47b8f10e5mr21491105ad.17.1797008681329;
        Fri, 11 Dec 2026 09:04:41 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d597csm22270455ad.4.2026.12.11.09.04.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:04:40 -0800 (PST)
Message-ID: <1c537f0f-4d0d-49cb-b01b-bcb7941ad9d6@riscstar.com>
Date: Fri, 11 Dec 2026 11:04:39 -0600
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
Subject: Re: [PATCH v3 1/2] dt-bindings: interrupt-controller: introduce
 toshiba,tc9564-msigen.yaml
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261211165256.3050979-1-elder@riscstar.com>
 <20261211165256.3050979-2-elder@riscstar.com>
 <sashiko-outbox-264034@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-264034@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:59 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: malformed maintainer email in
>    toshiba,tc9564-msigen.yaml
> --
> 
> commit 7dc676b83008b708c0cd976ea9428eb94a45bdf5
> Author: Alex Elder <elder@kernel.org>
> 
> dt-bindings: interrupt-controller: introduce toshiba,tc9564-msigen.yaml
> 
> This commit adds the devicetree binding schema and MAINTAINERS entry for the
> Toshiba TC9564 MSIGEN interrupt controller.
> 
>> diff --git a/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
>> new file mode 100644
>> index 0000000000000..fa427a5b46709
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
>> @@ -0,0 +1,71 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/interrupt-controller/toshiba,tc9564-msigen.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Toshiba TC9564 MSIGEN Interrupt Controller
>> +
>> +maintainers:
>> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +  - Daniel Thompson < <danielt@kernel.org>
> 
> [Severity: Low]
> There is a stray "< " before Daniel Thompson's email address here, which
> can break email parsers and binding metadata tooling.
That's weird.  "make dt_binding_check" did not report this
(though I suppose it's just text).  The problem was present
in version 2 of the series as well but not identified by
Sashiko.

If this series is acceptable, perhaps the maintainer can
fix this before commit (or I can do so with a follow-on
patch), but if I send a v4 I will definitely fix this.

					-Alex
