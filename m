Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797149614;
	b=WvT0NWcV7kmSBGFSDTs3ZvPMyXh2GZX45zYjQXhDlCd0N7zt7O1j7Eeznh4TJFmkDHTG
	 lYuyeU87fYEz+5cweFz2KWTxmXQCbcNO6FhG/xJ3X+UJgmGwlGqQmqqdLssL1qKd5JbyL
	 +leMytG/CZxnsWp1l5zrbntgrD+3BwmjArvqVhYhI47/omNKj+MpwqSb9cTn9THYgqnJG
	 FzxuNoy+RgXw/q3RUUQgbyR8MIBc4K+ZeLuzdXbqDkli042WhxRStfHlD04MfY+yGE7u0
	 7/sHmt+QRJDkCElgvfIzAi3NK71VXCI2x7VYH2wf25xO2c61UMPSm+Cmn6pvfCNhnzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
	b=SdxpnWmLRcCGZox3ELvJG3rD7fVRCBbt01HaTmtdjDQ+SuZTepRv8Ff684fFR2xvCM0g
	 WzZ2+UWG6wjyPo95yvrgqaQgLjqLKhDpoh7Hz25XW5YteB2BlwtGZZrgmXJ4agYbAu8vf
	 IFHNzfjp+qhNYEeW9SOkp0aBKwGw13wZGbdoYOu+2f7ItFUK+LJYU8iJedoqvRn8jHaUq
	 PR7UBnuRGfucZYdd5MILJ7dGRo44poNs490RZyp9lUONZDEHfAG9DqQ4L7IO5ujeCkFPl
	 ZNoMbL/Z+7IWRg6rMzgVKrWnRn0cZw+q2ggwbW+aZ2C4WrCQDeVlawIljqItIo5r44g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=PDbBnRLf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A01606A32C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A01606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=PDbBnRLf
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d4d38913so25469316d6.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 00:13:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797149612; cv=none;
        d=google.com; s=arc-20260327;
        b=Neo1eP3CdLpHHz9OWDFbOvT5ic3xSSpQvqfWXqe2MdVyDBzLHTv1aXpvYX1zRJg9Ka
         +a8beGWEVwQ64bq5COTd6WVuim+tFaPYJIzmY38Z2+ryy68fHots7QChu2uwwmgMOzTg
         xSvIujuee+7JUW0Y70nN9obeEEAYZF7+gjxPHCbDJr8pmrLv38AFaDIPMRm0Fz//iwng
         3nbx/7JntzV1xYSWNQumC8sUUMbnG6mo13YRt38uTmqLidpWLJLr5wXgSIhfjfulzNWW
         7jDKUPb8hMbF1bLzLerCQlh5A3R11gu4mUl/b5cD7+Nc6JRAT+cpYHnIWiaoqUDU74Ih
         Vywg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        fh=D717lwP9l9DvkikSMAjOmc7Y4fYx5EhZMJ+nIs5uxVs=;
        b=iDh0Tqj12UqWNTUzPo2v8UAnGIHVAKIIwEhSwFyO4FjgTjBnVKBgxOQpIhb/wH0xrV
         gq46uKXTMbegfHtjJa3ZVLOhnEia/vzm6b1KKSXGnvmO0IsixOeufpeuEHbf7YgS//2B
         2qWpOsxumuUrpCJpC4hJZcFgGIZhUnmeP9DGyzDJJkR/tHFx83r4aT/8xiyeRq8Vk0P1
         WFzOd/BXyulHBRkuY52y2HP9TsZF5nj9iOH+GjiaIBHWO2Mry4q+jruS/8RaRIRJ9G0K
         C4S/M4VlW8+DwT1nMSRBIW7keHhV5KC9NSelPhAs01ncU1CLSgNvTpHmCzy3T8LjSQZj
         6MTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1797149612; x=1797754412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=PDbBnRLf2+KGhPgQk/a3NoM8wI8NC72jr8pZb5o7OTgC0KUfKhYnDNmik2XnPO+sN5
         hubEOch0wG+rHlZnVG1ts9+Zu/4wwpxh97Ppkpn95vgxfcFGSiDWnPbEbzOBNQ9YYUtz
         PRZxOjopb8KOwOz0SKE9wdtnCjD0Hf/6c82Q0veBhswupzaznxCXzhMcIy+79tc0HbCI
         2eE14zzI6VzLGQTpiFA1jAdPUWnVS9nnrwdBTUvNtRvAbxGV2W1GklEwRfoRJ3h//CSa
         7l1t/G22BxHhdmkBn36A7bv63tmPs8rBXkiiOX0kpgV1O4Hl4pd4DZONAHtR3DJEOSNc
         jrvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797149612; x=1797754412;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=h3Wh3Fo3pdoh9bAFUP8jzYRzDxeEnmPZFsMcN/dVkicDoShsQ/wrFp21FojV5YM++j
         mbzQkK1qhC0B3xOyY8ojQE0rtuXP+BVQz015xb9AlRwSaglOr98N6iszn+y2L3i+YTYI
         kvHT0ZClos8zOdEdeomNMkpi6vuu0KrVtSE/l2YO8Ggu2+4Im6THX4L2mAdi39vSnvZb
         hGBM1vYoPJUqiM6sevKx285M3tcNuMAurZK39Ece4H6eZG6u0Q2H8o26G2LqGkw80Axp
         l2QXrWKsj1jAEw1dPNsn4u77cdN6Pz801Deqbpvjt0MdzUFfQx5wW9ITWQWy0XdKUFer
         vFnw==
X-Forwarded-Encrypted: i=1; AL+hErFFHQaU37hZRJ/clRCqLcKp9dmtew7b3ZS8LKwLpcIVFE+pbub+fIZUJgvzvGfVi9G6imbliQotEKH2@vger.kernel.org
X-Gm-Message-State: AB4q+uHrA1+za/sCOHqtHh5QW/QsCQiXYz3Ga/Gq4HbqIV0wnRkB/Euv
	UWPhP43v0JvWICacClWFK7QCuq6VfzXQsKjAOyo8QJ0MhbY7qCfQmRvENBNIBgU+XTFWisXWi9P
	n7RFynFUOS5fhRhl+72K/Ku0VIvPSpwQaG9Lztw9zGw==
X-Gm-Gg: AZFdTZdP5idtnmXvWpCTka5wwdu5uEWBAPfiIU5/qlFLBQBO0ugMawc4Kxu7v0bFGct
	Kl79ExMtiaT+cBeaY4FDGaQd4v7yDTsN2ROzzbwHb+bQ1/VOUfk8icFnzRWC6HYNK+VPbk6DXhG
	eOE28iCGqjnEgk9AOYODfo9tIpaUXOZ76KF05CimOjVYfyaR75u6r28pSCtJJXdd2StoJr7C5MT
	QIr+eqQZGP+1r/1R7C2YQSfE5Ahj3BFNhxnfKwwwIwqGI9GJW1oVHelw85QdFi9G28U7tgR1hXp
	qPbU2lOLyYuHX4GKobjgbeVn3QAcTnwqjeS1kAfvcSMpw/r9H7WYR1MW86IKs/u9jSwPqrqZidB
	niBK+PeKCuSE99mOw/mj/fTUMdhvknjnvFAYE4heoMTUPTzo1RlARPYr7BwzN84h/2aDZohkPaN
	K/s1hDDiieSJcA8Yb01F8=
X-Received: by 2002:ad4:5d63:0:b0:923:c228:f9b5 with SMTP id
 6a1803df08f44-923fc000da0mr56041106d6.10.1797149612158; Sun, 13 Dec 2026
 00:13:32 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795478392.git.gahing@gahingwoo.com> <c57db6883bb9c977f65d34569f1ed9cb5405bdda.1795478392.git.gahing@gahingwoo.com>
 <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
In-Reply-To: <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 13 Dec 2026 09:13:21 +0100
X-Gm-Features: Aa3M54pjCKILWuW5uYOlampb9iamH3UwZmnBMevQ4pmPm4oj3f5ukwgkPzMwuZI
Message-ID: <CAPsqS2T7WE-DJqot-FoL6z4CfP_w-3jj8kFG=FJh+BJWmuoCxQ@mail.gmail.com>
Subject: Re: [PATCH v18 6/8] accel/rocket: add RK3576 NPU (RKNN) support
To: Daniel Drake <ddrake@baylibre.com>
Cc: Jiaxing Hu <gahing@gahingwoo.com>, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 11:26=E2=80=AFAM Daniel Drake <ddrake@baylibre.com>=
 wrote:
>
> On 24/11/2026 00:01, Jiaxing Hu wrote:
> > Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> > pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> > Chaoyi Chen confirmed:
> >
> >   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock=
-chips.com/
> >
> > Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> > registers.xml, and use it on the RK3576. Count the cores in rocket_drv.=
c
> > against the match table, not only the RK3588 compatible.
>
> In the corresponding mesa change:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43804/diffs
>
> You had to tweak the header generator to allow two register definitions
> to exist at the same offset.
>
> From what I can see, Mesa has another way of allowing hw-specific
> variants of a given register: variants/varset used in freedreno register
> definitions. Have you explored using that?

I have given a look to using variants as you suggested, and it ended
up a bigger change than I was expecting.

I propose to merge this series with this single register addition to
the header, and once Mesa has a more evolved way of dealing with
variants, sync the kernel with the generated header on the next
opportunity.

Regards,

Tomeu
