Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011431;
	b=o6F1RU+CQePYKJIiXnlugUATS2TsbsuNX8+bTqMrPt/HOw21BtPBkb2JFPyVl/KlOeYc
	 6t02G5rPaUrs640/e8Es94S8xXMfy0i04IYjk397YF9rrorXFaBNeG4EyDsmqt0KePs/p
	 wn9XE2xkaYwFI2uK1FoeoR7TgNsTLT/PEaPSOcYgAJefzWPTXDM3m+nP8DpFeqBgfrNSV
	 UAPQ28qEpS1UzCbfrOSLdIrz41mQvMWAdFFH0JVnYdK1EmnMq1k+mgU+y0MZTXgAdc6uL
	 w543RWMZpTUCYZlwmSL3CHSd66Iu8TQSVIkpqiTEfrqV3j5hLqnnReJamBUDupT7tgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
	b=SVkhNsPZDDKzoV8NNwWkBmmu1m6XA5LKnk0nAkZsBDJq1RxJEPL3IrsiUGHqVC/SIrvb
	 ONizjiPix/EOinh5seOySPofcyL8Ihia5O2h+j2B9wKS08+vzXgPUnomhI1hrErHG+yHS
	 lRFJGB26UAu71M+oA8LrxTFJHyUPeMAUM/TsmwjqtStatLRUAIX+ONl+kYIUG7Dh5yOUD
	 pKhV1TFnwfoTBs1/zmCbsTsOmOnfXNDg+bkGjToyJMkpYnxj8jPeT1PIp+/MJcjQbggww
	 T8/9p/FuzvaVDrBbyQexk5SqLHOwYzQhARSLRPmUQhT9y0gFr75q7jQudoUFd07r2VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b678aEXJ;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D24606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D24606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b678aEXJ
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so1999355c88.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798011429; x=1798616229; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
        b=b678aEXJBnMuBYM1n12+pfF63jjgdkDIuZmaeQdsT9y2leg0dR6goPeqLbqMBS4x9g
         JjwXI5aSup7CNXLlzTOcdfgrOCPyGaZTwVmB8NVJad/evyEeCY0MS94uxiaYeKchOzJc
         5OhI9LlytWxkFSgq13qNdcI5CuDPXyEa4Rn97e77NtgEtTdLBaBVTM2bDyqxGXuvrOw0
         omKOd8pxaZgfULP4u8vmNU0lAlkrpc4F+rJxVoFJ7BuM5bn/QpgtDzBgnZU1vlqeQ+lS
         aUmiqqF7puPzANSmScKfioBThQjFIpn2IBFk5NAFmQ7RPaQHzMLaxvd4pBsRSwQOi1px
         A2ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011429; x=1798616229;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
        b=ID+9cxWYvXIgmjmT1NdnAbzaU+mguSI1db1z7euvB+1zOSeJ9rZ25KH83JL0kOtdo/
         THSd3/9zDCEXsHwOxZwemzumw4+d0/NH0hxhabLHayyO9hi2o4GJJgTwAP/QEEAHjfQJ
         zZN06TY/cAn79EZAextgeA8IYK2v42MsM7S9JmoLwsdmyxFKK2kztdAMEZA0C0t6EZ3z
         gTpTqZtWTHbIXfPFZBxRmT7MDtXNQpIhyq8P6PUkm0LLWGPJ9Lxrf0HooSLzhuOZn933
         PGmrcLnWX/qFqGBUD8Tg2flcFRXvTrAtKI/apeUg9ELeuzrP2K25Hwa8sezpI9ZRwXZq
         +hvw==
X-Forwarded-Encrypted: i=1; AL+hErEqx0F8UdVQEGKnbHQhKjbsb8NvvYQ2W3aLyXIa9n4VMHvz20UZYTho3qqYhjLT7/5PSu+dh2sR/+8Q@vger.kernel.org
X-Gm-Message-State: AB4q+uEVDmCUqAVLA31MzLUf03hLVZvKpTemNW6eraXzYS3SKIMkBObv
	xAIzpxnfG+9XCB/VwN0+RkzRtOsQA4wULGlwnm5tiMVEIs4uESJlnWXguPidVzILKmo=
X-Gm-Gg: AZFdTZdutz7VLFLACMVOIwN1DwSDMPEmtVq6MDwySuzMmb7vKM1As+6bnTeHtsZMVKu
	lvz7C+G46nzA/w601WYpAoZ1fV1JVlZhJuj8q28eyZsH96/fuZZwHYTdKAAMiWJ3xN1zAYR4+cB
	5u7fg9a4ekT8PMugdS7n+2+iFxXbF5HaYgEQ/QuyArzjpaEIwODh6Bfc8R8Pb+ui4GeJk2pQVlt
	h+UIPIVJ1kSXLP5f0Uyvfc0kSMXN0bepSLT3eyAjz9EreW4Qxu28+rFuAWY0zAnaeMBx9i27hIG
	NipofF0LgOp2KTAJS9W384JIWi2UsePe8tT70q4HcWcK9yQnpo40o4oaSz0g1YCVeXSbtJTTZyn
	x1gviXoKaiG47U0YRBAlxcSXUi60XbbrJr2N5P4R8AgXuRZlVdVpm/GbQMkNrdAksrPJNGMmSnD
	l0fDi1dd2vOEKyxts/p7/m1wCC0iE4Hx3wHZCFqZawogcn0EhBvtzM64NQpi4lcPK9hfWfb7L7X
	vT57SbXvsLRMQcWdwpN58f+30g5rvsvZHqjIjEwBL6LWXtXQDBFoXV0sfyELsQNEIjo3+xMyGOU
	e3mFnHyk9lKyxMA/f68obTKbC+lzUqj8pUttL8G6bR9WUyPJ6ZaH
X-Received: by 2002:a05:701a:cc5d:20b0:1b7:8a24:edc5 with SMTP id a92af1059eb24-1c9b7db193fmr4352520c88.23.1798011429005;
        Tue, 22 Dec 2026 23:37:09 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm42225304c88.10.2026.12.22.23.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:37:08 -0800 (PST)
Date: Wed, 23 Dec 2026 13:07:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Robert Marko <robimarko@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
	ilia.lin@kernel.org, rafael@kernel.org,
	zhongqiu.han@oss.qualcomm.com, ulfh@kernel.org, lgirdwood@gmail.com,
	broonie@kernel.org, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v2 3/6] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Message-ID: <ayt6ITnkqgUsJtr0@vireshk-B250M-D3H>
References: <20261222191825.1086039-1-robimarko@gmail.com>
 <20261222191825.1086039-4-robimarko@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222191825.1086039-4-robimarko@gmail.com>

On 22-12-26, 20:17, Robert Marko wrote:
> Attach the CPR power domain while setting up the IPQ8074 CPU OPP
> configuration. The existing SoC ID filter keeps AC and HK frequencies
> separate while both speed grades receive CPR voltage control.
> 
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> index 3f933a434526..74abb3f47081 100644
> --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> @@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
>  
>  static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
>  	.get_version = qcom_cpufreq_ipq8074_name_version,
> +	.pd_names = (const char *[]) { "cpr" },
> +	.num_pd_names = 1,
>  };
>  
>  static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
