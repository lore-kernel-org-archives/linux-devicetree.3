Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895317;
	b=xPJm7yzHs5fiM1Vf6Tfc2oT0yrKfkaMzo+BQXwXd1VTgacEWkxFyvAoLySgQ5mYf72DH
	 3aV8WgIEHUIIFGs+N/t7KmjFnrM4bCA/nguH8gk0CGAkGCVoI9twM5d9MkTIslgsn6A1s
	 hj2R5TIT3e2qs4ZJVDu9W7iJLuZz4ecCAiIcw7iSpyBFgyXVU03sNKfbVs2hW9YD/5iTd
	 bERXLE3x9uYlKuj96qHKT+8kSbinOSt1P7WgfzInbL3/XxmzT1FrDZ7pHvgOFsz19ucjL
	 gSlsUQLKz7fjir75PGsboHiPCY82ST+VaF+cfR2fegTLCoePXDfQuheT1X+yhPAJjOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zhFz3EfGoKJADDSuJqM4c0iUqKeTDnZ0Dxnusljuphk=;
	b=f8y7eoroA6rp9dBlknS2ZAMOyruQs5RajV8njHA2Kh7vRwl5iI2zulB7uKbdNCW4C1Jn
	 DfoJ6ZX9cNkN8poEV7cmueLakAATXlX0CpV/s+KlhJnnjIBVsXUWR3uBTVr9jzUczhFuH
	 AQPPdRK4lsqhEiTGYsNfJS+YHKwEjvItiEuasPohd1jXGeFvIpWVFWsVv7Apo3ElzIXAY
	 cdl+MFYK+JHWkIUOtpfP4bVFV5pnVfM7Hv9zhmBT7kM/Ii++IBogPM5/pfbltARkKoXgm
	 hPQ1tnF4LO6nD/7vq9F0THJ/DFd1F32wEgXbhQpeRTz6uG1UIy6ubwJK2IWGGrfQybg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6ek7B+C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0905606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6ek7B+C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5E81F0092B;
	Thu, 10 Dec 2026 09:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895316;
	bh=zhFz3EfGoKJADDSuJqM4c0iUqKeTDnZ0Dxnusljuphk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S6ek7B+ChkVWfi2UEiMDZ9KRwHe943sIr4BaoMvlwGOnXphuhwee/m5PiJzDkulyz
	 NtWjWidgo9cWnSXIDRLFvpj8eGchQJWf4riVSlx8gLanQ+GKUZVbcEysREvUAlG1XJ
	 8ODSsxUubvFo0w20Fw/v9rZm4e4XJE+MltzdUxvYrL+V8F3vcdidIJLOKgCuNaLIp5
	 ZCUKK76MxINHytm7OubjjPaHU5fvygkPElFW5vbAZbTgg9nhMip5uVMDX6YtRqmeyg
	 sWz8wj6GRcg9WaFCbvNDNoccuVD4FKQF5Y5aYfrpAvj/uKnTa2GKqTZGFs1KPcRDb8
	 qIlJm1qkgerHg==
Message-ID: <sashiko-outbox-260685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 4/8] qcom-tgu: Add signal priority support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Songwei Chai" <songwei.chai@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210092122.288828-5-songwei.chai@oss.qualcomm.com>
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-5-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:35:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] qcom-tgu: tgu_dataset_store() silently truncates >32-bit values
--

commit a259b97b3577e60d8b05daa0f58ad30b668d2984
Author: Songwei Chai <songwei.chai@oss.qualcomm.com>

qcom-tgu: Add signal priority support

This commit adds sysfs attributes for configuring per-step signal priority
registers in the Qualcomm TGU driver and writes the staged values to hardwa=
re
when TGU is enabled.

> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> index faa2658cdedbf..c3cfd0e1e009c 100644
> --- a/drivers/hwtracing/qcom/tgu.c
> +++ b/drivers/hwtracing/qcom/tgu.c

[ ... ]

> +static ssize_t tgu_dataset_store(struct device *dev,
> +				 struct device_attribute *attr,
> +				 const char *buf, size_t size)
> +{
> +	struct tgu_drvdata *tgu_drvdata =3D dev_get_drvdata(dev);
> +	struct tgu_attribute *tgu_attr =3D
> +		container_of(attr, struct tgu_attribute, attr);
> +	unsigned long val;
> +	int index;
> +	int ret;
> +
> +	ret =3D kstrtoul(buf, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&tgu_drvdata->lock);
> +	index =3D calculate_array_location(tgu_drvdata, tgu_attr->step_index,
> +					 tgu_attr->priority,
> +					 tgu_attr->reg_num);
> +
> +	tgu_drvdata->priority[index] =3D val;
> +
> +	return size;
> +}

[Severity: Low]
Can this silently truncate values larger than 32 bits on 64-bit platforms?

kstrtoul() parses into an unsigned long, while tgu_drvdata->priority[] holds
32-bit unsigned int values written to hardware via writel().  A value above
0xffffffff is silently truncated instead of failing with -ERANGE; using
kstrtou32() or kstrtouint() would reject out-of-range inputs consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210092122.2888=
28-1-songwei.chai@oss.qualcomm.com?part=3D4
