Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668346;
	b=Md7phVVGvTHghH/g43yKHOACbnOE4CAVYcBBLXhK+0bTq1VHtlRiONjDoKvkkJQWps4a
	 OGLjXWWC/sVLEk/i0k7GJQZXK9voSCEoUPpVaHKNlY+RYkJAcT87JRo9lVkRBHPCh5F+2
	 gs+8MII+VcEUHBEunbm9kF5LIiFhYv0jKL3LkFSHwProdilL92UvI/YUzcCdiY+TolJqC
	 zhofUjEM1pR9yXecDz3JPpk2W8fzbnrjI/nKZRqZfiS5x9mjhffqT54r9dLLEQ1mfdiQV
	 P3cx0Ck1NHEkF13crGnboXyFw2t4UCHvPSovAPV3g4nGD/sowbympOTmvrYhAdY7sug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
	b=X3KbMA0/L9VyxA7/cQh5lDvnXB/p/wboyM+dY0Cb4vCyMkrn6drbhufWtzFP6uGyCMJL
	 RU2KckWSQfPjNPMuDbPZZjV0/cUicgXqJmY8yvFjO7DXGSOzs9hKz+cG+BcC+N9ff17Fj
	 lvsnDUlq23tfibCgHmcePApDkrOB6ia6VFle7EAJNnpe0stqHlzGFvLDgvLO59ACygcXK
	 uSGthzk9qEFCk0+I49EqZg6lq+lf2Iwj87mAaHScG7FEySLx3RS8K1/UOJZx2QEy8lemD
	 pejukgEvGZji2hCNiePQ8qZVeru40L7O6vfB8iRmI8QZolGQ8s8GR25EgdQbo5rYe3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ic62k89M;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB09606A33A
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB09606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ic62k89M
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so3060454f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668344; x=1797273144; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
        b=Ic62k89Ma7Vi0FoKSyqi3Y/y9Hu6sk8VGPmNjeVDxcoO5a8B57gF+H+KKPm7o3rFl5
         J8CCVBbtTCM+Y+00mKNDM/tn4Akf1BR3+vUxZOmqmZ+F5aFjbQoYmPPCL1mbW59S6fVl
         mpaCTqs66df/cgpshL0xDwhplILohm0wFkkwr7N7uqh5ITz6KhoplAlGhSzEEjAjirgj
         hRoHG77CD0nHBkvIH/wle3zCWCMTtNKH9XKgsLdg1ojRe3kY0C7+a8bMyi9jP8EluhST
         pB+7ZPrW00hxfZ1x+bGFuX6QsPHZVbMbuoAfZt63MHH5nWFEgiiGv0qS3NoJiHbnLTUh
         XH+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668344; x=1797273144;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfjNbRz+8/9ef/4EuOv534CdMurokmKqZsoFk9HXBmY=;
        b=EGGe8CiL32wWFQ3W4U++vrVD/M2E8VsddHWf/mcDPXAaN8ZGxw49xMN3FOW/fWLNnp
         HR9tgGUOCBfukQofTHJRCfaEzAw3E2NDucry3b22LZDK3sIbZ2KqxmaHyYQ09ao9YsqU
         CtYusXThHPa14gGmmnStNtZqsULMfitdqHD1ptjs66b1rvNDwgDAqy+Jvml2z3T3aSEc
         r5wiiUZ2B1L7L/qx5N6G2srFacQqqrr/2jyDg/Kk2116idWORKA2cYLh5S5TP4g4ciW0
         AodE44UteCPE7oDMHz9mAI/WmLY85zEMqjSLIlw2t3w71MnTAqIXhIP0rsZ88/j1ZdyL
         wIcw==
X-Forwarded-Encrypted: i=1; AL+hErE9DnzLv6OMIoOwUZdeEnXOxwVRKSwW3yDed9xJ/cLEnJZyA7y2P3CXX5XBarOhubEhp7mx71OcGBVo@vger.kernel.org
X-Gm-Message-State: AB4q+uHHLIVXNWW4mn0XRSI5GkYV+My/FNMUk6tXOuoGP52sRBfmmXMS
	X1+DHvSr2xm5yhGg0VRQHd5f51wGyIHvJ2Ot6JrcqHAFu0EwG3krORcs
X-Gm-Gg: AZFdTZdW71Ae8hH/kZhWR+bK7X+iXJfnZJtPR8iPK+MCl8JpZByh2qOxrx02rjS3CDr
	xgmuKFqW3QZn0iw5b2ZDRJC05oZvRBIpdPgvMsycpwkm13GSSDvG2nfSJ8wkLTarD5VuXZfHx/w
	4xxmxRQ72vsI8oEwpHoBdQr8U9hciJHtASKGRz4E5CBNgpVNroDrcseq0HUtV5hOck04kz5Blpb
	+hPtpr04sE4HYML1jEJdMgaSLgI+xKCiz2I4cs4zN+XgG7TyoQ2c6KAkajppKBK+//WNlHE+nLE
	F35mLnmlO5thfw5UbOFPwNHf1s0AkXNi0tRvUwp1oSc+wxVLADVldiTovXo1UvjhgECXtDAQaJL
	5QeltQDv/dirTj8hVgnwsFGPm/eg5jIzMlW9sLOOVWavZsTRSw8HYQSbxNqDHoXBdtvilaVDBEo
	hqlHXrkek145wZxhiTUwRfdVk0iZCto/3v/K87qS4cA6p86F0ClolO4YmMhcI7voikqHTBwLNvz
	VfzCk2S9tD3AciwaPqinQTaOFidBgd0zzy1iMDfExSU+YMGcVcWoimdWhrouxBJzjEVlf3UnMMz
	DKYuwOqsVb7vFKH+cLwQGG6raHh65H1dtkIbIgF1E1RzS6DoGeHJR4LJtc6w2BlX
X-Received: by 2002:a05:6000:4383:b0:4a6:ed6f:7a6d with SMTP id ffacd0b85a97d-4d1ea1d5cf7mr25445188f8f.28.1796668344211;
        Mon, 07 Dec 2026 10:32:24 -0800 (PST)
Received: from localhost ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm26237361f8f.11.2026.12.07.10.32.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:32:23 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:32:19 +0300
Message-Id: <DNEPRSWHLCWU.2ZNRSNEG5D8R4@gmail.com>
To: <sashiko-reviews@lists.linux.dev>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
Cc: <linux-clk@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <robh@kernel.org>, <conor+dt@kernel.org>,
 <lee@kernel.org>
Subject: Re: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
 <sashiko-outbox-254715@kernel.org>
In-Reply-To: <sashiko-outbox-254715@kernel.org>

On Mon Dec 7, 2026 at 9:21 PM MSK, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: mediatek: missing mux->reparent update in
>   mtk_clk_mux_hwv_enable()
> --
>
> commit f9cd3297ea865f8079caf6d9ed2844922a5c4bd5
> Author: Alexander Letuchiy <asalde.le1@gmail.com>
>
> clk: mediatek: clk-mux: Add ops for HWV muxes without FENC
>
> This commit adds mtk_mux_gate_hwv_clr_set_upd_ops and helper macros for
> hardware-voted muxes without FENC status bits, polling the mux register's
> pdn bit after the hardware voter status bit on enable.
>
>> diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-m=
ux.c
>> index 5f4b07e7c757b..5e322af4c000e 100644
>> --- a/drivers/clk/mediatek/clk-mux.c
>> +++ b/drivers/clk/mediatek/clk-mux.c
>
> [ ... ]
>
>> @@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_h=
w *hw)
>>  	return ret;
>>  }
>> =20
>> +static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
>> +{
>> +	struct mtk_clk_mux *mux =3D to_mtk_clk_mux(hw);
>> +	u32 val;
>> +	int ret;
>> +
>> +	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
>> +		     BIT(mux->data->gate_shift));
>> +
>> +	ret =3D regmap_read_poll_timeout_atomic(mux->regmap_hwv,
>> +					      mux->data->hwv_sta_ofs, val,
>> +					      val & BIT(mux->data->gate_shift),
>> +					      0, MTK_WAIT_HWV_DONE_US);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return regmap_read_poll_timeout_atomic(mux->regmap,
>> +					       mux->data->mux_ofs, val,
>> +					       !(val & BIT(mux->data->gate_shift)),
>> +					       1, MTK_WAIT_PDN_DONE_US);
>> +}
>
> [Severity: Medium]
> Should mtk_clk_mux_hwv_enable() check mux->reparent and write the update =
bit
> to mux->data->upd_ofs after the pdn bit clears?
>
> mtk_mux_gate_hwv_clr_set_upd_ops uses mtk_clk_mux_set_parent_setclr_lock(=
),
> which sets mux->reparent =3D true when mux->data->upd_shift >=3D 0.  As n=
oted in
> 31a42c2f3b5d ("clk: mediatek: mux: Update parent at enable time"), a pare=
nt
> change made while the mux is gated may not take effect until enabled.
>
> If clk_set_parent() runs while disabled, the mux can stay on its old pare=
nt
> after enable while the clock framework reports the new one, and mux->repa=
rent
> remains true.  Checking mux->reparent and pulsing mux->data->upd_ofs unde=
r
> mux->lock after polling, as in mtk_clk_mux_enable_setclr(), would fix thi=
s.

The UPD write in mtk_clk_mux_set_parent_setclr_lock() already takes
effect while the mux is gated on MT6895. Tested on hardware: with
mdp1_sel gated, parent switched univpll_d4 -> mainpll_d4_d2, then
enabled through the HW voter; the frequency meter reads 273 MHz, i.e.
the new parent. Same result when switching from mainpll_d5_d2.

This matches the existing FENC and HWV+FENC mux ops
(mtk_clk_mux_fenc_enable_setclr(), mtk_clk_mux_hwv_fenc_enable()),
which don't re-pulse UPD on enable either. mux->reparent is only
consumed by mtk_clk_mux_enable_setclr(), which these ops don't use.
