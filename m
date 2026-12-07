Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649489;
	b=L/O0AYf17Ac+JddqFCm53fov13i3ncCre1EC15iKKNIw09Xp+uKZsvKl3dMR2zKtntrE
	 kP9oXvVPYogi8U1GPBIiEkI30yYPMfZkff8rzUx70kt1Pca7ipzml3QlDHsZ44AfXZo9R
	 dqdA0L4V7hvuqvmVuKSEfT7Igsmmlk7ZR8A0c2gJj4TSLcXWn1UZz+bAyTNVXhvaAgV0Q
	 Er96cRRM6JqieKdgYRwEW7rJaphLFviFgEX9lrywSrTV6DHbzcLjq0dz5siUZT7gNMrif
	 zp3XAI55ToB4SQ36fl10eY1ohOXDiS/MOqwfCuxVtfCu54/FfVJ9aPtYR77Mocnecpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
	b=Z8n4Ly+9VDBkFjRFOK6WmbvOmwSbvJxNwa6Ow+xBUy1NkU6W0IG6slEZ5ut0/rMAklZ6
	 0446TVvo8w0aXm9MLntlGH2+IdfFi9+xs/ulnmwlkTMxtlAEod+QY0amnLhocqm6N0sRg
	 iOaEK80RQ6fHEMnXWlaf1DJFGMhbgVoukZRLu50mI6Rh47R4vV3tRTYKNiJHbEASmkHsF
	 EkBT3yzuWwTYwsU8lbQEORJxIbvZmdqDXfFBPyZLnuJryQNnYUA6ri5xb1VGNsTRjzMNt
	 LLT2pei7n5TJNesNsEzn19LboUQptnqs00HVDSUBtvHIWMJLqgaR88/7DWGtIngLh7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAEg6DfB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E8F606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E8F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAEg6DfB
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so22990221fa.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:18:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649487; cv=none;
        d=google.com; s=arc-20260327;
        b=sVewu8NugVcxW7q43EZInUgTUBQ4lv0xJ71LwF31wqgvN8DGcV7FdGUh805Ga6wp3i
         p/aF8+9tVJMe4tNe3UV8OU/sVQ5uOpdbshiIfAS2WTOV507o94VRhf1ihK+lPalTSYEx
         Z0jlcR1WIc6Mel/blrwji8KymddEDv5lvFQCTzhwV8Me1WqJ4j2r064se4Iznaf1Cj8A
         qkFaZlLfCOobOpSOBD05rZoH5yQmHy8OTjfghv++1n9ejauT5o1Mt6Ii0oDfI9QaHpu+
         wnwYX6KOe/iV6lhE1hwOU5N7YAVLtmDFgS/YwwQFHIu1OPIULrTOeUFAweAEP59NyiX9
         SK/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
        fh=9DxfuQsT31zuecZQqVcmw3TD1o59M9eZavABFFqKSq8=;
        b=WQS7rN96vlg1AX8pnuDCeUDbtoim14csLegIFxwWn4F0fkjr0A1+a4lbjX1o+Om8Po
         YJeFcDXxXIxXBtTVXdhZs6Y8B1cAKu8hSwEpgQUbDvf9YkELqCRhG9TGP5gzWlvm22no
         g7VDxKt8gYK3EpsnEqQxXG29Dza1xSbot+wOKJLsvrxijqxe8F1mYlESmDOMhbBEGu19
         iYLnijF+kJd/G7L/VTbUnvhTWQzAp58s4GKv9zujnz1DLFdFt2OBmo9pMn0ka3YTJ0Ch
         vvyrKBfYazYRkoGf39s69e1fUVRWNcCwxU/4SGjYcI/AYlUh22iW1bL1RxFnwHIJwuGc
         lQbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649487; x=1797254287; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
        b=bAEg6DfBJmZVk4gC54FlCvOZvlsMHMmOCbCUuMWdqEnL1xmqDHIztDZgke/DhFJuuU
         iWZpHV/yLQbcUKuUa9vnKsgiT+I3kYCWI47BZCD3msUwGAVV/htMuRzn/UP1ceq4ue5T
         o/TnKIB2dvAtA+OwoHW7+zBUbrbGbK2beAaGmqa3vW57MwHlT+F+zba6Zqcz8OH9EuPi
         6/AydL82XFxkvaU0CTmA/H4o6n8DSA55XJ03DVmEilYRoXeEqgJAh3QkNjuxOXtjMeDP
         im4vqBWN3dQF4gEed9OmWypmcrNm6+fzG4ltfOCARz4H/o0jeNV1WEOOa4zEoUOr5bmB
         ZNNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649487; x=1797254287;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gCO122a8TBIXMldCYgWfMtLPTyAEwrDZmI7kT3o+fsE=;
        b=xo5yO7YS9QbGSMwH1FVZGM3IMSvvmUq7/kFMRvCFHVB6Rp4lN6Q9tbRg/QnMVgPEL1
         CON9ku/HPkHwQ4q2ubzTjDQLkly7YYV6Vfig4jdiw7Me8pzCStXRqGZFhIOTaGTijexl
         jnJnev7JlI+PM5kXT8H5iutk+oXkOsdSdWhGh7d0OnS9bpUZcZLJCz+mwDdrg1JVck6q
         59iUUDXCHBao/pkWP9Unc2YPD5bYZako4tnUSscGRwXQTk7M6LHDRqd6toikiRVWO6I8
         piH3evlqRUsaZZDUJlZoxENeQdi9AVIa6i/6CApP6fYM0C2FAkGC8X30c4zz/zkjMjuE
         A1xw==
X-Forwarded-Encrypted: i=1; AL+hErGC+Igif/g2ipkr2ZqZBoe1YS15wIo10yIv4ay5gahDIEnv8pkdup8/3C5x9pCidga/bz1JAXMZ8DB+@vger.kernel.org
X-Gm-Message-State: AB4q+uGADadmHIn807tpyheL81gSBhZ0qfl8I5bPSC5YuU99Q/yuxVc0
	GWFFYeN/S/UJe+4NdDINVQtqbB1qsfY+SN7wXS1+7Zl1x/FYdHGMIHkR0Rm584+NGqhG6Q8ybny
	ggvyYI9Vc1QFEyJdfXm5e4Bv1RnZ71WM=
X-Gm-Gg: AZFdTZd5v8KYWcECZiO50ObE/WZXf0DkYrwbzG5Q4jxNbL4MuC7ycJP60Oiu/qEHGvB
	Rlbah7jVznQqfnfrB23iJnFVFGHOv+PVs1vCWOr8caWfhf2Z0kvEtNjS2n1Gg5v7XBxs8T+LpnH
	pM1Wp+biTRHh4daub2cl69Lq8pjqTBVRuCTRRsKF0GzrQ2E3y3WdNIak78MFMs8Kcsdw/2lNKvJ
	rvvv33Ith+ILZdobO0enb8QFO4tbI/KcswoRliKgxg6EpWZS1FS15RCVmrL1OrbQ2OlvOOur+JR
	fe5TAuksLF4a19AEjxbYPN0ZMNyQyZwf0c7jBGyZ8J4+x5veFui52lVqtf5nEVm00Uir/wvzDuc
	OSyxYAvKJMvorLVZDGXvQSeLN7y+smsG0WjBhp//awhSvkUrdFffPrCSXol7GyTNVntdnGBCDqu
	ODKLi8JT+r5r+IkMmwHj6B9DxNEyWdcebFVhmnJw==
X-Received: by 2002:a05:651c:111b:b0:3a6:636b:63c5 with SMTP id
 38308e7fff4ca-3b00445caefmr19888681fa.16.1796649486894; Mon, 07 Dec 2026
 05:18:06 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 08:18:05 -0500
In-Reply-To: <axafvRaD8vIEnxzP@ashevche-desk.local>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com> <axafvRaD8vIEnxzP@ashevche-desk.local>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 7 Dec 2026 08:18:05 -0500
X-Gm-Features: Aa3M54oNXZBUwqKQpGZPpmzm21-dLlpIlVLyoKbctejnNgYkp_Hw2yleQhpnQx8
Message-ID: <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: Andy Shevchenko <andriy.shevchenko@intel.com>, robertijtsma@gmail.com, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:
> > +struct tcs3430_scale_spec {
> > +	int max_scale_int;
> > +	int max_scale_nano;
> > +};
>
> Useless. Just use 2D int array directly.

Will do in v6.

> > +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
> > +						     prev_time, val2,
> > +						     &new_gain, &gain_in_range);
> > +	if (ret)
> > +		return ret;
> > +	if (!gain_in_range)
> > +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
>
> Why is it not a problem? new_gain is still supplied below...

When the ideal gain needed to keep the scale constant at a longer
integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
sets gain_in_range = false and clamps new_gain to the minimum supported
hardware gain (1x) so the integration-time change still succeeds without
saturating. I'll add a brief comment and clarify the dev_dbg() message in
v6 (and move 'i' into the for-loop header in probe).

Best regards,
Robert
