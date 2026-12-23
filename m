Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058498;
	b=Q4UaB8anF8eGWqcKWqyMXKBpgHDyEuZiH8kSHyyuPDfWw98EkN+5No7RH57iON8X4Wx0
	 L/IPBX9pVGHaMy3ilWF/0pRM4f8oE/vnj0d4tmdPUWl+e9wuNdqDjjLcUNVTckrXofHEl
	 lmhsM14mCAeTqtBEyoVc07/wEYjEnLh13rhejwIKQ36gTBJbueTCWIROiYhkxbnTqG6yn
	 DZ6biyjX6vvJ3MLYU8N5RVx/x6Mkq1skKJz0DaB6us+fuF1bHH1UGG168IHt7g5tDi6yT
	 zSvkp1uzSePobaflkaTgVWLJ8F0/iDUETR7r2pLRdlcSUM7s32N1sxl+L1pB9s1nzfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
	b=sg2HpwRzJ8Vtz3Srj81UzvKrq1UPjY0eAdx341MQth6uQ1COVCn+NI6Ym0EKYiVw2e4l
	 +4GEDROwYp9MCWoff+Lp4R/mbvAb7A6FMUgmgmi8CX3URHgjL6orrr8xcW+Wds2AjN0tW
	 V3c0fiAOzbx+KdI6vWHrVCzgcEVCQDv8KKzUIab9tw/gGl3uFQDslb8jqaD4bhpwgZiqm
	 yraxCVJ7wf5FIzTs6FgWuyEKhcONw2+Io87JL7vwSfxVhg+eTrOhKLI95eo+IHNjLTn5X
	 iBWFtBOsO8MF0R35lJj2LX7dMyRRAyydytrriff7Xyn21zs4DSbes8bjvZflrFxFQUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbCIMo0d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A2D606A337
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 20:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A2D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbCIMo0d
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681ead3b7d8so2059562d50.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:41:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798058497; cv=none;
        d=google.com; s=arc-20260327;
        b=nhxsoHVznbxzyqET1hLgQ4R9snkh8n0Nmb9Wk4r4jqMnPr6PmXTfP23eCT+V1cTzqG
         NcBDUCivJq6YMMjIOk96Qm0YlXUKaGFXHH007crcVhjFkyUM//9ziDmc/pMgfrigLG/y
         qFQ2Jxy621q1FnzcWTM4hZsoAj4JEYdDyebdMxVV+1GyCVES7StOEHwNtWhc8EPA74Ku
         6/Bi/Myc+Da42H04nFUZgU3n3GT3jVy+ThM2CeXokPCWeGywYaC1J5lGefBsD8KuR2Q/
         x5rUwydZJ+JYEhqu/fOhaPPuGb4XDfFZwa8TInPwAQRk+dWA9EuaTREZ1riYKorxo+h7
         7CzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=WqXfI1+lr+JdTSgTII5O4hsq7xy188BV2iFyv8i3/hSeGKUAk6bxKVpu1z/5gV4MeT
         YzaP18oo3zLGnwldr+hJo/ih0k0BZ9sm4SnkL1QPRZ5giv6lvcc5zwE3h5BXDNzs9Vl8
         hZhL+JICBhj62mhpTssp520J8Kf0TlQf5c+774Z4LwVPBHI0/x11vWF7/ZwkO5CqN6ZO
         L6eTbIN7oaSJS30+yX30fkP1mrYmiVMATqjsA0rEisQMbD6bdz+gh7sHvhonwm3M0W3O
         QoFmnGaHNPBKhne15APBuha/OAaalp01FmD2FJAQM6YFA+eBajVL3GJsHIhhg6M2vYrm
         235A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798058497; x=1798663297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
        b=qbCIMo0dhS9wbrGSGmd2kJJ/5lraxAi3CFOumFwhI4Y6Hvn9UgFxIfouq6cTA9A7hN
         neKQAPp0KPqC+uyqd1qsEEqifpRwSOl6T+/ok6aZ+5Dc5F+mb2NzBgJMY+2mP50MBJg+
         ttBs22VAMPRG0XIQbakkTCqpg5wJiL/2Bf2ex1xwKAKQp38Nc8SjNX9zPxCE3HVZelQ3
         eWNPNSGZhOl5N+7JL39Kue3GYEc/z+Ajd5TQGoVmimM1cSX26EYNCRMcg+vS8ALJ3cR4
         DNL2Qeac12stL+RISsQ74K3TLALMbCa55ETHr2vKlK9sLSUQiSKj3T9G7/939OsCWqhj
         vtZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058497; x=1798663297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
        b=slxKydx521CZRfq5cTE2AlIu0XU8ZrEjAuDrnWO0kJXwzzRFC4j3XSShwAnnsCc6V8
         C/3ZZGfRjjyOhg+ymab1w5cqZT7GhwskBFJJE+/UxPazYEeXRLXEBNoH0LKSmlxYKRFI
         CD7IQXrR/r6J/8IVqico+mGTYGZWkGN3PSp5mMEw9dYCZfKVqrNBYUxza37IS8oICBpk
         0Wzbe/C99Mz4WwjVGJdGfNS+QjoyR/RqaV9hIkGh8DDhgbjc5Fa0ApknLbskw/oDI3hr
         sbQPI1sGc2yoej8WQMOjRXFAhS4lrv5OJn8YD8ub6tlJddb8QD5Qk0o4Vwz7+D1Wym5h
         Ff+w==
X-Gm-Message-State: AB4q+uFcwfMBcOkmQVM8vQFQz9BPwCUrtzl8HLrZzjQtcgj1WFGxVqM4
	ygU9jeyF0W2qFE+elBbKC+egAIUTcw1L1jctGqgJ2PNwWHTWIbkL7NNX33IgZ1sqlfcvuIfeYxT
	1611EmCa74IT2O6fyh3iG2fqMf/0EA89RM/CG5xj1MA==
X-Gm-Gg: AZFdTZfatX5mQZAAd8LKCbYNmAHBJdWYPgFsrBpdUskL62ZArg4+Q45gAmklIfOK4fA
	UkjgO5eaF6PeSwh1EuXLeXMl/DXQrxZxXqfQb/QaMD18w1mHAN96PvrDKtzfxssRc67cDve50xk
	rQ6uBQZrWhhNa2e720aH8XWO/jvG8S9YpD7UlYnPIyNm6LHfgQvxvkguju2wLF+6jSs6yWYfeiD
	KQFzs0RgoG5++gOkGGTcQaYvgrmCXRIRov5rN2IRJWApPrj+ygsnrZ4Mm+RPXY27qmf5pda7qoB
	7dHhMunNEeBCaKTGFmA4wWLrXTRetB69qU8jdTKoZMAJTqEZyxOANRAtCcVXYwfXunzCUg7+h/U
	VSC1y03UcQ28Pd0T6W1ms0OuVr3n2ujQZN9pLnkdPTPn22lBJb9xzA+nb29U+aRBHb9zai13ONH
	LWoLi3yH8C/8VKQwSr2I+mQsN3tEorCUwSXPZUMWjubI5r/ir1mvGxlK8glcu+zDHLb72bHQnhd
	zc=
X-Received: by 2002:a05:690e:4814:b0:680:98f4:7a75 with SMTP id
 956f58d0204a3-6820eb1d9c0mr1451380d50.26.1798058496857; Wed, 23 Dec 2026
 12:41:36 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223203117.1652562-1-robimarko@gmail.com> <20261223203117.1652562-4-robimarko@gmail.com>
 <sashiko-outbox-286579@kernel.org>
In-Reply-To: <sashiko-outbox-286579@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Wed, 23 Dec 2026 21:41:25 +0100
X-Gm-Features: Aa3M54qzVELXSaTfVKzFUynW1Ry_XWXTPzdlqhCECR57rnohPBMctZlaLslBlMg
Message-ID: <CAOX2RU4pWfkH=fY_GTSa=kjEbYtS-E76xy5TwMqYG_QAO+Nnwg@mail.gmail.com>
Subject: Re: [PATCH v3 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Dec 2026 at 21:40, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] cpufreq: qcom: mandatory cpr pd_names breaks IPQ8074
>   qcom_cpufreq_probe()
> --
>
> commit 600ff3ac17433ddfc179a8276b693d2f77876f03
> Author: Robert Marko <robimarko@gmail.com>
>
> cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
>
> This commit adds the "cpr" power domain name to match_data_ipq8074 so
> qcom_cpufreq_probe() attaches the CPR power domain when setting up
> IPQ8074 CPU OPPs.
>
> > diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qco=
m-cpufreq-nvmem.c
> > index 3f933a4345262..74abb3f47081a 100644
> > --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > @@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_d=
ata_ipq8064 =3D {
> >
> >  static const struct qcom_cpufreq_match_data match_data_ipq8074 =3D {
> >       .get_version =3D qcom_cpufreq_ipq8074_name_version,
> > +     .pd_names =3D (const char *[]) { "cpr" },
> > +     .num_pd_names =3D 1,
> >  };
> >
> >  static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv,=
 unsigned int cpu)
>
> [Severity: Medium]
> Does setting pd_names unconditionally break qcom_cpufreq_probe() on
> existing IPQ8074 DTBs that do not declare a "cpr" power domain?

No upstream IPQ8074 tree has CPUFreq support of any kind, so there is
no regression.

Regards,
Robert

>
> IPQ8074 support in 0b9cd949136f ("cpufreq: qcom-nvmem: add support for
> IPQ8074") did not require power domains.  With pd_names set,
> qcom_cpufreq_probe() calls dev_pm_domain_attach_list(), which returns
> -ENODEV when genpd_dev_pm_attach_by_name() finds no "cpr" entry.
>
> Probe then aborts without registering cpufreq-dt.  Because qcom,ipq8074
> is in cpufreq-dt-platdev's blocklist[], there is no fallback and CPU
> frequency scaling stops working.
>
> Checking whether the CPU DT node declares the "cpr" power domain before
> attaching it (while still propagating errors such as -EPROBE_DEFER when
> it is present) would keep older DTBs working.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223203117.16=
52562-1-robimarko@gmail.com?part=3D3
