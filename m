Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175036;
	b=0j7OPJzO3/HsTZTkKXFmQWtxRpziBjF9Xz8F9GwBGXz198AAs/O07+55mI7jcRYlL2LV
	 4PyGiMZsn7fNfcCYU8SEfI+HVvGf9zB5Ssr1K0hqou5yjHczVf27Ytukp4FawXirk5raN
	 r3tzQpUTGenUAPqJAeWpccyfOZJ9/KKZnde09CfMYyWbm8/8mV1hkS6TEz1jjq5aqh/mg
	 DdkrMGkVGnCxm6zxtyBo+qgL9MPIkLjjLrGgv6IvuiK/hGRPDjE+knjA1oUT8XqFX7/KT
	 FPTxJeJtnEgaejsTZ/6lpjNB0YaM9evw2J/Tn0BLUbWnrxU7NzE3tAuF1Mg/9vnexuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
	b=mIsSsuOvE9Ji6t0iF2kAQrCtHoU3Qxw7QTgYNVjReTpjuYOUq4YBV9QcauAGDO9BdTfA
	 i6XYDqXGfK6l2x8vTLEYjUKK+PsUcoFv9EOgfDSNXcR1FJ3gVRhf1lY0tAowOLgmnOJEt
	 eyzDQg8fVUM6eMDuTzcHYGZej/MBc+W08gJlwlbPp1ZYYPHPfc8Z43nGyCN8Yn5iJ12Bz
	 zvrIIXSG/86SOAHY4HhxqX4puO/AoVTLiFTnk4ZrMYSKzhVIuzbe5+oAjjPTY2Kvrx5/F
	 4SJu/pq7YByB2dbCIqoMUg9stuzBWZHJEu+MmeUbJKe+TwTkrFEYDyjCHU/ZyW/DTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfpOgpTV;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C680606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 05:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C680606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfpOgpTV
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4733023eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 21:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175035; x=1798779835; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=sfpOgpTV640acXZkia/74j41LUki94QpjCtPEu/aAdW+2bQXrFrkg/kbeMXgvfIR7+
         kGow0ekxdi1GHNMGFTE+p0/p6eK1bbLvtEttYbPz0oY6lal7RlK/zz+Q7jTToO2ACnX+
         2SO3k9e8kAHvarDFwB2ZDu1inpdklrtAM3Qh7ZEzFnzzdRwK0Zn34Hj9IRgTAkaTFozI
         xZfu3Q+StrI/ZOCOr61YYxCbEEFleEO/12Cg5E3JeiF3LmUwLPqAJhxkbAP/K4iWpCog
         2lOkq1a9E3VSqENIuaR3fG0zRQOa3UM9WJ+nrBlr4JfVNMKvh+zyZv9mznzzTZoDYCFj
         b24Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175035; x=1798779835;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=XtQJ5fNBlPj5uzPxuzM0CQ4h4efPyCtuYUkecrFMK1A52X4d1HCpcK7m+gBUZfdEaV
         OaIOT5J/iiwsnxNWPcRvekGSiH5A74WpJLQ17IuqgZpim7DhrZ4baEYsdo+L0sfFilUQ
         zNepW8i9vk1aBNit6LFGz92TOtLYSFV0jPXMLthBRDz9OOxC9EGMfiycn3GthmdJ2f4l
         wicIPYJ0UltZJri4+kN+XTq+EvYLfIi7sq28j/nqRc9bnCH/gRyUoUMrjXjwdLV+Q2Vp
         xIJ/ZrLxQu6o7x8EfyrGJV5Ir5vD/wJBFx2m+BPu78idgrBQ37r80ORmL/4xDbm4TPvY
         cLMA==
X-Forwarded-Encrypted: i=1; AL+hErF3mV8hO4n56oZ5hopdnXPLbBXtCEFFEn57DCBT+nH77IdfhFOXI1hFpOqaId3lFJUGW8gZJY/dv5rq@vger.kernel.org
X-Gm-Message-State: AB4q+uF3lsRKwXInb2DgvFAso1oxnfiw/H7K5dMixXfxeV1lVjZUwWOO
	cJArFW2GSC37M1TitivnPo1sVBH4eUfssRE8bjvLbkD80uoHoFJknVMg
X-Gm-Gg: AZFdTZcYkjKbUk10TBGDrdpTX7DR6eCCpHHtSb9WtybLcK25246BVJ6NWCOoIzRU34f
	rLSc1mh3AvGwudnlT4HBS9TV2KYmWGEBe/VzYbq1XqkJX23QZ02SHoyXeYlRMQLUnlHM+UAs7QE
	QLjD6djyg5J9EKqZ7ueHJJtpDtMUAbXYQONtjpSmqTdIx4CZxmvfmWS4gCbPkNqmAVtcwJLIxKD
	FruwdeJeEaUY0pVGPTJU2NY/SYYOrFud/3GbmHB+EFwcf9hjGQE2UZMQ8cYWA0XtdEIn3iW+yUK
	maQQDoB3YRg37/tL10w/1Az5LN94r/BmS7AXQ+II3NN/Jifii8ZGSq2hDSlRqKR/amnNJa6NE6W
	w3pGM1BGRhnw2XXIUMcU7mcZA0UI43DHZe9q2hQF5wTW57AWvyRD3x16RH/lv4UjAnZF1NQNxOf
	IiB7+ZqJ7Hx85PWqmlbbCPxNIB4Axbg3fz7ARJMwNeYPMWBcIUFlQEnpd0Z/O1/BRM+lmLBKtgp
	R5HJzQVwyiPxeh4U6pqipwoA7go/bsUkH3CacnaD08mRI2Kk2UYn4PIB37xJhvw0l3CbJXcmawI
	jzxB62++bVaHN88ERZuklFk6ryj/gWYDcQ+5TQ9jcz6FI1Qngv7jUhQxLX/r2GJdnTrB
X-Received: by 2002:a05:7300:2d07:b0:38d:1765:c190 with SMTP id 5a478bee46e88-38d1765c3c2mr7559432eec.28.1798175035123;
        Thu, 24 Dec 2026 21:03:55 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm53721991eec.4.2026.12.24.21.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:03:54 -0800 (PST)
Date: Fri, 25 Dec 2026 13:03:29 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <pfpe3625k2auikn6yvm2cyvtisslmo4d6urx64hxktdtivh3ub@w5btukyo4yay>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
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
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

SpacemiT confirmed that writing 1 to an INT_ENB bit masks the
corresponding interrupt. There is no separate global interrupt
enable bit.

INT_CLR is write-one-to-clear.

I'll add comments explaining the semantics of both registers in v1.

Best regards,
Jiayu Du

