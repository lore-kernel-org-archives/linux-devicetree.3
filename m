Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798539437;
	b=yl+d8aoy1ZvbroNj5beVmVFNd29682vbTkFrRZTN1DViDZ+RfZT1Ik3EmuhHpcd/DQVO
	 37dhqyxQ3A0CqHUzZgrA/dBYFDUWmwqnHVEcDjSWkAJx9wS3ktruXTcXNtHeysRHY+OHr
	 aQ1N8iRKODB+o34pVQr0Wb7OWQ32SPshe+ElIrH0Bfd09VbUZV86lUMHcAjx9tQr37/O2
	 NkR6gsys2e/iUcLc7hU0XDkHbyD701rzcdc11UU/Kii03hpSyfv/zrc/cQ8KV56CtPGlw
	 X9CD2ePlPMZh7ey0PjMGYTw6IAwJufAWab6b9lc2IJugWhqUFY8ep7fPicQuqgK0mWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
	b=SI6YMJDUBYsfizcliMgdswyJb5g9FxIjEnxaCSfjyWZLB/tjfK3FNUzmkqiJiq/wvD4H
	 mRXTvG8YetcyeF5OdqQRBxjOZ2bPqj+/wGVwDxdZbKZTgpcyKGj6I4rLnmlTFDCaq2vPD
	 RYVzZj3FKDktO4+ttbcCUCWqRJrW+/XG5xAw5jCIQ5MVB3UM1NVQrWoTbTY3/4aZrHJx6
	 21oC39jG6cYUPMFuZyI3U0F3aihToKIZ+LKCn7tJDpC5phf1deOig+S21HIf4L/SvspV6
	 QqffiX0pnjscGKms1eJY9IWVqymhnx7z6DncU6Hrr3iBm0dJDohaTLA6o7Ugi0J/nBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w59TdENj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20753606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20753606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w59TdENj
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab58f2d41so14484915eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 02:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798539436; cv=none;
        d=google.com; s=arc-20260327;
        b=c9ES/Poy8YybACFSWoPR2IuDfUtAV8yNXV1LWt4dOPtRhSnVxQpE2UtUrIsiZxIL+H
         tinzdvBMauNhqGbmaKYpwbCig79eJSNbhk7VgBCLZ3rKA9kEj30sIO3ifb2pH5eBpLlR
         DMSeaRpJD3NmqgIncpQx1UFkWYPqlEO8Q0r5k1pWxsVKvsVQZFfp3OlH2ktVmphWHsEd
         AlU/sL32xnDbu5orsxrDcRcIpVU6FP2npTi9sCAWRi3kBgAXX+4NB2oA0XwhNPmYssun
         VaxjuWN1FoqbTSQ+tZ4YQDrxYT1DyqaH/L63f2xxfoZ7qTX9/N2dHCSFk6oj3SpaOtRQ
         XjJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
        fh=UsAtrFBuVCPbAh7tyUGB5Z3mMcGkjeoTdh5LH7NM73k=;
        b=LVVlMPeQ7GHeSD2u+V4xwknkcD5Yx6XDisuXVkQ5zoXxo7VzeU17am4LVYgQrTTCPa
         vBgNd+L22bTTkaYW2YXh7vzzesca6DXvhC3hxz0+Ipt/Qrr89yx0stV7rmx6KshXDFoR
         GnUnb6HfmA8KRuFvmX2kllao9ok6tAxIBmFkXdSRbvo7Lm8Tlsa0X4/ncGl64huYUo44
         cDWLZMgFjuTtKmJ7dNEbcjdwNMD9JfYrVQOJ0m8z/YFPxRIVOtkii5sf4jJEmVGWAB1S
         FQ9tjQgXV4n22pYZeGexJ6mHYCLsiTCRkWGWTSZE5g04WwAjTayEy+yDlR9w02xKiXoF
         1CUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798539436; x=1799144236; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
        b=w59TdENjAZN5jy4f+CTvTKTkaN7qaVw36xHhkcX4rQr6BGz+YpU7VSz8uPMvED7xF3
         SrbQnTiJpv7p+9DXdm38Y2YGkQxBORs0NO7FlmRozTCIRNIOwecAcZYvW69uclPJUvuf
         +lTJ+KUHqmp7k8Le/0NjpMQUpxvGFo6OfWl9KGz5wkbW0vE/KUMD2UkQ1LBi9VGeX5Tp
         93w9pkVXf+CUEFPAd/2WEJ6Iy4/vobeCfaJMRv94JJi3z1z9mPIt+X3eRoXfNOzvmnNB
         pW8qy+Z6ANRG16SqFEbFOP+D+1zNdS8q95JSGNxwDXQQrmeJi7csFD3qZfkgBN47bG2u
         VgAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539436; x=1799144236;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
        b=Q5K+Udd3grwYWlB7jR6h/HxB47gz5fzbwmnvFKSfk8tX639jGVqIMjyZNvcJrQmQ3w
         3UTnbCgbbUUQUKD57LHLLAUq9iC95PvHx8oO2sEsEyCykvAQUSZNvFN6DtIEsR3COSCN
         aprDB1wVkpL9z4cXB/AAE1hdtk7oo49rG0K8jacumivtTSuIokl0MC/n3ZLFgxsnEqXA
         Ov3ZjyUErWmkmFdJsfaXMwzeJd6xMtcXSbZrZpUzHO3KuyxewzygJZsGx1HZtp/LkS0L
         okTaSti+6D63o4UxXvSB3Cpv3tsqyAN6ylnccwqEHShGbd7wq64+n9dcs3JthBkB8Cb3
         S14w==
X-Forwarded-Encrypted: i=1; AL+hErGl7nXMwnG2OjoG+AI9vU/I2ROheMUfKxdC/2ChV0X2zlmU3tc6qBaoeRcitF9vwYo+1qDKqOeOiZxY@vger.kernel.org
X-Gm-Message-State: AB4q+uHbbCnmjdtSmOM8slats0oxJXCwHTl65pcObKM/XvpcEm762aNw
	u2qDAOpxO/IRT9keFIUIvR7TD3gZLvtRk+LHGqpaho3wNBb8zr1XzO1y2mwzTlR1AoJTNdhS8Jt
	dE4B6KulKC+r3o1xhWUfNqjEPe289MjA=
X-Gm-Gg: AZFdTZfSbnUC0xlkJmFpuIfsfJgz7WAe55JIFQNvmIovLioL/3l17ZR7ptXWtvG4ruw
	coPGqZL8K04rN5wjkbU1nXLrARi8uULF1uuzjFSSVg1MPR7jl3UEqlX/TqDqf8Q2JAnsKJFHm0H
	9TCv5Fj9d/bDrwmcZWRNMBEmHpkvFquXlU3MSmQANydIQYObg80l0wOUGYaz9I0XrvlNpIX9GVa
	N54LvHvEC8Uq39w1AVb6sv8hAJvVt83LMrMRpRCOK7WhE9HvHuWwLguzpRFYlqSybd/UL0z81Qp
	FA/os5oFr1PNC72Dd1T0vWU52yc3xF0wk6RO0LnF+5OMRJyzEii7ke/7o3PVis6VHyuS2EF5chr
	k4g2EQm/xEMgdix+E5Mryz2YW7gDpk89QZATXgClh/Jt4+BdPEjrShRWwaSG5isuqvDBb6PQSqg
	QBfxDbVDIVE0obwQZhvA==
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id
 5a478bee46e88-38d0d545f4bmr27370761eec.21.1798539435852; Tue, 29 Dec 2026
 02:17:15 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 02:17:15 -0800
In-Reply-To: <20261229-uncovered-hedgehog-of-might-8b6b0a@quoll>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com> <20261229-uncovered-hedgehog-of-might-8b6b0a@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yf l <lyf98405@gmail.com>
Date: Tue, 29 Dec 2026 02:17:15 -0800
X-Gm-Features: Aa3M54qZVaHsICMmOPsfHldIh9UU5e2cws3S_NnLwEBcIcIAKTZKTM-cotmhmSk
Message-ID: <CAGB8mR-eOQ0P-djnwWQFiqk_YTpRtQOht2U0Ta66Uk=UnUNb2w@mail.gmail.com>
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
To: Krzysztof Kozlowski <krzk@kernel.org>, Liu Yufei <lyf98405@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 29, 2026 at 09:48:08AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 05:01:04PM +0800, Liu Yufei wrote:
> > +config I2C_HI3516CV610
> > +	tristate "HiSilicon Hi3516CV610 I2C controller"
> > +	depends on ARCH_HISI || COMPILE_TEST
>
> Where is the HI3516CV610 SoC patchset? Why would we want a driver for
> hardware which is currently completely unusable?

I am currently working on the bring-up for this SoC.
The clock driver series [1] is currently waiting for review on the
driver part. The clock dt-bindings only have a minor change requested
left, and I am waiting for feedback on the driver before sending v3.

The minimal SoC DTS is waiting on the clock bindings so it does not
lack a clock source (and to avoid cross-tree header dependencies).

[1] https://lore.kernel.org/all/20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com/
