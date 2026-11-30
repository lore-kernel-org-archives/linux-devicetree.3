Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027855;
	b=qnLRQRIAynEtm0pg6TYJimS55UXW/TAjdUKfiyFxV0+/XdvJAXWSX+p5jBdZ9p6NjU9b
	 5U5MJpVOnI0Oc4M7gxMgYqG4cgQqcsvztJaxA/L6sOb5iwV3CfVbbIWt9FBW4cuWuQG5c
	 hIqJkQmjDvj5auuEY5epUaidOPAWTPDso1v0liw0dnIe0pUjJTc7wgnRM8gLZt/r6tEkI
	 fo9fpB5JS++A3lSWqrd7mha9Dkc6C9pTfJouSAliXJJ44hfHBzZ0eccgt7SeYb62Chbic
	 ZRAxGk3LYp7B6NyPqO9w5kw6qo15LRk3pNHlTlFC83SMvb3L5hvlX1yXahSb3fguYyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=oMAmhQxYNZVsjEl5Mo3GHXk+xq7t3Ru4hA+/mpc8GR8=;
	b=HaFRiSFtK4Y5c1FOwsv1H8gtpTIcSATRQqe8LlpYkC7Cc+4wKl0OwZe2iUvG+OJa440Z
	 loBuqR7lhpe1OfzWtm52eBAFA3kk/PidN5Yv2CrCtbJ2HCFbaa0yvwmVRj2ejHS18EvW4
	 ORc1cmNJFkI4fcHRhkSuqOJi2NCBUM5sqT7hdIFWhFsdQ+GwcfSNUDB0bRXX+VfJnX5dz
	 U1PI92AfmWwtiZqLHgsGpfqc7AC0l2/sk8/ObmuqIay3AqgR7t8MJpTb7hIpwlHr/4Gav
	 RRhl7uhfr3o2OZUbkp1GKXYo1wB6vGRa8acf3pweQnc04/Ii+Ch7FFCpr/bmEyJHeMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bP6uESTt;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F8E606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F8E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bP6uESTt
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so43161855e9.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027853; x=1796632653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oMAmhQxYNZVsjEl5Mo3GHXk+xq7t3Ru4hA+/mpc8GR8=;
        b=bP6uESTtl93l0wLzyy9OSi7LKn/6wFQ30YqHKCkPTezsMHz1eMtxwGgjRHhpu0ePqS
         Gv1hirkW2EDJr6xwTseGwZvHZSHGe0GJci6EJnIK1vvEn7Z4ctV7f+JYnG2qDZcipgcb
         xCUu3OmW73kpv2XW4X9Y82MrMqSUs+BCS3rb8EkpaR/n2xrmBibHI0fV7OdFYGsQYoK2
         3NVPIE1y7i2lWd3lzrIm/+6jRJGKZ+PDtXyUHbUvZb9okEbrSHNg3uMChex1tXM9ZCp/
         FW1BSV7wSFvM7XQk1IO9UrLVutDsGUeW6ytgIoI38wbzpxNfDxGeuEKhclQyab+8owM7
         UUUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027853; x=1796632653;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oMAmhQxYNZVsjEl5Mo3GHXk+xq7t3Ru4hA+/mpc8GR8=;
        b=yiJE6yJYKwl+W7DlcpyW0Qc7+rfX4e+pvKs4VItE5wxuOVQfS/CHtrjRYkf7Fclk2c
         xf5gBlIovQVYGpc8fbBAWkM3zQFNKonmOnHOnSXY7vZYP4UXQJeUSR8wJPN18QoG1X2D
         uZFFBSKEFwQBLvwAAwWzgtlRHInwZsLaFzGmP96cLNYfwycX8n3A8VWZgjz1yeFScp6J
         PfFVozOl6854ws/aenRZz+nzQs/P8X7tl3nLLEib1T7RyP4My5fiJ+yx8cATPSZd96e3
         xFzxQy0fDHlbentq8CdQ6YoWVqA0syMtzSRsLqqB88U3ZlRBTuv7ipdKQUMuXaEJW9Ff
         4jUQ==
X-Forwarded-Encrypted: i=1; AL+hErE7Ydma+jK8lKpfN2wFZLB0hgo97DZOcSN1PgG2H/CbKqY8Nt4em8TAf2ls1os9tfj36Ilu8zsLj6hz@vger.kernel.org
X-Gm-Message-State: APuU4Z+pzjNGjY8fET3hTT1WW84FvnyPd/Z3nmU3PCc5APvnnc2Ctmw3
	TH5Fz9InYfBu4uibrD7yB8YjzWg0+GwuFlEL0rnWN0a54I+ah+G2bez7/f27f/W7IpM=
X-Gm-Gg: AZFdTZfLSNXzQ6mebWsNG/QrX7uDsnoVPwXA4Z4m2mt1ZpzO2vlbcsHd+CNOwp+apul
	MevK/HR9DSvVkHTsOKUwFLSoXR6+U/InIhhxBUoOlFrGPaH9t3ZN0iXPQlNdWPD0LJHy2HFJED0
	Ro9ZQXjs2yVDTa864Rv+ekWEfyKL3OyXMwI2+stA4/Nq3ia6mfTDYZAyT6D7lIQj8o0HV0TTS75
	cgJdsrv5TCwgnii5qK2nztk4oideuKzSj3zOBI1SLTFEMZvcdre3tMO4IP09bCyL+tW5vJmKIa+
	FjhkHWfwj9dMFkKyHnYNUApiFUQFOs63AZfafVe3SIhEelUXOOj2rCz+F1Wpj/HNslAjyhsZUWV
	+gnOAKHaIZpJUX+Lal6FcNC9TZpFZOos6vtyIKS8W3JpluhYz6HogYGzghkCmw1gvbv5hP/d8yQ
	szFxGBNhmRtFTgRWrEfMn/c/xahX8UswtCNiMv+a45XLw8rhTKDkpLA5sbwabSby0m2Yq4J5hZA
	geWCiIzGM2YHM+ojfOgZg7SpAJVPWnFDriMQ1GfXiWLiqCfLv2jbXuepdKb3TU7BaHejiPb7Awd
	t8IfyTRKHUr0uELe4C7n30F+m2dRAZJHHZhPfLTg/NMrv0JY+4w=
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr623242315e9.17.1796027852412;
        Mon, 30 Nov 2026 00:37:32 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:32 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261115-fix-amlogic-dt-warnings-v1-0-94cbd67a32ea@aliel.fr>
References: <20261115-fix-amlogic-dt-warnings-v1-0-94cbd67a32ea@aliel.fr>
Subject: Re: [PATCH 0/7] arm64: dts: amlogic: Fix dtc warnings with W=1
Message-Id: <179602785175.1116420.5528391923522070528.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:31 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Sun, 15 Nov 2026 23:29:35 +0100, Ronald Claveau wrote:
> Building the Amlogic device trees with W=1 CHECK_DTBS=y currently
> produces several dtc warnings, all related to the same pattern:
> 
>   Warning (unit_address_vs_reg): /soc/bus@.../pinctrl@XXXX: node has a
>   unit name, but no reg or ranges property
>   Warning (simple_bus_reg): /soc/bus@.../pinctrl@XXXX: missing or
>   empty reg/ranges property
> 
> [...]

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/7] arm64: dts: amlogic: t7: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/f7c15fc6fd1b1c94e5b630370f8b3e455c02d73c
[2/7] arm64: dts: amlogic: a1: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/b58460636df64bce0f3399dc850ef11c08b4a992
[3/7] arm64: dts: amlogic: axg: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/d962a72b3044d280a0480567d5718d9003f04c62
[4/7] arm64: dts: amlogic: g12: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/fc16919c6e026f2c69e6f34e5701ea1b7ef6b3ef
[5/7] arm64: dts: amlogic: gxbb: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/f5accb7e7479d65febe73448cb83268338ec91d6
[6/7] arm64: dts: amlogic: gxl: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/93f91aba164f8aed3ad07e5b0a516844c56f1fe5
[7/7] arm64: dts: amlogic: s4: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/d236b5fecb4d667b656191144a30f349cd38b7ea

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil

