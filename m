Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282470;
	b=NGHMQROtjGfXX67Qt/KRSPSEQ9K2755pJaiAcaGk5EmHtIfvWy/kBmM23J67mNxJumZZ
	 MWLQJjvmyzliEiGRgkgFY3YYfSzA5LaVQXOHM8YTHXoGpvPr6DgQORq0bGoNGzNfmWGIB
	 fl/MNu0AHZfg6i7lffKlq/5AviHfkTpwiwhbcT6UtGgwTv0dm6xtWkJmQhnFXyumYyjJ7
	 2jndGGfEK4kUfaTItMLdSBxIyNWXgxnzpVK6gv2oY7t6NBf1UReZiHOxysa/9B/qjvOMr
	 n59K7JNYwriAwIhLxZQbknsFvuNp+3SK6k+Z4Rv2byNHYfp0nwIIuT+/hj0t26DZ+IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=haAFn4T1u64pxUBgeShiAUSaTmJJr7O1MBjvPfpL0bM=;
	b=bYXXQHAGFAfU+SySObIiVZ4e0YyGQm7N/Y+Q/Hp8Rd2VVlrduU4S4CKVMDZ59HibkpAm
	 upfwa/sy9V90VhSs0EJ1zsx9dvAHuuDpNpTouZuXK+Qaf+SJdKjN0WtuqWYjZvV5kdfWt
	 u09J22+6KlccvArekdXc8MTtJOi/22DY0luJ/lSNWgNWEJDHIW8iV90ZBDh7xP8NnDlpr
	 6mW17DlDLvUHenw734GiWm90vxgt3EtNlqo6/SF/5WKaN2P2T0yoUrAWvgJk97m3FIZKm
	 h3H2WLJDkO/ZMdyPyPXI2jm6uKYEyVMbIyZ0qyqCXEdyVNkYZXNvIGTuKYMfryYn4eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eqq4Bxxw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BFB606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eqq4Bxxw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so436805e9.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282468; x=1797887268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=haAFn4T1u64pxUBgeShiAUSaTmJJr7O1MBjvPfpL0bM=;
        b=Eqq4BxxwbpSAanmIajBBYU4MTJ7oeb978PlbZUFMteQv7zgZPO5qcwi+5BLivLBpNj
         OelKiWYFkvPWb+95UW2PlgqjuVNJhrfCsCe4XO3xI+5jZ5wmLATEFM6SjVZzM05UaZAx
         121jec1mrAuyL31D/TGPsmsf6uKu6oe/wosrh735Gy5X4Zbc/vpezlJBUdf/h8AFK5yL
         zj0HLb6X57QLVxshZqbxpbVnpx48nknU2NjJ/F4MWC9K6LMYDwJwoVkxYoL/cG60HDA3
         8UMa9+pGqHAJ7C6VqR9S982aULuBqFsy4r0nlrkT256PGxz3lzExo0vkJNAisPQ9GbMF
         hAkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282468; x=1797887268;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haAFn4T1u64pxUBgeShiAUSaTmJJr7O1MBjvPfpL0bM=;
        b=BrvQhmDXIENpCjS0s4qFWovv6bto05nfS1i0frzTiHTTPAvr3lOZLUCfOsDkVBW+nW
         8KMUjp3Cg9470gEZkmzUQxT9xofXfwJ6W7GrjRKoBH0gCkog/jAPNi8RIfScyMqGGm+0
         nMYn6BHNfDQbrkrTyegipigXlw5Uxh6KvYFduRM0rBzwEDWsOLkNyLk065ZnSk3VYPOL
         RlsE593qHUUN3mYi4INQ8wRVON1DgH26vmS0IB++vWiAOm3aqSSz34ZzfbhjLZLymBi4
         QlImDHOE8Qu3jiB1rJPyE71UsfrsbtmU1XfPemipYN8GyBulLJrYYDL5zl8MDQ3/wqHe
         UNPA==
X-Forwarded-Encrypted: i=1; AL+hErEi6OjyZnJtvyEm5mfnPZXipX1dcTbNYpkeBy7JR9faE2Bh9Rto9Efe8dOmH4gpfDL94m6HzuoEpd0V@vger.kernel.org
X-Gm-Message-State: APuU4Z/PIIZh9FsrLz8xgVXXf6O2cXPzukhJ3zHhRnBOO+nm84pUcmLK
	BeV9PDEX+i916c6V7mTwsn1MO4sJV5AVmK1vkRepTCdlO3IcwwicvE4=
X-Gm-Gg: AZFdTZeNyNJoo/cUbKaRqDifSGaPyUjM2A7pSbvJCwRz8fwz5LNhwiQVSbx9vzKLV3y
	+pqormT0Oep/IwT/Az14SbuqrFQmfQsvCIk4tvz2riko0c6GbdURtLQH7GBVcJDBc4u9pwGi4xY
	25AhDXUCwnxPWmQuVYBcJmP9WoYNzDxbnO58/yiJyH8Y+bADBnMfQQGxBqIka6D0iVuXF9uk5ac
	AcbNgvJnvMPHqFjdq/ALEO/q3IIW9DgJCkQr0jtfxJj1dZJ4lP4zQXkTPT5q5ayebn2xpZPxF3T
	mH7uqbggwilLi3ImV+RbtJbzH+VS0YfFY/a3T5eU/bf/WtxA17CoSYkgLGjkf7PvVYHtBNm4fsm
	PJZBNlrc5CAyorZv5AreaYNgOlW1949fY7ab7LkY765gsq8DQcG0UVpFVoB6ahckJbxJFTwqrYC
	PsKQjPJ5BG3BKC5Fe4p7+uICAs54ok1cPFSn+1gZIUcYSr5YiIbqF1HDo6mLUoX8Bt8MpQ5MF1e
	EBnpJpB4LvwQdHaZAPeFzkDpvijwW+1q/LP1F75cHwpBz8DWeyBIK6mXf6hNML2SFpm+05/AyVj
	mMi23Plboc1Nh7UXNNjvHigq2efcZq8AGUQXY+mfIKN0PBkzfm1R0c5HSuUztUCpJ418BY8=
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bcc059a49bmr108037065e9.7.1797282468343;
        Mon, 14 Dec 2026 13:07:48 -0800 (PST)
Received: from gm-5411 ([94.32.51.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm85705e9.4.2026.12.14.13.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:07:47 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
Date: Mon, 14 Dec 2026 22:07:31 +0100
Message-ID: <20261214210731.147497-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-6-gianfranco.mariotti94@gmail.com> <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com>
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

Hello Andy,

On Mon, Dec 14, 2026 at 07:37:45PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
[...]
> >  #include <linux/bits.h>
> > +#include <linux/cleanup.h>
> >  #include <linux/delay.h>
> > +#include <linux/device.h>
> > +#include <linux/device/devres.h>
> >  #include <linux/err.h>
> > +#include <linux/find.h>
> >  #include <linux/gpio/consumer.h>
> >  #include <linux/gpio/regmap.h>
> >  #include <linux/i2c.h>
> > +#include <linux/interrupt.h>
> > +#include <linux/irq.h>
> > +#include <linux/irqdomain.h>
> >  #include <linux/kernel.h>
> > +#include <linux/lockdep.h>
> >  #include <linux/module.h>
> > +#include <linux/mutex.h>
> >  #include <linux/pinctrl/pinconf-generic.h>
> > +#include <linux/pm.h>
> >  #include <linux/regmap.h>
> >  #include <linux/regulator/consumer.h>
> > +#include <linux/seq_file.h>
> > +#include <linux/types.h>
> 
> It's a bit too much. First of all, create a prerequisite patch that
> follows the IWYU principle.  With that, some of the headers will be
> gone and some will be added. This makes this patch look better (and
> previous ones that add some headers).

Makes sense, I will split the header cleanup into a preparatory patch at
the start of the series.

> > +static int fxl6408_irq_set_type(struct irq_data *d, unsigned int type)
> > +{
> > +       struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
> > +       u8 mask = BIT(irqd_to_hwirq(d));
> > +
> > +       switch (type) {
> > +       case IRQ_TYPE_EDGE_FALLING:
> > +               chip->irq_default_state |= mask;
> > +               break;
> > +       case IRQ_TYPE_EDGE_RISING:
> > +               chip->irq_default_state &= ~mask;
> > +               break;
> > +       default:
> > +               return -EINVAL;
> 
> Where do you lock the IRQ handler?

genirq takes chip->irq_lock via fxl6408_irq_bus_lock() before calling
.irq_set_type(), and the flow handler is set in fxl6408_irq_map(). Or
were you referring to something else here?

> > +{
> > +       struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
> > +       u8 mask = BIT(irqd_to_hwirq(d));
> > +
> > +       if (on) {
> > +               if (!(chip->irq_wake & mask)) {
> > +                       chip->irq_wake |= mask;
> > +                       chip->wake_count++;
> > +               }
> > +       } else {
> > +               if (chip->irq_wake & mask) {
> > +                       chip->irq_wake &= ~mask;
> > +                       chip->wake_count--;
> > +               }
> > +       }
> > +
> > +       return 0;
> > +}
> 
> IRQ core has a reference counting on a wake IIRC. Why do you need all this?

You are right, genirq already refcounts wake depth per child IRQ and
only calls .irq_set_wake on state changes. I will simplify this to just
update the wake mask and call irq_set_irq_wake() on the parent line.

> > +static int fxl6408_irq_map(struct irq_domain *domain, unsigned int virq,
> > +                          irq_hw_number_t hwirq)
> > +{
> > +       struct fxl6408_chip *chip = domain->host_data;
> > +
> > +       irq_set_chip_data(virq, chip);
> > +       irq_set_lockdep_class(virq, &fxl6408_irq_lock_class,
> > +                             &fxl6408_irq_request_class);
> > +       irq_set_chip_and_handler(virq, &fxl6408_irq_chip, handle_simple_irq);
> > +       irq_set_nested_thread(virq, true);
> > +       irq_set_parent(virq, chip->irq);
> > +       irq_set_noprobe(virq);
> > +
> > +       return 0;
> > +}
> 
> Why can't you use the gpio-regmap IRQ domain facilities? Yes, you
> might need the MIchael patch series to be applied for that, but that's
> fine.

I just saw Michael's v4 series on the list adding .create_irq_domain()
and .remove_irq_domain(). That also solves the probe/teardown ordering
race that Sashiko flagged on config.irq_domain, so I will base v3 on top
of Michael's series and use those callbacks.

> Can't you split PM amendments to a separate patch?

Sure, I will split the suspend/resume changes into a separate patch.

> This code reminds me a lot of gpio-pca953x, are you sure this HW is
> too far from that family of I²C expanders?

The irq_chip bus lock code is inspired by gpio-pca953x, but the register
map is completely different from PCA953x/PCAL6524. FXL6408 has registers
only at odd addresses, inverts the direction bit with 1 as output,
boots with outputs forced into High-Z and a reset interrupt bit in the
Device ID register, and triggers interrupts by comparing inputs against
a default state register rather than input latches.

Thanks,
Gianfranco
