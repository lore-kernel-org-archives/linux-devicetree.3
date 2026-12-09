Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855705;
	b=nYVoH8cxPO9AR9ypq05jSxJMvgKyvEYWVEeSxqZSjhTmPReHAsl1i1JQqwgePjRNnL8f
	 /1K67VNQ44fpy8MLpQtO9EZjU/2aZnIaWZNsEmvSTylBblm7UkSggf009ydHW6wOmMZBT
	 qPxQRIrOGvKpeMjVk2IRaRPj5so2V3y+4juv7cUoPOAqTvMjxOTAJcf7KP8sAsTUtG+zm
	 34nn62Q8a2aWqe/4dF2DqlENUfPGE29Hk+DlegqxjQto7ThmL5W+qDqXI9SYLZJc/nxr+
	 tMcVcsFolhVJ5MqRwCH9uR3PzPF1xJY7p6t77Q9qR1Rrpd83cNEXvBmFv4L/mhu3zkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xcjYabnLOZzC6kqHai5zkLLDp4SkqgYQuFWIHf8NSN4=;
	b=lbD667i/HZ+gMndn8G8jFaEGoMTU1Ww2etHeT4cddkOfDoXQP34IhWGcoDFzAQjvWYWQ
	 +ryGLmxavxt7XysISEvwV/9Kc786GLYMnEmkpgfxTHqO3ofPctv1myACRC80vN5NpfSUB
	 TsIIsmiIqaJvqudoJtL8RFaYf8yNeZ5v+Fx7MaNgBNoWcBW4C1cl19NIiIJee0QAq6V+r
	 l2726szH2847FQqc9bcdfyx6WVA7/Y8qgHvOXKNzPq74SHGyeRDCECaonFn2CBoMNWlXy
	 92T3gTPiaLoUiraCXFYDPQyHy7bnll7O5BGx3hA32V5CPhMRygXl5MduBQ+qmKbvbOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0IX24Mx;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4386606A329
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4386606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0IX24Mx
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55410acdb0so196944266b.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855703; x=1797460503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcjYabnLOZzC6kqHai5zkLLDp4SkqgYQuFWIHf8NSN4=;
        b=e0IX24MxOiLM5p/51ShdX8I5DNj6w1mfmZzfuS+mPwIdeB66+gCocwH9F7nM9HLA7j
         tTrSzIwSKgjOb48iV391f+qoBbZ7fIljKNJ7+lNcDug5J26PwlP8cWFiuT4gLGmRxHzM
         Yk4AQT5XnHcZNCKl6Y895WHZDUxM5zBZalqDvYu21me/+FqQ5SKLcjJXlYCR0V0FpKtT
         dIdJsChIsqhvwN8F3Iqt8m9XOzbvuvPNR+8fvu6NWJqHqC5vAtJkK8KOLsmZN/k2uPFD
         Rtm59JqUzEC3xnO7nr/H7bBZ/t2kzG0vi7xmFEHwlpptoVSRRMVKgdDyTl02UhVks57X
         kMyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855703; x=1797460503;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xcjYabnLOZzC6kqHai5zkLLDp4SkqgYQuFWIHf8NSN4=;
        b=YOm2HTSLHGzz5GYlzpvlgVyOyQxZswF5j5qsUa94G/lTrPR8EcXmijjIdkCE0MQTsY
         oZlKKtv4PSfbMVmqBF07cpnAyiGIO2wXQUcX1Zw9He/dDRPegIM3n80IZk7DFqeiGjYj
         DoVtuSfgCu66OZ7yqqK0ijBuvYveSIFq8ewdaVog7FLSG0Dld7lmDr7/yYjsRoeq+HTn
         ndrHsI7E+Zns51rjwFU/3svozVdVA/XLXbaSOlbVYZzfPcch64xBKJUPA0q0+iThuWaN
         imvBLPs6P9Ow6MnKaT6CTHRP1/ockUJUC29kR8z31bJzM+IIwXA3ek4Vss2m0GBopiRT
         CqSA==
X-Gm-Message-State: APuU4Z9CVis+INuG+OmddPFHD3TB7EeeEsNHsKjxP3jhlmfg5fVlWsdD
	7GNWO054M/jIyZ4NL1gBYuJg8H53PGXJIRPRiLL/G7dtgigeYu8oXLdgARrfoKZA
X-Gm-Gg: AZFdTZd4QkH9zh6W/OjlsLeIt4/+98MYQ/MmUoLGbUo/fF6B9vfDWCqZv0FscGcdAFU
	oHkKyK9G/EDjwu6ubNJ7nNllQuItwm9NJuIgom0tUJcP5f50VL24EIlxirAoRxTxuT6CKvafSTl
	+4Xy4cV6Neyt+Gd1PfYFJ8PpqZnIZhlaeeixMl9xYnY87QYcEifuHKZlMDpzumOGlAeuQl/iNxh
	HbhGub7QXmTtWfdaWUd4Kdf4gH7WSc0/Qf+iGLZxHkI8VdT5Rs8+lmMdpyJLEFi9TmBBDcqydqx
	FDrajLdypcxXwEtdMgJEo1//Lh6QkiqG+Ba2LeSkq+kvfNeihy1G/ynlhtC4pn9R+wf5WkUTPge
	eqqJ3/HOosFGEAbYW5UVtCX9MSyl/ksZhN112nk1iQx4+mNaBkpwKES4h0rTL0sc8TZNp51vjCd
	WkHva5uvHgf53/4qlyi3qEXRDELqK7KM4KtAbsjLf8MeFf2nRDphCLwDWfyGqPyduPM94sSR9ye
	X+KNigjEXgFricobVuU6Kc/29iSVmnmpZZvyHDwnwJqRVorAXKILkym4Lf6QWzU/2oy37iXKL3f
	sRTjXdeTNv4B4lU5Ytu1CDWCdGmpZKA=
X-Received: by 2002:a17:907:86aa:b0:c55:9ab9:970a with SMTP id a640c23a62f3a-c559ab99a15mr256550166b.16.1796855702889;
        Wed, 09 Dec 2026 14:35:02 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7dc6sm119607066b.36.2026.12.09.14.35.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 14:35:02 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <dcf911ba-9b3f-418b-bfa3-c9f770f13a92@gmail.com>
Date: Thu, 10 Dec 2026 00:35:01 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
To: sashiko-reviews@lists.linux.dev, Erikas Bitovtas <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
 <sashiko-outbox-259776@kernel.org>
From: Erikas Bitovtas <xerikasxx@gmail.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-259776@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 00:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] soc: qcom: pd-mapper: Author and Signed-off-by email addresses
>   do not match
> --
> 
> commit 4fbabf95f868a19383302eb8e475ad0c03cbb7ec
> Author: Vitalii Skorkin <nikroksm@mail.ru>
> 
>> soc: qcom: pd-mapper: Add SM7125 support
>>
>> SM7125 uses the same protection domains as SC7180. Add it to the list of
>> supported platforms.
>>
>> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
>> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> 
> [Severity: High]
> Should the Author and Signed-off-by email addresses match?
> 
> The Author header uses nikroksm@mail.ru, while the Signed-off-by trailer
> uses nikroks@mainlining.org.  This triggers a checkpatch.pl mismatch
> warning and leaves inconsistent author attribution compared to the earlier
> commits in this series (such as commit "soc: qcom: pd-mapper: Add CDSP
> domain to SC7180"), which use nikroksm@mail.ru in both places.
> 
I got in touch with the author of the patches, he uses the email
mentioned in SoB.
Will update in v4.
