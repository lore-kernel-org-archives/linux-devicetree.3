Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460147;
	b=B+s9puwpQQ6WS0vrqZQ/FTeGK1B9I8fnCLzytg4OYRA4552DT+Clq7p33P/kZZMY3Uzt
	 iWsD6x1DR1QgXZfJivI/1GyuZs4XD9o0sOjO3Jv1K4AgeuMP4EW+4YNumtiqh8ewy2R5C
	 1T8gXWqlkXaYJn9y6vAR8meTTfvgxoypWV/El7FmfUAl9GdCUpijQqPk+ew18jM/rOVyB
	 0sEyG0s47dQOYCrdOibUtIE4Cxj9f9HTqzSwIVBThV4iPqh7JDW/9glecztnexoUPuTUl
	 M3rGNv22iEbgb+ntiauPwLoE1FYZmUtNvVWUAHF5WCHqK9LwEuEryR3hyCDX3/tDe6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
	b=TW+YyHYvIjD5LRbmpyWGQ08qH7DgEFm9TW66Bf7CmermVErjCHX/1zByCx3gaEc7AKiW
	 XHRHV1mQjB0JFoz62oMaGAPK8JjfAuBAa1scq8/G09n2o7vP3uxg94fZsOX3XmYlNL8gb
	 Szz0WdQRsV56Ci9H1U2vW3JbouQhlEjqiqNgnEfc5DVIk4RTECe2K891hZXbW+hQf8FGU
	 CEZx7Wg2g3hHDLtYK3t5Y7675QQupLZnt7pM1lDh47u/omIQWHHlbJ0mK9d0io67fC5NX
	 0d40fc2HK66CK8r4w19HGNqzAn2DefshgFKW0idDH56IDjiiQpLho1UGRhCRKoL23yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irAOqVN6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E646B606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E646B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irAOqVN6
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso4535798a12.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:42:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460145; cv=none;
        d=google.com; s=arc-20260327;
        b=YWTlbp27u3GhkRDv/tcHRvvQvfifEoqZGO79SfOAw3xJeHaNK8uFK8IrdZTl/2fb2F
         9F5St3xBMvMetVAMno859kIGOEGgcbfKjPI7nnCA/r6Eko/usQpJ3FkprkUkXP4yr2At
         VZMhMuBJUrARcvVUo5oNMkmr1dRY7kBI8d+hFdsQOl2YXfNA/DuKBb7oOORlUN1NIgCZ
         u8VGKFiQjC9MH6zLivhHECl4SusXPMsNFi+g1Jqvr31aUj+yXyAWg0nHXbYCcTQQY6+p
         0Saa7gPmcu4gvXsHZKuximVZ+pZ5u9koj9cEg4NLobfMfDm7A5ZumLyxQK4kKBPZqViO
         aotQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
        fh=+1h7SXQ5DHmI21+Yvraf6m2PAXvkxbyN0ishmZ3r4eo=;
        b=kyS0RZ0BvDc9A9WX4Z0n1ydqxsqMB/dl2G+lwFm/Ou/6fnFDzrZGvLi6QPGNp3CEZP
         NNxG8zhw3U7CD451/BSGEy/FKTotkjYhlNO/Di8j+EOzRHuvI3Iy591Jl8Fw+v7hbxJO
         yVy9CHrRy++H/UUFe1Ppbe3irIAqkR4yshD79kki8ifcO94yi57bqI17IHMI+vyOdP9U
         LiFJJ8b1Ue7TRwana4o2cIrDAlNHoNL+wEczsjAJ4UqlS6RWhr3reCXfYgCSlbs5PXVP
         vyL31lF834srNVCfJeyIrIkZX2bJOSTn2huDi2bp0jDyB8BgE9byAQ1jdencbrvr2US2
         G+/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460145; x=1797064945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
        b=irAOqVN6nppnZEm+9nimnZF6KeCn+Yrx0aNDNfu6azbBd1oZwvFQxjfT8JNRsYoRbT
         Wie4iWChy5feUdsjX2VmeevjmmVjCpljK4fL3DkCeL4qsKlFGYwBFFc3pK2JV9vxbUrn
         F/HzRa4DlryP77lf4QNYWiaxhwKh9T9jmsjCWlo0Wr9HHubFlaNvW1K57uIlQpzsrTbI
         MM0uk20qp3cqyNZzJAgaF90yRbzPi98ccCUIwcbIOIrbZt2GcHwK/Dn2pBMYSIcZKAWa
         h9AoJbEDe9YjZdxM710DxmeM/cMpasovItJhyWD19eAoAQrcN0W4t/AjMXlkkeMY6iG/
         nS6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460145; x=1797064945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
        b=yAdhnmDnKBaZ+RZwr7CUxHrxhmohNZhrbmnojw3VArKHBxZdUpQS05h5HA41F11rob
         Ubq2Mg30dqLprFX8ojIYXkLWlqcyt8otlfD4FZsXQjAQmvFYSLzbUKSyXVABqEX+/skO
         uWLBPZsKZWsfyL1Zmdco0hgF+LHL5VllXcdkbDeUEjxPmyuYV4BIhaFqXCaScHiaIsVK
         PuYenl3k+FCvdDpQQRiDwoVRqV9Y/9uVzVtwTAS68inJnld8PV5WzZe/jGt8rzxon83g
         hcAY9s/DnoOWsJJNLxvx2OVX9XpVvU5D5mzUGZPsOFFMsfp64CgcC5TPVksI5RzgDaWd
         avnw==
X-Gm-Message-State: AB4q+uG/ieEm3yajBjfVxDx28KyzXPtEyYInxvNBmu0ob2E1SBMR6J0S
	F2scQbTmkswQEAafKKCpmWUApd8iIlRRHAvniEitMi96y1xNXV6Tw6Cxc2coIwfqikFcjO5SrcV
	dpNlmfHWC3xwGL86dQvXh+4t9mOoOFLA=
X-Gm-Gg: AZFdTZc/e3+MDUxeabRvj1ih1PqzJz4Qxz5plvIr9nOoEzVfZPMUTbSQV5Oa7XOcyZQ
	fZc+hPLmgPsTeTsnQI8SqVDqvRa9DZcbZVUI7OWt//3ZRUb/oaownEM5VxgBI1v0nUWVB0L5Jlt
	gI350LNt7OoaUaQSFKAtIVqgewSmbYPTmDq1X+MzY423SFY3LMJ+iORkPy157phj80awAduBcJm
	ART6teHTpDdQSZHxg+4bv/pN52YLDQONwSE9kUL+87j208d4ljRvQKWmeyxTbj6G6+IroqBeJKX
	QNp63LFehAXDPODUMcpBPBVCmjZ1B8tGXHrGk0z3DR5ykuRqCTusiRLhVzTJ28CO00/QTxHVpkU
	Mg22NB/kb4WGwEHM5PjSOfHYUyjvB1mdbJ9DYDuo=
X-Received: by 2002:aa7:d7ca:0:b0:6a9:8863:ada4 with SMTP id
 4fb4d7f45d1cf-6bc9c465f10mr3706945a12.3.1796460145212; Sat, 05 Dec 2026
 00:42:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
 <20261204081448.3199171-3-a.shimko.dev@gmail.com> <sashiko-outbox-251259@kernel.org>
In-Reply-To: <sashiko-outbox-251259@kernel.org>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Sat, 5 Dec 2026 11:42:14 +0300
X-Gm-Features: Aa3M54pmgcoHTd4qYXxEkbSDT_q0Wkor5HE1KTh2X8lJqA_d0jb7NkS9Ie6NPAQ
Message-ID: <CAOPX745rzf=gQ4bw1XYebzenMe1JHoSbCEE_ZFTgjGRVg11a4A@mail.gmail.com>
Subject: Re: [PATCH net-next v9 2/2] net: phy: dap8211r: add PHY LED control support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:15=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: phy: dap8211r: dap8211r_led_hw_control_get() ignores LED
>   force mode
> --
>
> commit 85921fb87a4aee5097a4e8dcd4ee62712d18ce09
> Author: Artem Shimko <a.shimko.dev@gmail.com>
>
> net: phy: dap8211r: add PHY LED control support
>
> This commit adds brightness and hardware-controlled netdev trigger LED
> support for the DAP8211R PHY, along with a dap8211r_write_ext() helper.
>
> > diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
> > index 1fe20efd394d7..c6d18312c8c34 100644
> > --- a/drivers/net/phy/dap8211r.c
> > +++ b/drivers/net/phy/dap8211r.c
>
> [ ... ]
>
> > +static int dap8211r_led_hw_control_get(struct phy_device *phydev, u8 i=
ndex, unsigned long *rules)
> > +{
> > +     u16 led_reg;
> > +     int led_mode =3D 0;
> > +
> > +     switch (index) {
> > +     case DAP8211R_LED_ID_0 ... DAP8211R_LED_ID_2:
> > +             led_reg =3D DAP8211R_LED_0_CON + index;
> > +             break;
> > +     default:
> > +             return -EINVAL;
> > +     }
> > +
> > +     led_mode =3D dap8211r_read_ext(phydev, led_reg);
> > +     if (led_mode < 0)
> > +             return led_mode;
> > +
> > +     if (led_mode & ~DAP8211R_LED_SUPPORTED_MASK)
> > +             return -EOPNOTSUPP;
>
> [Severity: Medium]
> Should dap8211r_led_hw_control_get() check DAP8211R_LED_FORCE_EN(index) i=
n
> DAP8211R_LED_COMCON and return -EOPNOTSUPP when force mode is active?
>
> When force mode is enabled, the PHY drives the LED from DAP8211R_LED_COMC=
ON
> rather than led_reg.  If an LED is forced on via brightness and the netde=
v
> trigger is then activated, netdev_trig_activate() gets 0 with empty rules
> and reports hardware offload in sysfs while the LED stays forced on.

In practice, activating the `netdev` trigger is followed by configuring
at least one rule (such as `link`, `tx` or `rx`), which invokes
dap8211r_led_hw_control_set() and clears DAP8211R_LED_FORCE_EN(index).
So I would prefer to keep v9 as-is.
