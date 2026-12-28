Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798465463;
	b=qSxfzI8mNCLj4lNNuFVAStdp9KCdR4Ix9V5Cz9lWqSOpXm1m010AXq0WHoPOjJquhVyd
	 /SGmqU1aKhAey1BfGSUGMOK2JLYqCdQau8S/myHrVSxY+669kcdZ5owvJJ7IYf0i85YNP
	 3yuUfGh7N4PhIqq+8VwCr6BvH1HI1AvUlvgnql6Yuz9KPIgGkTQ+EB1GV0mrz7/je/k9m
	 Qt5AOcIBoafew/61fegYBr52Bl20YHXxcw0hkSAzorlqlJ5sYhUPyV2vkbtLL+emhAMBI
	 PPuwacWmb0Lyc9aJbPmpMOK5oICOvnX7gGzp/ggPA4T60VY6vWLDImuMEy55tnV5g/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
	b=1b5tBRbmqE5iAATOft7INEtwpsL8BTYBTwdXPabU641y50o/yvipx/oG/C0ibLjUfhdq
	 AnbxL4Y3EmGinh6c5PjJma0CLK+8hwvVQKGHHSoDl4kFxmtRJIa8XjUFidAGhL/rsYrUV
	 THHtbQHHNe7ZVznE6L73eZGMQDR3PvgcF+qtW/pA0f1WonQRNEZY9RAzC5HWKHVYUw12n
	 +aQHSHexBZFKXpazFvFhTh0vGpYkaAkIk0+b8x74lVQ8Y7Aq1xy4Vc51l3VharFfQqETu
	 xRbnzscRKSq7x0jD+Iz7HhIO3LLunekgr4xwQTcq2gR0UNUZy3DBHJq8Z3fE58f9YTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYFiaWtw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239F5606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239F5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYFiaWtw
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8ef564b45so42114647b3.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:44:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798465462; cv=none;
        d=google.com; s=arc-20260327;
        b=NjZTmSe2h/h4YeolFr47urg+Z+/ETI/TebAXBmmS4Q60ufb69quNCL8oXVeq6kIeSj
         cm5b4PHdPU2+WMCGZRU8PHgDfns7nfsX23KaLXR0Aw9d0LKQvIv6Xfo1kqqqS+OStEon
         8eh2crERb7sf/Ote+rPk0sPy+hm8glGUjnc6noDs9pLfFeTMQZ9RBilVTlcV117+Bk3R
         3khvRYcEFok0je0tRAUk/izIAyRyhgMdVXkE9fD9VTnKoJD+t63VC5OeLkPHLIWxJgaS
         eXsbzHkBm7DBGulnf7VoLAb0CpzQrHJaQqqiIz2m+PtHPtwykEMz4zgd72w0I7BidEaY
         dm+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=TCL67hJr6nkWS69O2SrZwk24jjXYbUXLJT/7s9nvngdSspOhhwvRtHKW0THvC6CnxZ
         ZsoPfe61i3SAfJg3341lzPAFwO7WEKCt3f1RimgWzLBuV40vSnvW+R3AAM1+u+2yLKrx
         z7YYgO5BMAvcYNMv7eDo7YJCMqZvmWNKAnYgf1QaJu6bQYlUullZHbIO2b8LkfRgjB2V
         mUhwCOysppl938ABs7UVMBhpi2gcYpNObdVHK5RjKy6YtnVi4U8My4ChEHdsi1Di2BJM
         Kxo+WEbM+h+DCE+kUuD5+qqssIOqhbDAtYI6ndyj7mJKM/Gk6yz4EMoJdihZxJhB2AGu
         0p2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798465462; x=1799070262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
        b=mYFiaWtw8zsDQX6PKlKvet24IID+tV0Ji0OWKLdL9buP15fQ9bUSlTRP6SGG7pZW/3
         mLHdPemwCoLPV6+jql+p0Mn3+7iOLavKz8H1Ma4jqYed8iQ3ROQLXQ37cOcomeRV1+jf
         3Ws/1OSMIkDoSIBdPvbDROmndK0AYqE6YtBaEUBnAHj+HvRNdwp+4dyUQgh+Zf9CnGyQ
         f5YmcnlRNcCz7uJqYiq75gUaEsDghQwEampSjo8cUzwdnKStb7glaVgAiYjJbnKhoOSW
         50T75juZSq2XNrLex1a6X8cSvLC9Rt/gMzTaKX044+If9vplIiP+AGCNXPI+hjJZNrKk
         cGww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465462; x=1799070262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
        b=PdWfNoSiWnbp9Yf8J6qG/OzUmqYHsM0U94jAAsuakBu5wHP88i4yWAYCE4aqCSzJ+7
         fg/1w6wVJaNXrdJwTfWDDXZwFQwqnNcRW0BCWCL7figgt27I/fF7sI+Wjqj7F+ivAod7
         8QKjvfWWZdyusgeatG854t7oYxz2rm/n1+Zfnr0yXlin91g6Hy9KZY/3BkRrnrb/KOxu
         7dWkXIiQf4IigFUDBVB/UrpI1gTp7c9IqSF7lf7x7SHz6KxuEyIzxX4Wc5N65T78kUyH
         PV6RT4HmTmIUSpaeqrNK2HRbhXSl5gACK2k1F+Q7StP+KESwWi6qRhXKXdLv+Dni8I3d
         YudQ==
X-Gm-Message-State: AB4q+uEHiTzxr+TGFeIQvBStYaV28iYGLwZ/4SoxsO37c1N/bGcvKy8e
	8mVtLNT+cFKCRhL9/okLZ/TYmv9+/jpVezVz0jtZw2gLbzpeYH6pmXPa8UBd7gwn4LOkqa3nEle
	dLVyuyqmKx0mSwh+7qvIOcoIfBkYbfyY3KxJW+Xr+sA==
X-Gm-Gg: AZFdTZeJIPEsQ5wCnU2zpR3Ys38H7+h1UroGfXkVXk8Q0NQPKF+QuMkj/ya1lATx0MP
	jZv7W1/Xbc8YmLom7leFuoNHe6ozj+gfrLIEyer0OEMWjmY/IXs4RDv+T24K14pATONR0mx0gWP
	RQM2qHrXMsFwXh6XbM24QHkGLTP/aASXODefuFCj/c3B08BjwUbrJIus1IFiJS4u3ruakLcFZfh
	Z6NiLuxM+Q5CUadafyaZ0Qq7NvfqLdrMQQm13JCqR5HCbcplChufEMISGbjev3qOkELqc4vrMGl
	zisiER4tb0CdwoWripbR9JeOhAnBgo52sQD7FuTLidIN/kkf1ikEpQcf8EYUJ/4IT0cPlmtPr/e
	E1Hze3wwfDtxaXgMJ7fch9kfLRJBsAdKp5n7Vnpsp/RZ7kciHjUZHdbmZEh4Ax30m8n9NDY5dps
	OtlTWN7jVzMkarlRCbIv8fFzf4j7O954rQF9wKKa0q8/R72XFY8e7XzCzkkCzKssgSDLEhkYVxz
	w==
X-Received: by 2002:a05:690c:34c9:b0:8b9:3800:b664 with SMTP id
 00721157ae682-8b93800c2fbmr34198067b3.67.1798465461942; Mon, 28 Dec 2026
 05:44:21 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228125528.482525-1-robimarko@gmail.com> <20261228125528.482525-3-robimarko@gmail.com>
 <sashiko-outbox-290430@kernel.org>
In-Reply-To: <sashiko-outbox-290430@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 28 Dec 2026 14:44:09 +0100
X-Gm-Features: Aa3M54pkhBfV-RKu0ZCuUAM2xF8nwUGL2TrGzH7WPcz-c_aAX0fj7l8hZQwL7lE
Message-ID: <CAOX2RU6WsewzM_qFgdyri9cj9hehkTVr+Wwrp0v5wKB+Ks53PQ@mail.gmail.com>
Subject: Re: [PATCH v5 2/7] pmdomain: qcom: add CPRv4 power domain driver for IPQ8074
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 14:12, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pmdomain: qcom: cpr_ctl_disable() does not wait for CPR4 busy
>   bit to clear
> - [Low] pmdomain: qcom: cpr4: cpr_get_apm() reads private
>   dev.links.status field
> --
>
> commit 1d959d7348ae8442959273e6cec4e8a7b1731b9c
> Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.=
org>
>
> pmdomain: qcom: add CPRv4 power domain driver for IPQ8074
>
> This commit adds a Qualcomm CPRv4 power domain driver for IPQ8074 that
> derives CPU voltage corners from SoC fuses, exposes them as genpd
> performance states, and handles closed-loop voltage scaling and array pow=
er
> mux switching.
>
> Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@l=
inaro.org
>
> > diff --git a/drivers/pmdomain/qcom/cpr4.c b/drivers/pmdomain/qcom/cpr4.=
c
> > new file mode 100644
> > index 0000000000000..418090c787f91
> > --- /dev/null
> > +++ b/drivers/pmdomain/qcom/cpr4.c
>
> [ ... ]
>
> > +static void cpr_ctl_disable(struct cpr_thread *thread)
> > +{
> > +     cpr_irq_set(thread, 0);
> > +     cpr_masked_write(thread, CPR4_REG_CPR_CTL,
> > +                      CPR4_CPR_CTL_LOOP_EN_MASK, 0);
> > +     cpr_irq_clr(thread);
> > +}
>
> [Severity: Medium]
> Should cpr_ctl_disable() wait for CPR4_CPR_STATUS_BUSY_MASK in
> CPR4_REG_CPR_STATUS to clear before clearing interrupts?
>
> An in-flight measurement takes roughly 25-30 us to finish after LOOP_EN i=
s
> cleared.  When cpr_set_performance_state() switches to a corner whose
> voltage equals drv->last_uV, cpr_set_voltage() returns immediately, so
> cpr_corner_restore() and cpr_irq_set() run before that measurement finish=
es.
>
> When the old measurement completes, it latches CPR4_REG_IRQ_STATUS after
> interrupts are unmasked, causing cpr_irq_handler() to step the new corner=
 by
> one regulator step in the wrong direction.  Polling
> CPR4_CPR_STATUS_BUSY_MASK before cpr_irq_clr() would prevent this.

I instrumented the driver to sample CPR_STATUS, CPR_CTL, RESULT0 and
IRQ_STATUS before disabling the loop and for approximately 100 us
after disabling it and clearing the interrupts.

Testing on Qnap 301W (IPQ8072A) across 5051 corner transitions yielded:

    captures=3D5051
    busy_before=3D0
    busy_after=3D5051
    late=3D0
    late_steps=3D0

The following is a representative measurement:

    ns_after_clear  loop  busy  result_busy  irq_raw
    before          1     0     0            0x5
    938             0     1     1            0x1
    13073           0     1     1            0x1
    24271           0     1     1            0x1
    35365           0     1     1            0x1
    46459           0     1     1            0x1
    57605           0     1     1            0x1
    68646           0     1     1            0x1
    79792           0     1     1            0x1
    90834           0     1     1            0x1
    101928          0     1     1            0x1
    113073          0     1     1            0x1

It appears that disabling the loop causes BUSY to be asserted and
remain asserted while the loop is disabled.

Interestingly, the downstream Qualcomm CPR3/CPR4 driver also explicitly
waits for BUSY=3D1 and LOOP_EN=3D0 in its interrupt recovery path.

The driver already clears IRQ status again before unmasking interrupts
for the new corner, and I have not observed any late interrupts during
testing.

While these measurements do not rule out an in-flight measurement
during a same-voltage corner transition, polling for BUSY=3D0 after
disabling the loop appears incorrect on this hardware.

>
> [ ... ]
>
> > +     /*
> > +      * Hold the APCS device lock until the link protects its regmap.
> > +      * Check for an unbind already in progress, as device_is_bound()
> > +      * stays true while the core drops the lock to unbind consumers.
> > +      */
> > +     guard(device)(&apcs->dev);
> > +     if (apcs->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> > +             return -EPROBE_DEFER;
>
> [Severity: Low]
> Can cpr_get_apm() avoid inspecting apcs->dev.links.status directly?
>
> struct dev_links_info::status is internal driver-core state maintained un=
der
> device_links_write_lock() in drivers/base/core.c.  Reading it directly fr=
om
> a platform driver couples cpr4 to driver-core internals; this check shoul=
d
> go through a driver-core helper or a fw_devlink/syscon supplier interface=
.
>

I would also prefer to avoid accessing driver-core internals here.

However, device_is_bound() can still return true while the supplier is
being unbound, as the driver core temporarily releases the supplier
device lock to unbind its consumers.

Furthermore, device_link_add() can successfully create a link to a
supplier that is already being unbound, in which case the link is
created in DL_STATE_SUPPLIER_UNBIND.

The APCS mailbox driver owns the regmap used to control the array power
mux, so its lifetime needs to be protected.

I am not aware of an existing driver-core helper that provides the
required guarantees. Suggestions on how to achieve this without
accessing the internal state would be appreciated.

Regards,
Robert

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.48=
2525-1-robimarko@gmail.com?part=3D2
