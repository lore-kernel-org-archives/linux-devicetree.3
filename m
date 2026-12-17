Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521295;
	b=qzGksdJainWct1ZkHjPNFt3cqjaB601ai88Cvu9l31ry1WgTUCHrQlgHdUQgw/6bA+Q1
	 w8SpRacmgLneCefGPAkAMnJsroyelnrTlJ63EYJ5hXo+RW17UOvn7SfjCxeq9AFMjeFmG
	 1yKzdn/ZEjUXmN3vEv7o+uz1DUcREg7llaxKeL6rddRIc48EmzHF/K7/R5gdDu2cJikoU
	 wBOtKOb8sS1sr7O5dEQvIXBpbFic7HVCAb+3XxXfC8lx6puPi7YdLxfWC2joZR1ztLrdc
	 oQzWbiYkcdPc6cAqbi3tXLpY7ImsLxwdDbDnkiurJcHYsOnsqNsDj5msSeg8obkxMNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
	b=M2hBL1DfCISgrmS7BDwm8ALkEGHX8d4G+LVwV3ypqUEX5Q4hbujyBcgKLgSQA1YQVnas
	 nwbDw+5SgBosv/us7zKRz+ekJc0zXHV5BUjA29NbemAIh+cZZWSj9lBGzNs7M9gUDfYJ3
	 vdDEdmngY2BTDp5cwdqAePsfeBtMJmPIjFPX6ow7XgbfLzO60sIb0YG6WSqMpUh/8B24Y
	 Dz9zhVun3iszrsp+z24oqt2rJFTFVHf8pyweFXUEdIvbVh6ErAKzdr7AHzJ6b8oxsXfpW
	 xlHXMlgMHbKzIAKY8I8pqzFA9YMtE1AgSs93qu+hhpGUNzuHYkN7Gzha3YVOnaYUSyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QqlkJKCD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C605D606A329
	for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C605D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QqlkJKCD
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a192844so142238166b.1
        for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521293; cv=none;
        d=google.com; s=arc-20260327;
        b=Q+K6PZXv3UNziNoSx+7Ft+IUyKHuyxm2aSBm124IsF9YQqlfEVxQPcLsPjR6sbULuY
         i6bVlG8W7UhBPB8RT8dCFDCTcIuZeoB7dAgdDxltWkBAEgcE5DsgXSwCSZUQCFQY3jzd
         6V6T6sTklywX12phRN6krTLKMfxKuiiLKN6sH3FUXrFxV5rtqgAsC740QvMMJ9+qoyI1
         cXYJrtdirqH/q0+/suljU8xU2RhSh20Nyc/PJRc6Sv/D/srQ8MDAAm10VBYZZ53pZEsj
         v/ygXQW6TX7wm6jltueRj3q0rZVp3hx5ePb1aJiAeP8kxNfGnNmO9lXXl1MCG1y9kEzE
         jWUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
        fh=x8Z6ENTa/5jWrMgGk2nyGPvaCf/vlFX3cvh0i613XR4=;
        b=TnsXmxteeBt+iRtUS5vglAO7KqHsM7LZH3erMilBhVSWBniYiX2O4RZuFheHmsTCtr
         ZpgMbmsU8++DBa4a4Kf/E5R1oOB8zxjBVuFu+kz5IW6zY25qIM5NbZw5MW+wHLAY5+xP
         sQT5JuRpEu09MRNsiYr1XEDWuboualPTXaBYV0zYK+WUFWqEqRq5xtTsyZk81jJKBpBG
         WBWPOkZEniIxob4KtGwvKkI62tXCpoaDKkb3ZRc35CdaQ3mC0mJrZlEMz6GEtWCC+JCX
         Zo4ek89TgrF7kMMB2m9s0dIlG3TKwWeZXFvagaTzssAkJApGlYENOCRDAwcsZg1bY65H
         rI+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797521293; x=1798126093; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
        b=QqlkJKCDGgZ9dEEWvPRY3AY9S9MvpzXfokP47N2CnaQ1txdn7eAO21KGjOUPhCgfxp
         NPv0qpgWb5U1OCVOVwkwl1zEw3acBFGjWHt/8M5m1N16kyF510O1vMKV+JwVUms5TUKM
         4Z8HzJl4YIS32fgCHAa6y+pEW0XFF0LaPX054=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521293; x=1798126093;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ch1rDQiWCAUzNgQbuP8F5vS2DJxDg2OU04nBaxoOebg=;
        b=RqEulEf5JnWlKDzSNpnJIUJ80imT59t0duLMLFn8iwxIItvXcnpTlTugzyDyub+eKP
         eUsEUo3R1tYDAILTF/9Os9quBcQ0RwvhTrMp1ErRKcfo2F8lJPfLV9Bv3UB+is5TO4LD
         5GBjwo7xIZBexKVmgxPclzU9Jsmikqb5XPxUqRrub9nehJhh/9G17PTHcQ/Vr7U70r6q
         rDFktlp05cbwm0cMmnRjpFb/yVSHVR/RsdWyhcjC6caqAuvMi5jFmbca/nMBSO+gh2VR
         jCiFfIuVIRuvbbaLqsh/H9UXHIH+psyzDv0rrpJHgqCIcwAMQNdUa//0TZDOQdRD6gCL
         DXmg==
X-Forwarded-Encrypted: i=1; AL+hErFmck0hFVNq4XP0PfyLZNYsViurD4zwVObLwNjef8zgTFv9C6BC+IKNm15HInl555+nu0t5DKWfYKBH@vger.kernel.org
X-Gm-Message-State: AB4q+uE0dFow7MAmBaz3HMb7qzGhoCNniZkybsMOoyT+9IJN5f48dadT
	SfioZVP098AYA3gDBAM9KzZCjvyDMdkHfl4/3IpDpuDFee1d3SrpNgJA/57loEN+/5LPqjrv0x7
	opS7HCchQT7j7NGv2pZ1MloCqLJZWAjok7wP5o5is
X-Gm-Gg: AZFdTZe7OAcgMSJl5ZnJ+rFS53f1INoAEY7viYgeSwZ3FLnSd9TNHnWxmEZVNe5f4uJ
	qgs+KprwqskVXV6hpY80LIV2arlLiePbFtlxBdO32MMpABfvTuvmINS1dx1M9cU8EVk1EZc1sA+
	mRNyiH9alkFFPaI8crE2LBhAKdUxcm2gOJz8c4Dh7wfqPxNSOMPzrM5tCNgyauV6DQlBG3dsvHQ
	OkDrTcr5olL0Z8svuz+G9UXw88Z4BlXu9HHXIEPoEfOzyXcTJJc3lmuBo9+NQk+V9JV4CnuqHOa
	0M71PVizC8NaKgmilPwYRVuf4nlRuSVBefxamd2y044fwgobLUKGjzXaRTCW6gJ8KXBYSPoiDCW
	Wzn1zAfw0Gg6XvozLf0h5azFzrfThx7BI/AxGhR4uhhgi7IzxxfySpiPX4VKC2OsfKygpFdmjPk
	OmYONN5qQB1bUHG1lc
X-Received: by 2002:a17:907:7b8f:b0:c56:8583:6322 with SMTP id
 a640c23a62f3a-c56a3786fcdmr166444666b.39.1797521293036; Thu, 17 Dec 2026
 07:28:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:28:11 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:06:28 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204153756.1926794-2-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org> <20261204153756.1926794-2-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 07:28:11 -0800
X-Gm-Features: Aa3M54rn3HaNNaLogjks03d_nb2FNVhTod-R8O1qDhIzFpACuYhVe6Y5avw5K3E
Message-ID: <CAFLszTjCecy0G8vtqhYuiWEXpPVxG=+vRiQ5GgZRj49QEFXdPg@mail.gmail.com>
Subject: Re: [PATCH v5 1/8] libfdt: Check NUL byte before memcmp() in fdt_find_string_len_()
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, 
	David Gibson <david@gibson.dropbear.id.au>, Simon Glass <sjg@chromium.org>, 
	Conor Dooley <conor+dt@kernel.org>, Devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, David Laight <david.laight.linux@gmail.com>, 
	Julius Werner <jwerner@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-04T15:36:37, Douglas Anderson <dianders@chromium.org> wrote:
> libfdt: Check NUL byte before memcmp() in fdt_find_string_len_()
>
> In `fdt_find_string_len_()`, commit c954f9dd8357 ("libfdt: Speed up
> fdt_find_string_len_() with memchr()") bounds `p` by `last = strtab +
> tabsize - (slen + 1)`, so `p[slen]` is always within `strtab`.
>
> Check `p[slen] == '\0'` before `memcmp(p, s, slen) == 0` so that
> candidate `s[0]` matches whose remaining length to `'\0'` is not `slen`
> skip calling `memcmp()`. On a real 855-string (11,259-byte) Qualcomm
> DTB `dt_strings` block, this cuts `memcmp()` calls during table
> construction from ~187k to ~14k (~20% faster overall at `-O2`).
>
> Suggested-by: David Laight <david.laight.linux@gmail.com>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  libfdt/fdt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
