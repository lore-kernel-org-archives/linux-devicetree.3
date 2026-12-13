Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184553;
	b=jBlhnn5CLCLJwXbT3Pj27x3BBgmpq/8Bvvevn68LbTpJXTc2TQ/IfZYOMB2F1hlGi5u5
	 7Yq1sZL2LdnNXBJ1ycmNOG4w07XlvFUZJyzALWUJRzY/MzS9Fvc5DKo9W9Lb2ba4xkSRR
	 2aRro29bQL0BqsEjAXm10JKcxED0sk6oCUIYGHB77zrcLc6E/yGXaLSf1Mi99wLWkcURb
	 5/4YP7c6XaDgP2Y4+3u0ulzQa0m4vD6aBPaoqcm0YfwF1g/28fs9y6QnvHBjXmELak7tn
	 DbdsTkrmkvFCKMe8HceJY48/Dy7xoni8moLSmN8dlN/40allgfUlK/x/HfwuyXrIzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184553;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
	b=0LFbecOHMvwCiaWNgt6SotG/3amK7zexZNtIJmkTbSn+UiMxkJZ6EV8AawBIoCs0+Bi+
	 +Dns3f/sEx8K8l8BoZq9ACuKcrSZ2G87q0wgRH3AKQxJqrzKMBr+o6amCrGyg5olYWcdR
	 KvuwKWWsHS44yn0reK2Q3YmlJDErksmA7zmiw9mEScOKWoffs6R7x+x2e/0PLLyxWLTwQ
	 qJ0pAly8U2GI5nAWIabjMLhKA7vmIyRAefRT7wU3hIs/vgYEp6kiuncFCyw+M7MxNlOJK
	 9fSJ93MwFU+TFATCm3rJ89Rnnv6UP8CDXFFjgVYpan6lxIHUX5LKRWfnf5+f4nQ+Y9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWMGK80P;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OtU4AQXC;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E06D606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E06D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWMGK80P;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OtU4AQXC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797184551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
	b=fWMGK80P6A/43vDAU3tT1VsN4D6ggoY8djAHOGyWXMjGjlQhDu3AfpIAdw12e229foPboy
	RY6TMHm5Fkf9VrroBVw25Yck+lRxpCntufxK9HWK69NpZzt0OMmjymHapMhcrziy/41t2e
	HYUWYvgWnOm3EiKV3V1UlnNqYXhI1WY=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-695-b8Q9jY_wObm4aQ9kmDVx5A-1; Sun, 13 Dec 2026 17:55:49 +0000
X-MC-Unique: b8Q9jY_wObm4aQ9kmDVx5A-1
X-Mimecast-MFC-AGG-ID: b8Q9jY_wObm4aQ9kmDVx5A_1797184548
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so19843555e9.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797184548; x=1797789348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
        b=OtU4AQXCbVN/x74DwgGKPITIAnEa79ghJo9526oqzYcOUZYL1Y6kTM70wZJBeL4gBB
         n0rSY+Dtev1MT/zRvFv4KpjbVyENTtyutPBOzK61eDWZw6thoivWAjAonc2VRRQS756x
         /CmUIAZVSwvFYAhZQ7hXRl2Av7xC4Fgz1NvTjFzVkBrrBRPYazwIpEs1L5a/WhtAPq1w
         bvSnb7gkkOvalsBxce4m4JeJOgl5FyKsFPuuTvenqiXFm4zp4zYHbnCiGAq+jBdpe+i/
         hU8O02OrceOPW46CzuDyl5mghQu9jqBuFKzMHBCCCRz8+ebGtf0H1w8H3aB2OQXA0oAf
         l9tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184548; x=1797789348;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jC112n4FmOT88SIZCEqs305KA0Vpzzcq+4aa3Xnesc4=;
        b=bp6DiXOWdpOj8DR2lt3EULaIbtvau1k4Ie2egNn3bYCc64HcVeCIhnGc3OWOvTlU4A
         1VFoq8kDbGjaoKGnebk81k6FJ3w7SuejdW27+UjdxFg+t/diYx7h1sgbc2HP0XmeHWK1
         RpCsqBC2w4uYFYDi2g/qFWjpcnEqrNvjRh1n/8HD3e0s4XWQ8ZoNYdX2f6L+Ik43RAkB
         W1Wrr58I16FhsO58KJyTJLMd+ByqYHTz/I9IbZcRTZgpdCepY+8AMH/dUP9LIlaErJkA
         Q9Vu9+5JGnZAoyr0za15OkH7kRpq15N7WppuudESYrdlZH5zkP1cBWuovf+mkl/4taX/
         d5bw==
X-Forwarded-Encrypted: i=1; AL+hErEZG8T2PTgKqPf0t8+vq9qojdUaj3uu7EfoeI/Dw6PdXGelZmT2IQVhZgIVaFEl0aJFQUPjKjOm4on7@vger.kernel.org
X-Gm-Message-State: APuU4Z8IHoHU6b62byt4eX9+v84TQXGyY+pHNvFEBMR80976soqPLTdU
	73mp8NSvrTBWYmRpg1ULkVdB+AMJMEmeBoEzhVvAAwb1kXer8C/bfSoeCnUFYSrTr51OmA4+ULt
	kYGpm1FUoIIssmp7kwlFhSModcfOdTNOgVtDAZ82ny2hTh5GBbf3bGyIgCAC3BFo=
X-Gm-Gg: AZFdTZfe6YnrKYvkKu003pif0JR5woziTh0RU9bMRkKBONvpeYxJqykkAX24Q7vD7da
	ci1fnO1E+lhdyx6eQZNGlN2Vq6qplJpK4rIGDwkAnReZq39DFqWrHA+4yzRF6GZCma4fAx+RQrQ
	Gkh6cZxoIZV4BgyprXyZRGzE17tyZvSxlEAVh81p+J/JLH7w6jIvhKLh+vbgEPoGhhU4+CmZatl
	3xFig9C33iDoPAkEKzR+JE9pvCP8Z2LUnc0IVLKObkUfkus5L9zHfSHn2XZvEmzQoCgRCy7amnF
	rIFKlWVDJq2M2zxadBLm6N3TDjdp5TGuf/EdL4h1vMWOcnBwC4DEYYbIuXyG3Tw3hFde/i9hm1b
	4ZUUIv2ImBWkvjyIYtOuLZFRiNF5yKKNgo6q8iCfgoYAHYz7aU6Kh06NHTEcQGiv6K6KWpRS0sM
	EkmX99UzpIh9nEfNfLlic3NjPd5sPpsMK8xFIZ3tQbgFN66nb1wxoLKl+KAezVkKlmGzwgk5anW
	1Ro9/O5S8FQC+QS7zD2IYk/Bw2HiANIxpgGyOX+FPCzANRnMAurcD4=
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978325e9.35.1797184548307;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
X-Received: by 2002:a05:600c:6383:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bc368cc017mr74978255e9.35.1797184548035;
        Sun, 13 Dec 2026 09:55:48 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm214723255e9.1.2026.12.13.09.55.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:55:47 -0800 (PST)
Message-ID: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
Date: Sun, 13 Dec 2026 18:55:45 +0100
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
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-3-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 15:23, Jiayu Du wrote:
> +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> +{
> +	u32 val;
> +
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);

Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
glance, as it reads like enabling all 32 interrupt sources rather than
masking them.

Could you clarify the intended behaviour of this register, or perhaps
add a brief comment explaining its polarity? If the hardware behaviour
is not fully confirmed yet, it might also be worth checking alongside
CFG bits 25/26 with SpacemiT.

-- 
Best regards,
Iker Pedrosa
