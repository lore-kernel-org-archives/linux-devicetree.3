Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548055;
	b=SVBOO1do0xg7/asMFWfB6C8PKE7Vt1C2pKiLc4TppwkYQi/Dkvh039Ysqz5yY4XrKDvP
	 6dCEhg11IWToGADUO/R/82DTi8cDHl8PIfOzjPYWYH+1CJP+VuJkFq08uUvUY6fhlAwnb
	 CL0RWu7PNXsaYr6I46dCOxquvYLDNEQBo5GwAv6Q4kp5Jj7J3FWdAaaAMbTCIxfrdh2HF
	 WehfYlwGhlPbKxhTmHdQ64bHD0XFYEsDN+d9y6VKLaLPeRSR+avsY0BvxWXrrHlcDfwiB
	 oqOcndSnIgPxQVOXUn7h+hSFYXO/zHJ0P2zhLqENNyuKRRwG+LzQ3ZWbkRVkF/7AeeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
	b=kiGjVcecS49akDjfl4pAQZo5InHOcNXKtVkrcuHUYLt8wijxSUu6kZZEHlQoEEiwq2IS
	 x8hVsWEi62HMEpt35kVqC0BdNIejkahUBnOIRaoQGwssSBD2CBXh69VoKtMN/Xbt+OZrV
	 +eO7xS4WnPoAR+u3Vnpw/Z0UZ/ZfdtmumwZkcnHaLwPldDuLVeSh0Y/SsVSHdIRm9Q0Gy
	 Rbymk5otIgzfwNpuLjEpRJ1QtWNDUxERypOqlh0C9vPgSCSjKpl36H0VoSrrhuPwj0EJ5
	 8TzH/pLAxMLHd2HlQj90cOsetQxV9PXdH7s6bAYZFP8ZOLPg1wvGzgz6ud6X0OTqpxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB7A606A31D
	for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso1832972a12.3
        for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548053; cv=none;
        d=google.com; s=arc-20260327;
        b=eWcwEnb6HxWXMNzYppj5kMOdlHLrUx2eqcI3EHAkmrgVoYx5kEbbIqy2fn3ipOQwyb
         P7Pb/xvGnmylcfAiD8HKuzCuaL5yIQ4HY+iolmE3YtdDJ3+vV20TDwKcI/6MRsN10xFQ
         KZdA5Ko0HMbTxgKzTA+siGIBag+5VNmvmwpOcmV3zyVkJrBnqBLqULKB6VggYm4YGMBq
         JJ6xCVOK7FUfyfGVgjczIOyjyOV4NIOgRuqTnwxWA1HFuNybc9GA1iRFf1yYkx+L6HVw
         /7oqr2XHnv2/SrVHMZb7EXjt1osjuU3y1NpdmfFrvG/UsB6HKZZeNieIU22hl2K9CiuN
         n4gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        fh=0wSdl2tQ/CRDjnrZ6NEGagZleSDyn6KtXNZIAOTtM1s=;
        b=oqkIuJ7FFoJIMJtcqj9GDea6TzxX6hpedetQwfA6fnjBaXDlon6YcAvFGBVlW98YK7
         xUFDY64N8/ZopgLr4XGD1kf7yqZUqC6dLSZ40jyuLzkNB38i7BAk/f8r1qDpV+Cqe4Ar
         pdocLZ6NF8kVbtN+wYCHuz3ZYCSUDMUfZIBRCJR6luqCQTCDW8cPWEPSbpup5vt4dCkY
         qD/maZ8Ah7/lbla6WR0n1qnVXQubSqT5lpPJgme7VE5//hfaGJenawjyccVBx9t50aXe
         q6oSYwNtAX+n79n/hBu4MpMH9FWxlcdBNCeKrllnm2xTH7h+FZo8yRUEpNrARm4f4J4J
         1aHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548053; x=1798152853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=kzALZpwwX2igAdhmegk95uU/kbEZK4jB+c+aHgu6eBW/EgD5CHFZ82oZQK1yEeSiBw
         /k+WLySBsVXw+EUCWzm1wUWMqehXlGEQKL2OwbgzkQf5UF65EKldg561mWi41ozitFJj
         WW76zoAbUjR44NECFYB03nK2y96bwsn/L/nQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548053; x=1798152853;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=Y2U2O6bIG1z8r1PFfkCZD0Uxa7Xe1C3gndYuxG/+P95n6chaFJxcnpmdUKTXmwQJ/b
         XIsETOjKb3JpfX895Sjr9BH2uBQnpjI0ueVjPL/CLH4tXFXjSW0tAGVFXaZ9ksMRcVO8
         LJ+t0vOVU1gLRjgD7znxPg2jAmCQrZfnTC9bdeKYuV54ZEnSgg5A4kWVJOQ4OdFbm+wE
         AxZicNpUHavXVMO0Vizv/MJQ9U50bKaxP/XyoSP5GIbruixQA0EBFHQ+tbUr8uyL7ysL
         Gh1G0Q9VLJ2bS65EIRH77O/KTIwV+rpbQMMoxsw+6eftIaP9miKcaooR1U70C81DBC1K
         EjGQ==
X-Forwarded-Encrypted: i=1; AL+hErHi0ADlHedMLAizU+4B36A3HehB1HTDbRARXS09b8EoQqg934zpc0sWX3pM5r4hO0qXLBUnAfOl7IyH@vger.kernel.org
X-Gm-Message-State: AB4q+uH/tY6iRoKHG2VS1+GdpiZjG0f1/mYkhCmQEPED3bKtKBThP+ik
	UWAcezet14p+iVvGcDBSa9EuC687Yh/SoApIUEemheGx3GdxkHM2j/rl1m7otbDf4LNpF/P1p2q
	i9eSA0mPgJVvPD77dxXTZzcrpM5f/gROauMKRU9ML
X-Gm-Gg: AZFdTZcd1ty9KmI2SgMMKkLoRoWfJmk4xye53z/b8GC2ENUBQaRJ8+q6RcJwfQQPqyb
	4UgfqrEmBdbAOXmJ2v7R89JuXifhpFT8k6wfPB11JNpxARQEUW54iMplO2Kif8smnksyQV2Sd4y
	6VE8Ken+GVbex/aL1cTNE0xm8SUX6B37KWo9puNtamUZyUiJWK4kzQ1/Qlat/OnNDdP9b9sv7L1
	BK+h1raquz+0MYoSYngeq/vZdq/HZPdEAn3YiQKQAR8uV+KOR69iwyuXZ4uEUcT1exofc2dWNv4
	+Ixs/EYPILGJpOqqnR/DWPNlM3pkh80kR33ylv4zutycxgTMf6geKQ3FXH8erJ98IsfLAjv52m2
	gqhCrI+kKbJM0NQxov3HWqWlaO/u5lUfyuLyyM/+tTLNOSjT57gF01k6Pn/iwZ+v4n8daKRIPkd
	6sZnc/Z3YQtjmrRK0Ung==
X-Received: by 2002:a05:6402:cd8d:20b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6cb35389f83mr1511266a12.22.1797548053191; Thu, 17 Dec 2026
 14:54:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:54:12 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:21 -0600
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 14:54:11 -0800
X-Gm-Features: Aa3M54pJZCC0ag0hyH4iy9iVosEW507lPr8ue9MK0YEuFj0Kc-FnAlynzA6OmNU
Message-ID: <CAFLszThFiowUkcT+oxF_jjMVYcEhjBWqqea1YspBaGAQi42Pjw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/5] kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	David Sterba <dsterba@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	Nick Terrell <terrelln@fb.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
>
> `FIT_COMPRESSION` and `FIT_DECOMPOSE_DTBS` can be passed on the `make`
> command line when building `image.fit` (see `cmd_fit` in
> `scripts/Makefile.lib`), but neither variable was documented in
> `Documentation/kbuild/kbuild.rst` or mentioned in
> `arch/arm64/Makefile`'s `make help` output.
>
> Document both variables before adding new FIT Kbuild variables.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst | 12 ++++++++++++
>  arch/arm64/Makefile             |  1 +
>  2 files changed, 13 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
