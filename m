Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007750;
	b=nYo5UgGlREo6AgaoYMlmM6IarhcW6ok5fdQ/GUj9g7FtAdlIiY5s+oc1rGYCDW/fDsKH
	 ORGKAIsG/QmbJaZ8OwUZL+LPhJr0v3Kx9SGWPwWM4nEQxCE3bshbaW5Gb94GLAvWgRJIc
	 mnFpNeKm8Dnj39GBVOELI2fQkcufoEeqHBkiCDfDZrk/YGAvjVdvszjgoE+h7gyf/FOeh
	 oy5ZgHlotisf/2H+HZuvRDdGaAdHpvKVgVwG3X//0lY9uaRG3oHKBe8+RUad+6RWPTdFG
	 S/R2nEeAQpZKFfTxPvvJ6axxER5PZIJbs1Keycgv4twH1vWrR28yczRjBcdFuje8sOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bxwtmg7heJ9/KEJbAxEpW5MVAGGJu0chaUe0oiFCNEI=;
	b=t8hnXjUqy2MR0kn8b0EXhLVsmyKiKIVlLPc3trkxE3fTSd+MPVh6jk6lLreaakEMxBlf
	 moIex3j7mXfHd2bIL480nqUPiu0E+H9ZxSt2/ZdbgV1Sd22AN7FHUxTy7EEuwEORMBgSJ
	 iyyhTAzba2TLUaBqKKaSomn0g0PIJo1yEpp9hKU6uktr8WoBQ2Li4BNI8laDO0Gmut40d
	 WDUKbM7S785dkZg/snY2UUeahhOapei7dhAZ7z7Bzo5VzY/OweN4tza+LkexGk6xD1LNG
	 iKpCsCscRTdDosNA7yNqRaaO4eMefAIBdsh5CEbJoicwnMj8Cu9tSJHF9ruWXTlGV0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNMH1aqm;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70E4606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 06:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70E4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNMH1aqm
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f717c96531so10301395ad.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 22:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798007749; x=1798612549; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bxwtmg7heJ9/KEJbAxEpW5MVAGGJu0chaUe0oiFCNEI=;
        b=dNMH1aqmqh0j+f1V0vgzNr32pw5KbNfZVza10jTGHOA+poD3YaiFjLHQjIi3z8FlAx
         5yDzFCWkf+eUJlX0iWZU7dVcW9Whs9Q6ngMOaF/W+1qdDOXiwEmNloou1Hzt2CLpBdih
         xAIZfG3DnMA29wkqThnP4SuHCXLeM1YeZQ5uZvMyi/tuy15W3NyL+mU9QxutBX6zABgU
         2MjqW4XlBuejD+rRY6fDxSrChiKTjk7AtiGP8EHhL0BROgbAmWKGTSwi1KSH2Q4L1ET6
         g2K93mAmtnLwKa9cfa8CZCReGZc1UOuZ/SDvYGjCVQg38gWsx4fqVuMQANqvPdc8Njt0
         Wpjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007749; x=1798612549;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bxwtmg7heJ9/KEJbAxEpW5MVAGGJu0chaUe0oiFCNEI=;
        b=WR5qByd8cwGbaPfuh9jzaYBHvv6zxpbe1fpoaLGxqYyFBciuPPd7NThm42PKjMWb2j
         2w+GMSBKJe9bhHmp1wyroH1fmnJwHl/UNX1DPFp0y8qhnTfKF7K1VFabVPjkIVgeIeo2
         05eHIR2ioIf34imtAPjv+11HAcQIb6UOLjDwBxpsCSLmHaYIA0q4DFgFcDV9mNEid1NH
         gK3lQUqRBmGHuj2o1+Gb7j6vWLyaeUMTG2hCEfN2JcNfs9ELWYmqAwnNN9D+hwYSZN/X
         gqsdR5FLZlgaD4b66GuQNc6jPazc00ck/qWke+K9OHs7QhxY43MGgs+ZfmKsMrp3TcIB
         kqQg==
X-Forwarded-Encrypted: i=1; AL+hErEE3GNSrls5x5OZVCaTrmt9uAcTm9SwSsum1fDrDzTDn9IQTsfYiY0+XF4Jxwth9aS8n/jbWUDytmSO@vger.kernel.org
X-Gm-Message-State: AB4q+uHS/of/J6kbCT5LpPrRC26sBfOWEVHkpSysaIebe7/nOlR1iQRF
	CHrNk4kfEa4ivuUSfzKFPyaqDWDncSunMzwoVo+YcB67qwzV5RkHXjfV
X-Gm-Gg: AZFdTZfQOy71Sg44c6vegeoMQ7ahrerN7sqg7ii2rXOiU4pBDi8VtCellkc0aXvdeZO
	TCJ7eRnmBjMJCDmdyY5jDmeJcbYYN/X8bXSpghpI0gCJ5mDoNSs5ymsAvswffuV9Wf6wAFiuOKC
	UoUk7u001ueGHPPq6a4BACdMxhCuRlHSFXE9ALvwbTUcMEKRexdnYgrc4fn9nOiaPfieLwV2cd4
	URBhzCf1d4vHOJl1DnnkW/ZxbUkqWO1PlTXfkVhtF+OxxAqfzzqSBpd0P2CXEKPvkKM1zL8TL+o
	xY+QCxYKw5nvpVOWBrklG144AmVoIaepdSYdi0HK/cXopQnEQp76KuyRRGFoG+iLoStRzc539E0
	1D8uWzuwC+slAJDqiZvOIc0daLBavuT8H3a1eBRtsQktVFcyCuNMg2wHmUs/T+bs3oGVAdh9oYc
	wE58P25ilq3NVe+iZaXYVQ+xH+a7f9mzR8zg5jIu0n71AKaGqvkpGQXUMGZ14OW0U0mhFap9CWf
	wW0/n+05GN3fpRwfezt5Gv6v/kE5dbVI+Om7T+ImRFGIDUc+wfKWsDQV7Rh1z2DMqbRtj/OlTuY
	kdgeJ4DPH9MIGqDgLX1tc835H56VcKI6AHYBADfbMME8gG8K
X-Received: by 2002:a17:90b:3b46:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3bbbb7e3741mr3760841a91.46.1798007748972;
        Tue, 22 Dec 2026 22:35:48 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm21573489a91.3.2026.12.22.22.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:35:48 -0800 (PST)
Date: Wed, 23 Dec 2026 14:35:19 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>, Han Gao <rabenda.cn@gmail.com>, 
	Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Yixun Lan <dlan@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>, 
	Inochi Amaoto <inochiama@gmail.com>, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and
 MSWI nodes as reserved
Message-ID: <aytqZxf5k7F14546@inochi.infowork>
References: <20261222100347.4022361-1-rabenda.cn@gmail.com>
 <20261222100907.4023978-1-rabenda.cn@gmail.com>
 <DNRRE1NGZFE4.2KE5S2C1CI753@pigmoral.tech>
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
In-Reply-To: <DNRRE1NGZFE4.2KE5S2C1CI753@pigmoral.tech>

On Wed, Dec 23, 2026 at 10:33:03AM +0800, Junhui Liu wrote:
> Hi Han,
> 
> On Tue Dec 22, 2026 at 6:09 PM CST, Han Gao wrote:
> > On Tue, 22 Dec 2026 18:03:53 +0800 Han Gao <rabenda.cn@gmail.com> wrote:
> >
> >> Hi, Junhui
> >> 
> >> On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:
> >> 
> >> > Hi Han,
> >> > 
> >> > On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> >> > > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> >> > >
> >> > >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> >> > >> the ACLINT SSWI or MSWI [1].
> >> > >> 
> >> > >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> >> > >> Today that is the IMSIC, and with the SSWI driver built in
> >> > >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> >> > >> 
> >> > >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> >> > >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> >> > >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> >> > >> 
> >> > >> With the two nodes swapped the IMSIC fails to initialize instead, and
> >> > >> the devices behind it get no interrupt.
> >> > >> 
> >> > >> The IMSIC is the IPI device of the ratified AIA specification; the
> >> > >> ACLINT SSWI specification was never ratified [2].
> >> > >> 
> >> > >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> >> > >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> >> > >> MSWI enabled OpenSBI reports [4]:
> >> > >> 
> >> > >>   Platform IPI Device         : aia-imsic
> >> > >> 
> >> > >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> >> > >> device in both modes. The MTIMER node is not changed.
> >> > >
> >> > > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> >> > > marking it as reserved?
> >> > 
> >> > I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> >> > may provide a separate FDT for the kernel rather than reuse the one passed
> >> > by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.
> >> 
> >> When this DT is passed to OpenSBI, what action should OpenSBI take?
> >> Should it simply ignore the "reserved" ?
> 
> Yes, the current OpenSBI code simply skips it. OpenSBI only probes a
> node if status is missing or set to "okay" or "ok". And I checked the
> code, there is currently no fixup logic for ACLINT IPI devices.
> 
> >
> > My point is that OpenSBI should be the one to decide this, as whether it is
> > accessible to S-mode can only be determined by OpenSBI at runtime.
> 
> On K3, the IPI functionality provided by MSWI and SSWI is duplicated by
> the IMSIC. And as Guodong mentioned [1], when IMSICs are present, AIA
> uses the IMSIC for IPIs and makes the traditional software interrupt
> mechanism optional for compatibility. So I personally think it is okay
> to simply mark MSWI and SSWI as reserved.
> 
> [1] https://lore.kernel.org/linux-riscv/dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com/
> 
> Best regards,
> Junhui Liu
> 

Hi,

I think there is a semantic problem. If I understand the case correctly,
it is better to mark the device as "disabled" instead of "reserved".
The status "reserved" means there is someone already occupied this 
device. In this case, I found no one does this behavior. Following the
"disabled" status is more accurate as the SSWI device is not available
when there is a IMSIC.

By the way, as we can not use SSWI with IMSIC, removing this node is
also a possible way. Just as Anup suggested.

Regards,
Inochi
