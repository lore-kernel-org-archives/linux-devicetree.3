Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664114;
	b=Zh0tpcBzYwqBsZbd4CU4S7wvYQV8VVVRdz+j4o42kazpv4Li11k0Vk1X9DhOrL62yu7B
	 bQ/d9UZTVGnhlX3hnIddUaqnUtTuVYP2xhLxDwHFU677RVOTU9vijyqWGr5w/6a6gM6JH
	 UFCA/jYhb6z+Umcba9uP0P3XJvvcggYiYKVxiyDxaeFUq3Cnzsq54eE2wCk0SgPd5LO1I
	 Rk9Bi/DYkCH5uoiHV2kArluZyZn2P4Nyz8iLWnSKCr5fLuZaLQmTgI3Gf6nnH9VDM2OhJ
	 UvZK3GOGKy/NoZ7fF996O8boTMA/F6yWkpAbbv/Jp8iHmNJn+KqVFH5XtN8yiNMs4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PRGuEDHEfyVDiUk0+Q8kC6jaK7ye63KSYcKBh+kO9dE=;
	b=ysyUXMbUZnnh2p/og6rjkTiITUjDmJe/E54s6oe/rLAeI9/YZoygRnzglXfkVQOpQ+A3
	 RNXa2TGDdRkSa1ta3FEUtNKYomgYo0sydxaCxeuP4MzJOKCMuenG6XDQZHUp3Ng/W7ucK
	 PDQ1Vs69kmWhQ+I7wZVWZBV8YBvXGldRC9QsnjagM3QDm/T1sEeBsJv43VJ3gGHlVR2Qi
	 jPX0T1EPavRa17/PZWMhtVz1A/y08LAdj2kTGBo3IsswKgWUJAcSpTW0Wu5+3NTEZw8VX
	 xiZdGuh4DJGXfhoOUNVTKv+z2NSY+GURveplxRkDq96qkbJgwYYYVDzXnKpUrpAPwpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPWVGWOQ;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD8F606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD8F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPWVGWOQ
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c567aacc198so1085803566b.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 12:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798664113; x=1799268913; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PRGuEDHEfyVDiUk0+Q8kC6jaK7ye63KSYcKBh+kO9dE=;
        b=VPWVGWOQR87Yjs+ZqFx2xKVue1xdKyM7Amyfgh+k3KrCKuSg/PWA1hvGTdD7/ASxEA
         nFV38B9gbpM3aVtoumZwFK9UyYxZlcQqXZ0uJpRegZY8daZ26UN3UjOz12pLs55DMAxe
         KNN1E5+UW8Xf4dQDVjHXoHRluWNxwOpbxTJtPlPVHrO34bc+9+FzX+53dOpFnf2Mo8Nc
         I6VPZYPxgzPrQYxcTCcDxYMJt3NXQkK6syVNDUGxSth/9z/v6dFB6xrbELGkhFgL7TgM
         QOIeaEENPzaRu0Olw6TilZykr2WMmOA9jIs+JwNX2bfLEfE5tZ+wvj9U628WC4Kv9//l
         LpEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664113; x=1799268913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRGuEDHEfyVDiUk0+Q8kC6jaK7ye63KSYcKBh+kO9dE=;
        b=o7ERRBCAXYCbVyhXP7pn1rQxcWvOV3syCMz3VncD/cP3kwYrChfdbSPkUTz+L/uC9v
         OEYwQDs5RKfPDvOaeGv/WKQS1pPypePFO3+Rk/q1+3swdQTDk3YFkHu9+6bB85dBhEmx
         VCr3y+CLBOB5IDafNyoyfNBp8RuHDwYoDZ02M6ZP0WvoNI38KPvTSk5CZUJVwhgUXzbB
         xfD+vl0h5PFW1wh5M0vw1FZQR53VbAh5g6PV0curHouIVVkWA1C0lnnttAM/JHtE+vN6
         byj9pWBkwPuwwOK9KRMNRLiELE0mgLo4dz90aTOPAUh8iEWTzKsK/oYcsaCxFvXlkWby
         fnUg==
X-Forwarded-Encrypted: i=1; AL+hErFno4eVMWAVsnZoQfgQxr8F+YAvC8JuvpLMyW1g6mjWM7RJ1lhdpqzaPPGgHzZ2NQNpwvWjx9ePEW8j@vger.kernel.org
X-Gm-Message-State: AB4q+uHnfZoGw09o/rl2mForHwXDTFxuLvsueaJI9Z/jTq7r9qh3XCzc
	eaRkZ2b77DGnEk5BE8tWs3x4eG8M+XXiQRGQZIZjjcWWEat2m71+S+0U
X-Gm-Gg: AZFdTZdU3mhvevSmxcSHSy4iKK4zmwUcO3VD8dC2/umRvKPIx1OqcvRYruu4zcKgcY0
	f6L/L1uYQfvb5n+W9s54JoCu9bVqlE3Y2IbvNMjy1tDZVuaAA9jWC/1vqTm1rYfEVNhRp8tzkNg
	KuL7jmynmdDld7ScPSGkLGigbw2Omc6/GmFjm22xtZLrvORm7KY1gaPM8W6XQPGpjvoEseMPzZy
	OyKhOCREidaNULgaNd+GL0w6eaC3lWF4r4oD7TbO4thjzbALjkRXBAFpvz7LwnI4W1meFRMlzZw
	cwOnROBJPjqsIMUSzKvMLZ7wd2GwyC3fVi8esBqeeubaGdb1t+9vdZBfkVfLUBHCqtsuNojiFID
	W5mWRczzF3YL7VO4M5eNTCH3A7u2gv+Z7I4r7MqAqR6DEvkPC771NFhbDYivzYFkNKO9dIg/YY5
	a33oK0HV2DL+KmLWS0WPYRWFlavJTde+m4r5hAbYtO+6t2HPEZ46U4/QkA72WrOOS4h7nadEzfF
	p19/68/3AfJEkUKn9ssYVR5VC9zOl32SeSd2eJRArWl4bcdrJIeppCsprJvbbAxo6ErrMUOLPDZ
	Cs8xpQkvPtBJYXGK4kSNh+LI0Pa4sXQP/ii7Un1Nf+bMlcoJ7OlcZFmIjPvoL2MPZ4xcYGH5
X-Received: by 2002:a17:907:d40e:b0:c51:f967:649c with SMTP id a640c23a62f3a-c59ea7be693mr1581809266b.8.1798664112646;
        Wed, 30 Dec 2026 12:55:12 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm1029712666b.3.2026.12.30.12.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:55:11 -0800 (PST)
Date: Wed, 30 Dec 2026 21:55:10 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: Burke Cates <burke.cates@gmail.com>
Cc: andersson@kernel.org, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Protect the
 OOB QUP clocks
Message-ID: <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
References: <20261229225524.52753-1-burke.cates@gmail.com>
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
In-Reply-To: <20261229225524.52753-1-burke.cates@gmail.com>

On Tue, Dec 29, 2026 at 17:55:24 -0500, Burke Cates wrote:
> TrustZone needs GCC_QUPV3_OOB_M_AHB_CLK and GCC_QUPV3_OOB_S0_CLK to write
> non-volatile EFI variables. The firmware leaves both running, but nothing
> in the device tree uses them, so clk_disable_unused() gates them during
> boot. After that, every non-volatile SetVariable call through uefisecapp
> stalls for about 3.4 seconds and fails with EFI_DEVICE_ERROR, which
> efivarfs reports as -EIO.
> 
> List the two clocks in protected-clocks, so that Linux doesn't register
> them and leaves them running. Writes then take about 0.6 seconds and the
> variables persist across a reboot.
> 
> The firmware TPM needs the same two clocks.
> 
> Fixes: e8fbbca94db7 ("arm64: dts: qcom: glymur: Add Asus Zenbook A16 (UX3607OA)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Burke Cates <burke.cates@gmail.com>
> ---
>
> Notes:
>     Tested on the A16 (BIOS 314) on mainline a79543c10b20 with no patches
>     except this one. Same kernel image, with and without the property:
>      - without (1 boot): 3 of 3 non-volatile writes fail with -EIO after 3.4 s
>      - with (2 boots): 6 of 6 writes work and read back, in about 0.6 s
>     
>     Tested earlier on 7.4-rc3 with out-of-tree Glymur patches and BIOS 312:
>     the same result, and a variable was read back after a reboot. With an
>     out-of-tree TPM driver, the firmware TPM's first command fails and the TPM
>     stays in failure mode in 5 of 5 boots without the two clocks.
>     
>     Another A16 owner reports the same EFI write failure, fixed by TPM patches
>     that include this change:
>     https://github.com/FixItFoundry/zenbook-a16-linux/pull/45
>     
>     I don't know what TrustZone has on this serial engine. The other Glymur
>     boards reserve the same "OOB UART" pins, so they may need this too, but I
>     can only test the A16. Would you rather have it in glymur.dtsi?
[...]

At the very least Asus' Zenbook A14 (ux3407na) needs the same change
as well.

I applied the same change to ux3407na's dts file.

Before: efibootmgr errors out with input/output error when trying
to change the boot order or when adding a new boot entry

After: efibootmgr could change the boot order and it sticks across
boots.

Regards,
Troels
