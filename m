Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907138;
	b=KpnRRtVGZOziF3N9xDsW3fzAdEBppRds4tHqp+g3ce+yuxuZhCjC9yO1JjFu/TQko9Eq
	 kPBnpkdxS2qU1wl+sPvNaSr9znDS4skLS7vRaf688OAcUcnnT49NnxouWwwayLiH5RLOR
	 f99uTsPBfg9bpk8GJOSz8FUOZivVIhilzL0Y8S3NcYNA5C13F4ZXw+UUTpWkZhHxt7DXA
	 1iHbqbWqFhJflAWbRWvSiyI9rKP8VjMWT8DRnpH0GA4yI1NdrQ8p32X+HgbUAD4+Wp8QB
	 xVuUmVwpFMNKh0DDkICossLjUu8MYr14C8vMPcttvQgh3To50DgjDKeG9dLdVZ8pdmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
	b=EumLKyG9AuCzKIrSwEhaMBSn0Q6sW7ICrANdf35S1hueAe8Dfbww7H85qBlpq/yRgiVs
	 SR0ZZUKtEhyyi4vhXElb4OKSaSsXBMZzsyrYmii8Ow/TcgGIgM1QDxl9m4lLAGxxE39iY
	 0LwItPaonDDnNobmNsFud+hFCCPBhoSi6kjTA8gv5NMGL+B6r6fBGb3/yaBN328fyxTll
	 TaTLokReu5yE8sGwcZjK8e7XYlw6q+xgZRBu6tWzHsedbfq9YIYosPSm2J6rA1Q8cPbjG
	 N7QTvGUwy+aVShSLNWJrzt8k9hp2TvOFU25NhBQrxvdjHFWQtuavC1acpMsVBtog1og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lO6q9/xo";
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B75C606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 02:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B75C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO6q9/xo
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56074c14164so3634091cf.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907137; x=1798511937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=lO6q9/xo0Vqrw/xaUDHOZ9cMtZdYkUNWY5o4GR+1QkIIcxMeRfTve1RNX/lQnlFzd9
         wHF7qfdiVPAWlwWzsr3OVG4dZbcGp8qo46PcRSFCK0CAP2MjFy0R5UUGkF8IJXjS7CVe
         M83Z53UydJ2mkhpz2s6clQbj0sBeF3h81TdjebZySqzehygbQt7kyppKcX8xF5gyD+bR
         gIeHgKKyzHUE189ypXTaQhRQCnL7HBbbexH/QybEhd1SgkJ5wMskjVuSfmKHZzT4vBpf
         OZlThctgUfJWtDI9nyqeOhzri2r2qfZQiJQF8GD9KdgWLexokIiHphzg8va0TiOJB0I8
         bzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907137; x=1798511937;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=nXLPswELReKjTLgOTvTJDmbl+SXXNDVzZhtweHbwbSOjQkHnbpcOM77dkUw7sf1o7u
         xDlNSih423Y593Vbf7JekyciAkllyX0LRVuZvXcbuDKbc1dIj6Mo6kVwmyGyik/AtSsR
         Mh7o9pEXrF0ebJ/Cu9u4wd+QhRBRvnip1Ic2bztpq7a48MwRMAnW2gPEAH53YyhYxFUL
         lOrwgUwcH2UgYzz68qZ+roRV/d/BtgfKlLdQu/CJ8cfpYKVf3A4M9yw155Qe5WHijrJt
         5i/iAZ3rPJDH+GZG8TvaI9wpKZezUz6Lt4yKaURkYSq2Fiw0mnsn6V7G74peL5GjbYiv
         P/qg==
X-Forwarded-Encrypted: i=1; AL+hErH+3vZmBWTt8LIa6UyHT+RGIKA2tD5A8hWl1pv/xGRZ1L94oGZDmxFo0IeH0JdRSZ3cyEzVvVN0XaJi@vger.kernel.org
X-Gm-Message-State: AB4q+uFaHHxqxtC4IeKNOZTUHkKTZtGwrRpXFRQuTSYrWdhmkMkpdk3d
	7RZjBc89pFtp4v5Xvpyn3lE0ZiXGQd9RmgYrrAG/81XY1HfCht6BmhzBDDFxWN+UI3w=
X-Gm-Gg: AZFdTZeyDxzDB3olebwAhkKITcT27swCrOCGoiupYLJ424ctsAAoUVmaYoE0Ec/YQiv
	WfoxBaxv+me1UEXAQEZhVs2yf0p/BTtuRQBnC/fax8Mczst+OFS8LA3ijuC0QZwCPKLFKHYtlmW
	j9CL+rSHNNKiPZEW+tnBiaeHSSAqQFQX5Jp40Cw5xqglhX+QqaPDvaeVWRQZ87k4/xZfvwu12h+
	l7rOpjdSQG7DCKp9sVLNRmFVEFX+mTdinIXMWRwJks1OAqGJUsVh3R+AzmCoF8pFWqFMSH4evgk
	NnMvGSEz1jjmco4Hn+2mp4ksQmUTca7L7xBhDNVT4eMhw4xkSY/YKdgqT/KYNkCk8Wudue//ZOD
	0xHuCxOC4qHNMzAOHHPx6jSb0X9s85n1k482KaNC0ZzUaoNYBOpKzleBHsf7a+iyQFoDYx/2P/L
	UYE2qTdAaCXbCl6OQi6N/7+a8t6uXK6ftN4ahe7OM4o4aqcxyq1oeTyKK0Z3hSGM3wT0594vGMi
	1HEq9MNhwMKgpp6ZUmf/M/z/Zf8417F8de998cZGaf4U0o54Y86rTrlEe8QrsqQ8R84GWywx6pM
	fLAK93uyibmPNbaQ/3OLQykikOtgDFphhRHCMbJbTnCUKA/BZPWkoquY2jeqTQjo4A2G0viptL5
	/ERQo9kXh98Gr4tGN+Ym00+nSXqqZmpTLV7oXpQGrCtjWb8ocnzxTT6tVlI8w2H6jHBxh42SypA
	==
X-Received: by 2002:a05:622b:289:20b0:560:7e30:7eb8 with SMTP id d75a77b69052e-5608f4b4707mr12240141cf.77.1797907137169;
        Mon, 21 Dec 2026 18:38:57 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm57240806d6.28.2026.12.21.18.38.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:38:56 -0800 (PST)
Message-ID: <23b857b1-a77f-4cb4-b76e-cd736de01231@gmail.com>
Date: Mon, 21 Dec 2026 21:38:55 -0500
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
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 9:17 AM, Gergo Koteles wrote:
> Add support for the I2C-connected Awinic AW86224 LRA haptic driver.

[...]
> +/*
> + * Sine wave representing the magnitude of the drive to be used.
> + * Data is encoded in two's complement.
> + *   round(84 * sin(x / 16.25))
> + */
> +static const u8 aw86224_waveform[] = {
> +	0x00, 0x05, 0x0a, 0x0f, 0x14, 0x1a, 0x1f, 0x23, 0x28, 0x2d, 0x31, 0x35,
> +	0x39, 0x3d, 0x41, 0x44, 0x47, 0x4a, 0x4c, 0x4f, 0x51, 0x52, 0x53, 0x54,
> +	0x55, 0x55, 0x55, 0x55, 0x55, 0x54, 0x52, 0x51, 0x4f, 0x4d, 0x4a, 0x47,
> +	0x44, 0x41, 0x3d, 0x3a, 0x36, 0x31, 0x2d, 0x28, 0x24, 0x1f, 0x1a, 0x15,
> +	0x10, 0x0a, 0x05, 0x00, 0xfc, 0xf6, 0xf1, 0xec, 0xe7, 0xe2, 0xdd, 0xd8,
> +	0xd4, 0xcf, 0xcb, 0xc7, 0xc3, 0xbf, 0xbc, 0xb9, 0xb6, 0xb4, 0xb1, 0xb0,
> +	0xae, 0xad, 0xac, 0xab, 0xab, 0xab, 0xab, 0xab, 0xac, 0xae, 0xaf, 0xb1,
> +	0xb3, 0xb6, 0xb8, 0xbc, 0xbf, 0xc2, 0xc6, 0xca, 0xce, 0xd3, 0xd7, 0xdc,
> +	0xe1, 0xe6, 0xeb, 0xf0, 0xf5, 0xfb
> +};
> +[...]

The best drive frequency seems device dependent, e.g. on the Moto G 
Power 2026 a 205 Hz (117-sample period) works best with the same 
aw86224.

The built in 235 Hz wave is quite weak for my device. Could this be
a devicetree property or some other configurable way?

Thanks,
Haipeng
