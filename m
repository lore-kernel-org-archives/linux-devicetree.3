Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798427587;
	b=cQfayJn9hwPpR0x7/wMtaEN4Q13U+OHH3URy7jfNNxZW+TXndgxxo03zONh9hh7eIr1a
	 NAkjOMjOhTkPr2tCitji7Y4nN9UTggxbf+5BhyzUVu5/euZR3Aq4PzYarUHojg2MtAtlp
	 k0dawuNk3qzJyzpYBVp0hiZnlFRJ0l78ydnvZt7YMCOVvwW8ol97wxCyNRZcKM9x/52jZ
	 Xrp4WoLOUuJHikWkdzpt7N4L7MNzJ5ZImQI1CGEfX7ljHujA+TLWYrJSmX+YHOm0TWY0R
	 4z4Aw48ndROLPrwMIVL0IyPUJPrdskA/36pNOHNcuDwe6/SPJF2+emDRUQGSZiwfaug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=oEbJQqUst518evJY5BNZbATKixML6AypnDK9ZsDxYXA=;
	b=yqZJGDD0GzIDuoujfokK5zTMnmaSMCOtS59qMHc7qYSgFg1EQ2n/0qfQqa+dpGqB6lTh
	 8FMRYBbH2XzrebePEd4uLvd9s1lCwKxnifnNPFgszWswBPpQ/U2jqkiEL5mZ74uim37at
	 zCzvUOeQLdBYXfZB5QmWXP0ZrUC6HlDtmGX3uPqAS2KLfozZlc/CLwUsxPsAUQgs5yoUb
	 6Wbvc3hlFBwDVXBE2JCZv436gROUuEzNXkEFX7fx4AE+ToQipmXMY/hGPcuV74gOBBn5X
	 dwDs2al/2oeueqV5U4ubbTKqOgLP3bVoHPp5sGMqjG0EcZzGi3zdt+oXRhFt8DUQ47Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGRPEu3T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84E9606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 03:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D84E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGRPEu3T
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5ae7750edso3802959e87.2
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 19:13:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798427585; cv=none;
        d=google.com; s=arc-20260327;
        b=T673nNc6YnqWo1MPR+oKR/K/rpGnvngAbG0jyuxSotski38tdOQdEJLa+1CKD+ILmu
         suo6+oXUcL/s5j4sNPwJxPiEO0h94KJj3IdoyAY99+9oAwtxssu/MCry89dpNTbfjKGR
         t3dEbShAkJuXOMC1wvDLh5+KsPM5Hxbvb1b+Pckb26FpRS7y2wIsZAyo/OR5dZsgfdyk
         d1aaQo81NyYhTeKfRNMGMkFZN9/x7AmF4LDQXaQ2iJ2CF0aaW2fOznE1dUY9V1GduFnh
         7GJkvRxVuOQthplRBI26gjD3Wn9x8wu2lNJyAXuie4hfUtpG9Y3BRfC1Y52Pfs02vLeO
         74qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oEbJQqUst518evJY5BNZbATKixML6AypnDK9ZsDxYXA=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=DZepfMbCq5a1njJVGzgHKwQvvG0hkpwCdJPSVLMYM/UQJRGnNzZsjisaiE0qIF7KSu
         dSwcUhXzAxFSdRsk2r7ViBOQOLIhjxJPJP9wVh8IeignjCGL9A329winZNr9yQSBQx/P
         Uz+ZLM7Yvyq0TTiv0yBPlJd1C4WVJ9OVI8tekpU97ma7zW0HP6DKs62s+6OfBOGNKDrV
         EL6fWfH3fnGTfT876C6KYnLOmUpquVCGFn6x3miYmYmD+X7KNMzrGwhOsd4lieKHfB8/
         6Qj5qf+W0Gt39rzUwim7vTLCFhJEmnfGU0NqriadNuQj74hcXWBvwh/q5Q8qkHS8riU3
         OhpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798427585; x=1799032385; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oEbJQqUst518evJY5BNZbATKixML6AypnDK9ZsDxYXA=;
        b=JGRPEu3T3yY9v4nMdw2TJ9EKUoG5akX2AbmZOUCLuoBVTKDpL87ZkAemhhijf5+2ml
         UEkyvK6b5mGVr908/w1bDptsH7EKl++jP5WF1n9zCWYg2SQLlosS9IAK6Zuvuu/19rFH
         zp/RHbnc6OsLr9Wt2RBLI8N7ABoa1YZ2L0Wryo/5M9muHnjWHFaK8z5M83HsJn0DSGfl
         VPIAxsoHQ9Aan3V4vKitlMBn7SnMc6sszjF3v2abMYH+BlpJT/EjVPb/rQjuY4+6AcFI
         oVR3nuyCJG756gsZpKyqa7H5eezKyerQFiPgNs9TZ6lHWMAL0wTxMBRm1BplZM8upcIj
         x7PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427585; x=1799032385;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oEbJQqUst518evJY5BNZbATKixML6AypnDK9ZsDxYXA=;
        b=tA75+uqvwDBw7IFAK+KlvC6hGbPUrUMdPRdTvC55wxWBZ6KXQpcsFDcUi36aYmTchi
         kHeR1eZxlZ/or2yF2fbwCQKaXcnvHv1woyftryy9lfDMR8WxuzNu9i8WhE83acBNBK52
         vmcD2oqjE/nlmF7D5Nh+B75mysh9Z+d8zWd3kDGmq9gxQ9KeWPKpmqGkQ3GoCxHtO4vm
         veD+iLmHtiMCteoOYakUHpJbrfM8C1sS9ef8buUBp7GFwlJUzFbAu+T5lr04rfnNxyhq
         7mom+HJ8Es2ZoTKXVDsetMCEc0CopwfgvDtaP5dNtNu2WbQ3VmjHcFtuVdrC2PpIdkdt
         BJyA==
X-Gm-Message-State: AB4q+uEi/N9bX7awpaqvYyBfe/2KKfpI6oD1RY1RR/D4x7rrxwbjowNH
	HTtu2/2E+gb5WRY2PEEuB/byFfHX5/zrDXZshc1EXoCYQIZbbQS3qbXmsONevegsVHRKUQopl5g
	wkD3rCwcRxoEvzGivQkKYp1Lc9JBLm/x0yjv+LdG6JA==
X-Gm-Gg: AZFdTZf0tPnMohU2tIYPbAXB0VWNmZ8gdjLnwyhLdqqlQjncOzMoL9/l9BcILMdgR1O
	XX0+1FW6HiEPV4yXZignXsyuTAAniBctEu9ab8Yzvkd9M6H1E0RA6vnwinouKXYH39DVmvtTJUr
	odYkJMaCb/2zCCuleMQtnqgv3lUr09PESX0SIJ6AFqMmi9LTFF+IQ3F221DC85U8pkMRTgyXoV2
	drmImw7hCAuE2lm30u8UxRnh594oyqp65IgjlPx7/pzSt4HCjL9TqbQLP7kaMEDKFFQshdR7XgT
	0faqqsnk5SO9gynChWNvz+PYNt/Zd7qxjgXReLvATUKTxaW4qwo92qPJuQWT+zNdJRETlJHv8vY
	xvpSFiSf60KM6qLqdc7cgiFs7+awZzD6GtzScU8hASX4HMBwBbYhLMYrd22M7jP5QMCxt1CYyuz
	cbn+8=
X-Received: by 2002:ac2:4e0f:0:b0:5c3:97ad:e9c7 with SMTP id
 2adb3069b0e04-5c5a3d009camr4069287e87.37.1798427584726; Sun, 27 Dec 2026
 19:13:04 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
 <20261225122054.64442-1-zichun.zhang.dev@gmail.com> <sashiko-outbox-288224@kernel.org>
In-Reply-To: <sashiko-outbox-288224@kernel.org>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Mon, 28 Dec 2026 11:12:53 +0800
X-Gm-Features: Aa3M54rbXKVKbsUqyo884EfUAUztpWJ0eFrCu1QY3w5fjTCdxsVb8PIQQPq2Ae0
Message-ID: <CAHp7He7COKbh=jye_DSF2ENyMGLV_HXLzmZU+KuqqqQpaNHtbg@mail.gmail.com>
Subject: Re: [PATCH 2/2] iio: imu: Add initial support for Bosch BMI423
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

> Should bmi423_get_data() sign-extend the 24-bit sample before checking
> for BMI423_INVALID_SAMPLE?

According to sections 5.6.1 and 5.6.2 of the BMI423 datasheet,
both accelerometer and gyroscope samples are provided as
sign-extended 32-bit two's complement values. The datasheet
explicitly specifies 0xff800000 as the value returned when
no valid sample is available.

Therefore, the current check should be sufficient.

> Does bmi423_core_probe() need to enable the vdd and vddio regulators
> before calling bmi423_init()?

Agreed. I originally had a separate Devicetree binding for the
BMI423. After reading the mailing list discussion about the BMM350
binding, I decided to extend the existing BMI323 binding shortly
before submitting v1. However, I left the driver unchanged at the
time.

I will enable both regulators before calling bmi423_init() in v2

Thanks,
Zhang
