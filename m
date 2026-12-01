Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129549;
	b=N4Cl97UiZKoOMRPgjU56xrlltkSo3BS6IIBGNkKutSxe3iczkMY78gI/kPnfHOplmoX3
	 YwMPgE++SOjuEcu+B4nzSnVaSAtE/yndWomgNWak/Q0SjfgrXAADjzJEybZDt7kGHpkK0
	 hrd0ZscoEqdw7zCHV0x6BE4mOLtVqSz5amR33fdFBXmyByUe6gPqsExuBSBOxGdlVMeYT
	 omS0+sP2xOaC2aE3GwYKdpenme85jbI2JGjqZ2Wq57pA+5JIJVNqXp2ReCBLdCEhcOKbb
	 u3h/+86N7aitDo8V1D2ZB4/uDX9kL3Ps4qBjk2NtZNO1cGUtGb+4d4XxemQXEUT8G4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
	b=g6Ljs17bJWR3tJeIcqfO/uVip2/3cH9tBcr1FWZCh7wvm2Q/VyJo9/XjZu7BuKCnc3Wu
	 7W8p2Z6/CRvgwZM7K84xl3Y9lVO7yWYBJ+lKGV/PZvX4pp6BYlThFWofpgBIXlmm4hKhn
	 agJfz7KJ5vOYvd6T/+RYva/lKcjk3JKAstgwYIVWQE2hC/YNj4Qui4KyN7GmTEt8mT4R5
	 nshw/pSeiFbqd0T+cBlLNDVQDFLgpgysswpYUoLUKRtHkoyeTjwoModUaBYX/0ztZbaRr
	 qQA8EdLYJkxOpp49l9QyrJzWd8/iOxNSKTAA4VQCdNxSO3sLFtaVpNAlzkdv3cMv9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=i8ggl1tB;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43071606A681
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43071606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=i8ggl1tB
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c51373ae637so881492166b.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796129547; x=1796734347; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
        b=i8ggl1tBEp7xiH4CSbKFa7BaQiEh0JbjV019gSPzBqNnzlyT8BHU1e3+p6qyUlUyec
         tEV8lDywJcltqcg9yXGhh5YXLULVNq06mDQcjMGCCjy7Ge9zRLhktwrYqQfKwaOZs4mt
         5qBxwAGe2iuu0Zaq4GQHPE9KagJNPQQGaTXoQN7VbXi9PSNONYOq+PjgAMgMJC8ohIDD
         EjEADbaAnLrTtvBsAZiivnMShdhrOGqN1USd+Lluef9BJ01LTHfmPo77zozR46p0eILm
         90iJ0PfAloEnJyzTjnjzz0zlKJMxZSZbR8xRla5pHtu1Yrpo8W1o0mRHuGSfuU0/P2Je
         TXiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129547; x=1796734347;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
        b=mNSk476mI4pyBRcLlVdppqFhrYCwGB4wrcTKUtPAPrSb5NbimA56+B8X7FY+r9COeX
         UEbEh/+4LVeLABo2DriE9MwfGeyzlaVE4G/IlArUbpLs9QwPgMtCNy9PJclmjEY4OifJ
         O3L/3nBMWsOALoF/wZ8mKwsEqi6YlH7f1+7XYicb5zsYxa3JNl9VEGkX7pwZ3duVwl3k
         KuVHrD9bT20OSTHmMGMviibQY+l03jCNJxLkl3yAyuqULaYNw6xtwKT1o55pBlXIhgsb
         /H7mhcXx+D/N+OHw71+rd19J9V4o7kf1XX3D/tfUuXgATECgd0CSYv9BJAiyrgeYOjIi
         qbfw==
X-Forwarded-Encrypted: i=1; AL+hErHWS9sagxN2h9kFtY2JoL1HD1XyWUsp7yWux7MfJgjlgdFR41zWsYeopcTpb4CTI2xw9UC+eArFrBsa@vger.kernel.org
X-Gm-Message-State: APuU4Z/xqNja5RqVlNOoGmHUXVHBQMu5MIL+gHXl8NMibiINiEZeMJ7h
	dZ8XnnZOLB8v+dlD5rIbzB85J6iKCfs/XoTxmeIEZ4nsEz/GtqKLFcJBWxMCCqmwhgE=
X-Gm-Gg: AZFdTZd/OLtgbKYbptJeZHaYrXAX2S29+fAE5u4lXAHd/60WxSYDVWZuqigKn5kK3it
	EZvZClc3aYA9brOqcJ76b1/m8DIqBRXddhzMl81yR5thGi+e3WzDIvf8QW79bKPj4HWTpvCChRK
	sabq0qO9QcQD8be2bwe9jxVjtTUyHvtGz33dLzHm3ocu3SfAqGMRGAR+KcOHRVHeJgzeGi9ib82
	eMZSUJCTZ/PpkHAxz37iGYF46KrZnkBC0FB+d3BwTJKh2aGZSa7fDOUWuudgGrGu81epvKqDzrZ
	NgZuQbjdR0i5FLpEeNI3Wc0VlEJsHzbIrI/2x3YDDjGOHNHO3aAmmUHJ3mqpuFKK/XJqPc9h//Y
	bgeRcNgcSzHrlg9nYyUbFaHsWZGxd9OP10ypCZSXBKvauM0isKe/w25fEej6zvJECONeyyMuJFG
	Ao5AwiWVuSGfqVdc+7QaMif0UdKK/AX7E74ZQyJ91XZ6CHoGntjVrXSCLqnxGxqGMOdu8sXZkiG
	U4z5Qyw4SpmsbNq3Nv/MxNRUFQBjNoQC0U53E2HLHRN4XTxX8uKa7UGuYHKCkJn+2LPLlVYjd68
	+1CvhvwrA/IFCTbDj0zogr1xt25maYKbr7qcghfFaosG8XThzaGF/bLR0Iyrni7eVGOhZXdtRnk
	=
X-Received: by 2002:a17:907:bb48:b0:c2d:c98f:4824 with SMTP id a640c23a62f3a-c513a9af930mr2726444066b.30.1796129546688;
        Tue, 01 Dec 2026 04:52:26 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm335580566b.52.2026.12.01.04.52.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:26 -0800 (PST)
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
Date: Tue, 01 Dec 2026 13:52:24 +0100
Message-Id: <DN9ES9WQ5M0A.14IHQ8U8RREL9@fairphone.com>
Cc: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <quic_fenglinw@quicinc.com>, <linux-arm-msm@vger.kernel.org>,
 <linux-leds@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/3] dt-bindings: leds: qcom,spmi-flash-led: document
 battery supply properties
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, <lee@kernel.org>,
 <pavel@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201120403.2467722-1-xiaqinghuan@mail.ustc.edu.cn>
In-Reply-To: <20261201120403.2467722-1-xiaqinghuan@mail.ustc.edu.cn>

On Tue Dec 1, 2026 at 1:04 PM CET, Qianhui Xu wrote:
> The driver (drivers/leds/flash/leds-qcom-flash.c) already consumes three
> DT properties that the binding does not declare:
>
>   - "power-supplies" (qcom_flash_get_battery(): fwnode reference used to
>     locate the battery power supply that backs flash operation),
>   - "qcom,battery-current-limit-microamp" (read at
>     leds-qcom-flash.c:248, clamped by FLASH_BATTERY_CURRENT_MAX_UA),
>   - "qcom,battery-voltage-min-microvolt" (read at
>     leds-qcom-flash.c:256).

All of these three claims are completely bogus. Either your LLM is very
badly hallucinating or you run this on a completely different source
tree.

Regards
Luca

> DT nodes that wire these properties therefore fail dtbs_check with
> "do not match any of the regexes".  Document them, require the two
> qcom,battery-* limits whenever "power-supplies" is present, and forbid
> the limits on their own.  No DT or driver change.
>
> Found while auditing a board that enables qcom,pm8550-flash-led with a
> battery-backed flash.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
>
> diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.y=
aml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> index 3bfa24ff5..e65630d8d 100644
> --- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> +++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> @@ -36,6 +36,35 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  power-supplies:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Provider of the battery supplying the flash controller. If the pro=
vider
> +      exposes multiple power supplies, exactly one must be of battery ty=
pe.
> +      The battery must supply open-circuit voltage, current and internal=
 resistance.
> +
> +  qcom,battery-current-limit-microamp:
> +    description: Maximum battery discharge current allowed during a flas=
h.
> +    minimum: 1
> +    maximum: 4500000
> +
> +  qcom,battery-voltage-min-microvolt:
> +    description: Minimum loaded battery voltage, including the required =
droop margin.
> +    minimum: 1
> +
> +allOf:
> +  - if:
> +      required:
> +        - power-supplies
> +    then:
> +      required:
> +        - qcom,battery-current-limit-microamp
> +        - qcom,battery-voltage-min-microvolt
> +
> +dependentRequired:
> +  qcom,battery-current-limit-microamp: [power-supplies]
> +  qcom,battery-voltage-min-microvolt: [power-supplies]
> +
>  patternProperties:
>    "^led-[0-3]$":
>      type: object


