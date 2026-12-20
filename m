Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741680;
	b=4kGqeq7QnFevLMSl2Va/wO9bDsq4/xmB7Ca2zwJGZXmmJRKl5qPbAvDtzTxkSzg40yVD
	 EGnwpoe1llt0GO8jhsZMkXLAmGtWokAlfnkcmeu/EiriJlEjocWZLgU29kuDRH0bKET6g
	 mAAndo9jSid3SNZYy+0vNmScoJTBpXmip0U6EA0EvaSfg2DewGFNMrk52Jmf31js+Ogce
	 8M32cjJVoNdArUs8PGkqSqZeV67Qn7MZCNH5gp0+eLor6VPdFGhfsac9ymnhDTFo0/R0s
	 I4mBkvVJ1Cp0DyZkmtwQUFoz/fYz9z2pw/dDl5TQN4NqwxhgkdX3c/rmlbGHLUyUDXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nS9EsSEk4UAcyapOSEVAmb2BgqOZlkX+Ivxfty+RF1U=;
	b=yMBjZVaf5hMh+NGlL2f8GtlYyiNPms55g775l7PLOOKlq/TBeKwJ+KoTbBlUtd6YywXb
	 J+KgBM10b476wheVZu2TLvMpzMDhS9sAIHzjWaRLYHUCnTj2mEb7qOBc5Z2SCzqS4TpRv
	 KoIdbtirby5XC17z4Y+hmN8TGtu9qjmS49pa2ad7FlIEttMf6XtFtkvHe9YEbSkbkHYbh
	 9T7Ochv1GpXuCBXguB22inNnwAARJrUQxpwAIOB/Z+LReJNBQlFJkoZ5a8IQslCFCh+y9
	 7J61oI1Enc1zfUnXr0aBwGqGXz4+xbJPVJ3kSx6SYT/N9oAcyBjqFHCbR7pK1pQnlqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGb8Dngq;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF26606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 04:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF26606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGb8Dngq
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2897002c88.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797741679; x=1798346479; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nS9EsSEk4UAcyapOSEVAmb2BgqOZlkX+Ivxfty+RF1U=;
        b=xGb8DngqWMps2PbI1YXN33rv8zJ8A4773Q1ct4DU8CdQcW1tebNu2+hiNebwzH5MV2
         1doBok7RHwDlT9IDPaY860Z6mHd8UIM2QI3Q4O01AHVENr+XJV/zRoInvg0BtvCAlPxP
         ZoH32doSQGUjCYalL5e+KgUp9e2Vp3xROmQzMZjY7OyQrCuzmqKWIKg+BMxxVE7FoEh1
         xa2Ztuw5fr5eYPtouptARFkJW4NBoEVOzoA4T5KKgDL0dpERQd+ptZ7pK0MdNx6zcK8n
         Rut/XGAxkzNenWFHI/aVHKQ1qfwPhnApbHhQ9kYILNBh1KQ1rLJbPOsSKRFejhXxLdOg
         HDuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741679; x=1798346479;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nS9EsSEk4UAcyapOSEVAmb2BgqOZlkX+Ivxfty+RF1U=;
        b=b40avOdJYtGlIvCIfdkrItL1fATx/p09UrA47jNtT6mldTJiyLJSksVd9IKaIQUHqQ
         /O8XfsKZMKLm0QaA/i3Muka/XjPSZfbjTyQcfD0YmVt/KSRiTh8k58XQZwXCpPUt2obS
         hoicTSQjuK0OCarl7AhN63eynPhImCmJ+G1QzvhM1vcSODu1E4S28wBLok5G/3kOuzWa
         Myq8AVryKogL4ecZHFVEs9SDl+csN5D/qcgU3oNBsTzCJxdmtm28jd/yVBOh3AZdCFdF
         TnBs653PcIMCz1g398b4Iiiz1bFk1CNT0XC2uoekz/XMAE4B1C87zKw0gqVKoxYfvrfT
         ddGw==
X-Forwarded-Encrypted: i=1; AL+hErHw47320X2IymlLEz265Q3eZB+twHPKbepk+5obtFmmr55yDo9AgCGnSC8XJK/vf/pX9mJOSixYJ1/n@vger.kernel.org
X-Gm-Message-State: AB4q+uH64a0FGJzHaDeih89jZC+EiAh28p7OfeAJZOpzfOGAc/R/GAjr
	Sz0hSl7H2iSVKRNsK2r5U/1RHdBij1Qz8qxvoOVSlpvrTLPHdnIt66w3
X-Gm-Gg: AZFdTZduc2IIm6CIi2HrcTuFfx+UqZUUAMo4YVssQCCwKH8SZPRaeOXDVfgroEODtOV
	kYOk60GUzv7jgDVkVl/fS+lAiBAzen1QMO7UZt6sOK/cyg0WpXFxAcSnb3popUfkrx4wdYXYqKE
	/+ai2tUOsr591R531PIuYrHRic3W1/hJtk0T9CZzCWMUl1coRk6lgtQ6PgI2eLD8/kW+W03zLdW
	jvI2f31fxd0KICPT34aPVwJNa3P8VlETpIq6iS+MM6FWr1843fmMu9v6HjkDleVBmGKyuHJRuSV
	3FLJFMC69Q2ZYlSlUzExLSN0mX+lqcCPZADw+ERAtc6c/PLD452zRDYhZbN4cuGPmPWCnyuCI5W
	97sKyaIHu1xICDuFqAUx+N2T9QlQELPdKbYoJyLk5gpNdsE5y+k3u+Yq72V/AxiIVfqiLwZ3Kwj
	qCLf1FGBI40vuRt3nPYxA++TOEemtIFrPgChUZW3juYv0KBcIvJcv/Lh7lvqw9TrGLcjYJXKD/h
	vvF2E3khjsR4kjHdEKUyZ+JtbcJZpR97fZgJra/vwyDf1tHAqYJ/I6U3PCMPPzxbNQkg6ymzoDc
	jUkJtMq9w3pY0awWC/6Eq52v9EOLNJo8M88Ez6Lr9I0yc3jT5uupvG6YQBxSD43SrCobAu/ifeq
	OmEL25Ls9QKwe9KeWbxC8lxxRl1ncgteFZcJbxmY=
X-Received: by 2002:a05:7023:c9c7:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1c1512497b1mr3336067c88.29.1797741678683;
        Sat, 19 Dec 2026 20:41:18 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm12694674c88.10.2026.12.19.20.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:41:18 -0800 (PST)
Date: Sat, 19 Dec 2026 20:41:15 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: jiangtianyou189@gmail.com
Cc: stephan@gerhold.net, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] Input: tm2-touchkey - add support for
 cypress,zeroflte-touchkey
Message-ID: <aydcTASrDyNKrKms@google.com>
References: <20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com>
 <20261218-input-tm2-touchkey-zeroflte-v2-2-3fd597b5c092@gmail.com>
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
In-Reply-To: <20261218-input-tm2-touchkey-zeroflte-v2-2-3fd597b5c092@gmail.com>

Hi Jiang,

On Fri, Dec 18, 2026 at 03:48:33PM +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
> 
> Samsung Galaxy S6 (zeroflte) boards use a Cypress capacitive touchkey
> controller that shares the same I2C keycode register (0x03), regulator
> power-up sequencing, and keycode mapping as the TM2 touchkey controller,
> but encodes events in register 0x03 as a two-bit status field per key:
> 
>   0b00 - no event
>   0b01 - key pressed
>   0b10 - key released
> 
> It also does not implement the TM2 I2C LED control protocol.
> 
> Extend struct touchkey_variant with bitmask_events and no_led flags,
> track per-key pressed state (releasing any held keys on suspend), and

Doesn't input core already do that?

Thanks.

-- 
Dmitry
