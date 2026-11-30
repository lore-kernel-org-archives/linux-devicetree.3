Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035865;
	b=EtPsVvIVdIpspXqKIVl+BPsCuvqyojPfkUjNSh3KekUdHkBjpRTdrviyKA3BuBu0jn/7
	 EFbEYj8tZwM1jxrhePc1lsz+cHL7HnGjtDmVMTZWK6QI5LudJ/gK45a64ojG9uHnG1v7B
	 NrAaQlQdRgFA8QjCocpFqgBGWquDwX7f7OAnCozpBm2xAsqPjtHvve0ZzvN5frgO8xEmB
	 9BDWJ8hkFlX8dJlhqg5lcCHWdw8Gd6bkA5jM1qiyl/arq//cCR5KWKI4jwEv3dVy9JZNp
	 BpHsLUKfHbj50/xWjSFwZEy1QRujknRMIJgDwh44aHcgcK9Q3sLOoz6C7OWSJ1MaQhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=5dnZJ9XWuR4I/QQHBrmwZspDanfZVvJVYIbyIjI3FRE=;
	b=Q6nusv04/wtzG9hLw61eMM+xbWubX28lxACGL/aZWVogOWM+0ZMHk26L0Py4E2p5OQH8
	 mHoGJxOsVhWQLs3a0R7+gFbDFLSVu8j6fdxsaAMcN2DMnXNn9kh/FMYMnSYtKYIHar96w
	 L5qAoMw6MejFEbOekmKYPabcTzD4dGZwM1C8wCi3FsEggXabhWKKNnWBPWSRPUN3V321O
	 pZus6j+x5an1Ns91JajeU0LitLuqhIhoKx4a/dy2NAPmPCMT/r78ur+gP7D7N9ybts4b+
	 bmDYCu69MX4IAUrEecCun3V33EQBlTFy22nfc8RpEQhJRRqmTSC6RiI7fVsK65ZckOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=emORc1Hj;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACA2606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACA2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=emORc1Hj
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1383440366b.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 02:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796035863; x=1796640663; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dnZJ9XWuR4I/QQHBrmwZspDanfZVvJVYIbyIjI3FRE=;
        b=emORc1Hj96HY1p+uEsuO+P1y0Yzzly/qU7Bon8tHTDWVncgwhr+fdw5zI0+VJoecYm
         HaI6Abr29MfbJgzKXjd8icI6RXM68CERYG5u+mJ/nqNifWachfbrCqQfH28SkitlTOXK
         JjgfaHRgD6O+n/cKDXu17do03Lwoyg7iJta26p5HPhe/dV+IXLG5rsiHkQwjfa/jOkK/
         7/VBgxY+1SHASHitdA85DuuhobyYODCPtrcPvDrqImbc7ao8wp4ISgI0CMDM5+j0dTrV
         /ox0EbqbEw9aYcIbUOgtNcnbbnSbKyr2qrnGDCoCOlHABOAnK558oRYk56JjAvOs8ujz
         Pv3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035863; x=1796640663;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5dnZJ9XWuR4I/QQHBrmwZspDanfZVvJVYIbyIjI3FRE=;
        b=fpn6S7noZLNNEn7/kfhSj/ZXmGqM3Pd3Z5VzYYHXKIrvlIjXnn28weNwlAx/8zrkJ2
         m+d7VqyI9GzBWs+Xah0XQZlCMeUCIXAeFPAdO7bRR4Q8bCBxEcYxM1UHOL9wd2a/ay/y
         qh00JoDfs1VDhiVTpUyQGWaJut3eyXeAJu3Ij8hNkyJZRYTllrYraZXX6jmNmtvU0R8i
         hCQe4Z0toLh7lcELjuLPb94GeJhlVvUIIgYHmWXDzr8EKRAYdicBBvDq8sjG9h0YTL6F
         etxrcxZzLWjTFh0j5zZd421lNzp9Je8XoXoMS08ICLa7hjQzppuJ207kRGQHwwzBhylq
         mOlQ==
X-Forwarded-Encrypted: i=1; AL+hErH2UCApmqmgHns3tbPZqXcRF4CcqNxHEFnPXSyPu6rSKQKvy8ON2wh096Sd86DppakSWhuzRDBeD0QQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+44rBASBs3UKftLFJmPn5d+4C1hj7AB8V2SvdrZdVA1fr+9NoN
	enPNK4hz5KQ9Woa66ooYtI9iQxnpbvNZ7wV3ki5E2AQ2GAu1S/qcR224H/xkys9RhRY=
X-Gm-Gg: AZFdTZeXumdJd77IGdpn20p6JWco8FcpG963CsDjKc+eT97G5WzJf3OrvroxdFhmhOY
	Mk/OC/T7X37owE2Gbt1BLv/V+aPLPHwoSdGvXDQk5sbSxoxneHQ4q856e6CjmWooc2G9lYKDZ8b
	pFC37Du96pEh7VvBpf8gYbLqJHgf8LYNyqAYWfC0dMd8HZD2OO1j6MymTHZYWGV81s1IFYjkgtp
	Asd6m7gMS5/8eh3d5mRszkY9tfKR6oa1cxs6IsFJYSqsz7Bg61VAbMpk5vgV1FVxTbUkUEaiXPD
	Q4lDg58rDOWc7ofpbBd2O5FW+kIITV0wgkzwlZ5aeJ7EHrI+Uehl+JVMrWhdZF65xAh99pPSyST
	1QRuCb1/Os+ZGJG1oJWSbMJAF2tOkHd2QMgAmTNNCRw+aO5ypQUPKpySRRg7SqVWPI/x+kZ7wuo
	SaM5sDOKieEZFHfPkeP2eyY4JQBYEvUyIX6kWy+5fV3EkSHYUFNUGKRIZ1QcqoylrwDyZuV28G6
	brsUEpsy7Xk4clcwqtQZKhfmzTeMs5lzVg6glZ1f2JqB95MxZfKQ1K0IlB8AtM1QEvtjLAUQm4T
	GafInLFoZooRas/Gnc45C3KVk7iKWIERAJBykzzltfY8nHBR
X-Received: by 2002:a17:907:3c92:b0:c50:51e1:c141 with SMTP id a640c23a62f3a-c513a4aea6fmr2718248466b.2.1796035862686;
        Mon, 30 Nov 2026 02:51:02 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b01e242sm1110794166b.82.2026.11.30.02.51.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:51:02 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman
 <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH RFC RFT v2 2/3] clk: divider: add
 CLK_DIVIDER_INVALID_ZERO flag
In-Reply-To: <179390104085.2573818.16461908615505096359.b4-review@b4>
References: <20261029-meson_refactor_n-v2-0-ff4ac74e527b@amlogic.com>
 <20261029-meson_refactor_n-v2-2-ff4ac74e527b@amlogic.com>
 <179390104085.2573818.16461908615505096359.b4-review@b4>
Date: Mon, 30 Nov 2026 11:51:01 +0100
Message-ID: <1jjylusicq.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On jeu. 05 nov. 2026 at 18:50, Jerome Brunet <jbrunet@baylibre.com> wrote:

>> When a divider register reads zero, divider_recalc_rate() currently
>> emits a warning (unless CLK_DIVIDER_ALLOW_ZERO is set) and returns
>> the parent rate.
>> 
>> This behaviour assumes a zero divisor acts as a pass-through, which
>> does not apply to all hardware. Some dividers, for example PLL
>> pre-dividers on Amlogic SoCs, come out of reset with a zero value
>> that does not produce a usable clock. Returning the parent rate
>> hides this fault behind an incorrect, plausible value.
>> 
>> CLK_DIVIDER_ALLOW_ZERO only suppresses the warning while still
>> reporting the parent rate, so it cannot represent this hardware
>> behaviour.
>> 
>> Add CLK_DIVIDER_INVALID_ZERO for dividers where a zero divisor value
>> is invalid. When this flag is set, recalc_rate() returns 0, making
>> the faulty state visible to the clock framework rather than hiding it
>> as a pass-through.
>> 
>> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
>> ---
>>  drivers/clk/clk-divider.c    | 3 +++
>>  include/linux/clk-provider.h | 6 ++++++
>>  2 files changed, 9 insertions(+)
>>
>> diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
>> index f68216c65d3d..6c1523d22477 100644
>> --- a/drivers/clk/clk-divider.c
>> +++ b/drivers/clk/clk-divider.c
>> @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
>>  
>>  	div = _get_div(table, val, flags, width);
>>  	if (!div) {
>> +		if (flags & CLK_DIVIDER_INVALID_ZERO)
>> +			return 0;
>
> While I think CLK_DIVIDER_INVALID_ZERO really makes sense for a writeable divider
> only, to gracefully handle a reset value at zero that we would later correct,
> we should still handle all paths correctly. This include a RO divider and its
> determine rate path. I'll try to send something for this soon.

Hi Jian,

After looking at it, I think you should keep divider_recalc_rate() as
sent here.

For the RO divider, return -EINVAL in divider_ro_determine_rate() after
_get_div() since it is now a possible expected value.

The documentation could read like this:

CLK_DIVIDER_INVALID_ZERO - A decoded divisor of zero indicates no usable
output. recalc_rate() returns 0 instead of the parent rate.

>
>> +
>>  		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
>>  			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
>>  			clk_hw_get_name(hw));
>> diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
>> index dc8e161f9c2c..fe2dbbba49e3 100644
>> --- a/include/linux/clk-provider.h
>> +++ b/include/linux/clk-provider.h
>> @@ -744,6 +744,11 @@ struct clk_div_table {
>>   *	big endian.
>>   * CLK_DIVIDER_EVEN_INTEGERS - clock divisor is 2, 4, 6, 8, 10, etc.
>>   *	Formula is 2 * (value read from hardware + 1).
>> + * CLK_DIVIDER_INVALID_ZERO - a zero value read from the register is not a
>> + *	divide by one / bypass but an invalid setting which does not produce
>> + *	a usable clock.  recalc_rate() returns 0 so that the broken state is
>> + *	reported to the framework instead of the parent rate, without
>> + *	triggering the CLK_DIVIDER_ALLOW_ZERO warning.
>
>
>  CLK_DIVIDER_INVALID_ZERO - a zero divisor is an invalid setting with no
>  	usable output. recalc_rate() returns 0 instead of the parent rate.
> 	Takes precedence over CLK_DIVIDER_ALLOW_ZERO.
>
> -- 
> Jerome
>

-- 
Jerome
