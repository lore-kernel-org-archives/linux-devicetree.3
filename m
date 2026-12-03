Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309837;
	b=YF/c5GuMR50WSbI08VnBwaadJ/KgsfbJaAYBtG86s91oRNlTVEIhUNLk9yvB5EwWO5co
	 mzbJMBunjrJhHtsNeWlzmGovvYjJhbKP4JRtc9ByqOMQ+OVJhn9RIlbWM3twduRNh/1aT
	 QCQFYxvKQi58DAHxy6yL8jnHy/FsygFxJ1j31S4KRCrHEp/Qmfsgl/PhQhoJ2iX7qu77y
	 4duR6Tm4wcgX36RF/+MKk7vEw6s9a3zvp2LwA3XRsB7Bemvd3n66cIYo+Juf8h2vcG4MJ
	 8jB9yw5OvuXDzai9JJ2AqWtE0p3SzsOw427GfhSbuG9jeIE5EkD4sb+wztm6ZHrkMTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BEBuAPbXxTBy40Zr3qVl7wajK1QVnk+Yj/VUCWebQuU=;
	b=CjkH+asPjLmvESQFrL+KU4W68r7p3QZmqOgZeUG2cSKdBYn8xfD4jBtDKFhTJ+1/Prp3
	 WjsEZ9pIuF7Z7Pwg9a8G7SqTTyr1uUy6oISl9EaG3R5Z5j5q3rT3FysiVtTumADBAVO0i
	 dtJbjPamfz5x08VjXilV4xdJ+zNFtt7LZlf+904uTgN7CYWZ8OBEX8jiaWtwD7pYezRnh
	 v0WPUw+L2IkV2Kw6gLGclQyLT5BcNQSbYHtGhuaF062MuL1MfJHEZIW/ZbpJklBa9ZAjC
	 sp8oT6ohMTz7ERqoRy754mHQjtyuYj83/k+xTedHeZ4RHrbKsivtcS5N9JCdzNdVAvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fLvk/GJA";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3EE606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F3EE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLvk/GJA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4aa5833c263so13739983f8f.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309835; x=1796914635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEBuAPbXxTBy40Zr3qVl7wajK1QVnk+Yj/VUCWebQuU=;
        b=fLvk/GJAxNlgaMyiqINqgJVahm1ScAyv38g9VBcDTopnmS2UtUVQiC+hPUDFaGj1It
         IDVkoTIaxVjw2uJweBpdhlIWF9Y6l5wH2gs9BqhYECVeB2lEkLc9nuOzVZhJPwr2qwEX
         az/Zk0Wm9PtwQP8vBLh3f0CGHXZyy3ZfLn20Ux0Z+UYwXieYbUeiyi6khn63JOeOrAad
         rlhRajeq0CszUaAIkC29i5uCZg7Cr0+PeM6P+5BuWEpxBYy1ok/hLCzd2IT3n0BCn5rw
         uVrqZYs0K1chUeMG5tzaJTaNgdNRi4LtQrm3bEfPCM7HmsYltHW6AXyCbZxwIGLxmR9Z
         sznA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309835; x=1796914635;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEBuAPbXxTBy40Zr3qVl7wajK1QVnk+Yj/VUCWebQuU=;
        b=s7NNu2hPsl3RuktSnIlzNNbqL+trgKRiuK2pvyQPMFfotoeB7LJFQqiVp1z7hSQ8AO
         BnScrRBujX71zuwlPBf8Gd7OiCivc5BQRSwS34605wPIaL8OSQ05tZ2+RTTlworSip5p
         jJso38jdUgtiprXmky/hcHuvRCXuqAk89IGnVcQOJ5bkyo5hJP8dW+xVJx82XyT+yq22
         z3Jhzaf3/NtIWVnKQ+8WyaBkJXpLcQE5KbK1QwB94O+KK/enKeK8iwb2R8by+AHeGNWP
         4R997qpC9PEeTmlx7gN6eQWNzkkFEWulLoJx2kNDVINAi5mk4gTlaqJzU9NIkBiZj6s5
         Il5g==
X-Forwarded-Encrypted: i=1; AL+hErH64YUZZK7Bj6ULRWyqK/A72WaQiHqTXrfw6QPZd+WGBSWT2DJkqUFY8O7y5xSj75LIWKv0wCLPN3rG@vger.kernel.org
X-Gm-Message-State: APuU4Z9vQnvsphN1U/yW7yW3X2wvbeKDGB7uhchHlJUgg3CKY4zs56rB
	9vuLiWFnXEtjQk6xJ83jjd+TeSDyrky1K9dSOf3kIOHzWyNjy0ng7nw=
X-Gm-Gg: AZFdTZde2XUCSdjQTS923y2MHk/fJBf0ktp+DTrhfleMFJGXEVY/P5Q/ZsGrvoVnn+j
	0QossgijyLHX6iAk8F2rsux6rE2MaVYl/zw20q+4F0iTVb9X3gvhJubPhiNaimFeTTnksqgTW4h
	nR80h0FOh26zPv8nk0fsD5iojZc6Nt7FzhsV20trDN0KCGd2t2E20bjKEqqdeYRgz8GYoN1EySi
	TDznwwCCboSk4g84z33hVJVP2KT4dghBSfOWjdvHHCd5Nw9FnhxIciQ0zYDSf/Q94+i5J+4vLiY
	0vQURFW3cdr+YVI1wEy4dunG74lNnqciaI8CnE4e3rsExDA6Iht8LAkbj7hotjJZyV9yNzIwUP2
	MgDOZ3NukPxyloWbO96OFQ/x+moZ+iVvY6yvTW3dYXIYUWGSyPK5tp/BCxbLIu2I9sEDcoD9DhO
	4bBrGvQGpoZ6LlbsQE6VnnTnXxI6fP7kyzDxq+cfn9vsbCoDJssU/a+Bv/tDncCAIGgNvtFdS22
	+8uCVNb1X6u12zqHqH+nO/vlwHQXNIu0e/6/3PGWwtWwZ4XwJ8I5Uhu86KO1iKvZ6Ca+A66boqm
	6+bCO/e/CvSKkrkQHCFwI7M6MYnwKAzUosYwtLETgRVc/ryvmo8mlNFnd6QCHmvjogwPv/EMw5A
	dDild
X-Received: by 2002:a5d:65c8:0:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4abb2ecfbabmr67801061f8f.27.1796309835222;
        Thu, 03 Dec 2026 06:57:15 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm86982649f8f.8.2026.12.03.06.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:57:14 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: francesco@dolcini.it
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org
Subject: Re: [PATCH 5/5] gpio: fxl6408: Add interrupt controller support
Date: Thu,  3 Dec 2026 15:57:09 +0100
Message-Id: <20261203145709.23443-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203130516.GA189372@francesco-nb>
References: <20261126180315.98034-1-gianfranco.mariotti94@gmail.com> <20261126180315.98034-6-gianfranco.mariotti94@gmail.com> <20261203130516.GA189372@francesco-nb>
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

Hi Francesco,

Thanks for taking a look.

On Thu, Dec 03, 2026 at 02:05:16PM +0100, Francesco Dolcini wrote:
> I would suggest to look at the sashiko findings.

Yes, I went through all the sashiko findings on both patch 1/5 and
patch 5/5 and addressed them for v2 (dropping num_reg_defaults_raw so
regcache_hw_init() does not read reserved or clear-on-read registers,
and reworking the IRQ and suspend/resume handling as noted below).

> Anyway, I had a quick look.
[...]
> > +		irq_chip = devm_kzalloc_obj(dev, *irq_chip);
>
> this needs #include <linux/device/devres.h>, not slab

Good catch, I will replace <linux/slab.h> with <linux/device/devres.h>
in v2.

> > +		irq_chip->init_ack_masked = true;
> > +		irq_chip->clear_on_unmask = true;
>
> Race condition if we unmask an interrupt with one already active? The
> register clears on read.

Indeed, with regmap-irq, clear_on_unmask discards the value read from
INT_STS, which would drop a pending interrupt on another already
unmasked line (and regmap-irq also updates INPUT_DEFAULT_STATE before
masking when reconfiguring trigger polarity, as sashiko pointed out).

For v2 I have replaced regmap-irq with a custom immutable irq_chip and
irq_domain that updates INPUT_DEFAULT_STATE while masked, saves any
status bits latched on other active lines when clearing INT_STS before
unmasking (waking the IRQ thread via irq_wake_thread()), and handles
RST_INT and wakeup lines across suspend and resume.

Best regards,
Gianfranco
