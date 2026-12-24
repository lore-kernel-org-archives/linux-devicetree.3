Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131891;
	b=heqPlI8jwuEOJmgAJ8AMVE8DMPXL9/mNLrgsRdmblHj7BizAPD+HAI3VNgE9RWxrYDcS
	 fk4lp5w5J2kNo0MSl0+LIuDSsgQ4DZeDvbEzF7qAYStUGzbqXovOWPF6AS0SJqAGz2aSu
	 fKeMHpj3ZaNVbPdaAAdxyoxhbWHPvQC8lv0eLcrcyr/iVvVq+EGcRe58wGbh+QP33/R/N
	 dyyHbXFrrpwVyId1oeEqwcRLBqlPbrFda1gwGEYIGS9dkX0W6E2B1T6p57FyZBngazH/2
	 2prOmMdw3ljPez66ucQldwqhIG3JEcf7F8Vcl6Hw9g6CCQ6mqe6XyjZKxe1CWCgfcDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
	b=oiyLcB3/qq20kIpDzyXU0NDJtD6XqQ4lWHJSBwoJyMj9Q8p8sn581HVCegCJ324fn1TF
	 WA8JnOk6gL1X/cQWVUrl69sEqkysMO0i+UxTAOj7f+orrGioA4xTcnHFv2JV10RoKrCBF
	 axrpEEiReVEDbIQ6iAVTT5Mq6iWxo3YmMdsPQol4dJzDPHnFnALkELweh2hAGJG19aWyd
	 kVE4zFzpcagoU6SapQ0r5KRdk4es19PesqNWiYHXr+tMLGI84YFM31YL8NOyWlU+cnJzE
	 TJxO739zWzpXurL0BdAk4ZAWMRZGuoryQf58rItORx1gArh8b3VgYOrezwjFOvf8/nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuigXWcs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E05606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 17:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuigXWcs
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d26094beso25412207b3.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:04:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798131889; cv=none;
        d=google.com; s=arc-20260327;
        b=YAU+gnD0iO7JmOeP1S/n4ha3aFR8v4HDGlFAic2vhKFDy4DXpd3oyQ4Gn9oC3Q3ju/
         zD7Chpav82/G0YklvR0UM+17EhlomdZ7o66nWLqtEmQZEtwAk2HtXhcY5NLziSGtZZvm
         +wyft/qwVyAX8CVp879JyxpwaU+JbFsNs4dPaoWd9wClH69j/0dCyFXhkYhK877vj1cQ
         tz9WuLugE6jTvjNBX/w1a8CZ9miB4r6iQmSC6KOOqyni0Zh8NP0aMHFttTxSWrZ4MulU
         vDURgrNa8bGay6HINhDazlGjKU32AtRGaNpoKwh7o4/IeYU74PePaf91caNUWXqESRch
         k3PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=UdQuuJUheayI59Qcn35qCNm65IvS2s907Qql0SWPYYXJ28ERqsL30w7Jf743fjFi93
         W6ey5+8Pug2IlZ67DLXOcC1UY4U3XkZessMl3bAHlRZPo1PtsN0mHMSHI+EQnjQXzipb
         IoNAJwjFy3FR3IUg7xDerG12SzSe8K3RGezYeNK9zUaUfC6VGhCNwuvDG1C5xHjF0ksi
         WIuTQCrsH8TVCaSaPq5omN9rpMqBGpzMlQ4WtTNy2EjUrFnhWUV4LzTLEQ/uYoFhDAky
         EM9HDCCnI4ykCqJPzb0RcyoKemI+4RTc/dOl0x7R5pExKed7fagdOqnk91MBUB3gAJRc
         ietA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131889; x=1798736689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
        b=kuigXWcsYoVPXdsPpunuOprjB5SMbPCAYD3tW5s9QwFPfYRm12jix5FgzHsmLNahdd
         hdR+W2M0QHwPZ4t82DebupDe9H5sbAf1LAkCNQPJXVogmyufSocJsq4OBPWitrTaQwBy
         EJAA02DpTRlmtc7hjcLwK1W4RFYN4ut+HFw3NsvkN7JTpe1VHpRWTp/F5UHuiISVzNRF
         HPAweI/PVPSvKQEnA/b2dUMyMQzQzHCHk3wZmrE6VHXBWVlGO7+OKwCfTa1vdoB6CLTP
         KTG8ujkjpuDrGCD4Pk7LlYiQhoBOIyceXLhHT/azY56U+pp+ki2HQveSQ/v42Ms5APFP
         +pgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131889; x=1798736689;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
        b=DQUlYuIHEHRlOBsn/DATipDXIlJ+kHeaX3EVbHa6EO837SsUvcNBD0/SnJ5Xq2V/sS
         9+nCG8b07JpkUmbrZSQroJYJ2gB+iN+Ktz4wY34VaPGHyB/XvsMDbHwusAGr66ZweCz1
         E9Q84ac3iil7q69X1LEKWK+XCp2Ji8RPiBnV9ydTOkMB7ID6VsU9df2hM5OBPZghe95x
         XDxfd3tpYYVWdCJL6JJsPMXF4GgT2JTHNR36mwz668oxzS0VJPJP2tsNeZM2EEP11yMM
         /zoqdM9F6PmPUwoS7T26y47s8Lpk2A9By89jY99J/Onyx17os2+28IiBCsuOZm0e+ajr
         hM3Q==
X-Gm-Message-State: AB4q+uECxwy64w9ebTsqWIy5St8ynnGpXXlI8o2Mt8k5bP8xoc0tjC5W
	za8DjNu3Qexn/nIn47HMpj0ojqBE1zeiqY9OjEi/oB2kDjGiFldXaS7bYh+ekZ99lNK1KKEHp5n
	u2zHt1wc539N0SIOXNF5E/59+cvmjJLWiCMF5D6ocNqz5
X-Gm-Gg: AZFdTZcvn+pvD6t1RK4jIop3/KBCQRNh9tzXLLv0XqLpOwR6EYDO5vw0+MVSeYVuiT/
	87QGoq/UQaPCUYYaEpeIcYukwTYVgZ3onCavWHs/vZWqdMtOXwX0ao5ZIz+GcTBJrC/q8iKsGKM
	Dy6vH+zKZ3MSAXstZ2v+ijXonhUHtiLK4Mozba7RrzqBALLLZYqU83qDTUZALutjFzeQRA66cyB
	KvRW1cty1dFIp7WS7yBzg3v886mlFQ5m9rwr2FAaR1riLgaepnjvRpOMxvkr0ltYdUgDhFJx6nS
	kuXOC/mvyV209ybULc8czdf+V+A/715ZS8N+fUILBeB7QWord5KeU1NCHHYxv9c5PUig0lqXfL2
	y3HSy6iEEmDFacYUCS9cWvwfRW5VVdOWE8SQrguNc2ohJJioCgghc+XL0b3+cCZ2HsccpeX9a7u
	m92aMruBfIbWAqYPfspAMgnJrfcyb877LqJ8mAR4FiTaH1CifMg54uB9hmrKK9pFKtzWEJvA4dB
	dc=
X-Received: by 2002:a05:690c:498f:b0:8b9:3834:15b6 with SMTP id
 00721157ae682-8b9383419a7mr11158077b3.32.1798131889291; Thu, 24 Dec 2026
 09:04:49 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224164554.970498-1-robimarko@gmail.com> <20261224164554.970498-5-robimarko@gmail.com>
 <sashiko-outbox-287548@kernel.org>
In-Reply-To: <sashiko-outbox-287548@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Thu, 24 Dec 2026 18:04:37 +0100
X-Gm-Features: Aa3M54raBKTRb9UOyD9UtucpqVZzOXjKMC_U1h43Fl372ALcSoDsRyNPyNEZxWQ
Message-ID: <CAOX2RU7SSBgBK_KNyDHuKPfT4KzACMzE_R-Ar+dq0wm1pUTCRQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 at 18:03, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] cpufreq: qcom: indefinite probe deferral in
>   qcom_cpufreq_link_cpr()
> - [Medium] cpufreq: qcom: qcom_cpufreq_link_cpr() breaks IPQ8074 DTBs
>   without CPR
> - [Low] cpufreq: qcom: private links.status access in
>   qcom_cpufreq_link_cpr()
> --
>
> commit ef751649876f02ced3dffd7c1244c0452123d4bc
> Author: Robert Marko <robimarko@gmail.com>
>
> cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
>
> This commit adds a device link from the qcom-cpufreq-nvmem platform devic=
e
> to the IPQ8074 CPR power-domain provider before attaching CPU power domai=
ns,
> so CPUFreq tears down its attachments before the CPR provider is removed.
>
> > diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qco=
m-cpufreq-nvmem.c
> > index 74abb3f47081a..eaac7e206ac62 100644
> > --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
>
> [ ... ]
>
> > @@ -471,6 +473,7 @@ static const struct qcom_cpufreq_match_data match_d=
ata_ipq8064 =3D {
> >
> >  static const struct qcom_cpufreq_match_data match_data_ipq8074 =3D {
> >       .get_version =3D qcom_cpufreq_ipq8074_name_version,
> > +     .link_cpr =3D true,
> >       .pd_names =3D (const char *[]) { "cpr" },
> >       .num_pd_names =3D 1,
> >  };
> > @@ -487,6 +490,44 @@ static void qcom_cpufreq_suspend_pd_devs(struct qc=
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
> > +     struct of_phandle_args args;
> > +     int index, ret;
> > +
> > +     /* CPR cannot bind without PM and the CPU OPPs require its voltag=
e votes. */
> > +     if (!IS_ENABLED(CONFIG_PM))
> > +             return -EOPNOTSUPP;
> > +
> > +     index =3D of_property_match_string(cpu, "power-domain-names", "cp=
r");
> > +     if (index < 0)
> > +             return index;
>
> [Severity: Medium]
> Can this break existing IPQ8074 DTBs that do not describe a CPR power
> domain?

No upstream IPQ8074 tree has CPUFreq support of any kind, so there is
no regression.

Regards,
Robert

>
> Commit 0b9cd949136f ("cpufreq: qcom-nvmem: add support for IPQ8074")
> enabled CPUFreq on IPQ8074 without requiring a CPR power domain.  With
> .link_cpr set unconditionally on match_data_ipq8074, qcom_cpufreq_link_cp=
r()
> now fails probe with -EINVAL when power-domain-names lacks "cpr" (or
> -EOPNOTSUPP when CONFIG_PM is disabled, before even checking the CPU node=
),
> disabling CPUFreq scaling on older IPQ8074 DTBs.
>
> > +
> > +     ret =3D of_parse_phandle_with_args(cpu, "power-domains", "#power-=
domain-cells",
> > +                                      index, &args);
> > +     if (ret)
> > +             return ret;
> > +
> > +     struct platform_device *cpr __free(platform_device_put) =3D
> > +             of_find_device_by_node(args.np);
> > +     of_node_put(args.np);
> > +     if (!cpr)
> > +             return -EPROBE_DEFER;
> > +
> > +     guard(device)(&cpr->dev);
> > +     if (cpr->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> > +             return -EPROBE_DEFER;
>
> [Severity: Medium]
> Can qcom_cpufreq_link_cpr() still defer probe indefinitely when CONFIG_PM
> is enabled?
>
> CONFIG_QCOM_CPR4 is a built-in-only bool option requiring QCOM_SMEM=3Dy,
> while ARM_QCOM_CPUFREQ_NVMEM allows QCOM_SMEM=3Dm and does not select
> QCOM_CPR4.  When CONFIG_PM=3Dy and CONFIG_QCOM_CPR4=3Dn, the CPR device n=
ever
> binds and qcom_cpufreq_link_cpr() returns -EPROBE_DEFER forever.
>
> That leaves qcom-cpufreq-nvmem on the deferred probe list, retrying setup
> on every subsequent driver bind while suppressing errors.  The same occur=
s
> when the CPR DT node is disabled or fails probe permanently.
>
> Checking of_device_is_available(args.np) and returning
> driver_deferred_probe_check_state(dev), as __genpd_dev_pm_attach() does,
> would bound deferral cleanly.
>
> [Severity: Low]
> Should a consumer driver take device_lock(&cpr->dev) and read
> cpr->dev.links.status directly during probe?
>
> struct dev_links_info and its status field are internal driver-core state
> updated under device_links_write_lock() in drivers/base/core.c.  Reading
> links.status without driver-core locking while holding another device's
> lock couples this driver to undocumented driver-core invariants.
>
> If atomic supplier-bound verification with link creation is needed here,
> would a driver-core helper or device_link_add() flag be a better fit?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164554.97=
0498-1-robimarko@gmail.com?part=3D4
