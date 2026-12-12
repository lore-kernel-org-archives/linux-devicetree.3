Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053024;
	b=0+14Dkpm3enlduuyOLSITMc412Uz3hMI5DITJZof7AIfkNUrAGX3ccygMv3rtueVRBdF
	 poK0fRRGBB4+yVNIVZ10zEDGuInt4WDoaq0qQH/D+AQ52cSYXXjuGrVdWlQjj6Y1opjMy
	 8XVSQEFz+oiCgyOd1osDjJC2QpU9ajp8tWRpxLQWdAFRsAp5bJAS+05jj9YcIPAvipCKV
	 2fXuSFZPQ1M4XM2ncNA4lRrpTRklRYG/NMBRLwr1D59B2R4A5n9794Iqx9yS9FjSijthp
	 qVWp+v9CGCn79JXCmcQyAgYpxm7Qsn+TPY6EvSFh1GQUSeL4dlpDPEkpRtr4yXFFApw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
	b=ZO4VJ6VtSx19Up6KzvpdRdW4y/aIwU9Ggmogn36SQqCe3Q/KGa0AySCdn16Ct8jBPHEh
	 MXsQaZybeP0+D73zQAQNHROtoNSyLej2O3Kb1yeFDMOntbM4wccbjBuO85K4Dlw04lHe0
	 7FMQaReIEnKHmWXJOaOr1QCRt4L3WmXy0NpyIt8ZvK8Ki9LR35S6Hd089pgDoy2aI/HRr
	 LZgNc2kFzbBgcZb608/W/N+iJOkYfjBY6kWkRtHZDacMXen9JxihLhMZ7TLAV6JlMzEfV
	 7upn07pp09J7i4aTlq0aRGZPXw5w7O3mbhIS/chqwYrATXPgNHLFJm+VWjENHxnNO8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YyTCQfau;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D8F606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 05:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D8F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YyTCQfau
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so798744a91.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 21:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797053023; x=1797657823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
        b=YyTCQfauVBqPsv2rnh4KpAkMMkxr1lI4yf3lKwT4X+UJp68OSXQlmApu0NHSrwir8b
         SH62dcKbaDETUyFbuA3I2KfY8/fn+IGyyUBbZSR37r72M4Po+v/2gHqcQ1meT7/pMdz/
         bDfRi37+CxCr1l1B0bDtJUiJSKU1lnJITlH0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053023; x=1797657823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
        b=GUO4cFYMAG1EysfmJHIZbjQVrrXULVc6q7SOn/LZ2UJyEn1hQCVxMS1xApJC5Hz7mY
         uG0OkrMM6rbd/drbAbUL1Kku8Rm/HlP2V2cflf1A5q9bMohxdQzngj+jC80XNP6HZ336
         2IVuteYncc4dG/9/R6jybXahae+gB0UqBXwlv1FYwVYxElSwIeXLvoAcrq2yddMISTA8
         pkGa2JNh5s8dFyrbocjCmJSnddHkJKpOpAi+Dz/kPgpODQ/BLtP3/83k5kwbdn4mPVhF
         OfjhC2SuyuexDDJZ1cZa/3wlfbnTBEcpojvtkjwrJvCImZjrvjPfYe0Lu5KoLkoA3lG3
         S/IQ==
X-Forwarded-Encrypted: i=1; AL+hErGPHdx9ZDzZAsZrqg4PfAOloaBEgXZp2RosCbkfd2/d4wArheyD0TfH6zinV4MtOBKLhw0eCBXGvhCI@vger.kernel.org
X-Gm-Message-State: AB4q+uEU3eOILuMbPOg5bwdbLrvTN99GK20Y47ySwlb/251tmkTa6hYw
	7CsY7HbX2gBCV57rkQzfPGcoo6katSFlXAnPemIAK7DXmfxUwP/T2mJt6oKwjGXtUl0O3TBymok
	IuQk=
X-Gm-Gg: AZFdTZc2f7p1AF7xCpMwgHhE7QYQr8izdZBsZpxbvDwbrhdopvY0Up8I7VxvwPbf0qK
	KHHqyC4eiW1qfY738iN5ngPjFsEz8suTZEIxbv9U2g0OuM22uW2rdL4TTkQdxj6FFjSc18wveuQ
	vxc/m4rR/p1FyHtP8l9ykyK2YDJmgGqR+DDKgAap21g6I1NkZbV3oRLJDf1yJ1VJNYgsPm+suvy
	o5Z0cdImtbYVQCwBTEVHysbCeDLWD1BekQLQTgihqaWtBWWZ9nYMTjZ8vzA2GWez2p8ggJyijWZ
	RqjmZzi9VbOd8TwhhoHM8mb14+FpT1tDkOvtUSz8Ik+JnsB3xwgqOSaGNltzZmLwwWVbN8ka/ZS
	Eo3t7/O77CKGnlmJ8KBMQ7hss8cPrwxuljkTzFVtfWHy9lQM8pNtqbGGdb64IHj5fhzvYcEzlU5
	R+yfdfZhJtbbLuquSmlGFsBN+GLy3otc0xQYkRAfKHk4XoMqz0f9vQFtYrCDsjX5SWKz8PTv73J
	q8Kzp/vU+gqB7mUfoTlA8X2gmUAs9P/6zq0QuTxW0URIK3pppIz8eAw3e8Ple3mNBMDEY0s5Sep
	SmbvO2PMyOn3j/7vYHOBkRGypWKGOS0NfG59v1gE7/q9+8+XAneKLQfY7xQDMH/r4KJJvKi7AHn
	3GQfkf4E+XS31
X-Received: by 2002:a17:90b:4c84:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b8ba421079mr4036932a91.7.1797053023599;
        Fri, 11 Dec 2026 21:23:43 -0800 (PST)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com. [74.125.82.172])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm3906110a91.3.2026.12.11.21.23.42
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 21:23:42 -0800 (PST)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so2412693eec.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 21:23:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFRORh6oH2cVaavdoLtf/R28gz/cQTTyumFtU2TifItTd65nq3yAq+Qlxf/Bqkdp2zQfg0G9qFglEzq@vger.kernel.org
X-Received: by 2002:a05:7300:d508:b0:387:51ce:d2df with SMTP id
 5a478bee46e88-389e36532f1mr4417710eec.26.1797053021480; Fri, 11 Dec 2026
 21:23:41 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
 <20261212020031.798079-1-liujianfeng1994@gmail.com>
In-Reply-To: <20261212020031.798079-1-liujianfeng1994@gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Sat, 12 Dec 2026 13:23:03 +0800
X-Gmail-Original-Message-ID: <CAC=S1ngmTLsz7fLk4BVjWW+_VMA07nZeOBJOu9k378TpKZrtYQ@mail.gmail.com>
X-Gm-Features: Aa3M54rBFImIToUdZont4Cf2j2AXiQxmy4YEb-6ZsRykoqBkTeetwE_gEnrfNOk
Message-ID: <CAC=S1ngmTLsz7fLk4BVjWW+_VMA07nZeOBJOu9k378TpKZrtYQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard
 MCU support
To: Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: alchark@flipper.net, chaoyi.chen@rock-chips.com, clamor95@gmail.com, 
	devicetree@vger.kernel.org, dmitry.baryshkov@oss.qualcomm.com, 
	gregkh@linuxfoundation.org, linux-arm-msm@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	lujianhua000@gmail.com, mka@chromium.org, rudi@heitbaum.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:00=E2=80=AFAM Jianfeng Liu <liujianfeng1994@gmai=
l.com> wrote:
>
> Hi Fei,
>
> On Thu, 10 Dec 2026 11:20:02 +0800, Fei Shao wrote:
> >> +#define VENDOR_ID_XIAOMI_PAD   0x3206
> >
> >Use VENDOR_ID_XIAOMI instead.
>
> There is already USB_VENDOR_ID_XIAOMI defined in hid-ids.h, and the value
> 0x2717 is used by Xiaomi[1]. The keyboard MCU is Nanosic WN8031F, and the
> vendor id 0x3206 is registered as:
> Hongkong Nano IC Technologies Co., Limited[2]. So shall we define the
> vendor as VENDOR_ID_NANOSIC?

Oh I see. Yes, please use _NANOSIC instead, since that is the actual vendor=
.

Regards,
Fei

>
> [1] https://the-sz.com/products/usbid/index.php?v=3D0x2717
> [2] https://the-sz.com/products/usbid/index.php?v=3D0x3206
>
> Best regards,
> Jianfeng
