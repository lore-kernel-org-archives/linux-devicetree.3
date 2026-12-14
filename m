Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231664;
	b=Kzx3hAdN2tizI8IGXwb+wz0YxQtNkKoGR/HgausCCxguLd0F+K/a1ZikVhTnZOUF+kif
	 8ZZgjqEr8ho2sW19CoiUJTgqLkMLk1BVfjpSm9mS63IvoQREwhrioavg2Fb7q2O5NZJvV
	 IxoqFqLeBrdccGcG+2EwCNNjp5cDgiEwBztbyIoX6NuqamzNec0OODF9kNWUhoLVSW1U4
	 UQoBfnbgquJgLg2Cpl7fg7Z3xI1JqjndFp8Nfp0Vrle3uRI1GDWd2ynv6JEmi9VkSTSAM
	 XqNguyfkW0pw4jolc08xeWUvVF6HLvriWZDsVTJfkjYpfmwkv+jd+JlYWucM/HhCETg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
	b=tpD8xrXNAaBrbUcss/3CIaH5GDBAn/zs531AKJzj/wjBma+Ns9zG4FlbTAL4oXL7OrP3
	 D68fijL75iKkdYUbujcLMLWduUPEMJ6Y7MXp054NOGKeMjzDOtSX6Tj6IuG1E23N+R4pB
	 aj12WXEB2jh+X74Zd1bVuOjOpyBIAgVqzclFHJ6Hg5LuI50k7foeQP4p+5zWECG6mk4ZH
	 FundplL7voWzMndnOL8qE8U1wq2ksRNC/4x6pm6WkIflsre0FxRgBgHt08pWjuKOS54bk
	 Aa9QEihINJbjqbp873QqQCe/Im2CrEiB5cWbeo+hYAiwSifiE2gvow2b0PqgZOfa5iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z491H25F;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95B5606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z491H25F
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so30047475e9.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231662; x=1797836462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
        b=z491H25FXcsI1tdtFfc3gw9+HIPyBZc41rrT6PzgaT7xfSyWSfXKBRHnsPlhTFVA7m
         RnznxuTlqQ11FUTXkmoCbqS2pPZL66F/wMGimUR+hHjqcAR0uqQEK6YfVp9qR9iUHGh+
         QKQcc2FO85D9xI4FnW7DeF+DP4RK3mEvlIrpCutw4+sOqA+cr+Di6rqnJQqpk6+0AebY
         cB3F9WTTY4sI9URkqGfxA9Y7PfW57Ja6PcVW5g45FR6AQzxBfIERiMfSW84gog3TDu/w
         p5zm1ovAxZ/GuV9BWF+oNnCb9z1NSewg5jMnkKrkyN4xixMwfSFn7bUGZ58Qh2BPgmaD
         e61A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231662; x=1797836462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
        b=COWt6/C/TleVkOu1F/jOjcaSFhSx49/Jq7JaiRnukyyKOBEpcAlV3+OYMm1fQrkdjz
         bVY3wyPuevIWU2az8qajfyRNjF5AEu9XGdgyGoUhV8DCYKxhUVuj58Dvj8X8pbrLFr3R
         OrDbgWgSlAK1aNc2jWu8onj6UiCrEsTH+CPJ3O0W8rKp+gYJja+h2ZB+uNUcKFZENkzq
         NZ8bpfQ2M66WWNRRC1yVRUhgomjPTcVDXoHNgFpdfn8v+zA04B1NuhcZWgDLlT8cj0XG
         JgfKVjPB/zxVHXUbXwta9Wf67a1j3zETTAwR5eXTURljDohs98zypPh4QLMElUFlJQzQ
         pvrQ==
X-Forwarded-Encrypted: i=1; AL+hErHoIEBawXOGiqpAsynVMMFDirS4Cq1HomrtBrayaKAS/fu208kF8Iro5DIJrzli4rh2mRuVtRsjwVbT@vger.kernel.org
X-Gm-Message-State: APuU4Z+QiojLiY7wx8CJCohiz/Xi/Jx11HJXdFz9vpS5fghNg3Q/pvR0
	2mWSGpUY1oVZRwB952vojiGD8j0vLFHGMrvMqAYcmJyNslmo0EOHjeT+
X-Gm-Gg: AZFdTZdPSkzi3fkP4u6vNzcL2XUzT4TBonMl392aJM92Box25UC7251R5O4fqXMbOoo
	AiWKTtEmnLCyo6p9a+R60rLNqM7MFPZKFsMUFjBc89CwymQ6WcYp3j5J4EJCgFOySSqm3uEUDCr
	el6oFPieVJgBT6bHyJUg3ZWouBkddyvJYiY3WFfnDXcV5k8owslbXxJQZyQl8HAbnOYSbWsN8SQ
	tJ4ki4BgOJSCnXM1HGdzKjGflljsII0yv2LVc/lgW9q0POwhnylCfMIrlGss9/loZbMLYSonzgU
	8OyQ0jFf/sLv83r+HOfc6cxCTGN2MFilVut4aHB72nRJQCnfcPyz9kSaXXe+cbnhGMlERNasibX
	1Fc+15zmSvpxFy655BuuduRN0eaoCsrfm8vHAkIr1qFFGi3DuuXYbU3V+7J5uQ/zipkBMJdVVUE
	vcK8JIz/BdocVnsKLHYvE1baQ6XTku00UThZ0f1M3zQyKf+vflP7KrLGtOIZWbchgv/qNDwpstr
	wViMut6xEQTV7KDuJ5AAntd6Y9MZzci1T0ZcLz3hcTfoNG9yDunzwcNhwHhT4SwzMFnOeBSiVAU
	mThLbhxR3/BXd9a9XGgam62AZURy179XDE8lzATXcydszxkoLbuDmR8ozWrcgxyAcQ==
X-Received: by 2002:a05:600c:3f0c:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc36784daamr99464705e9.0.1797231662177;
        Sun, 13 Dec 2026 23:01:02 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm245685605e9.2.2026.12.13.23.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:01 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v4 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:00:59 +0300
Message-ID: <20261214070059.1261562-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233226.61bf353d@jic23-hlaptop>
References: <20261213233226.61bf353d@jic23-hlaptop>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 23:32:26 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> The comment about still open rather suggests that we aren't
> really ready to move on to v5. We are at point in the cycle where
> nothing new is going upstream anyway until 7.6 and merge window for
> that is about 3 months away. So plenty of time to discuss any feedback
> before moving on.

Fair, and understood. I jumped the gun. I'll hold the next respin until
the open points are actually resolved rather than carrying them forward
as TODOs in the cover letter.

> I think that was a reference to stuff that sashiko tends to focus
> on where it points out a sequence leaves us out of sync or similar.

Understood. I'll let those error paths just propagate the regmap error
and rely on the reset + initialize + mode_normal bring-up to resync,
rather than adding compensating code to paper over a transient bus
failure.

> What's the purpose of having the marking? These flows are not complex
> so it seems unlikely we are going to get obscure bugs slipping in. For
> me that means the lockdep markings bring limited extra value.

Agreed. I'll drop the lockdep_assert_held() checks in
isg5320a_read_sample() and isg5320a_read_irq_status(); the locking in
those two callers is local and obvious.

> Given you plan to make that change I'd have much preferred you did
> so before sending a new version out.

Noted, and sorry for the churn. For v6, events_on()/events_off() will
take a single manual pm_runtime_resume_and_get() /
pm_runtime_put_autosuspend() reference (dropping the
PM_RUNTIME_ACQUIRE_AUTOSUSPEND() + pm_runtime_get_noresume() pair), with
manual unlock on the error paths. That also lets me enable/disable the
host IRQ together with the events (IRQF_NO_AUTOEN), which cleans up a
couple of the Sashiko points at the same time.

Thanks,
Adil
