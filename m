Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088142;
	b=NenzwDjGXuE1wo/EsgJ1lDksgtmmoi2yNbjheJldo1sGLNJ7Z6R7GyZdx8YkPa4HNkIe
	 5eP3o4sFwJ6JYDo1xD6FaUUx4IieWdMMPlVTQpKSI7R9D9iH6Fcwn2flKKGtmXcFD2Hm3
	 idBceb7fvyMi2k9GRh18fOqehFuJvTfF7q7hlwgaRpgkypJ5Nh5DT2JpdtvXFWZw+p97F
	 AhhDRL8mJXblRn4Ruf8SYf0S1f+8cDxAOkGfFj/ynQgo/iLu5fi24IHPS/pvwsTkhz6UJ
	 QRgrNLlCA3JeVPrj1IPfb/xLagyvdokS9vLnXSzCptJaZcM9+n+GWKRlJX+VKznNlPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
	b=2l+VtoO7RhPM32WAGU51SraHtlhbs1ROuz/K2rM1mRUTSRTCngSQSMmHIAFGvm95SmEB
	 2n8UtAu40J3qi/b1l9e0R8Sks6vE4PXoU5e82I/9EruuZaaxBmBIdQBi30jQ98sXus8FN
	 OuuxShHzFztBwrsjC/Q3Suk2AK57hLlXlGRfnDVCmyyo1gneXk4fATc0m4upelSzi1g98
	 0zWGxsVSsOiqb13n3AyXsEhG8iABA+M99d/kZL+Bjzd/uSIHf7aHGIePfsXGZGsnLNrxX
	 v6xUO46U2zZKDvISF6lBoIF4RITeK+mzj6VSU3uAJh/wc6/8UuOMjjhVin9rMdIS6lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYG4JfeY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41AE606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41AE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYG4JfeY
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b0dba37a7fso15630457b3.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088141; cv=none;
        d=google.com; s=arc-20260327;
        b=eNqdHsRl1xyzABwMxxOWNzRajiXG93DkFE4RcUIv1QNujIkTE8BVzJdEDb+UyFDeaZ
         rJk7zD+Sd2+P5hOe2HCOHeekEymWC6+9k0c9cowhA2E2NNI+MdaG2nlyxNgzzyF0vzXb
         u14hEltKZZXGKUY4ryeDoQsjCjpjQlZCFLWLo6h8QbuSkOihcBkWJDaHpsKqhcPMadFk
         ENtWhibqLpJOjXPe3jNibB1jRbBth1It7X6UwBEoLAbvFkzUYVjTOc3mrSHvoknyKupb
         58MJPMcXmJfMmsbTYqsIbyoYCGjHUFDTpuZKcPgp/GojcNKlqKZUMywhzmbn1GqaSCnI
         ppGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
        fh=5CWabaKvQCg1zF4Sn8cfXRvOfdblScB100BGWoroaGY=;
        b=FIaDdsxXhh0x6rk9Yeg4aMabkKMxECn0wJzlrB5Thodi6zOEW+tj99qZNovNxDrGMN
         4LFWcBoEqO3ROzz/Zq/xWb/k3omTB2mLrlg7ZBIixMcpUGLnh/Uy9+miMoFWEePSNusB
         rxpxNJF8PMjLXpy864g9T2WcMayouV9zETsh9My7v48DRr5ans/SP/KU+ZreOjLdF6Vz
         gYLzndYFLV61Z4osZahFV5QMFeOSjq+TK+K1oNeZ6HZFGXJQA8292FIa1lF9m/8AdC2k
         O4Bq95bMAg/SrXAx8lm91scsBUqCsXV2k/p34Ea0LxdbX8I2AtB+8qU+6Uq52e3OJhfq
         q0QQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088141; x=1797692941; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
        b=ZYG4JfeYm+K7739oqKbyrts03sUDWfZXkJtLvROsMfkwIQUXJQLEopO5KgL1GGDume
         ljcTlMNcI2ps/EkvSszunDnp9ul0DNmQMlSUnwDppmCcXQ7+7sZgsm74/511vdiPcPgg
         46PYrI1LfL2C2dZALsDi0t/PjWI/ET8vcuAE7Pp0U198MZXHQeWmGWR2OEGMDMxhtz0E
         jrD3uqZjGwItHKvvaL6r2p24gbw/PFYE4XSm+xz5CiCCFwXuK6wwVL8ChxoYqGsWE4AH
         XlywMqifQmemH2BInMyMvg25H2I3B9WSTiyEqQ7f4zKlpfXgJ8p84iZKJII+MWtfB+vV
         9+EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088141; x=1797692941;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
        b=TQCRbeR2btbw41OoBxHtHc9r7rdCD0nQolS7/cM4DF8r4G+rT0+JnW6Zn+9TywAa0v
         qIe9BlBuxFArgAtRkm03/9XZhSvflazo6QtJTHGtQ3DYa2QZrZo8FYIwVYG1WiehrXUo
         jgJYF/KuxfW2EfkveVhntCNkd3PcKEIhj6Vxaxl3YP34T99W0kwSBPcnRz1pUZIdCVf/
         m2nEFeQ6FtxI2ZqNZ3Wz7LBcwVxQrogcg4T0j3z646EJ2Uc4j0hD+GiaQ+Qajxj6y2Rn
         ZLo9H3ADquzo7QUrF7aVG3uvk2FX+PPs1gmaJ2Aal9elI0AEfSZmPOPifzwuGAlr5qPx
         RHhw==
X-Gm-Message-State: AB4q+uGPJRiP7VIrrNhR4fOrdbfSVip2JJku/3V2izdH5Rx1FfcHo1PP
	yY9WS2B0Wd3AoB/5ZItac4plUSNMdiNeEdYtB8XA8rX78v+XVb8Z1+P+zzUtuI3OwJ5qaiWzfxK
	qerbOlDONqf4YdeUxp7p6ER/tRAEjy/f2ZMCTFe0=
X-Gm-Gg: AZFdTZdVbX0KXiqtDrwdCU8PxuvEKLFRm3Jz3Co2mA9NU1/QWAMNTcbpug5R//YEqYW
	wv9aGlXzjhisRk4uobsAAYDTXFPYF3I4G1U1KkSrwPe/eU4Log9tvox2W+S41BJoJNoVdoDx+DX
	sfxgYMiukYFjVsgiper6G8jEPmnx4Qd+tX4tWCvWg2PXra462V/j3OnPMF8idaqPAdTBwIb/ehk
	VFYwaZO4l3a7ZqKXW/m9Bk0jC2SyjpT8TutEtTifNtilgCioIGfY0yiQu26GNWG059pqgbUE0Xj
	Up0eVW6fs++CX9St/qzLXoPmVz4H66bdNhm61+8hCTYgqO9ySIVVgnk+QWboqHNlatJkOdcK79U
	dh8dIUt8ZTd0gkKV9CKSC7konJlOt5XvETnGyr/r5jUu/tA2Y2NC7/rC8Vqha4CB3n4Ao
X-Received: by 2002:a05:690c:660f:b0:8b4:da4e:ef2f with SMTP id
 00721157ae682-8b7726fb81fmr5659617b3.30.1797088140957; Sat, 12 Dec 2026
 07:09:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-1-83c7d4e04dba@gmail.com> <sashiko-outbox-259192@kernel.org>
In-Reply-To: <sashiko-outbox-259192@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:08:49 +0100
X-Gm-Features: Aa3M54oOx2DtyXAuHj0qYkPqAJxfsoTCApzuCedVd4y-riXynZ61PKWqdKrN6Rk
Message-ID: <CALcvxfFirsqW7AGMLiTR7t5ebtZyVER=oUXSL83fUMMUNx=4Gw@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 5:51 PM <sashiko-bot@kernel.org> wrote:
> Should maxim,power-up-delays-ms and maxim,power-down-delays-ms use a
> four-element items list with per-entry descriptions instead of listing the
> rail order in the top-level description?

Will implement in v3.

Warm regards,

Michiel
