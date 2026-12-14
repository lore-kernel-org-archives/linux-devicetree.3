Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269904;
	b=ji7jjEK+SVrJgHJwMp7QX0HdaNVfPW+mW+rxqJPkgDvYnL9mk0XC7c4hSzPvgJG+CNSx
	 HW8/v7anF6XfNAANmv+ubwdQaK6CvvW7tqnNDz/Qcc1GBKpATjxtWgwR++mHaJ0kdGgsH
	 QQRBODw/rrnGe4PQG8YmRtHsQmc2RdGFYZ6ZqzzN+1qwoN7qNHeWBys6StHpVOxxR6Nb1
	 sirbse19kfYPFvCY0VjGNOFW6yMfhI/oguIp41Lp4cm/ohFNOvAzPlg4eLnRsIbd9eX1S
	 +EzjJTUTyNS8gluS0/Yy/JGqtDOrpDh0v7au0/p0Ty073g8a05f1kgXbV4DpeuwzOug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
	b=LV5hcw4Zd3SL32a5lJw3anoLJVI8hLmUrm/SdtkFPCKQBn6FKVzTvC/rxWS6dTgf7dUh
	 HMkMx2zU3LvyChesNVES+dNf9IQ5BevO8plwzuqmreEeEr4ZxrWF9VqvFr2ArmVq2jp1Q
	 IZBg4dlRy7yTRyhWqG6t6k5T61MWPF4Us1gGGTcmuehRRREUGx/QqbRl3XjR8WC8eH2jr
	 0eJ8vOqrizETa3DuGbw3tpLUXjeOdYL5X6pjiLL9oLv8p+GQ0JFs169DfoL3cu4x4f331
	 0YRq/hDRgaguWo6iMvKmuF9OopNcsiPk6cLkgIDzFG9ZRwbSgeSbOI0iAV1dq7AFMBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+PrMMyO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D6B606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D6B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+PrMMyO
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-6806c12999fso1638699d50.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:38:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269903; cv=none;
        d=google.com; s=arc-20260327;
        b=iax1H59Ru7u6DA2LC7GmAOgS/IPcjzE5oNIbyaX8At0pmGu6JV2P/PbNJ9dKVKdyor
         I1x8ccDOnesVQdVIf6UqsWsZYIApFSqMdFfWBgml6Pn+CY6wOv+mUzJK5UyitCZiv8SS
         lapil9y8b5JRNOhSZM6mQqbpSkn5LQB4HBfn14Kq1SGJYOn1WIeJrtkegYjSEt3MHI2S
         QUNtyZ5U4S4Decq81+HqMwn0YEz9SQL4ShjjmwqFB7br221UE27ZL6IkVOIk3g/Z5Dc5
         /0dY3aSz7F8cxFARMLlVfBTMADeWLfAHaLRYpN7/AU0nFVQ76VGstaaExkNE3jgzAeOk
         l0dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
        fh=7W5PtE2rE564FUns8sbYhiSr5VwE8bSSgUuj/h9TKvw=;
        b=AGA7cA2nNHcTK95plABbkumbRQ0Iba2LDea/losy4Y7nX8nmzDkonLB8vvT6+ufnBu
         PL4IUcS2RIboy0fH4Hdem2K2t+zqamjdE3fIt32/nJuGCmsoJk/2Vmefh/Jwp1xFyRf6
         hhlYFdf086fdGFiXDwaSP1bEOOkDZHkKqTAqaC/btFwiD92WjZvCrulxhX7W7S1vGOf2
         2HHQ/85AQVvkz3S/A2TKQaL1asCOTPJdI04SxArvvWezQV4dvPs5caqFM1zk9B6HQEUn
         YX2pqKO4thLYb3J8yybRUh7LFgrw3PnFF77ITeDVJzKgi2ONPE/prQABFsIUEAK6HbDy
         K3SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269903; x=1797874703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
        b=q+PrMMyOZiEfBwSGXd3nrSFxmkms1g0EN3UV2sSR1oyLUq8MdzScxqdj1dDFyP0WjQ
         pp+N8lx1a1fG6Susth0yaDGBmRoXWWgkVeVSFlZR5JcdalgDOSa2O1QjwyXKZ3KW6hwf
         W5v8M0SA+Go6SQ5Qeke8iUeQa0b3Nx/IL9pmOKPAc7W8XbQsUuh5c/Ar/nM4R7s7+VB2
         CS4K5nAag5Ii/IJKkLmf/0S9qYna2oUUNtsFIvqpt+lQXAPoc2R2ntRaqhXbpdDCj8wP
         wttl0tyYePS0/wPExE/sy1QVtlkvVm7AcSxWoRlsUkacRiQ8KzZo2Nr8lijdf8voyymV
         5Now==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269903; x=1797874703;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
        b=a34oLeImOWIlDyTmQg4LjDRfghz0Rz6F0LW8cZJCsBE288XT+hCAGxTHMthT4o+Oz2
         NlUG8x5IF/ISHdNZV/h35Av0rZCQQVjbGrB6zw7d/BIiaSBJq/J0Ya0tYUSIFFQlxHSd
         VBsfXkFErx/v5mZVQ3Fn/bmUrZxeBz6solc4VYPkPmBxzrItm0coEyxkU395y20JWIJV
         txDo9FidQ7FiKH2AONZIxYy134+eM/UXZ+wEqMtJ1HaUUZyxAepvb/QVidamyBW8D3ZK
         WsFKIPowDNl5kphtU8F4kiPIelQyRvG/EHNRJGO2EcSvnpWk77cAtvuz+p4FGd2MnK5Q
         0dTg==
X-Forwarded-Encrypted: i=1; AL+hErEPQIKkISJJb9pGny45ptBwrcOflDP28Az6GnUC4QBZWazBk3k7dLyvk0wMTDUEL36W93RPz3iADtjT@vger.kernel.org
X-Gm-Message-State: AB4q+uECu7QEtV0kZSPQiAc1TV8uTrzO74jK7s1wLacpPngSMsP0nZvu
	vkYLvE75ZvG0ASzuYLBP7qROzH1GE43k3rmd5su1pCjtmFuQ1xA+y7n3SFPi5rvnnC+WkBKoWeD
	yhShHxuGr6Zf5WX/XZFz1VEEF9s+sReg=
X-Gm-Gg: AZFdTZd+Ua16Qe49eZjwkY+RD3S1sGQy+jZPQleQdPLiK2yhoNvjLuxtqVCMHzhErg0
	Ryi8HytDCjWJuM+n2m67xvWh7K4g7610nc8xBx0Scrn534ASvmMw/H/AWuYCACq6xgBar66pzMD
	yK+DjSLWmHnvBqdpRSE4d5Tjmg5EQKT1w8j15Q+DIHDSwz6Wj4WhdMaJE6t9nkIvorpiJkYwDos
	eAZBMzbHdAsS7sFB/x+2jQWdZKrRyhqmGxe8QGg2lExS+sYxcDpapTSWTVf36aLaajnb1FiCOlR
	q9ufNMckDWE50ZNR2m9qu6NZ2g9U8B46QH4JFwa1ErMPVBSXoyrFBI6L2f4lhFnYJ647OcxEt/E
	q+i+quA1HMAIk8hSIDl8w2HE+liTXM9hhO0nBzh8H4tyUIwptYqwjLYx7o5p3kVa7ydX8sMxcU9
	Z+6yfOXF8BRHlh7bbNeno+zMy3ZIvHeED5Q+CpDPHHO2CUWpF8/k7PhvDqq19W0+5xuON3jZvH3
	DckJ8O9HkM3foIJISeFvD7ufI3k9On6g87304oZJSYdiTO2LLRvVsTn9M452GHgXCOu1Y0LJoTB
	hK+7odM=
X-Received: by 2002:a05:690e:138a:b0:680:80db:5bd2 with SMTP id
 956f58d0204a3-68080db5d25mr1583547d50.63.1797269902924; Mon, 14 Dec 2026
 09:38:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-6-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-6-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:37:45 +0200
X-Gm-Features: Aa3M54q4DFFwz1bLm5nTN-R8NZSgNN8-ZeOrZ_a7Epn-W3NbRaY6ZBBBMlA4gX0
Message-ID: <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> The FXL6408 and PI4IOE5V6408 GPIO expanders feature an open-drain
> active-low interrupt output, per-pin interrupt mask (0x11), expected
> input default state (0x09), and clear-on-read interrupt status (0x13).
> Because interrupts are triggered when an input transitions away from the
> programmed default state in 0x09 (and must return to that default state
> before re-triggering), only rising or falling single-edge triggers are
> supported in hardware.
>
> Implement an immutable irq_chip and linear IRQ domain hooked up to
> gpio-regmap:
> - Keep lines masked while updating INPUT_DEFAULT_STATE (0x09) and clear
>   any initial input !=3D default_state mismatch in INT_STS (0x13) before
>   unmasking, saving any bits already latched on other active lines into
>   irq_pending so concurrent events are never dropped.
> - Mark DEVICE_ID (0x01) and INT_STS (0x13) as precious so debugfs dumps
>   do not inadvertently clear RST_INT or pending GPIO interrupts.
> - Add a suspend callback that disables the parent IRQ, programs the
>   wakeup mask, and puts regcache into cache-only mode, preventing an
>   early level-low RST_INT storm in dpm_resume_noirq() if power was lost;
>   on resume, clear RST_INT, keep interrupts masked across regcache_sync()=
,
>   and clear POR/transient latches (or preserve wakeup events when power
>   was retained) before restoring INT_MASK and re-enabling the parent IRQ.

I believe this is AI-assisted text. Please, try to rewrite *all*
commit messages yourself.

...

>  #include <linux/bits.h>
> +#include <linux/cleanup.h>
>  #include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/device/devres.h>
>  #include <linux/err.h>
> +#include <linux/find.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/gpio/regmap.h>
>  #include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/irq.h>
> +#include <linux/irqdomain.h>
>  #include <linux/kernel.h>
> +#include <linux/lockdep.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/pinctrl/pinconf-generic.h>
> +#include <linux/pm.h>
>  #include <linux/regmap.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/seq_file.h>
> +#include <linux/types.h>

It's a bit too much. First of all, create a prerequisite patch that
follows the IWYU principle.  With that, some of the headers will be
gone and some will be added. This makes this patch look better (and
previous ones that add some headers).

...

> +static int fxl6408_irq_set_type(struct irq_data *d, unsigned int type)
> +{
> +       struct fxl6408_chip *chip =3D irq_data_get_irq_chip_data(d);
> +       u8 mask =3D BIT(irqd_to_hwirq(d));
> +
> +       switch (type) {
> +       case IRQ_TYPE_EDGE_FALLING:
> +               chip->irq_default_state |=3D mask;
> +               break;
> +       case IRQ_TYPE_EDGE_RISING:
> +               chip->irq_default_state &=3D ~mask;
> +               break;
> +       default:
> +               return -EINVAL;

Where do you lock the IRQ handler?

> +       }
> +
> +       return 0;
> +}

...

> +{
> +       struct fxl6408_chip *chip =3D irq_data_get_irq_chip_data(d);
> +       u8 mask =3D BIT(irqd_to_hwirq(d));
> +
> +       if (on) {
> +               if (!(chip->irq_wake & mask)) {
> +                       chip->irq_wake |=3D mask;
> +                       chip->wake_count++;
> +               }
> +       } else {
> +               if (chip->irq_wake & mask) {
> +                       chip->irq_wake &=3D ~mask;
> +                       chip->wake_count--;
> +               }
> +       }
> +
> +       return 0;
> +}

IRQ core has a reference counting on a wake IIRC. Why do you need all this?

...

> +static int fxl6408_irq_map(struct irq_domain *domain, unsigned int virq,
> +                          irq_hw_number_t hwirq)
> +{
> +       struct fxl6408_chip *chip =3D domain->host_data;
> +
> +       irq_set_chip_data(virq, chip);
> +       irq_set_lockdep_class(virq, &fxl6408_irq_lock_class,
> +                             &fxl6408_irq_request_class);
> +       irq_set_chip_and_handler(virq, &fxl6408_irq_chip, handle_simple_i=
rq);
> +       irq_set_nested_thread(virq, true);
> +       irq_set_parent(virq, chip->irq);
> +       irq_set_noprobe(virq);
> +
> +       return 0;
> +}

Why can't you use the gpio-regmap IRQ domain facilities? Yes, you
might need the MIchael patch series to be applied for that, but that's
fine.

...

Can't you split PM amendments to a separate patch?

...

This code reminds me a lot of gpio-pca953x, are you sure this HW is
too far from that family of I=C2=B2C expanders?

--=20
With Best Regards,
Andy Shevchenko
