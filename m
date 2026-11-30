Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011984;
	b=OAYK6XPuPy9UNTn57DupISjsIrTYZmaeLlRNIlUxp/i3HBDjUaS7wS/A8KsMMxs98OBT
	 Id7d4ML1h7cK7H/H1IZn36h4YE74xA07jk/HUinXi+BJrefICKcc7PTqFATjvou6QgdU9
	 f8xC2QEyx+/8UDWDJsZ3xPfLREXbfgGr7iAEKnRXesFXe4zWDyYsfe3nx2h4IOl+ZPNrm
	 fqN/4DDDSem+NRf79wgauUumfWJaKxrmeZokV1cY8fv1Uj2W43s7lDJwt+h/Up6uT1GlR
	 C3Px8tbKvOT93KD6uAWfnaFKzR/5NNIuauoi01x0IlDcUt0slj8TaWGNA7ALUpet1pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
	b=hAlgw4xG/215KKwpYbg9Fp8BiNM4oQYFKpHakwDegsf+f5V09fVidrSgUnHJD5NZgFqM
	 eGNTB5nY+Kzm8IDtDcK8XE8QEgFHBk1MXEBLFWlVupsHcQu9e2paD5t/lUUFJzcxl6mGj
	 HaoI4/xcQl1/jQ/JnvSg+hjsMu+hCp1M4N1CjlNbtRaZEKaI1UM3Nn4sVYDlU1p33C6s6
	 C1I5Lis6RNZKzZWrC/hET3ILwixDtpJdZzcofACsFkPOR3VD33qWpNmfwDgm42AOj3ibF
	 8lA+3m7EGxh8Nyx715y0TO7vkMqm9fv48vQPLQ5YyqnT8SSt8JVyan8Xx4W7iReTNqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sWCHI7Y;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC4A606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC4A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sWCHI7Y
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1661823c88.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 20:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796011984; x=1796616784; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=0sWCHI7YEm1wRD3jfX3vL09EW6BBMkgVsgeWxSacKTVWuDzuzODsp4SdKQKeGsFZFP
         Utm/cueS5eyQDs4GN0UWE+R4vTS9ThtrQoRLaAlAdZtpBetWkUr6HeLDP7vAj9uxebJi
         W/fhZpBjcP0fKZ31vpCX3bCQIA0UuzxF9342M6shH2lfabVyzLIvx4VryqiuB4hyVUva
         GS0scC8QcNAXZjQexQK3dkLwQWASPhnwzz4GmW5t8Y2+q7UERPbN776rNZ/iBpsUb/tP
         5TRxv1baC6wv0/ls+xfUjs1UgGUDPg3uie4a7hmGLROuh17hygtpvvRuzJVMmLOSrGfm
         7xFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011984; x=1796616784;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=j9xgamt8i5KJLVciMhW9I64h7/s6+XDPDvPgfDK7JygwdYUYj6TS6gPpz5eoMKwOsS
         JL/zBDVCeFYzz1vIJcLeyGpMnXTGg5fk7nSvTkpOy9pBu6CZNLvjrzGpP+KAYic/xBj6
         6CrxJ8iOXTJHn4WJgttyw6kCWxToB6t7maiIXHqhEWuQmtyJf+bLr4O/fiO06ap8IEiz
         q+K5k07JuEEJ1v8nl2gpqVDAwtMk+xXP8vF1KtSCW4B3mUB2kLtD96AsDaANLqpufF4t
         sVaBOw5lQQdjbbhJE/CJTIXclM7XE1wwgQWHm3GiaWMjuy4H7V+vYPMKIbZIzqDFwa3q
         a4kA==
X-Forwarded-Encrypted: i=1; AL+hErE/FpAGA8KI69HduNlxCrvAb//dG6TcHW8Dgv2cn0Dx0Mr9Q7gIGn9VNVv3gzDY820dtjM/4MGA9SQc@vger.kernel.org
X-Gm-Message-State: APuU4Z/wHvHYHWje0DjbjyZYRq9HMxwPDexpdr5do91daHdB0vU1rowS
	bMhWqwIvNZLfkebU5IxrFAL5b9fFPbGmjAiafYaatZqHIKnLEIXZjwO0
X-Gm-Gg: AZFdTZejXHQeBebmC9MGFkCxK8PORqTiVm/GdcX9moGu0lCcZh5czFXuy/hi/ikcuVN
	3K0R5CV2Ekrfjua1+g9Sz7Hd90s23poxbTnjno8DncNj0k3z+jWIDt69B09+PsAQwC8vN6puRul
	7ajOfMGKVZOPU4quqsybMV9UNvJdCaDIsVogD/oR+uL7r6R8atxBPAMBpEnr4gNZLvRjR9WKsCm
	M1L1480y3AZiG4fGm8KBhIuuhjTxXX0g5OHeFQeJSKIe2WMu97kKDMKhKeYpWQGjXp+eYobC9Wc
	OlpMzxdS88KjrDdIOvx/EYIpJwLiJMekqlo3QpzL67UEFLd9llrAUgMMZN9U6TpxLl/vSsyrxth
	xcbvt4f/r37rNXOLj859ARgUgEsTutxEDGZUbXnTdpsMxoAyshapDuDyNY2Marq9yM5CezrZI03
	WHuSTKnYFw5z90V+jAwYITtjcOeG+XIr3VdKtoG2b9N2nKBlbzbSx4FxsIKeqP2nNessNcFEl03
	SQI+KdFSVeI8YRgvxLT/3VDfPNiHkjJpHSFfkvU4W4wpLCAspO+rK6eazoph2v4h7kiWCxUqMQC
	/TURJGysRay0QaqLcSywWAkCKs+vUsUOfTeLqL1Xge8MPNqlauc0B3xyP3sF91nqGaA35w==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:aa92:b183 with SMTP id a92af1059eb24-1b556898c1bmr32085936c88.15.1796011983660;
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm72090659c88.15.2026.11.29.20.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Date: Sun, 29 Nov 2026 20:12:59 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
Message-ID: <awz3XATT4k0l4T0Z@google.com>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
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
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>

Hi Lukas,

On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
>  struct s6sy761_data {
> -	struct i2c_client *client;
> +	struct device *dev;
> +	const struct s6sy761_bus_ops *bus_ops;

Would the driver benefit from using regmap instead of
hand-rolled transport accessors?

Thanks.

-- 
Dmitry
