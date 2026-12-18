Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584591;
	b=j3ntq3Wz1K/ogRdM8LSJcZXY+REYsvzIi3N+258dn8L9VoUmSK2QMcnN83O91qPSqUeS
	 VPHy7qO/zX0MttYiUoGWt3nGNY3mIHSVP7HZWhBOX8nOC3GNlOVdbkee4x27WWFzOH7mR
	 pBGBydiJzTL1G6HxJcUPlilLE/rAztEj+xcEV/2gTQ0ci+EmARyHA03jO19RVEvFpB2XD
	 srypJHEkqV8EdJSHRIYRQ3k0f83qTFM41AtDseiA35nImc+FXBQ/3hnU1cj1IKY2RJnuC
	 D5bTEtUGC3lAjJ0+yQg+J5WmdrQGlCuTTmPf4nJcwrJjGRFcVfqCPtFUIuMjCykUpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584591;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
	b=IVAjtykmFdT+4YUmweSvjr7pznxWibM98P5YNuC9On1goalV894Dga9vTtijtBITunSY
	 Rc4cBXv5wxZ6oZlZD+PkpdaUL3JSYJ/RGWBSMC3pJOlJBwp6401HM4MQ001RpXCoGHvhE
	 BaJEWjHt0eJiN022sI5QeKp/NcPSSp/4hHrVsPk5rzTOA9lWjSfYf6t8PgbbB1/fDQOvJ
	 PN6TZ7wB+sArE8hmbsnoe08drp61g6xWOydIeQ2SCeh9Vk++q7RTmMyRAn8ACLiI9HuMF
	 fZK1GE9BxrGscEe3RUoRVlmeTLKvqr/EaWXYT4+GM4tH0KauSMrrsIizL4RFO6+I1RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b3NP3cm5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lhs7nJzV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF70606A338
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF70606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b3NP3cm5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lhs7nJzV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797584590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
	b=b3NP3cm5Td/KT517oPWmj4bAgHWtTY0NnfngAO039zF7Qc92pGjArsBbpFfcMLOy2J72Z6
	J8AAyb8O711LQ2uwUlsOtRZggxu2XXEv9EK9Nije9tG1G9CAuaVi3cf0cPaPSfKg+GXaVJ
	RHUM2yaTFdyFxUr/TzuDK5uQcq4Jsso=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-73-PxLCC0vgN6aTgmk5Z7nHEQ-1; Fri, 18 Dec 2026 09:03:08 +0000
X-MC-Unique: PxLCC0vgN6aTgmk5Z7nHEQ-1
X-Mimecast-MFC-AGG-ID: PxLCC0vgN6aTgmk5Z7nHEQ_1797584587
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso1165951f8f.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797584587; x=1798189387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
        b=lhs7nJzVDzX6ZYfXHJgZ0FrK/ZKa0IwOsXK+3Xngn7TTsI9/QM6OdAki3crj9efcPw
         AQ2y+iYm1erBXUBm7VT2/RjkL8LkradxtRkksueigFcep+GUdCE2BDrPckvAjqK4QGLS
         ITDC1s8PJQdLf+5u8qkkxwUZI2qA8aOFW5sRRORxKPIT5WpkgRIxHCttbkhusw7/tbHw
         sCqfrULKdRoMqCih04D/YP+IhhN8hS3puuKmaQ8uSvToHI2wzBYDNPIsCjRebdZcnXeU
         dfoN58/ag0k1YCIMBgsXVAAjlZZlokdc1sqtsMNMrVnYOAxinwljc0Kysp5XrIE/zr+4
         ySuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584587; x=1798189387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
        b=JkLMogSVMACHGf8FXOFoPI50VKnNGhpoeCNsp7Wt9RkTvTNUD4/xYL1MXIMbiuC1XV
         OnYTO8mLOqD2WNH+PsDFvH4haOd6ABMm+ewoXHoO4tFE6rGpZAfXcg3gI6tJwOPJ3vOL
         NUDdOsb5KlXV3h+6uZfgv74Lg+9WCl0BZaYmv2p2TDkBjva3lwKkYWazI1wwj/TsM4NA
         P/gydiQ4R2u5JKKmZLRGwyRcDnZrCrRQG7Z3Zau4IiwK3Qq69gMlK5MUcRZWFQlEbTdI
         OiMZobtkwAsecWP8ApWooV5Mp/rOWDnDj6lezC6fyynKcrRJpKGd1/2DyeGdeMVFXJZ+
         S7Xg==
X-Forwarded-Encrypted: i=1; AL+hErEvxMn1v6Q83/3tu6RKzkFHdNpx94ZUy7XT4rTapvpbVMTNC3ICn6j/ETVfSXFx2xVfAiOU1niFnt2t@vger.kernel.org
X-Gm-Message-State: AB4q+uG7Sz/Fkok2T4uqfo8QE3On0qqs+6ysZ0zZ/EDfTMJHPBcLkYfw
	5tfe3dHaqB4yZufAoKV9xBEDS1HwzFLp82wj+0cPvGdyubtpzgQ9/it2CY//TOWa8CIcU+Ov6R6
	VHw/5ftLMVNvg4O70EiQRcX6WePQcqtzJnS2wwK9uYi/8Auov7gaFeBV3yZZ8C0U=
X-Gm-Gg: AZFdTZdqwg2nnOjO4aYD+i+w2fN60JIf0zhG7Bsxs7aaE5075eqSk5WVzP+ek1QVZkA
	DdwysQAOKE7CqsUc+QvrVgBLap/Xj69dWkI+futWFyMr+HuO/IgwI7fdHTm/lUykgjJu3FFKv0s
	9WhSXwE/C3dTzLfAJU6ai2C1MF3ufOVeB7jv85NUPfQwjWLKBMf8fOHpbJ2GiEmq1SYYeky6hk7
	33y0oPCiRO5ZzqbLhzACbXVc3oDoJkqtxATTPzjIN4NOKAOhmTU1BaveZ8WLwloN+OZJK6sPgrb
	6Mpt+8Ao6TL0cM0JKVRv2CQBNCi+q8gdma3b3TMu2n8yFw/4VKYfUc45f621vHV3cDZ3WVHNDn/
	j1mYfUr7TJBRX7GJnKskMgrgDUkg750Pe9Xgbq7k3z5C4eRcvF40xyXOsxdDdhwXbt3bDHa1+tZ
	2DiEDzAEG89471nu83CZ0IubPj28D2vngr3MG7yd2rdsRqbVaTiYWyplKzcGfaC9V4lLT6VIkN2
	lrn1vZ7JO9hCwIwtBin2TUoUIIFIDj92NYdVBN62f0KdKqMkTdvUL4R1pZMzTwxWQ==
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016778f8f.55.1797584586995;
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016735f8f.55.1797584586570;
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19571686f8f.19.2026.12.18.01.03.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Message-ID: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
Date: Fri, 18 Dec 2026 10:03:03 +0100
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
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
To: Jiayu Du <duge1256@gmail.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com,
 lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dlan@kernel.org, troy.mitchell@linux.spacemit.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 p.zabel@pengutronix.de, me@ziyao.cc, linux.amoon@gmail.com,
 shuwei.wu@mailbox.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 16/12/26 17:59, Jiayu Du wrote:
> SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> calibration. With bit 26 clear, TSEN reports temperature. Setting
> bit 26 selects an internal voltage for debugging.
> 
> On my COM260, bit 25 was already set and bit 26 was clear at probe.
> For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> TSEN. There's no need to toggle them afterwards.
> 
> Would you mind repeating the load test when I post v1?

Happy to repeat the load test on the Pico-ITX once v1 is posted.

One question for v1 or for the SpacemiT thread: does auto-zero need a
settling time after being enabled before the first DATA read is valid?
Is the 1-2 ms channel-settle window enough to cover a full
calibration cycle?

-- 
Best regards,
Iker Pedrosa
