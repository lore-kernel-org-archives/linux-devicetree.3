Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183887;
	b=1XKfK1y8vfRiJ6abbMwDhDdmZFZr70qkHPw4oo63KdYG8DFQoPL3ATbLKqO/mGkqlip3
	 ktBUJF56kEWKd8LDDj6/udt928G9+WBCMjyNSNfS/iILKlFTU+B9EkTxcD0245c+glLQI
	 U7tKHwQ6xkmpHs9kLhGKT5gMc4bPGKdR5MZ1cfnwcw5qVDK7zkJW2RPQGoeAoq1RCpgSU
	 Dk7OaV90SiLLtlv2C7Ayn35Y6JvP6rSrPXjJXuucius50ijJ1pg23tHFSnRfvKn0C1v4l
	 Bh1AP9ZiSmWS8NM1aM1lfcciDzf148m7Hi7AMMgQAz1+yF3HNcLF8tRWE+Nnuludxgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183887;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E+Zt9ns55KtDbJtGlMgg4qnGz9CkIRI6lbCn6Wlfbys=;
	b=iKjwZIC3it0DHe4kbI/bScLt4Bixg8z0x9zpFHe4gdEt7u00aWgTvjkE29Gitg8GKfFZ
	 FYb7jbjJyhjv6Gu4qZVi0/Blc5F2zdvucdnCvFVDTT0PVZsaksHX+yEmi9VNLw7mcF5z2
	 JfH/KALZTI3+hcemf8rreGL4zlxCbDL3g/QUl+GRecQRTu2P00N/BorDzOnDOVMvb7D0l
	 t8mmM0NDZu9Vo1lM0F/qYC/KrjYxvL6Pufnb/9Vr4Bd2WE+QunC3adM/+yjuVbuih7psP
	 Zb18feD/QUXIOxRIqa+N8KLYhDGXphWvcc+65FZbxA23rFD/XbkHc7aCgLMUjpXeyeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="SmASjER/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h1GMHyB5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25FB606A32F
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SmASjER/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h1GMHyB5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797183886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E+Zt9ns55KtDbJtGlMgg4qnGz9CkIRI6lbCn6Wlfbys=;
	b=SmASjER/QKicxSlvebKgZJCPPh0zrTvMJKVr5YsC86XBoWNe6eW3AeQi1RGfSVjVuhww1k
	Fcmr/1kxetPwTzWveRl+F5K3lf5CYGeXszOK628vXawlAWMEumRTRXCiArcmivw1ow9d8l
	IOq4f8e52B/UTIddhdvna5um05fkaTw=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-661-i-I5aUZVPvyYj2_fCdMtrg-1; Sun, 13 Dec 2026 17:44:43 +0000
X-MC-Unique: i-I5aUZVPvyYj2_fCdMtrg-1
X-Mimecast-MFC-AGG-ID: i-I5aUZVPvyYj2_fCdMtrg_1797183882
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-49953abe51fso26288775e9.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797183882; x=1797788682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+Zt9ns55KtDbJtGlMgg4qnGz9CkIRI6lbCn6Wlfbys=;
        b=h1GMHyB5KkR4+AmBSEIAS39zmgHeE4xVybFNKty7Qi53rxWzzvOtVAj1VxOlxFsIwP
         bK77dVtbOQ71/gVP2MwLGRtWO02wclc1AgO0OQGnfThcSo3t81BV+knS1uFolTMkWjZj
         AErEcUUh5sMCZNTu1ZZ7wytzj/Bt3w/qnL5b2MXrno2m8uK+J6nQ8l1pc0pZRi4/Xeen
         zyFtUzIUfznqhYbXV98/26jjMgfWZMgfpDx4gJbJRSJXUG3bDAByYEWDA49if305oDJP
         8QmNn7OKGkNymc6UHNN5eQ22B0PLwfmXldTdGN/tyl9Fwe9CKWxsCBiL3ki3GSioOkL6
         LuIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797183882; x=1797788682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+Zt9ns55KtDbJtGlMgg4qnGz9CkIRI6lbCn6Wlfbys=;
        b=H1LLESP95LePbroHeqkmesmfX8gPLdHTjJyVoXKn8Qa0suJjdknUnwGx6wZxRTW3lY
         hjQgyP9zIrJ4Ls6CXvIfllqf/UCMwCm7/MLXSgYGz1txoBMwV8d3H1MQb5f+PSXxtF0J
         Y+E+2OJvlvTSPgecAnzEFiut8OkFxu8CMisUyur61ocvKT3eGneHQAxGCqOvie8V4Wqj
         wOc++syeYO6S7akDb0JkWQug6gRm02nE+tF8Ez+4u1ym97lGfTrIEuVulUFMUVjOV3Z6
         oO32shIKp+DHaKSSNWS9F4jDxEyGfkUtJ+Cj0AGstOUmmjvilfG8BZgXGqnj+KB0M0Zt
         bbaQ==
X-Forwarded-Encrypted: i=1; AL+hErGDm2kZZeSnYxPfMxH8FXmx+tJpkiqwtiRSOeo/yi8nKsQy3C0gzr+HcFPDqILlORvFd/37t3SIn4Az@vger.kernel.org
X-Gm-Message-State: APuU4Z/2ma8J71z2cWp/rPHMcSQReAoAEMt4FJWXe6+C9okQI4FOkNs6
	EsXQbGVjbt571zX7lwmwwpGMNaYDLMNPzPtrtxDpvEyHt83suBSZf86WjrO/yP3+DR5xKIp2f6H
	MuTHHLrYzXkHHuQ+OQiiS4hyeY6bk5ODuvS0fHExIRmeZ39lLS7BZ8bw4nI4vB5g=
X-Gm-Gg: AZFdTZd7g8S17n4rDKoet4mgC67HEN6bgMTEp47MhEXD/q6Rbk04hBvf3/h8J6SImAL
	WRUdCWm1mBbVt4lRCg6HHWybFdy5CkbR8ZTVv3Zk20atT7yz/3UZIIEBj+JSjPYOvinrJLWcEag
	6g5WhKWjWXdztOpNwXRBVcHwJ31QrFWHmwOWnBWUzrFOzEncEmfHh5aKht/1hBT5CkrfHBBYy3f
	RcTNsFGBH7URIPHffmf/UNChR99Q2D9drI3jcUlVRvqWzsdGrvYqvmhvAl1OAn8syJIzz/yYtXf
	c79kGa4N7LswnZAF/kNtjHF99pR45sPsHwZqQGSx1hOA97+2LnbiX9hPECa3TZNWgDYvsJnphqq
	XqbCyzNNYS9XzG/dRYvCh19e+4JHc2nZSIka1AiB/lwoW61WECe9wpmwTIgeu4YtdXl6OwAKDq5
	TPplkDy7CoPQBUS5LtOor+E3XffaV2fuYCE7KEUVHbA3ZCVyfmE8QX/0OJbtlQm3S3I9jPaH2aE
	uCx7uy7TOjagm1533ySth2D4nCrPzVq1K6Y8uqtcT6NdrVy5BEY5AZk
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr73794735e9.24.1797183882149;
        Sun, 13 Dec 2026 09:44:42 -0800 (PST)
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr73794435e9.24.1797183881746;
        Sun, 13 Dec 2026 09:44:41 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm206700215e9.2.2026.12.13.09.44.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:44:41 -0800 (PST)
Message-ID: <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
Date: Sun, 13 Dec 2026 18:44:38 +0100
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
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 4/12/26 15:23, Jiayu Du wrote:
> This series adds polling temperature monitoring for the SpacemiT K3 SoC.
> It exposes seven on-die sensors for the SoC, VPU, GPU and four CPU
> clusters through the thermal and hwmon interfaces. It does not add
> thermal trips, cooling maps or interrupt-driven updates.
> 
> This series depends on the K3 eFuse v4 series [1], which provides the
> NVMEM driver and the primary and backup voltage reference calibration
> cells.
> 
> Tested on a SpacemiT K3 COM260 Kit after a cold boot. All seven channels
> reported temperatures through both the thermal and hwmon interfaces.
> The test kernel also included the separate SoC information patches,
> which are not required by this series.
> 
> TSEN CFG bits 25/26 still need clarification. After enabling the sensors,
> the downstream driver [2] sets both bits, reads back CFG, clears both
> bits and reads it back again. This RFC leaves those bits unchanged.
> I have asked SpacemiT what these bits control, whether this sequence is
> required, and whether there are any timing or readback requirements.
> I am waiting for their reply.

Hi Jiayu,

I have tested this series on a SpacemiT K3 Pico-ITX board with the eFuse
v4 series applied and can share the following observations:

- Both drivers probe cleanly. The eFuse banks holding the trim cells
read back all-zero on this unit (which I have confirmed to be unfused),
so the driver takes the default-calibration path and logs "Using default
temperature calibration" as expected.
- All seven zones appear through both the thermal and hwmon interfaces.
- Idle temperatures sit at 34–38 °C across the seven channels. Under an
8-CPU stress load, all zones climb to 41–48 °C and decay back to
baseline once the load stops. Repeated reads show no drift between channels.
- Regarding the initialisation sequence: with CFG bits 25/26 left at
their reset defaults, the sensors sample and track load properly on this
board. That is one data point suggesting the downstream sequence is not
strictly required for basic polling, though it says nothing about sensor
accuracy on fused production units. I am also curious to hear what
SpacemiT say about those bits, as understanding their purpose would help
settle whether the sequence is needed.

Tested-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
