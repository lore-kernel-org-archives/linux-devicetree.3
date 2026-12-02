Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796210942;
	b=zU82cB3tJXuT6ZfAt8QKiVRuQZxc3v3saiDvHi6wgAIVZ6oJrykRr8EMZF3eW6gNPV9v
	 EVBcyZTSAhRLgiAG7pANXJ0FwVBmenRfN/YBleHCCbHtPE1QImrASKVXbXyY5iGgyMDn+
	 LI8MlEakuGwy6Vr+x1o0pd16BP10CC9HQd3JspB3kL2zwWUFROb12NIO7BWLFopiORA36
	 TX62l/dZUBkI5feZG15i0hCZVV7NsYyeBYe8BcBK8jIFiTiuoa0IkcpNbXlTi61Hho9/Y
	 aN0AfSXI7xCZ4cUaDv5D7lbU67G9N3j4n0BKLSRgkkWITwzXg6qJNPvWVhP4sMVRuaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
	b=AgRXTBIqjV27lnZmvJTHsl01D+YnjF36XB/h+ugDw+qtPG6EG27rrjuw16Xkef503Etf
	 5yd5drmJeocVRJ5KLIFi0xex+LM2ZRq2/Sv88vVLD6NX1gl+HaypLCxA07K3/9JqjR9Np
	 XXL3hV13iTa8Wv1fZhJL4393PVkqHkvmmitVL8iXdQOMS+pBzLQnRNqAylzcVU1fqi7Tu
	 9r/6ZSbQRUadKaZs6F9KZ9yVyCWuBEuYDVuF2Ju7iVHZ1/SBw74FAtQyvRtvEo7UWbZnI
	 Tm5IHWvGlq22DunVfKkTzGY0EyzD+7Cwi10FpegwlHY5SWqrNFA7nfvk7w7K/mER2SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAph8sC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CBC606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CBC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAph8sC5
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db8985419so3050194d50.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:29:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796210941; cv=none;
        d=google.com; s=arc-20260327;
        b=pcRBLLs1h44abNsIR8dhPIhj4hGB0wtjccNTEmhYVud7A5/MIOQZW9W5uDJCmgG/ML
         uHN1d9N98wECyITn9Fc4zOPxTTmcQ8km3x4zMF8JkcrsCX52Q5te6c7M6uhFxL5Ic20E
         akdz1rmU6dyAFoQ/gCMfWBK8DddVI50GS66UrohcH4rG/ohAz/j0acRYgxorsheJhrpF
         +1qZfpYzUvXRTF8Mp7auZW1LNIh2nqz/Hc7uUmnObusF7eGQz8smfS9ueCpg4416qLNF
         r7UMMA+V5Zuu80Q4UDqogyvvAzTTwLIu6HdRi2k316BSSLI409JrrQuJ9GcbrV41tEMT
         H8Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        fh=uS6SpTfnY0+mtzIyxTF7mP6pADhQIgaSfLAQcGiqrs0=;
        b=hNBZTfU2CmxMuerMjcZCUKi1k8dlBIwG0hkLQQp4u/y+UJHU6T6jnJZLWNVdbRHl2/
         jk2sIy0LU/6cho8f8AUDK66fxrUQiXHIZ4vmzNXdm56Cq4d+OHXeanYwi39623bkKgxF
         9ZfqCuAsMfAFFhFPXM3EYac9Zr5lcmlwLz97k5/Mn0EFLbg9VF5GgG7wQm9eNIT1klZq
         //IdNVAgBperBMkweTHilf1cdIVJflbl24LOhOl5Uda9Q/mS1jJQvWJeyoXi5oP1OSjn
         orCaGYOmCMzUc1frlp79wuROm5jQGOfyKH4NNLw5AzSn+kKeAyMB8lBcfNrxPPXyy+jd
         Yd1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210941; x=1796815741; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        b=RAph8sC5tJdwEalm24eon0y92DL8fVLmE8jN9bDUQ7OkxU6xtJxjhDTT0d6rY7sLYR
         lpR4FWytBcaXcDOIvxe+dcTwBvj7r4Ap8+FAnjW8MGDmYcXYdg6+iEJ+NOD1CrSM4fdB
         rCqHdt5LZl3+jg2095G9WS3ecsbbdVxcNfcuU3jHsYxqopDi1utE6buPBE1GiBiyvPXS
         t0TlSrusi67Rcuka1bIbYxo6m3O1FmnotUstq4t2jVUgiy85fErtOpfLfWRPoeaP9LE/
         pDESagWcSYU/tKR8hrmUpVfv/RQSt5V2BKsBZGBQM0u0c07rgfeJSPqItIDO5KOKMaNn
         BRmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210941; x=1796815741;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        b=J/zcc+grXcfk1vq+UfFS1elnkiwa91ER08mJsplZKFAOPHuo06UQPDVAJ6WFo2SI0R
         xr248Xut4lvLqZt+a6E8w4FD8If8bkBH13W19jjkjWHMoE+C7aBQzc0w7wd1v5Xkvh35
         sGATJMXxjNgCvs4IIgwym3Rh0VecfYtFVBztR3/re4z7+KPEXSDNnb+Zlb/AMr+V4Yu+
         bw41D83bHn1AzUtM3/Hlpzmp9sRAinXK1npVxU1CS0ro0nF1mvHBl9QCTdCIL4LTWZZ5
         hqq0eteQGL3XjV7Dg1oElruciCqBbq/FRu2EwsTqNFD3Y5jCRlBUr44+4etEgPp1riQB
         c54Q==
X-Forwarded-Encrypted: i=1; AL+hErE5ABeVtePw/R5kObrDPzs5HoP8X/q5JMThumym5hoRd5LL3I2pxDJnPLRE/juiIDbrZCHJ5REAzYRG@vger.kernel.org
X-Gm-Message-State: APuU4Z+0/mwuglTwAbJyuiaF+MghKqX9cNRx6BzphtOmghhKFWmx5nx9
	ZvNmwmc2q+wRVOcpbkwa8u/1UkQaR3X2C/DLZq/77L5q9oO1U7znJM7f+vLc8T8YR13jhp+VvZV
	dVpTRM4IRAFVar5OtriNHXKlMkxwb9uzFl2e5FOqKqEjy
X-Gm-Gg: AZFdTZfQCnTpSOjt+icFoSk9mwBySAX8xBfAEuWPW7FjCy7S9RyQ5xyvCzMLzl80YeJ
	B1TJb9A82VQNIXF+2HIGjvzYREVxQHaoMbTm6MlNd0oFUFSGVPylLhm/T6gLoay8SUbxT2El8zy
	4/PZ8BA8xkFF7DcMqDpZd2qZihjOR+s0hRsm7/hi3pwytiIQ8p6OS2koLe5uR2OGg+Bc5Qcajre
	Ym5B6YztSHt2yrRMUITqk14cbs+bg+mv1rGwZgWwqe+IRyVd6/uitjOFa4j4c4Fw4Cy4LrRTalH
	Rq2oakbh9uoFbrF4bPvFUm3zCerjjSCne9ZlRvrvmiIT3YlfyaqU81YHAt4AJ6yY5jw1GEA2IJl
	ph6V64+vsvbv4yeMiiFI9GsBmuL85fYvaKuyTmdG+75k87lGEFhT0PNPcxY6GeOnoMMKgBaBhDe
	KOqjVWWBqQmqQ9b97Mi2SA9FOCWGISEii+mrzVnaW9GGjkDisDQRrg
X-Received: by 2002:a05:690e:1187:b0:67d:b7ed:26cb with SMTP id
 956f58d0204a3-67df44c5c8amr20042737d50.84.1796210941008; Wed, 02 Dec 2026
 03:29:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-4-robimarko@gmail.com>
 <b20bc8cf-3e9a-4de8-95c4-28e2d78a36a0@kernel.org>
In-Reply-To: <b20bc8cf-3e9a-4de8-95c4-28e2d78a36a0@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Wed, 2 Dec 2026 12:28:49 +0100
X-Gm-Features: Aa3M54oDz4TCF9JQLW0aoC4trF4aMS0ugg-ZzINV5lG-9SvVYdPmoVRHrTnBFbs
Message-ID: <CAOX2RU5jVu1zge0UtE_pmVoTY=HTSXoWDZC5HeoA02OxcR4iPg@mail.gmail.com>
Subject: Re: [PATCH 3/7] pmdomain: qcom: cpr4: add IPQ8074 APSS support
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, 
	angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 12:19, Krzysztof Kozlowski <krzk@kernel.org> wrote:
>
> On 01/12/2026 22:34, Robert Marko wrote:
> > Add IPQ8074 APSS fuse corner data, ring oscillator scaling factors,
> > and voltage limits to the CPRv4 driver. Select AC or HK CPU OPPs from
> > the SoC ID and provide the IPQ8074 array power mux operations needed
> > when the supply crosses its voltage threshold.
> >
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
> >  drivers/pmdomain/qcom/Kconfig |   5 +-
> >  drivers/pmdomain/qcom/cpr4.c  | 120 ++++++++++++++++++++++++++++++++++
> >  2 files changed, 123 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> > index 7a38fca694e6..37cb042add1d 100644
> > --- a/drivers/pmdomain/qcom/Kconfig
> > +++ b/drivers/pmdomain/qcom/Kconfig
> > @@ -25,12 +25,13 @@ config QCOM_CPR4
> >       depends on PM
> >       depends on NVMEM
> >       depends on REGULATOR
> > +     depends on QCOM_SMEM
> >       select REGMAP
> >       select PM_OPP
> >       select PM_GENERIC_DOMAINS
> >       help
> > -       Say Y here to enable CPRv4 voltage control on supported
> > -       Qualcomm SoCs. The controller uses ring oscillator measurements to
>
> I do not understand this change. You just added these lines.
>
> ...
>
> >  static const struct of_device_id cpr4_match_table[] = {
> > +     { .compatible = "qcom,ipq8074-cpr4", .data = &ipq8074_cpr_desc },
> >       { }
>
> Neither this. So previous patch had empty table? What is the point of an
> empty table? How previous commit could be a functional solution?

Yes, the CPRv4 driver commit itself is not functional.
Initially, the CPRv4 commit and IPQ8074 were one commit, but I wanted
to preserve AngeloGioacchino-s authorship
so I split them.

Though now I see how its confusing, I am open to any ideas on how to
handle this.

Regards,
Robert
>
>
> Best regards,
> Krzysztof
