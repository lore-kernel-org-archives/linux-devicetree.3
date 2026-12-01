Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118965;
	b=nUgS2ikp2ZKg/UoaSkDBGqQC8Hi171ElH9mbBdxeTo7pywcVzk2uR/pCg4L5j1IVucUa
	 jSIY5iDKb8BuMPmBgCuKC8KMD+ov365oDik8TU9oXCuozhTLtv/qWxfW2uCfY0KC4QOex
	 JL6EIOsc9rlvOiJ/BWlOX/ErwcI9f84i9DqAzimV/V/sbR9Z24z4Svk+C+CQSQJjjtV04
	 Wo4Dnb1xBxTKZNB8n7kYppBB2CUwJLa7fXYzLe7Vw/TgGurP4vkZHIaVhFTKb3tkm9jhV
	 MBbsGX6RB5iMW1CpKxxmld96ihLYQryTA1XeAWrgdpvhiPHyRQP4GT6HtDS4l+8uGWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
	b=c8ZUH0ro3VMsuaZY/qh863AbVORQLxx5ErqfhLDiOSxeuvZybcM1rOhHUsluBoNJ/moY
	 WW/S7p3cNiJ9gt+lgMXwd81eyJjAXXRdPCYBM1v0aaj+/bkJZiBMBenQp37MGKqrH7AV2
	 WzLTd4EbXU22r+vGn8eQKAhqYSUrcbyQKHmjWl2nDMPLREjASZUNRC8hC+7k4NQEGtep1
	 cB/bSA0+mNylyJL5ppPf98D3/DSVxsrlzzqns7z4aBFAbKTiRl69U06QgmFUYQfaxtq7e
	 BBUK9PuxRLFRyyi0+omk7ia+ow3uNZZM2waZkKG6EyBIFSz4z/2cvk3jIkLEN9M2PPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ax57HIJp;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7595606A33A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7595606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ax57HIJp
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5358159b3a.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118964; x=1796723764; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
        b=Ax57HIJpedOfccR9aEGhtmUz6o2vKsAgIWEdFOx0hY/iXHhYg1EXpAH0FK26S4kB2m
         5xq6RKUg5Zaya8IOg6O1aefLaQ8Gj3O5a/i2ULsNPCbV76+fclJ8sBjIPKu0iem6ttPA
         Dle2SOOOlg/WPJew0/Hp86krg7Zni6BvbZV3k10HLUUeMKywpMugIlK6wTgEC9dZWv2R
         FS+ABU+pTNQKE4v6PiZcTgVIArLb/6luL5Zkh4Qq83KR3dRR1ivErRdmx5X8hYnV5jzK
         +mgOz5/Ny1rHnmfDjG6WLbSj7IC8Rq9ZhD2V034PasqP12HAgdxVeA70gIomWDZJYAo0
         oyrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118964; x=1796723764;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
        b=eFltbqwUz2uGyB6w4MocMaVtSVqllPHmpzDpPTBwwvk/XOe4OHuOeLZQXWYY/rImTl
         F0ws7A5S+Glzj/U9Vr8dSIKQ63CL6Lsfuwbed+6QH+CYVk5fJXjuPHblYu2aZ2Gup6nw
         Q8nkamDvCJky6qZ2RatXrwuermU4lVZAzd+tDwS9eBikrNQ6LMe7DTlH5//IwaCtKkWz
         kZRJEPk4Z50DhzUFQdtvsal9aKfc/dZYiNTGqyJBtSl9dSQ0cBWIFg+CnS2um8OzyeOe
         1jbz0BVvRq76uVZPdUj5irxhMwwH7/cPEoWTRPhVezqydlGscvZxyTym1tjJNMVSjKad
         Tb2A==
X-Forwarded-Encrypted: i=1; AL+hErE0gIQPKDf5wOEnsl25RCvMBnMCsHHP5uHu1VhJrW+d/y1XaFvajrkuvyfx3llSGwdmQ9UMIXNFHBhV@vger.kernel.org
X-Gm-Message-State: APuU4Z/vil+FwjVZ472yIHxHX7VV0EB3O0jo8BiBhTYmWmK+k8k+un5p
	0Tpw0nEg/HIUnMfCU9/92+7/JISS7v4pRYjAvRlftW0F4fGcMwFxg8Ls
X-Gm-Gg: AZFdTZd+i9PWW/p14ZeyjwLYkuxp20ulmuRVpW0/SgPTT6/Paco6qxkbqFpyOgewFk0
	+iDjEBK91WdR1cfTpwz/rKmxSHupaDttULiIw+LuVvTnRgR0jfCGIzOzNzAmDO0TiBYxorkVs+2
	tBcc7akziOAQefHq61nvwr3ucAualKfxwi4Dhbhaw3D1Qx7un1uNJd9hpixmhBC4bMVbCotUfLP
	S3Dww3+UNJFLqn9YIe5rF9JeVf/5MJ78V5vyRBC9ew6bqifrjMfqpRt3gQaIn6ohw+Gs1jpspwe
	nDnc9kiijOwEGS/WchE6B5XsatRvu3G4PwVMfa+Wc/6eehBq4Hew7dbkE10XU37zmwkcNL3q/0i
	Bb1E8yOmPmwTjHW4oenvdKdv7Fb6SpdkBb7IbX19CEGYnk+7Qk0qizyEfilOd+AXVB9kkApmsAe
	Ju2CUaaMjh+kaTS9ZGT4aPZNPBeg+zoPaBVfmMme6/iQJ0Ei4qswa79P60nI7K/+fxRIS5zSuNw
	KZ95A58szPWYfe86oCD6e4kIDLQeTFHJ7WsYHEXDLViuil+6AxvH17TS7BGsKiMiUV6xJSUiXYB
	ScY+Qrv9uhoJCxk5s8BxJaeB
X-Received: by 2002:a05:6a00:1d99:b0:88d:4241:9fa4 with SMTP id d2e1a72fcca58-8c87c486ba1mr21386225b3a.11.1796118963933;
        Tue, 01 Dec 2026 01:56:03 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4c43bsm19023321b3a.26.2026.12.01.01.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:56:03 -0800 (PST)
Date: Tue, 1 Dec 2026 17:55:56 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: srini@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, dlan@kernel.org, me@ziyao.cc, aurelien@aurel32.net, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	p.zabel@pengutronix.de, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
Message-ID: <22wk65eoc3uetcif3s4tmur5mtmvntrfgbcjo4wbt4d34tgu3l@bheabe7v64w3>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-3-duge1256@gmail.com>
 <DN8BH95I9G6U.17LCLAR9QRLPS@linux.spacemit.com>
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
In-Reply-To: <DN8BH95I9G6U.17LCLAR9QRLPS@linux.spacemit.com>

On Mon, Nov 30, 2026 at 06:04:18AM +0000, Troy Mitchell wrote:
> On Sun Nov 29, 2026 at 2:42 PM GMT, Jiayu Du wrote:
> > Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
> > controller. These banks contain temperature calibration parameters and
> > other configuration data.
> >
> > Banks 1 and 2 contain the root key and SSK. Keep them outside the
> > readable NVMEM ranges.
> >
> > Reload the shadows during probe and cache the data for subsequent reads.
> > Use a 512-byte NVMEM space with bank-based offsets and keepouts for the
> > other banks.
> >
> > Signed-off-by: Jiayu Du <duge1256@gmail.com>
> > Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested on CoM260 with both the vendor firmware and a build that skips the
> eFuse reload; nvmem contents match the shadow registers

Thanks for reviewing and testing this on CoM260!

Best regards,
Jiayu Du

> 
> Tested-by: Troy Mitchell <troy.mitchell@linux.spacemit.com> # CoM260
> Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> 
> -- 
> Troy Mitchell
> 


