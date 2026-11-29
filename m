Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795925133;
	b=RLr279LI+QUSoLYd0SWI7gXXY8WGRt3GIRENMQdSNNQ+R8Zeaxch0N+Nb0F3MHAKIsrq
	 7qIeRfWk9iZMxNE6frY+ADSrEbQZKCDHJBT13o51TJ2mWKls1QTLQIHDklvjPVpzfYpF6
	 PYEFN8wndUEoL804SGhwiIP3IVgsYe471kFUUNPXDaa5drVyOHmOiU/vG0Lj2Db7e6BCK
	 htthBbWL5gJWmRdkbG29DcJa0pKIKxzQKIzQ5j+0iz/gw7Y4xv8iYVM6tfJNjgiKxo94J
	 +L5aF2m2jVG3GXNKCxVBOD0H7t5w1OPV1qOocZsoB6CXBqrp9xS1Acmrp6J5rZ4phiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795925133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
	b=2YOTPrHgWMMzTaFeyvdWnMXo6voC99zRSMVrenoxl/8fop3yAu0mxem8BwLKzoI8ESS8
	 mJXtpIIEhljwDsB/gqMVSJQ42bntT9fWej2+llwMR2kQZTbCpq3wu3/hZj7UGjbgYmXBj
	 gIs5dpISym5kVdA33JDj88/jxVeIK81a7aMiIxO/0KtjCzL+Jv/M7GVO1b5wThZ98Q6pR
	 x6/ujNCwXPWFrkuCHUQpKVh0fAHteXlKv7zHYvoLhAJCPPdO3n0RgG9WGIjklcZqSLQH9
	 ELIrfDp++BTjt06m8DeuImOQTxIgYMEzlEaCmrNoPbe3jDrfUzDt8ZrRRWVhRUdgIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ya7K1taL;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB8F606A323
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 04:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB8F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ya7K1taL
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f048476ab9so64821905ad.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 20:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795925132; x=1796529932; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
        b=Ya7K1taLrMJQplaTqsGGcKPGjwdulhIJ86Gie4hbyB5hHCZgKBzq3FS9YqIX9Shmli
         gOhgm6bLEosX0VG+x4P+SGsm/fvrCm7yUV0z4M0v9yf3UuMmDXUcs3RQrLKJx5+x5REt
         lBNyNXha2ososWG9ysyMOygncR8T/15kQGo/I7NWK+DIXzNbEUje8Zcl6RuXU5ZhjCHM
         UCFQqheIKxXccvaJ4tz0EasNFiHZxMhInRkj1BDViC07ZZtZdkye/p6F5Tc1jnFTYjlG
         VBAzsAR8/rimuEmA30N6L2urtQ6A9mT+9dfT02XU85UgtGqMPy1nDkY/WjlewXBkQwKT
         EKNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795925132; x=1796529932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLaeAY/Jg+l85MUcHco0sUqWjnaU2xfdYBMY7rEEAbM=;
        b=xNQz9S8tujEv2U26B59zNUCw/zkjzXbVqpTYWmCGA0bQ7DbXQ+T4+4JA8caxBZ82Xd
         ttUIOO+bk9oYCOaApANWRQihadn/sYIykCR0f3b/7lu6/fqO9sTiqLPpNgNBLkBzFDVB
         QBdN9HYWpPYINIS/OlhyrQFZ/+xCN/znDhYBo/Qi2bQ+9Wl02l5rdtNGB3wiSfMM1gVA
         +LpwnYIp+JOuOXrr3JS1zoMfn2yzQYIaK1zvCQb7KWnEumKsJbNBKPPLCQlF6ahqbvwR
         o0VPBFp13ItLf/4PKfMK3AzVFNF2brHPSmwhfiSYsnCzlW8QXNbJ7A2gDjQX0o6EPGLo
         Cy7Q==
X-Forwarded-Encrypted: i=1; AL+hErHFU9Z3nbsvzdW3n5olJIkj/KCCCPzMP4w/35jJ1uP3Qu5VFUhoOiXfDLSzMxlIZN7PrSG1TTAyr1gK@vger.kernel.org
X-Gm-Message-State: APuU4Z8yMsf+r2eus+B8zQnCWNOuy17HHmIDXbjP5QgRJOssgc3up/p6
	b2p6jDQ2IDRCOc4sk8rIhM/TA8uGwpq7W52GKZKZ9rVRlLrIXwm1qFBp
X-Gm-Gg: AZFdTZdX7wZO7+OlLKwMz9HcXSOeObgXuAr7myiZfnl7DrqcBug5XDu8iZhgtRiQyFM
	1n7RF5iz9cieOuWZ2cwVL17tr8YQuNtV50u4SaLIjNCqZSYXX0XomRv5Meqi4f3hTuVlm0wVI3T
	Ehv7mrFqRQwBBRVFaIWkYJ5NTHULxwEQNJXJqGmt0nKujdhDXQpQMZWdVzF/L4P5b5IK9S5M+uT
	dS3iHZfhuH/5/3DTKx/NAktmC38noy0TdLkLAPRmXYzFN3zoEhNAURTNBbY/zs7386vce/b/dsF
	KNHVjzzeKQe+y/cdBRWm0wcEE+HGgvAQLD6jtDYnDwL3H3pOrrtQOY8MDB9KrxeUPbRitRjLvG0
	GaemNH0CDbTT9eqWDetdJntZPeymdIDGMX3BIYBmXijdslEZAuyowRou3e80AdZchb3LFweCuFP
	Oo6sxYmRASgEqTDiLlWaH/vLHJMvY9VcZ2Mf/IbsDR2BinPsarFxr0JiTD20bjUqFYrYB495T0J
	iQx8DsYbFa1MRdMPk4BP2w3w/6XtbsqX4euaQov5YJ8FWjSxam3ZPOMoEkqnCggGcn/bo66WXLJ
	7N1ddL+47iGnD0IPDkdquBe4EOo=
X-Received: by 2002:a17:903:37cc:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f04ebf86e9mr267547765ad.60.1795925131753;
        Sat, 28 Nov 2026 20:05:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2ad2sm144401435ad.16.2026.11.28.20.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:05:31 -0800 (PST)
Date: Sun, 29 Nov 2026 12:05:19 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: "GUO Ren (XuanTie)" <guoren@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 3/3] irqchip/aclint-sswi: Add csky,c900-aclint-sswi
 support
Message-ID: <awuke71vXaYqRWnp@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-3-003d9b8b9588@kernel.org>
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
In-Reply-To: <20261129-sswi-v1-3-003d9b8b9588@kernel.org>

On Sun, Nov 29, 2026 at 03:25:22AM +0000, GUO Ren (XuanTie) wrote:
> Add a match entry for the "csky,c900-aclint-sswi" compatible of the
> XuanTie C9XX SSWI device. It is identical to the device matched by
> the deprecated "thead,c900-aclint-sswi" compatible, so use the
> generic probe.
> 
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> ---
>  drivers/irqchip/irq-aclint-sswi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-sswi.c
> index f48f042dccdf..9dc2b31f880c 100644
> --- a/drivers/irqchip/irq-aclint-sswi.c
> +++ b/drivers/irqchip/irq-aclint-sswi.c
> @@ -181,3 +181,4 @@ IRQCHIP_DECLARE(mips_p8700_sswi, "mips,p8700-aclint-sswi", generic_aclint_sswi_e
>  IRQCHIP_DECLARE(nuclei_ux900_sswi, "nuclei,ux900-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(spacemit_k3_sswi, "spacemit,k3-aclint-sswi", generic_aclint_sswi_early_probe);
>  IRQCHIP_DECLARE(thead_aclint_sswi, "thead,c900-aclint-sswi", generic_aclint_sswi_early_probe);
> +IRQCHIP_DECLARE(csky_aclint_sswi, "csky,c900-aclint-sswi", generic_aclint_sswi_early_probe);
> 
> -- 
> 2.43.0
> 

LGTM.

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
