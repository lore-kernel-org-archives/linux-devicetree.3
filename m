Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435378;
	b=l8/iqhZKLHZukoMW55Ema58iYJFd7mW5bjAtOyJwhKt5dFSn192N4Eq166/kFq0XRFwO
	 BYM23yqtn/7YhqUeIfgQKWt0kybs0DhW9xCquVcgl3IkEwh3UjIU0a+AqdjQijny8XVay
	 1cTtLgTnXLYMl1u9LHSu3guGt65etGhTLuQaA29fTZYDWDXTJOVqZAeN55viiq0f4eR3+
	 L027hkpU/aOJzZx8YxQnrMbEfxhq4JU54Vea7kaJfodTUechxpNI7+S/j+iX9hnzIBjL3
	 8JOZQuwZgPtauXYTQg/sTs3YtVtSsijM6VPw8P8Fox4sqt12qgIywAVC0Za/CvLy41Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=aFhchSCTCwYCIvsCN5cJT7u3Bq9Rimi+aguWaNsivmU=;
	b=2D60HJhNr3stjjfv922qXzz6mFF38Nh8NZhMLToBMtra+ME+3MxRz2b42dFE/kKGScax
	 pxBgErDIfnyComJleqIAnVTwnNMuMh9B+Dl3uu3pOdwyn+gTnVJ/kNdjoOnpEkSFnftdT
	 yI/GuCz4K6GU9miry/rXAGVxAiL/+iru54M62hwMUz4x6V9O0xukIX7JH4NZPMR90NegN
	 0VaV60H2Kw0/DMQe3yglS8QbFJtsP/BionD0I6fU27HADg5cmmjaRf1+VrQzMvV1gofdd
	 ULYxy+oI3/Am3FNeu+0KDE1kL+2T6y4PXfbzaVekl9zApq39SsOMwUn1uI9+nP1tZww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VDHVW64J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D082F606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D082F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VDHVW64J
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04bea9a93so18905365ad.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:36:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435377; cv=none;
        d=google.com; s=arc-20260327;
        b=OKf8Pjo/DtTqZuvDsTA4TYIfpen/P4gP+YECZ85E9PkbGmh5VO8zs59y7fChJ6SrDd
         7T6s6ype4W4mS6ops56LUe2fUCmT14kRonx+nPp1kqJOLOfIN4GB4RVz1OWEtD7N/I+j
         kxK8h7SgbStVzMRxwAbV2KpAbIM1VfT/n4YwF8RNaM5FG+brFnHjgQH6U4IKjOnI2EC9
         dghgX2ni0Lk8zTWXcXny8aGeZ/vPAkLYdm8Ifk5osUnugXox2Jmrhe0f10upZ7PQ/J7W
         uh/gNfg4DpwtKtXI9SvxdyO/G6K8EAHpSmk+PA/khAhAGPwGiTpZzU2Q8JDqFFFRTohf
         HbvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aFhchSCTCwYCIvsCN5cJT7u3Bq9Rimi+aguWaNsivmU=;
        fh=+Kn94FVzl6rE7mDhn4pFvEHlRshbQ57dQ5o19v04Oyg=;
        b=LQN0kZKj6W7HszT7FtFH4Aq7z5Bh6IQHe6wBCllsvhavkkRsdIiriYQv9+eX6L0PLP
         8RK+JagA5AMOsfQcY640sbtUqKkLLrpGjt2MBQtl9VWGbIoi0FgY0vOrk0KgNiPIID5v
         dhzWmsJAP/XeEffMqLUmRFEhE7wl8x7HDrMsLXNphUFRGBmVEsh++rZ6h4rf0S3e2I/2
         iQZUAHST4QeYPTlaUpi5osrD/CEVDNtg0eYLbSW2PSmg8Qn4X9E1rfiFpajiuH50gFht
         k474dpkv5QEu7DiBFoRo2vx0BlE+MniSJJMgKYU9XL4sZWwoN8FGjs4uwNCJx4MmVpeX
         trRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797435377; x=1798040177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFhchSCTCwYCIvsCN5cJT7u3Bq9Rimi+aguWaNsivmU=;
        b=VDHVW64JcOBQXq/vyfPX6cQgAFnKveQ4HrmEbjUc5HAqln3GVr9GpR5JeuEnNxjL7W
         /IAIbsCPt+3kZepW76YM8sYK9EnScA1grKl8Jvp+Knic4K/r91KB5bomwHLBTvzZxRVS
         68GNJAcG4MMDn3EYzycEjfEndor5K974FMiVkUtMmNVqzFHKD7e81WMMXCvjfYgEneCu
         37Iivw/oGHKQydHDTpV2ensImHB3wcwFzg6eE36Z1HnNj28xk/W54CTa8+zvBBwwmTSJ
         TPj+FulmuirlyDENjNJPH/HG/ZdwWv/fpbOypXWDawkJci0L0NLOIauQSK7ByGC98aPL
         HyKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435377; x=1798040177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aFhchSCTCwYCIvsCN5cJT7u3Bq9Rimi+aguWaNsivmU=;
        b=PjCVi3kUjhBgDVDdCB91kiPFs3XeTM0V/kGZXSitMwvZLnqcDR6TiOIka6q5E5zR9d
         vuDKaxQD6eDOUWSrfihUWRUIWz047PgB3WvctbUXCiWZf0huChbisMEkAjhFs6+RS6Jv
         7fjUY0QEjPLJzK//1RbBZ4i1Wb69Cul6l+kglWoIppVVz146LgJrgl/bJPcAclzCziMI
         /lu6Lny8sYEqexO1EYKe32VO4Lm3zEGG3Tu1Uge5WoR1x2D3Atuet3JAspNMwHBJzgWF
         Lfb4FS5KU1Mg9z/cxQGc2oXBlPdDA2opG279usbwXpTXIIdX3JGdf+WpME8m/kXwThw3
         4X+g==
X-Gm-Message-State: AB4q+uHvBvz+16NV270+Z1xdVJBlNVF9ipgc3nHW8bJgKtLqB5wwDeHg
	RTjpPHkuqiIWIUTa62H3JT98Lku4sUG7UNQfHUOneazJxWYkshybkG4Uuu/yByzArDz4IwKkYX+
	sdudxFPeSWMZMc5HlRZYSdnUnuVqiW6hLVtiR/hDptmkf5g9AshJbXUU=
X-Gm-Gg: AZFdTZfowfm7fPWEunBPgZasQeGzUtgg/DiK66qjCcTLqgEmGcrFcoFMBdAyWHSuVDF
	CEgVTjSVNugWHWkXNeyXVr2CxnOOCGOIgu0iUgBsKrMJuSAn6ZwT42y/nWjok+aqGlv2H1TRcJS
	nIQD8O5RiBPUkPAKhcnQTQ/sY5kG6oIp0AmlBkmXzM6O3aHDEzgEoFvjgUhVRtmqO3dWskjzfsn
	50/A3JUjxKJytn7inMLSjmJLXqjiVEJlIW68LbeME9lDjyUF14c17J1lHXKIPTv08Bv2VD6o5Lt
	q7obJGviJGrB0oRbmKxglZXTOSRIY/LImedsFnbDj0RPebcpyAu5fSuglIVdfGXxny4EQll9WDt
	zBk8/NIq+urbWEsybeZ6lmkktIMlzmozxM5+qLyVl/ksrxa5xYkz4NFey
X-Received: by 2002:a17:903:1843:b0:2ed:8bce:aa38 with SMTP id
 d9443c01a7336-2f52112f1e8mr27278855ad.3.1797435377197; Wed, 16 Dec 2026
 07:36:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
 <20261207-mtk-mfg-thermal-v2-2-794816882aa8@baylibre.com> <sashiko-outbox-254532@kernel.org>
In-Reply-To: <sashiko-outbox-254532@kernel.org>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 16:36:05 +0100
X-Gm-Features: Aa3M54rCjf9oYMvU-aR58C3cKgvJxbSY1lsfu7OG8YLbcI1UnIGNrvN6BjIdGu0
Message-ID: <CAFGrd9reP43+BMJW4AGumwSmXkXaC19Rw+w+TGmua8Ffc1UOow@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 07 Dec 2026 16:59:18 +0000, sashiko-bot@kernel.org wrote:
[...]
> Tracking the power state in a driver-owned field under a driver lock
> (cleared before powering down in mtk_mfg_power_off(), set after powering up
> in mtk_mfg_power_on(), and held across the check and read here) would avoid
> both the data race and the stale reads.

v3 will use a driver-owned flag, but without the lock. A read that
passes the check just before mtk_mfg_power_off() starts will still be
able to return the last temperature that the GPUEB wrote. On the test
board, such reads returned the same value as the read before the
power-off, so I don't think a lock is worth it.

[...]
> Does devm_auxiliary_device_create() leave the thermal auxiliary device live
> while the GPUEB is already powered off during removal or probe failure?
[...]
> Registering the auxiliary device after of_genpd_add_provider_simple() and
> destroying it before mtk_mfg_power_off() and pm_genpd_remove() would keep
> the teardown order consistent.

It does, but in both paths the GPUEB is powered off through
mtk_mfg_power_off(), which will clear the flag in v3. From there
mtk_mfg_get_temp() will return -ENODATA until devres destroys the
auxiliary device, so no stale temperature will be returned. I will
keep the creation where it is.
