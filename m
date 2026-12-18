Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630682;
	b=TtXY7TslwEgEpk1YDWrv3712Bro97+zQB4Fn6isLBMc+FdvRuLjnirjSlGGJQ6eGcU0F
	 aNVSl/cvRSfVIsRpm4I5w3/mtcCwfX9NN0oa/duXNu2MH7oiMvILkn7Qf/1jM7dwHu5P+
	 WWJ5GgM82ubtqWGXKPNN3eAGZYhY765ZH2drEynp+uXavlJ82ABawU2cjRES5oTNWdnqP
	 QmA1MlHuhXzvwPiR4gPele/JUNPmdQcghhHFxFZ7KxuKZPHR7u6vWLDep4dwByoGMmqju
	 sHuSpLKTt8D11imz07CTSAhabNbflfmisjmJ3ryU1C9tAbwpoUCdlxAdZe+fJkxFr8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
	b=pz2H8mBSf0y9he8S0ma0xz8eunTFmPcrTwRSGlX8t9/u79XLfk9gqUMdoGuaaXeAejWl
	 6RFnAzxPyuCJ9WRdUtOWVzb1MBOekqOdy1yZdZC3Kt51Btv+ZEvDXNgOOFLjSCRKCO1RY
	 HfmJQRY77Nst8JnhO4hvM369iT7RAF0twV8dD6NdnaPBaeVOi5Yh98Qqoqt8Rzyr8p8BC
	 yYIBbKXs6/W83SUmsJEuZOZ6Kn6/BLFcXzMAO9T8uzAIT2M1VCfyCBSGgdeWkUKI/Fdp+
	 vfj+1iV6/1kMMUzR9P0MJcKjiHvprBnc47ohUfIwa7y8gL/t6Kh6B5G6Mzzk9b8D8Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E15606A334
	for <Devicetree@vger.kernel.org>; Fri, 18 Dec 2026 21:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E15606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3091298a12.1
        for <Devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630680; cv=none;
        d=google.com; s=arc-20260327;
        b=cDUScg3CHFrrzUcEcABXbSf0gxg4cCYf24m12yoD4JXfhZa6u5talLm0do5nCaybzV
         AIg7guytJF6EjbfD+bPuhvrQdRbJJ+aZvYNjZfBAI0ovs2vBTGEQPxLYuGwsUrd0InXG
         GDprVDBxsI2/mMYsUjyKtSwHODVEsXXOwuRLQqco534wZXUZoRWN+KhBv2dEQ1VOjZ6A
         OeuU0ZM0l726U3U3IMTnPuOYvgl4smeB+2nnTYyLo7JnE38+RQQAKZH1T1t+HTVzuXxt
         DIiSv7ZUqjawVgXCJ2rjFxWdY4iS7qwiOe3/j8jvl+AL1BwIau9w8Vmirgjk446nD9ol
         /SFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        fh=kSh9Jiq+3EAfdn6rJPPptRnpxCuiy98n/n1G7vNnHWg=;
        b=GY0YQjPSw2/c+aJyJTg5vzjJSmcid1h8D74P7MyhCl6LdJJDCCMFQY3R1gs5dfF8dl
         NaPFFx70h5cy490otvOXk6JSduhMOALEN9FkCtaKr//Y75Evynjduw22f/ruq/i6vKRs
         QVZ3nTZa9anlC1kKQ5JyS4fLR42SYvtVtuhXJK+EnuLUMW3Xy60pSRy8eSGcI5nHywdN
         9vGyoUkBCTESr9ox4jgI+WUQpNCNoHN0p3rxx/hWRxzsBmY5oiHzwrKFwZvYAluvlfKu
         Nzf745fHDMKtKMGlcp0yQWOKkRqZyHM8rduMQih6Q2YSDZmX+lSEHamXYyRlzQZmSBhU
         WiTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630680; x=1798235480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=P5Maw209lG7IYFWUoK06chLCe13TacoM1moM88Qn4Ge2zObU5YsUGbiPd4qHONwgwn
         beSrzJSp05APHsDi1m805SKM7xesNeUJv6Jj5Su4SwjvObpmec4o13gu3ULg37qXxmxr
         ur9mITtyrKQMfZTJsIE273vRq9f/7Phw/YZMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630680; x=1798235480;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=GGm8GgHXSSDeTAK5S74U1y+zb73XBbm15iLtxgRjkUQ0ueo1Yp3/zp068Swrv1Syus
         blWNLsTh4qertX8oEyu+B1xUBmMpItRtErmuUqShJSxbo9h/iyOqaotdKBCwUzkXkwu6
         6d9AF4n40IyVqeVfemMxmwdncPMHZu5+avkfsmsmvMmHVHEbjLnGoUq7ZEiH6vCAkUWy
         j3dME0PrACHCHnwokI0/jvniFn8olSfF5ksz4IRuAJJG4mPTSyzBUG6zLQt2M+Q9wj1h
         npeCovWlHmGCZCJ7B2yNhRJZwwvNzN/NOzeVBf18g9mRgssC74dB7Gx5lbx+fSEiD6gt
         TtZQ==
X-Forwarded-Encrypted: i=1; AL+hErEPdeBEPngAU+i32eLF0Ay2reZmuRGCnOQQumCNoYShurYHzsEQjqiFpIrfWT6mFGIR3faDWHR4Ox07@vger.kernel.org
X-Gm-Message-State: AB4q+uHmYnac5qz4qBPK++iiCJa1l84454FHCpu4smwBc15+LUfunxO7
	nv2Q86vSp1ixpvO7BXvmDNSRZr2XZJuDMMbjZc9lH7GMcMUheIaZVKJt8jpMM5FctQDW742wG+A
	PYckVh/oBZMJkgEGCLQqwPPXq9exodGQSbe8uCQa6
X-Gm-Gg: AZFdTZcr5Uoi49jYMusevMCI9c2LoeV7jbK0VX9xnTMeyNXvOCceGFsH/ejGZ4aQmR/
	/G6LWPp3WfzaCXedU4XEcGaYsSl7M9z4IqCewRuj7QVD8Sftf+Fv13OGGq5OZ2yakuPXoIqwo+s
	S2rSVLkkE8rlKdCu+U+QP02BmZZvPo6p4NafzwB6mca/wkL4uGm+Z4IBtKy3CuCT6erEeda0KqN
	Oautv6lPNwjxkJkNXzrGvEmiSRzT5OD62BIhDmTDh02IjwNC9s3bPj/VX7hJBm54QC38sps8zHu
	EgySRu4TSm+Lv77c6LjGpSZfYcSTyPb16h5w/avav766drw31hcOpJwwKSBadLomrjHPBaT4T+G
	sn7jFAY7juE999JkP6oQ3fthY7yK+X4Yru2YTESF3vHW/zmKwkPDQg3sefnGZXgYcn4XLYgeMmn
	fEdeinQAGHC9umE/8z
X-Received: by 2002:a05:6402:c11b:b0:6c6:b09a:ac8c with SMTP id
 4fb4d7f45d1cf-6cb36444920mr3313398a12.39.1797630680488; Fri, 18 Dec 2026
 13:51:20 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 16:51:18 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 15:01:27 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113210918.356261-1-dianders@chromium.org>
References: <20261113210918.356261-1-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 16:51:18 -0500
X-Gm-Features: Aa3M54pW3FO-g-bCz6J0XlLRi3pq81TLmfKe8aK6PK2bLkpjm7Y3c-2r5ROsBZs
Message-ID: <CAFLszTi_C+dJY6j4CF2ermA033PFBW6jMNGoYe2vstziiXLOjg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] arm64: Add FIT configurations for
 sc7180-trogdor and google,lga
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
	Abel Vesa <abelvesa@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, David Sterba <dsterba@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Marco Elver <elver@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, cros-qcom-dts-watchers@chromium.org, 
	linux-doc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Doug,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:

> 1. It uses a checked-in `.fitconfig` configuration file alongside the
>    `.dts` files to select which DTBs belong in the FIT image and to
>    associate metadata with each board's configuration in
>    `scripts/make_fit.py` [1].

Thanks for reworking this - it is a lot smaller and simpler than v1.

On v1 you said the list would need to be updated in parallel with the
Makefile but you didn't see a significantly better way to do it, and
that you wanted the list to limit which DTBs get compiled. Both are
fair, but the trogdor file shows the cost: it holds nothing but the 47
section headers already listed in qcom/Makefile, so a new trogdor
board added to the Makefile is silently left out of the FIT unless
someone also updates the .fitconfig file. Since you are reworking the
format for v3 anyway (the dtb-dir section), perhaps a section name
could be a glob such as 'sc7180-trogdor-*.dtb' ? That still limits
what is compiled, since the filter in Makefile.dtbs can take the same
pattern with % in place of * and match it against all-dtb. A family
with no per-board metadata then needs only one line, and lga can still
use one section per board. What do you think?

Regards,
Simon
