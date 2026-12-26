Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321175;
	b=4mqx2qprDDAX/Z/IyOWIwzNkhsWO+AGffNQTiH7dhZv1MKu6qcbJlS9zg6K1BLSsjwxk
	 7aISSqcjZ4c8maL+wE0+9iTyHRSq5JyiiuMZoyoIqYJq9JF+yiErZt4YMLDOCwwg0mwZs
	 3hYnVWdLiihXqVfA1J4zg4WYzLzFr2Eq8YovO/KOUItSoaHJaiNaTOlNFWl2yHu/6112G
	 VUuVxkVGcGJTx62+TEnL0XRmEDJEPUQnBsdg1EELdf3y82dhA+k9YmBrbxox5D94NqBlo
	 SDAd53vTa1+pvcb0ucRiDYmiufJcI/mazv7mGYEnv1vcRv54hEvVxSA0/RLF6ZoqCpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
	b=L+1QpMWHUxSUR+vHwdmVSFOVBn3s9SOgYLRi+38GebO16fsqqdyhFy5PVlaFeJRJHuoO
	 aFkPLdBuoUCZT7i0B69GEUyv4I9SkCEyKi5nZru/LC33wcVAU7qXyYEtxvhMmByS4qjp0
	 APzUcunIPqUzh3ZYBuCc7FllQwLTEAYkpKmsGxXEmqY9d+TGw/YBCGn7oODZLdJqdlpX2
	 JBUx6oN1FP0Z1a7o1KNV5ByU/k3xEF2JZpMDy0f/aEy4vBvNygeCZN8w5XXBClCqLTgz9
	 w46AY3xkYZfY3AufQ3ezjaoW1cWJMgYr9zqJSByild1bcUAZfduil+mlKepLHW3MT2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UTDX/veo";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB88606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 21:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTDX/veo
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8138329eec.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 13:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321174; x=1798925974; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=UTDX/veogiYA6Zg0lT9fHIBxb0C/K9f6vrujJHqhjp4UUgWuEmLgfYeGruHoyVty2N
         GbmnE4AAf5IUsgrJUPZms2TpzoR+Ue7uaQH3xA5IDJnN5phiV+9v/VdkhHI1t7oJfdjN
         GPuF+9Xgu647OvHjoP+y6dEpMaudumRGiW6bbDLXH0PXb5T57+OX4AscO4kSxO0VGVfW
         nCk8kHMaoTqNySDiHAIz0qgfgo2jlKi7x+FzVCiKt96IssUEhjsfR+zYz8Rp4bFDF4fY
         BoVspXnybdUUJLpDYIPe1mcCX7B0sqxgmQCfwggb3DE9FpSDFk/6+u45eHsnRHOQcGDA
         glUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321174; x=1798925974;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=SZpE33oaO0+LLdkqyjHrd5lyuN9eNzA0xeuUs90uoMiE2il1da7eKt0h8dhPkwR6Jx
         UXKn5gRXjEnE1CyCOk7nN+Gr+OJ+xsVAe26dZa4yJ8p/iS2rErTHCESPTlJMaoPPeNeh
         wlBcDXDXWFnfY6zfYz7eWvwNyURxuOrPxEDZ4QbqVpwM4Wooa3BKkFvP+HenevQ/bBcL
         O+DrMBil4LPpiyHr6HWcfRxzkVhhGh5uFFYPGkK2sS3uTXdi5anLlFSX3ATtbcAm0wMV
         cBDuSbaZPl6/V4HQ4S+dDJq1CIzUPPhGsAvPGcx23LCPWY40u4cHIglRD9GVjNXPnT82
         sUMg==
X-Forwarded-Encrypted: i=1; AL+hErEfX80YyBSfgSwdFt0MVPVkISFgRiTp4Bes1Oa7rpvv/s55Xnnyl3IQckPabB7wedLqhwoKpnfdDvfS@vger.kernel.org
X-Gm-Message-State: AB4q+uGuN/i/1maSEbk8WbJT8kHuGftqB9dwl43xzSTbsMvb8CNGMTYy
	o4CTVNKcSEeX7+/g1m0LKlOqBTppqdhFIucDndqMGhFTK0qfku3rAHo8
X-Gm-Gg: AZFdTZdrAvaaDhh/9AQ/ruvotZWPdaHI+nLfx/W0gnSq533k6D895m0iNYQFUd0H80w
	Y7/R2mz4+lmkUEloTEJYoYw1I0X18yVnp+ZDFdBd5h4aW+JQlk7uYSQEbdsGa45DyLpG//037X0
	Luo7w7HrQCOhl5Z4YfHPq+21VDk+ySmyl+akEjTcCbXpzi9zv2BOKbCfrVTlV/z/GtPsWEDgI8z
	UHKTndiYZbDy02qYJM76e69+5gvDwyA4ItU6aEEk5bkJbKhR9jIwjgFpsCdG2EnU3+DKtgMzewd
	D72m1L8EyloMlIfmHVeNDF1+nVizieq51EW4djr2PnDfFMMDzkwDmrhyoR6TlWYcSnEeCF3BRy0
	lZ43jHji8DThzaexQyKt+dIG9jjCLwzz5nob3NO7fPnOvjQRpYJ+JWGF7gRfoJT2PP+MnksNCMy
	uUzlX7UMarZCO+/RVKDwwJd5+/nYT1xfzirPyf/FdSHgQTzerZut1sZa/jBs5JL7MjtymjzLVsW
	P3KYMdZ1FWCwWBwTpJ1dMVrGnB8MJKSR403tGumNhze3i4V/z0tHS84nXq+g9c4z/5MbzgB6x8b
	bmfLLxHwwH/5EoM/xphGcJqjozV4Olx2ljhozK/NlFz3bW0dxpB5YRtpljTBgYJwdy3tZb1PrYM
	Kxi8mt+9SE5cevg==
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr21401290eec.9.1798321174181;
        Sat, 26 Dec 2026 13:39:34 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm28498601eec.20.2026.12.26.13.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:39:33 -0800 (PST)
Date: Sat, 26 Dec 2026 13:39:33 -0800
Message-ID: <405e3f13529784cb852e5a11a01a1e1c@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: mtk-pmic-keys - Tell press from release by the interrupt
In-Reply-To: <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 13, 2026 at 02:04:20PM +0530, Venkat Yadlapati wrote:
> With separate press and release interrupts, the interrupt already says
> what happened. The debounced status read back may have changed again by
> the time the threaded handler runs, which is likely on a slow bus such
> as SPMI, and a quick press is then reported as two releases or two
> presses.
>
> Use the interrupt when there is a release interrupt.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
> index 6f14318f3b87..401e7143185e 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -207,11 +207,18 @@ static irqreturn_t mtk_pmic_keys_irq_handler_thread(int irq, void *data)
>  	struct mtk_pmic_keys_info *info = data;
>  	u32 key_deb, pressed;
>  
> -	regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> -
> -	key_deb &= info->regs->deb_mask;
> -
> -	pressed = !key_deb;
> +	/*
> +	 * With separate press and release interrupts the interrupt tells
> +	 * what happened; the debounced status may already have changed again
> +	 * by the time a slow bus (SPMI) gets to read it.
> +	 */
> +	if (info->irq_r > 0) {
> +		pressed = irq == info->irq;
> +	} else {
> +		regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> +		key_deb &= info->regs->deb_mask;
> +		pressed = !key_deb;
> +	}
>  
>  	input_report_key(info->keys->input_dev, info->keycode, pressed);
>  	input_sync(info->keys->input_dev);

Sashiko's concern about IRQ ordering seems valid. Both
mt6358_irq_sp_handler() and the SPMI PMIC IRQ handler dispatch latched
bits in ascending order, so a quick release and re-press can run press
before release and leave the key stuck released while held.

Did you hit missed presses on regular taps, or mainly on power key
wakeup from s2idle? If MT6363_TOPSTATUS reflects live debounced state,
we could report the edge from the interrupt and then check deb_reg to
reconcile if the key has already moved to the opposite state.

Thanks.

-- 
Dmitry
