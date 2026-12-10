Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872845;
	b=3aAhna9xJe4AIEOiYMR+Cfu9v53JD6gdzciIbKAX5Po9rmq+k4sqXD5yvL96bTT0girK
	 KvzHcv5hqNROu4sXbz16v00BbQW46EV9MCRZR4yDs/A4lIFQblLCkFrYind/dAfRKpltn
	 7vGzzkIze+8TgOWGFqXJyG0rvkpQCYI/+vWbjaB+DQlvON3ftsgqrq7wAzbRAXSiRegtI
	 xJpndp5xpULrFheWWYmeZXZZjWBjvifP2JqyKWZPyR+LarWEUSZsbzRKAb/YeC5LZKkAb
	 KNd0M3uzKMyvdoGYwrIKKEuxLeGwcMwu5Um+fVoLh2SrSItwmfRyGOB39L541xge7fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
	b=jTwpDGvTinW2oyN9RLDYjSWQ1AFMqp8dOsFw4RpGAnxw3aAT9mbCtqF7iS5KmaSFxsHQ
	 2wpvtTsr5CBfI1tLFIWzYcjVc8LxMCX6KGgtRo08rUTY/lhh6d6jA7dvN9h2F2tBrH/UR
	 OhE3qbRh0On3KTKOuRL5Nlz0HxxzSvnII4Va4dT581ZLWbqGuct+uHbqBdJW4LbF8TIPg
	 dKHUnIJYkFgs6TwJvc/+SIWDodtXhER5If1itUBR7sFsHOqWKC7AfaFINKTx/k1wwt0sO
	 TdD8OrBzuE4Rc3iIFEPk+Uw1rAdnb/19t5SPb2GvqDCXOJZTBruoCojLMjVAFE21dMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=obxqhj+6;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EE2606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EE2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=obxqhj+6
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso923130b3a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796872844; x=1797477644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
        b=obxqhj+6SBx8yLFflxMiokahU3/9A2KvSy+rHAtpqXGhU74TNxD9g07mve+RJxr2Hw
         pmASXbbeuhSHiy2Ct2ZvZtbonx7QzrPPCQHMryNAercUNLtTT3XaflNii6HC0lkZwhn/
         u1Cpjx0JP9s8/I8DzMIK+P3fTwkKoGIbSFp9A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872844; x=1797477644;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
        b=IkIk24kW4QX+4vZ6rPfF4FWoDo73a7CtoLX6Aa4G6oU+84aZHnH8n3gTEn+JeJHFAx
         n2JtpiiuJonqw/dRKk6/YY+Nw7/rLfbVhjobewp4uA0ebTSFdd2toJAm/zj0e1InaK4a
         BQObhiJpK3+VirH6cGGqawQOQRCO7SwlPYKC3BStCwxzVNvubVxoYymO2pgFzapIKNh3
         3Jv1/vGOuzij4kXDAvgGJjxKGEgjVz5qhSToa2UzxlxI8LpQZpxXtnQBlQ84QXnDpFc6
         hSfPVT9GNclyTEgVTg95VGclo79iGfw8VCDi7e+rQYfIDy5oHoQWyanFVC/DJWp7lrLB
         bX9A==
X-Forwarded-Encrypted: i=1; AL+hErERFNyvyS89rs1yYGnr03ZZji7hsM0BzvA8uxeLY1fRMdkVnCMMoMolxRblCyZP7XissLB4w+2dltLG@vger.kernel.org
X-Gm-Message-State: AB4q+uE7mU5U9MWrcEOPoMkX7h7JJDcsQf0OQcyzBF1wlg+HJg/iyOIA
	28+crHrhWiW9tYtRKKa2XYhW2XnUJG9YlNp7J9BfPUc0+wHpRiZGIaULWn1VVWRXRHRfZP8sRzM
	mI2Q=
X-Gm-Gg: AZFdTZclRXhYvEMWGB05lms9zIiyBN3AaeVLap/fyQZey0nChExeu/6L5ET4FYdZIX4
	P9zXoPhwO1onpN2X2r0IyWtk47pXJLdFW5vJw3lqsZ1K+SuoJPdX8COH/wxxXvhxPqqnciS0Ia3
	96T1Od2yX68Bm4ETBGn625U/mQa4pc+gNkMcwJrlVGhkEARookbxdXDFlOIL40+SB6KUEEvPQFK
	U9BXsC0XTxV/jf5iTZFL/Cf7fEMpf3syHqlVGJg4Nkm9pWFdNa14Or5BetjHxdkkpuIl3d/S+Ep
	yGN63dD8VSsj5HxO0YK6GNca/FtL7XRMzDa6ufJ2ZXTk3D61Yu6n1lK8EF5DZcay5IgfdKPrBDn
	vjkx6lGIH8n2kH8jPi20zt1GR7sjKp5got1fr4YSwDRfYc323ouv4gkfyLgNK7bSZ21kI1Lh+j3
	4rq3NyA1LZoktCiiSad400YG4j3j5B+H15P2IEqaq6JYv+VSdXDmrsgfRVeLBkd7YeLpWYReLK6
	gGflt965N+vD7mpHdqgOQd3r6Yvjup8ALCOHWLBz52OaXiNzvi2NmLuE/fpBGiHc1Vp1pa03NwX
	mNObBq0s9HmwARlTPye3gUVVNt0l9YpCcgVT5Lxaa/LwurWrHh4Vp+0c85FFWRN31S8=
X-Received: by 2002:a17:90b:254d:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b86f6bb23bmr4450413a91.29.1796872842801;
        Wed, 09 Dec 2026 19:20:42 -0800 (PST)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com. [74.125.82.172])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05433c3sm1109023a91.7.2026.12.09.19.20.41
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:20:41 -0800 (PST)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so2527541eec.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:20:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGVSJg6cIlkjEtq2zXfwD+gdqhVR5j3/rr8qV0M8rBJQvRiw2TrRy8xuis6TcOpFQkqa+zEkcv0zW38@vger.kernel.org
X-Received: by 2002:a05:7300:4718:b0:36a:15cb:30bf with SMTP id
 5a478bee46e88-389bc5aba63mr4807573eec.13.1796872840301; Wed, 09 Dec 2026
 19:20:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com> <20261210025628.3190701-3-liujianfeng1994@gmail.com>
In-Reply-To: <20261210025628.3190701-3-liujianfeng1994@gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Thu, 10 Dec 2026 11:20:02 +0800
X-Gmail-Original-Message-ID: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
X-Gm-Features: Aa3M54oEGl7hwe1ZXcprhQMso7n3-aW7Uw9CpgfgYJMFv3VE7Ch0j2HblhXSB9U
Message-ID: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard
 MCU support
To: Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	lujianhua000@gmail.com, Alexey Charkov <alchark@flipper.net>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Matthias Kaehlcke <mka@chromium.org>, 
	Rudi Heitbaum <rudi@heitbaum.com>, Svyatoslav Ryhel <clamor95@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:57=E2=80=AFAM Jianfeng Liu <liujianfeng1994@gmai=
l.com> wrote:
>
> The Elish keyboard MCU (3206:3ffc) is hard-wired to the application
> processor and needs two supplies before it enumerates: the 3.3 V rail
> and the switched 1.8 V rail. It is not a hub.
>
> Register the device with onboard_usb_dev so both supplies are enabled
> at probe. The supply names are vddh for the 3.3 V rail and dvddh for
> the switched 1.8 V rail. Non-hub devices already remain powered across
> system sleep, which is the policy this MCU needs.
>
> Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
> ---
>
>  drivers/usb/misc/onboard_usb_dev.c | 2 ++
>  drivers/usb/misc/onboard_usb_dev.h | 6 ++++++
>  2 files changed, 8 insertions(+)
>
> diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboar=
d_usb_dev.c
> index c39b9c7de78d9..f8a993c058b68 100644
> --- a/drivers/usb/misc/onboard_usb_dev.c
> +++ b/drivers/usb/misc/onboard_usb_dev.c
> @@ -591,6 +591,7 @@ static struct platform_driver onboard_dev_driver =3D =
{
>  #define VENDOR_ID_TI           0x0451
>  #define VENDOR_ID_USBEST       0x0457
>  #define VENDOR_ID_VIA          0x2109
> +#define VENDOR_ID_XIAOMI_PAD   0x3206

Use VENDOR_ID_XIAOMI instead.

Regards,
Fei
