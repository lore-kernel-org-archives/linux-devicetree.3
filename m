Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798465515;
	b=hflDFz6baZiSUgyyBVfTchUYoD7NR2qizIjwlpjMhXJWirRBsD+YUcrE4CcNrcIrcVTb
	 ySkoTRRNaO1Qf1d13CgecMNAz/lY1VoJ7fk///hrT6+jbxCNq/QusqEl+CbWZKMCWdt2+
	 nPFSbZr2cK6eCnoPck75Zx0jHl/q7o3Nzql3uJvNqveWNzNlsAgNqo5wrPERuRRWP7Z4t
	 G4vgCxmGZfCSrVlyqqqo6BkqGUTG6yhIMu2NxaCeh2P5u1R3lh36wVNrHsqPok31/e2WP
	 aU+FYB8S0JOWI/KcwqMbY1zN5xZRyEiADOY9fjSjBSnlY46mxoPbMYnITEjc+A8M3GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
	b=bnPv39cXPNE9SONvn42Bo3tBMr26UItkROvBPdoXUsFxSzj+b/XS4jpTvLky1Zf9ni6Z
	 61BBJ5UwDFSuw0ibEccCwVngAgIEEDQn5AYplsQeCeOG7u0zbjXyg/chYM9ObTVcmeEbN
	 GuyrJAqynWONIY/KzJi/s5HNXu7mVJZsMVOw4rbKs20dCa24BScf24ylQWpEaIkCN4YPE
	 JcJP5zE7JTVy4cICCYVTXU0qPCPIKSDgVmd2U8B9WcbZuhdmpdZpIrAo615yU9flH1Pwe
	 k3mX3IzzcjzzqwgI28UznInzel1LKvkG+oqJwgbiH3r18SujIvMsrQWX4LATF3skO/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u852vtr6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F0B606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F0B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u852vtr6
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7d5547177so42910397b3.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:45:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798465514; cv=none;
        d=google.com; s=arc-20260327;
        b=SruBYhDbovujrjMTLx/Qlw1UKvKtA/OZGYonbabhuShYw5V9DNvsI74mQ2VaVV/mcZ
         uwHk3t8F2hB/fvIS3aR0huG09/DTpVPCV/RFX+GFbhL6UL0zionk9Xh6qvQqCT7dgWTt
         bPtg+QlWj9Is5cz2CA3r7bVKGg1TqjFmg4/vqmN5UVDhaIPKm07e4nYk6JdIB5PGusN6
         bUF1Kal296OijL1THBHDvtdUjJaZUx/rUKlCL7lC4vYMzHMbBgqWWmEcUxCP7ZzlMC3B
         bB94KDttXmT+9swinCDwsabNxb83UDvPNiDiZRyGrgroYT65ovP6FwVexj8Lg/+Yo4qp
         m7GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=a0DMzcFJ1wBBC4buacf93BSJfhjIIwlNkxhxAdVYGq1a3QqA6M0LatGmoWEVdMREtP
         hhlb1dSazhzANsli93HyHfNH3MXgDZWj2Xpvmuesb5pSnP7wOG781lQpxNJAfN9wQxsc
         mCzsDGvpaIkAhwauvPadPNJA6wGsHs7jOMve4x52HYECUVaMxS0P+hL4peCszcMoW/f+
         Tm4tNwWNta2tlQ/aHW05U1ClMgK0yYhCggeH55LSDEyFl9rlfdh8Q331FvqhXkxohI7c
         76ox9fg+Eo9G+wE/jSSewuL+7anHf1yHraGhfht55g+NVvpuPZY63yb1TZf0XJYgVsDp
         rItw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798465514; x=1799070314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
        b=u852vtr6LO5arGzVtdmAXq22IoDdGUgiSWNQQrOfMWPQ2YfxZzoBd6OZrGfq/7UmJX
         OakCADJzT1RECrM1lsVeTl+SzVt6ZdSarYre1x43hOeXwqwWyxoL6DE+oKceoSCFUbb4
         uFBMFOGrPlUUx0bOiIttA9cuwPPHT2Kafh+pnQVwwbbJ1Yg0aucvNIQFdLkZXmEkHqaz
         fHlDVLZPL0MZ4ZlYCdBjmRO8JpXH8h6aWEU2z5oaPZpkv30+BxhuvQ/Zs1OXJcsEhRQd
         6dBXmo9OgKPYUePRXbI3VfpKvy8++jh5InCuNKZbnI7yDEYPuABdbJxbC05zui8yVMVT
         +i1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465514; x=1799070314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
        b=E4QZc2wMtLnRi34qMJECbuble4uUwqk7IWvFYpVDIpFUNS00pXGd/zUhmm5dZAXlfd
         ycsTNarzzn5psUSQ4yyRYoatjCA3MKm7Sgy4mINLHHw+jyGG7EUsIQCZ5zlkcvAQlmpT
         k4GcA/p46G/helSRFf7ro9eC9jGG/YZfyC+382pxczEr7A9h0cv1guSqTQsvVtQQmNip
         qFEdmNvlkKVJ46SplJ3pVRWLEeNbjZuIdiSQQgWG1VsUNWgjBR9kpB8RePEU+niIm0Ql
         TbXUu4K0eHKzcjxEw4sDDKjUSBbhmK4lgKXjjkPCmE5lbInCBxNmTp1njf7jg4Rrgfz+
         thLg==
X-Gm-Message-State: AB4q+uF12dtfx8vm9fqvo/9OVYT1YZdKZp0K3g2y0vZ7wcHOTizVGI54
	yFMYOVpfObKTqFXC687pz8MCFtxuGVG8MDR3BttfI11tD/1JusqKnBm7xRJtuMrK5ukdWQXO2ru
	dLsrttVTv/aNFwENOVIzlJr9O0Wp1jSU=
X-Gm-Gg: AZFdTZfIGTfpBrDBCPgVFdzx8f2acznNghQ9nmotKbxfJYN/VehM8EIeP9fpO0PH4x4
	CNFhEkq1t4uuX4u1X0ixxoQU2ylMjLRwl/Fo7UBnz+YXHFfvgJVx3Mk92od00AaOdiW6Bt0d0+s
	OomMWkdDAxMiBZ/opx07ickx5X3WsT//OOkkTX0xwn40hfmAb3Jo8shVBokgkyrVt/FIv4EskAO
	UzZ8d8tjx68KhJ7QAQrF4K2XHeSAK6pM0mGakE9oDEr/1Hyg3DiRfgQ4YLlBe21RtFOcb0TqAeQ
	9IE91Nc9zz5GfhzkhmR1z0wk5GnLuG4GiZjqoOj2/Ge81gLFFSkv4KgKAZvQW4WltGY/zcZPKBl
	iFJg1Tjx0bVp7t0vNhkSeEdPwoVZI386Hlw32NADnHIzHUTlGzPh4wh4MF0ub5ZPVg+EEkjVJLI
	2qZ9JQo/w/LYzzHRu5/1lfS+15pgh9oaYuMfaGG01F2DJm4+bc9GSwwHwIH55jVxlh6z+mxqxgb
	GU=
X-Received: by 2002:a05:690c:f13:b0:8b9:3456:48a4 with SMTP id
 00721157ae682-8b934564ac6mr35823977b3.29.1798465513534; Mon, 28 Dec 2026
 05:45:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228125528.482525-1-robimarko@gmail.com> <20261228125528.482525-5-robimarko@gmail.com>
 <sashiko-outbox-290420@kernel.org>
In-Reply-To: <sashiko-outbox-290420@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 28 Dec 2026 14:45:02 +0100
X-Gm-Features: Aa3M54p3jlmnmEgtuANGks3uAcdoFxYpKoAhhwhckX7l4IbV-RFdQkXqibclMlc
Message-ID: <CAOX2RU6Xu+RvHqgknnQwgoWjX=fFaG_V7b1r5j50-LXHkzi_eA@mail.gmail.com>
Subject: Re: [PATCH v5 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 14:06, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpufreq: qcom: private links.status and device_lock in
>   qcom_cpufreq_link_cpr()
> --
>
> commit d4929e54a970c5861d2da068c626e3953d009d18
> Author: Robert Marko <robimarko@gmail.com>
>
> cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
>
> This commit adds a device link from the qcom-cpufreq platform device to
> the IPQ8074 CPRv4 provider during probe so that CPU power domains are
> detached before the CPR provider is removed.
>
> > diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qco=
m-cpufreq-nvmem.c
> > index 74abb3f47081a..1b9b8c154a50d 100644
> > --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
>
> [ ... ]
>
> > @@ -487,6 +491,51 @@ static void qcom_cpufreq_suspend_pd_devs(struct qc=
om_cpufreq_drv *drv, unsigned
> >               device_set_awake_path(pd_list->pd_devs[i]);
> >  }
> >
> > +/*
> > + * The domain attachments belong to the CPUs, but this driver tears th=
em
> > + * down. Order its removal before the shared IPQ CPR provider disappea=
rs.
> > + */
> > +static int qcom_cpufreq_link_cpr(struct device *dev, struct device_nod=
e *cpu)
> > +{
>
> [ ... ]
>
> > +     /*
> > +      * Hold the CPR device lock until the link protects the provider.
> > +      * device_is_bound() stays true while the core drops the lock to
> > +      * unbind consumers, so check for an unbind already in progress.
> > +      */
> > +     guard(device)(&cpr->dev);
> > +     if (cpr->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> > +             return driver_deferred_probe_check_state(dev);
> > +
> > +     if (!device_link_add(dev, &cpr->dev, DL_FLAG_AUTOPROBE_CONSUMER))
> > +             return -EINVAL;
>
> [Severity: Low]
> Should qcom_cpufreq_link_cpr() be reading cpr->dev.links.status directly
> and taking the supplier's device lock during consumer probe?
>
> dev->links.status is private driver-core state maintained under
> device_links_write_lock() in drivers/base/core.c.  Taking the supplier's
> device_lock() during consumer probe and calling device_link_add() under
> both locks couples this driver to internal driver-core locking.

The CPU devices own the power domain attachments, while the
qcom-cpufreq-nvmem platform driver is responsible for unregistering
cpufreq-dt and detaching the CPUs.

Consequently, an explicit dependency is needed to ensure that the
CPUFreq driver is removed before the CPR provider.

The supplier device lock is held across the state check and device
link creation to prevent a concurrent unbind from starting between
these operations.

Checking device_is_bound() alone is insufficient, as it can still
return true while the supplier is being unbound.

>
> As noted in drivers/net/pcs/pcs-xpcs-rk.c:rk_xpcs_create(), driver-core
> discourages taking a supplier's device_lock() or reading managed link
> state on a consumer probe path.  If atomic supplier-bound checking with
> link creation is needed, it should use a driver-core helper or flag.
>
rk_xpcs_create() also accesses the supplier's links.status directly
and explicitly documents the remaining race with concurrent unbind.

In this case, allowing the CPR provider to disappear while CPUFreq
still has active power domain attachments can leave CPUFreq accessing
freed resources.

I agree that a driver-core helper providing an atomic supplier state
check and device link creation would be preferable.

Is there an existing mechanism that provides these guarantees, or
would introducing such a helper be acceptable?

Regards,
Robert

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.48=
2525-1-robimarko@gmail.com?part=3D4
