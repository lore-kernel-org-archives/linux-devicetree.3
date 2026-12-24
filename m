Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132579;
	b=4pnvHjlIIKEpgpK8rNghY9XA7IN9vITfyXlSUbR/vNCvldUzoS3+HC8PMX+ZniQ3u+0S
	 0LkA8cwzRql9IUHUyOkho+Pzd8TD81Hw6n8Y8SdK/XG9dbJP4SbfdRY0+Q4PYL90JQ9C4
	 1IfJSwzk72uOFXUl/Od2CXJWKCmBf+StLaGe3w7jfeyATStpmafXob+JPG76tmlH8iJVS
	 97hsxt+mZwGuCr9aKCUh9lmERotwMpG3w5CxYPAYBxqLBEQJutN/jBVSMvx+tVid8Z+F9
	 HU0FBen5f3AEIwO0gMLCdXDiHR3/ispGh3MNLooHhkWTF3DVsn1r/ebZPJ6vJNIBDQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
	b=YMv/qap0PPKuX9ULoAyC01y2CV66pWFHlnKiPFMR79RJXLa68VZITyKCv5DpMTpkEg5I
	 QN31o2x5q3hyVXmew+q9zoGVVleIh3w0pdZ2KJowlO3mqD6dbjZZBMTf++L14VwWW0t7A
	 rqwSb07T5YDP7nTrC8kf1pKKvPfC37YpWuVMuh3nDgjTqr3HgRhIcWAPB/5M9IrEwxrqR
	 gacRMjkK6VvVOKHOD5WPv1O7C5KThHDxMt1MlFe57kC70e6pqp0uR+EdJr9WrVvIPN56a
	 HSN88xnkE1j+HLC1XVZnT94iPgeGVmZo9B/zpTu7AP1XVaU2I+0GxK1B75pHpKiBthg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PR8mwZRg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710DA606A339
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 17:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710DA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PR8mwZRg
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so1746670a91.2
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798132579; cv=none;
        d=google.com; s=arc-20260327;
        b=AXA10zaNboRIKOXwqniH0L5HZo2E6fEazm/Zy0PPTabMyCLw3sY6IlJTzwo8CzH4Em
         9MIFofJHxErSz4kPe983bgNDfWe2BINwUv9oUlZpy6GiK7v8/Ta2NEXErz0XlGA9T86f
         4CvSgZQJNQ3uO8ePxtHYNdcPvPSd1/2/SRDXmiLnW2BTcF4FkTlBG/dXreU6J4d+8TLa
         dgR8KHSSgdzKS/KpvZRsUpab7IVehyJz9NrZieZRnHGz5EiYCLuD5IliKlun9YNNUIGh
         Z+K/uu7rLQrBkWrBVkeaf+Tzc0zPZ3w4J0V0hwePEeCO16i205RZmh/6kP54P/jJp5Rf
         y/Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        fh=oTizVrDB4zJU6DhsTGWPjaVfMP+c2ZrBOBOkZ1iCgik=;
        b=iS4r0SPPp/fODrVBibTNiWXtl5Y9r2hq4+tG/S1t5GdgVc8vcNQUKUgRF6cNf86a5C
         QYeHjy6z4JMifypMx5eTUB78hcvGXtm8GDcxVfoKp/0X5CVL0QJLmR8JbJha5ZHBk9dx
         9CGgqoO4+IrA2ll50Gmf+nXPqkrcNfLMcnsxxjcgbgm/cq/KJHityFawGeOaSlQe8q0b
         Dxn1XdfjiYb3cWauz7xXYBf2wGR3St4XhbBmmKPzvV13/nD7HARz2ttXzYMCBr+uDqei
         g8TNPrN/+4yGYdeVAeM7Ref6J6VR+e38l1w7JazvST4moK9B1nYbz/CVWvLNsU1MHmbZ
         vTZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132579; x=1798737379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=PR8mwZRgu5fAkQjCFgBazbzqupKuBru8w2vsTHv5SbMRQNOgAOpSKqj8M/DZuSoCec
         V5xnTDOsW+HuSVFQzKOAeRi9ADCDB1+vVqWGL/6jdhbc8K63Fcy7KHZrwoiEK4dkhV2f
         wO1zLQ2m7sqi2k6IhufTCgvxk4JeG+y6iLSFIe8hzrlnxr+GB6LO3lJA13gXYTqD9Hs3
         L3XF9+xzR8Vwji1UEr4foKik12TLSUh6daOC73SQWkCZL/cD6/dx8kjAajS7V8fRlk0z
         pG1z7beTFVkMCdxqdxTAVs2p8dZsDBOhaDivvXMqohvd2Hc5ZXvEqGafGLYwSBn5vihZ
         gkjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132579; x=1798737379;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=DOEZlxrkAIDM0UX5zNAXIeq+dNVDfXncXMTcsRoL8qLcIMx44MnxqAb6N36t8anuTQ
         27++02QQGI9B8OIx+f8KR8lkzaHxF99H6Rr7FEUjaBpwN1zYw5i7dX2ZpWFgLsncIweg
         8fhMd5oWyIJ128d1pxCDi5H9sYO5nTn0AzUe6z0xVvGtJast93UdtIZuCSwdA0Y95IYD
         tbe6xXCcZgTKR5tB3mkrZLu6UioFaOPZg3dIdk6gKiitGNb2KTTqlGM8Ni0jdcsj3yMW
         3AvNjdnad353f/BBiPleusGXZz8HDf9kKOFK1b6he1RgCIx2NdxEpYMvVSrXok7fSbhc
         UtAw==
X-Forwarded-Encrypted: i=1; AL+hErGV+I0BmGDdXPC/TwvavRllSXk4eedU8DtWDALYiUQlu8OpqS/olvmKo142FnFU2ENAHZbJ8X7TmZPG@vger.kernel.org
X-Gm-Message-State: AB4q+uFbTQJQ7p8M/gVSQYG0QHG07ke+65i4IT+Pb3GB7tEksxNv5Cq9
	C8STIKptpSYxjUpnAnCf/AcCBEZzHp707XHVZiw6WY7Y8mDff4pmMLts0ey83DfNlYwBtwIeS+1
	tTXJE9PObUw6xDTx3suB584fLsk2gsRY=
X-Gm-Gg: AZFdTZdasqMDD0ZoGE8E/1/SsSTh9a5qfB88cvHVweSgUwp+Db9l0puSu2IfJ+kTKJz
	ABjNH09TxPvxzSO9GS9NLom85juU5YWJONoROMAm+jNvmZpWrR+x5S1oxziQPi7sa6muiCCiKsD
	v9cfYFYdhy7Gk+tyzYFTOcKkFlrRQfpQVgYgAmPtuCXlvtsZLBzm9KDTGrWnQovlKzMIVMI9ZXn
	nymqvAtNhaMMA/CaztdYxUa6g9t5C/40mypbIGy19ZGLYBUEhn5jcnT0Q2qqchr4QoTlRNZ4+fS
	hgvfv1UfS+yuhS9SCec6qDra21JtA/IfTMFsr5Bks38bmy0c4PbsUaXbfGJgUR5tZIx7DXmhBWn
	Zb79wyCEPI/rN7UbCZgxEqNy2fHlVmDYlC9fMCgELkebbj/wgmb7nTELqSXS87vXFJu94M3+Pdj
	FiQsN5SBsHmlFWsbs0V+bazXtCMUrrzNEKWFY=
X-Received: by 2002:a17:90b:17c2:b0:3bb:9469:3fa3 with SMTP id
 98e67ed59e1d1-3bbbb44e530mr9448083a91.11.1798132578682; Thu, 24 Dec 2026
 09:16:18 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
In-Reply-To: <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Thu, 24 Dec 2026 17:15:50 +0000
X-Gm-Features: Aa3M54rjM0FH9d6pBKpupYO2_r_4sKchJMFpRlUjemk_oymFSNVMVB3YVA3BRfc
Message-ID: <CAAxh=js=o_fA7PaOoxkW+w9VwRtv34gRL05N1QorKbJbPh8obw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Rob Herring <robh@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Rob,

On Thu, Dec 24, 2026 at 1:39 PM Rob Herring <robh@kernel.org> wrote:
> There's warnings in linux-next related to this or something else that went in:
> [... quoted warnings ...]
> Please investigate and fix.

This is a merge problem in the pinctrl tree, not the patches. The
current for-next merge, 0ddc3f619a63, resolved the conflict between this
series (fixes) and the V861 binding (devel) with the old file, dropping
both changes.

Linus, the file from your earlier for-next, 38ba73aad949, is right; with
it, dtbs_check is clean.

Thanks,
Pablo
