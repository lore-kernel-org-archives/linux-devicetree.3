Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855143;
	b=n076AEume2Q4Ix55j6+GHYdjDZift0/9DWch/s5ZXSBS2zWGu3FjpajP2455Zxt5bo+U
	 mw4dfVvzATqI+m/InR/6e2jY91VxrIkMabaQF+s0c+3XxpC/a1APf4K/SqZE8qMWjPFjh
	 /bqswAiF8DyY2xzzqpLgz6Kk+YOWd+BjafcEyLMdcEfTGML+KjrL8zIYLm4DbfsgmBbOv
	 X54y+eI1bpYVES/gY/mP49qrMcU9I+bwFD4phwmb+A1U8DztT6iy/VXAHmmB/yS12rF8Z
	 jKa+IFOA/zMoEFsd1ISauqp1v661uQa2w9Lt0tth/UZGe5rpdRYMK2SL/ujAVyB4M7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
	b=z/9IPxFlS1FohySfdQvikwDULv7LTP5y4SZlF0izs5kumilD/GzkZXrj3YRYP3CfsaV6
	 L95irWZhL55P73P5VWivmQc6gMVQSCV9YFn6sxg+TRNOXtppFDoprsz16HYRblErrOrGg
	 ejOOxWkwU9tI3Hcdz8g0HR8+wq0PxWipOVB0Ou6VsMoSrbaq2gCISPSq8NW7xDlSak+9m
	 RBUvh8QprQZvRcxsOY3sZ60RXqtMPj3z04GoAbyI5JSahmBuYiKYdEceG9gupXdmGv+aU
	 Y9cweiCiM38VAhpeWGXHh+1oBzFPHejb85NGYLDuvB3bFev6TPPNpYyqbV1+lupvPqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It7DZgxP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC317606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC317606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It7DZgxP
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7a47e4595so719347b3.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:12:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855142; cv=none;
        d=google.com; s=arc-20260327;
        b=dOAQEbsmH1MQ4hhL++lIIjVIg1Qhka5OCuCdhUsJiuv4TvX9HE6hFBCvVckAUDm84z
         6sZcFPVjQf4Zk/OOrgFUes2gGyFNzg9kFQxZBOiUOfWU2TvRF2bLNnsyd+P4WAWoVTFh
         DmKdhCu90ln1KkXcNRcbJteoG1giy8BNMEC9v2Ho+tUZE/zArAHOKkQcMMWpzHUzVA4U
         TW+7b5EGwl2I8rHW+cwwlT4V+v6QQIvTxzp/GKz/2FJgQz9f7V5XLAGasUJFg2E6O8R2
         Xy0WzfeRd2TskHo2NqnYsYvuAdJAbunfGXSHhlTskQfbps2+8vDTzbsLU1hoK89yiP8c
         6mIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        fh=XIC9TXC35kBZjwRSMT1qDvfgKbK/DQehfDiK/PMJad8=;
        b=Y0BZYHkGNVbxAkXpG0vuMc9IelHBrt1ZW/kOHTZccIk4AM1HkOW2XEKjrmB7+gRbqy
         9Oog8eSSQZAeNxlpgkHoZOGwgTNLyV30gJIz6vS9wG+36VilLn1v2VKhNXETI/1Hee9e
         8cGTc/6R4eP4KdxYGqdh0GJE+wRlb/IIKOo0YBicLC3+im7eJqP8rTZ+shXZ51JBy9w3
         Kv3pu6OIy7nHVveU5IwL4AS717yL0cDU/PSnDxpJoYHSIjTYK2x4XYTdlt8Y4iHXPAeY
         zlH+JsQWlywFEMFU4f1qsR1Rg+u+d6J+JU/xyXcROpp423LU9CtvdCwJ9Fj4nkUZR+0P
         wr8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855142; x=1798459942; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        b=It7DZgxPcoOfpPQ/pN7OJYC1Qnv5QXWKWHy0FI5r03WFWIhMtqHd1kojZMWjTrONBw
         7s8uCIZcRbQwuvkAirHFEuOe/X5gpMMcxDOjDHt6H6HoO9PdbvnhRQLobaXg21WgePdu
         gUh2RJushW5UqxwBxA3uuJLk7poCAcmX1ttMDm6CYftEjdwVkXvcnCF18EXjIiLzHp9o
         EWLv1rVF/okUWvloGiH6L0VuJZx8qFds8TXnPTQIwzCtPEjQZBEudKNhBEV97cruVBe9
         2551r+lIxHnx8y/jkNAs8IRCUu/gdwA8D1T7LwxQk9B+NY0bpznTMOcx8rqT1UhCZtXP
         QFhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855142; x=1798459942;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        b=bw5G78Z7dqXiRkt5EVBb59StbvZhq/cmY8JORcO+p7Ca8gHTjIZyVdE1wDZFzxEUu6
         OxD/BO+WHIK6fSV9BiT/glB+/qJuDEE43w8Xlt42joeZPPZM1X3KZX11ciGCwS87yXzl
         ipPIQkK8CRDpDS604AWcCLY2vD1Wn12yNftmBImc1Ek7pkCEDX9fG3Rh2ranhu59Tp74
         Byh359q3VtMw9/dVR1beLg9c+H0d1j1OUimilqlFkTUV/jPa8dN8i7VESRI2YaMjc0Tt
         w38b0DtW11qloQkMHnTgWdZvlbkQNwrpUgbB8+QXjAE7S3dcZL1j5bMHd2kgaWK14WO4
         x1cA==
X-Forwarded-Encrypted: i=1; AL+hErE8eCZztyQCdnTTa9ChDxORHnr4s6N0Hesytjq0btcm8r39AcePrto6Mxmu8wpwZMQJFAM3jKQ/vbch@vger.kernel.org
X-Gm-Message-State: AB4q+uEXJ1wMO0EMOsjMQeLLFCI0b9ao3IirzECuzbHDxaVO1r1DUgHd
	ePp7yqdmGsbDgorvqLKOXiaN+lNsN8mIDr+bg1y3KZSY/GI2P9vIMnyWA+cJHjJy9Kjp1ftlICt
	55L0D6YUuBgtJEHZLuFEgWvcwCRtAMuA=
X-Gm-Gg: AZFdTZeNafi95bl1XpVZ2C5hcOVJYQt//YZht7Sl8bu3ZQXkDOOf+cN5kcdQd8ehSzB
	VnthVPBDQXbKBtozMrkRyjtiAh4hAVmIZ1xffo3I+0ZQz5uSXt2lpLeoj3099/ZJ6n78L0wlXe+
	x2sFshYUOozPsz/hZYJUCY2DN2zvaWM7xGDsayTWy/za6ShZkJm3mKdBwpLTob6cJ+GQi+lmiqS
	Z1T5p/te5C1y+IIPT7AJ2AfHfwWlGCwgVpRPFCNVbzPB/QtmRch6uOe1TqRxbVl8GixDrtoiOA5
	7BHKBhVEoelcnQCJ0akhui8RafP1BtxyNGeUypbsLReAix4/5fQvPcIlO/xAgVhIBx/bbDWr7eM
	vwjdANao5OhHOOG8uDUcniK6gjpFID6Oy0PjpseCDktxH7p7Te8uKnHnqtUHeOb1HbQR29Q96hv
	Wp+OLynZ6vsRN7luCfhsbfyEF6f7gO52Gq7dWJNMQG9oTmE0ExEZvawmrRxHRoJoPHTBweiNP/0
	PElaFkSr4Iyt8/85cMHTA==
X-Received: by 2002:a05:690c:6983:b0:8b8:ec8d:67b8 with SMTP id
 00721157ae682-8b8ec8d6922mr20109247b3.6.1797855141866; Mon, 21 Dec 2026
 04:12:21 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
In-Reply-To: <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 21 Dec 2026 13:12:10 +0100
X-Gm-Features: Aa3M54od2th2m2ZroZGurv6d4Eqa7Y4QfkxvztROfwCShR81viE7GSn1-5-HmKc
Message-ID: <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, 
	angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/1/26 10:34 PM, Robert Marko wrote:
> > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> >
> > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > calibration fuses, map OPPs to voltage corners, and handle CPR
> > interrupts to adjust the supply voltage. Expose the corners as power
> > domain performance states for CPU frequency scaling.
> >
> > Keep controller and SoC parameters in descriptors, including callbacks
> > for SoC-specific OPP selection and array power mux control.
> >
> > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > Dybcio.
> >
> > [Konrad: rebase, a whole lot of cleanup/fixes]
> > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> >
> > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
>
> Dmitry picked this up in parallel - can you rebase IPQ support atop
> that?

Hi, I saw the series, it should be possible to use that as a base
instead, but it's going to need to wait until after Christmas.
I am worried that it's going to stall again as it's quite a huge patch series.

Regards,
Robert
>
> https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
>
> Konrad
