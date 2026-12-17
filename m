Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797548819;
	b=Xbww6Xv/ebjj0pxzLdsOGOZ3WEU2xK5SSolSRbV8KpSkiVh8vPRfMZxZ8OUl72pk5oRt
	 AWA8I/ZwDglyNFbgoJQigeUItOGLkhwN/Xe+N7aZP95hI2asq8pjIYe+ZzvV51gwFJneL
	 pplDxxiiPUG8rYxa46HxzD6BW1QmkKsZDraoYMAPwFeQHiRz4sa88D0p5mhgdI1aKmIPC
	 ua0ojWBfzYsb9qwefNp+haAux/cRW0r/95/5yRE0N3ZgRZbXHA4GJH1SfZTYZ6t7i5sgX
	 mNyleFFF5+UjuDne++m5GODWJBa7VLOI3z78ecJF4jmgbqxM8JVBHubn3kUO0dBESIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
	b=2ZtVt07FYmtsV4fHefWsWtCc3jMZELf6xHYv6ukCOTVT6tsOp3lLxhTRqEL2mYX4XI8Q
	 37QB7e+pEtvIWo9QESPi5dOOFZci4q7YMJcwqKWpofyuCCOY1kOTHdYbLrUlgoZaZze07
	 IUfuc6fvBVKml2X2jQ0FqBFuqabK7IYMSeiZWoZV+LfyQqQcBPuMgzxPhSQktR/Jd4Oo9
	 mjViev6D9poEwjsTkjCKUkALS4jFPZFI5c8MzfQM3AdgTC1B9NdT8QFgER57kdSDwR/zY
	 PZTn+rCBQONx/JbmYgnpUMiwyXJ9yBbEZAj8mPcIkWdh98iCnBCe1JyIphpiMRcKDOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J+mZEPjC;
	arc=fail smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB6B606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB6B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J+mZEPjC
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so970062a12.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548818; cv=none;
        d=google.com; s=arc-20260327;
        b=h5IXY4lB51KW7v3l6MYuz2VpOwaUspdZW72J98AxovJqRdhU5PXAJsEYR2IQ/WfuYU
         s/V/73UAw7t/ItzMlmpnahgEyT3cG96odMwzMjvoiql28CWrUOHQ4cG62bHFWP8gTuG5
         L9Lk1PmcRAsQOfoo+Ufn8O65T4L920PWr0Zg/WeXsIC/Rsyn+ntsjp9LQkYQKXUyXeS6
         e2dGWPTz2lUbqkYwlg71mG0ZVGYDSRvgsaf7F/YI4RK1rxvk7Xus8a9+gk/PRbvJiyJv
         3RwkS0NpMI79tPkdieMsdkSU2yUFW9XtEHSS1bLhxtU9JP61YCguS0IJTPwqXplJwGMO
         6o5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        fh=q/SbrHu4mys6HHPMmrXnhcwyopqjAAJJFGM8IBCZGmY=;
        b=O6nKRh9hI8NOwJTVMntJrEsOwCX/tD3Hv8Af3VQQSNI6cEKKqBsvWw1IVYfRR1sxW6
         Qmm+qGBO+GAnOpaneoEIjuFQE+7iih/qKuddKMJqUGYvQ1njfCPHnOa+i8aK/ca2XuC0
         itSJYYTRl6NQrKbCYgxcTPyce+CyNFjRZTOYnhdFBd0Dxy5HEG2ULZJqaY8pbpHugwuU
         v59tp2M+SbRIUCEYby9TF0gVp8GsK/HMhzaduUzHKZwU5nS4exTQ36LgG1tiU0O3aDgL
         8801YfxRKIGJNeoBS5gRuxpUklO42/334Ton1kcIEa9Qu1y6Tav2+NHFXRkCTMNA27wb
         +JgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797548818; x=1798153618; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        b=J+mZEPjCN0P8yQvMrwPfR6lYhdR3+YpmXcTcH4tnlDXLjuq/7zBD93DNsEL9xpQU0h
         +6POH2scM41vVqK6TQKtcNKo8Zy9adoT4pZKwpiNjTRJGDXoiHabdjn8Osju95l5ePqq
         iicDIHT1tZEFGqyIp3XTpCv/MmFYHfUWdLU1G3sTUGPnuLtTrjTaprCvB30tTcNuWxbg
         FHpoRhqeXWrRDCG1u/nt8PvPIZbu6VfAam1MUUktp0nXdFJfN7RBInazGEOAB+CF9Jda
         nH64CWCsQoMuvQ7pGvfAoKmNMnigcT8dkvwsa7nd35SAod5qmXA7s7uMh5B0fIsbljCF
         hLLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548818; x=1798153618;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        b=peVNQ95SRRHjV8glYoTYpH4xOszQD+R0pJklH7W2l8X42dRO3HKKSi5vFTkzvwTz6T
         j9oX1cr9v9k87hpXE0gjcZ8NrKYHo3Kg/rbkXVWLYkGR4INBF+v8jyOdgc/7Enfqx3yc
         al0Vzf+zo87R65kOVVEgk6KuQTkA5SsIZ9JpcJnLJD7RKQm3CFQTMdJlsTqn31arh0eK
         kg0l2ZEiaYhIyYNhWsUUl7SsbvfvsQFUzHZbR+c2i0Ia4s0ys5cwkEjvbkoe5+CGJvbe
         oegZGc/GQa44XQVUHl0yZrBoQbozkgVuCPueoaXgUNF//dUqDKSorozcrpQ2Hpq4+2/X
         fqDg==
X-Forwarded-Encrypted: i=1; AL+hErGXXUneS6NkpiO/w2W9hRHKEhHgpROJGN1B0jjKHl81zgf6qbGRhWn6jj8pVvwps0wEHnAgsKJF/NlL@vger.kernel.org
X-Gm-Message-State: AB4q+uE638ZYPI6uWwy2flGK/id6/quZmV0uAMrf61S4kl70bQsyxasg
	zkIo8BYET+VJYwK5+gAXDOFMg3PXMX1qkmQRpoGkpIQRT1zveo7ZM8XHxs3jZy/vtn0kz/nkMO/
	i7xg0BMo03j1+q2l+VhkMD/M6Uf3SeSpL39DzqxvSpA==
X-Gm-Gg: AZFdTZeaKtYjEOkIzqnhVSJ6vk33ynraf2OeVph0IvPvGr6nIbcv8D3u4icFKGEbRH+
	4mBpHkknCBsStfCp7GCFD09NgvqOAM15LoTxhQZu/tjvHNQmPdyugYK5RHo8cSJD9lKacaMLUGK
	Kp5cFLKBRV4v+96B39j9UnhWOtE/7+arQRa7nPc03erBxZJw0H1Rgem16JZaekJbME4s00y60an
	N/bvf4Tq+uA7XabYtFv+KgTNdRP89CO1aDBemoFAwfPlqbwbJAjk7awR8+lD0Nl0Khybc5YL07G
	Kz6FX3tjCx4/WikOxd7oMbxc4Hb3e3is0SiyHeHyoL+9Lo1iSXQYeOT8PZLXjIH1K2bVBA7xUCN
	IwyRrgIBPtqDm1qzWicZP64EuXA+CJYRCH/vL0Q3SOflxmByNoChwf60G
X-Received: by 2002:a05:6a21:ed12:b0:41d:30b8:7261 with SMTP id
 adf61e73a8af0-429e9faba95mr3886880637.48.1797548818162; Thu, 17 Dec 2026
 15:06:58 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com>
 <87pkvlovl5.ffs@fw13> <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
In-Reply-To: <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 18 Dec 2026 00:06:45 +0100
X-Gm-Features: Aa3M54pbglg4CQmacRPwO59pC0VVFxedcHeULd7IXkM9c8qVj5iTfOfXWbvJgEM
Message-ID: <CAFGrd9pirESruTpGeWVJE7f5_tEROtV5MM41N3mf4CzCPo2Exw@mail.gmail.com>
Subject: Re: [PATCH 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Radu Rendec <radu@rendec.net>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Thomas,

On Tue, Dec 15 2026 at 12:05, Alexandre Mergnat wrote:
>> How are interrupts in this domain masked?
>
> They are not. The wrapper has no known mask or enable register: the
> interrupt handler of the MediaTek downstream driver only uses the
> status, ack and ack counter registers.

I have to correct this. MediaTek has since confirmed that the wrapper
has an interrupt disable register at offset 0x8c, with one bit per
source: set to mask, clear to unmask, all sources unmasked at reset.

I tested it on the board. A masked source is not latched: an occurrence
that comes while it is masked is lost, it is not delivered at unmask.
With the lazy disable of the core this is fine: the first occurrence
after disable_irq() is acked, masked and marked pending, then replayed
at enable_irq().

v2 adds irq_mask() and irq_unmask() on top of this register and masks
every source at probe.

Thanks,
Alexandre
