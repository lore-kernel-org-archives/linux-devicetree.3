Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796432774;
	b=pnnbkWxw26wITdds1sIxb26Y+VImzjGsxxn8FCXbwTxzwVz8jRyHZ2MMz3bBGamWWgd7
	 FtBlyR7U01XrOxnHQWDYwpT2G5bmzH5bW1Wp/KBq/zQO2IPW0N45v55+3I93UGmrLrarz
	 sIJlWNxQnwgTsTkDlLVKwlQ4d84SkVzJgtmEZgT8F7ZfaNLqr94gnAkZ30MC1n5hOjyCR
	 VLtWt2WMRGWg7Sk+QGe/YUiByv/X6OVQKulTVNih1lAdQ38uH6tvNF/mKR/RoL7FTCXGW
	 OS31P21EpBAEiNC61P11+fxCQ4e8Qh4JZygGx1duYWwIJMRb44OtyWmNruCKiuHw97w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
	b=Kh4Cy/ACtzcC1P/KiCVYTcLcKxQ3T59GPZhJHcpXMZLtpfzPUX4bZgmV9jg3eboQ/Tf+
	 xkON21LiQ7ln5r8TgOhs5LoQ+imltHwzR7DJfZtwu+x5QnkD8mWLocrjSyWKRD1TDltlS
	 /C1VVM5hRhXcE4maWQVOFhyjf5xUBS+DLuqWINNjf/0jK0L2DoFot/35mxGdaxB7rZYZl
	 yWJo07wO8LENzZLNLeZIufFJWHZBeo4yMbXp7w7Uv86EIGYfC+nsNoSTlydECPlHWZfw6
	 WW6iHMxkszQXNMnqxdZJ/DMnkRJ5+kMicqZ/urAhGhsZHHTbU/9zb/JVTm+Cj3YUjgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PiroIYdV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0241F606A32C
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 01:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0241F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PiroIYdV
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d26094beso13224957b3.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 17:06:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796432773; cv=none;
        d=google.com; s=arc-20260327;
        b=Sh8BgwbSHseM4aVOBT8fzojl5Uatp+GspxsM3pINqIoY8l6Kw1ZPxB4p/bV3zoxdG+
         BYrrOQUHht3UnyznvfodxA1SssG27ftqqutZ8A6nnYAoZ2zkpdNAVY0StLIiXdt1QXhe
         au7Zcn8DS4szMQzYmU2jywZboGXYP4xf+bb60q5FmkeCV8C2QdZT6uLAK2iGLqdtQwSO
         Lbr/mJQNrOooCW2gF4tXV8zDkQaBlop9i8oJ6NDm/WsNkSeupC+sJsL5pUgwzFsa4QIo
         GK1HISKKv618p39mGmUFgR7k2rB62ftOOSR8bzSFPcXK36mS50jshnEYRno4Cwo6NSKO
         u3bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        fh=710PaTI2lscr8l05TsYjkHzCkmE+st4NcQLyf45Ad20=;
        b=hh/iPWfhoUoULh7MSvea4NMK5ThuzNpYy+GFCgtHUku/PYhkCdTdh5X88zAi1iZr3h
         Wc7PUW2Xyh6XWKDTWhX5iFkvO+tY9fNpR4bJuMNDVKcVXfvQipnGKeG5ZnOI/tS86V9m
         ZwgEb8zMLpr2PO3BAvx0Znn4TzsRRYcRTxfU+N/ILMbM1UPKblHoSES2gd1qiuHPEpDr
         xZdKxjVz9006eTYgZ091wadlZpvfMgk5hPg4LKFkMLPCFOxKfFazcmEV8yv5HXK4Yl8y
         6wUh0ovI5AO9ysk/p0gHgcxlT7SowMomTsHl0d+AlUYyW8LFyRugJEdZKzbTms/RLE1d
         6rEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432773; x=1797037573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        b=PiroIYdV+HqFc2D50KBm/9VbsCo0ukHusvlDMRWZNAFcDITVARjnFYycaXct4ke4Lq
         tQbLXs5a4OcbqHgVDHxNS6VfcX8G26DOUU6/6jMtl5COFVMw3cVzlk0SyKGDLx8/ES1p
         NH7OecXyWrnC9XeSyymrFU0HpJy7FUzKFbl5rtuyBDtI/LRMnDfHNRdeUtTJkEJ2loJu
         WzGTyw/qNoPP9v18hxVb5BY0dMk6CHIUTyneqIJcYZ7c0vun5Le1cO1ws27XFb/Upho7
         4o1i2sf05ge6AX8uP2e9ByOjRYQ1fDXYYqcroIUFdTbyR8NRIuL4Ru76OEH1YDsCGQKC
         +hVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432773; x=1797037573;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        b=g8zyZbr/v20JN8l7YHCnsn0UIxFRbsLy2yNUDcB7uXnzrfABVs/wig6g8cJ/V7E4UK
         Y12lQokE8K/1bp+EfeVlfW2eEDQO+bgApnWTqCwL+wblL21j6ySqSJddUZDPOFORQEiw
         dIPvLvtgh9FpTjnaIeEhtJJV8HubPtGYaWPA5HqFyDfVp/9cp9w2C9ks5nxJodX99JX6
         m+r+K6qWlLvyhgS5Fl2dCN28p7lWkTRNEcb2F4mwlXb1CPkaito1gK8a8ZK+tmfTdjZM
         itx+hr9g7l+PViKc8FzlIhWdXPbwtfnqkNdZeP3+G0C9tL68m8pvpV+0QtdtHHWnNCE/
         fCCw==
X-Forwarded-Encrypted: i=1; AL+hErEpebvA49rnmN75Yzf79/ASOU4Tes/yEoA04Kw/ksaxGvejegqrFSi+MkOioid1jpFVkOc06Jwab7jP@vger.kernel.org
X-Gm-Message-State: AB4q+uF/yHOOUEnMT5OvOWWOcPMkLY/BMnpovOxj2R2+7f34s1V+XeBS
	gDf4d56hCiLOHRB1XEckDhm9jKYgeBvWbNVnTl54PqW/HJNzDC4RKQbQKucSWRrbRyh+9g2gHd1
	FFlYSZB30mBQKWkX9iqhmJLJFDrSFdFk=
X-Gm-Gg: AZFdTZeInhIg3I1F9yXL0LFSyNxurhI2FpLK2g0TcMLIljXcHS+Igcp9e6M5k14tpC8
	ARGmA9RlCNpkEH8HeGRruOgCbcKijxk32sRv6zAo6BEmXrsmMxdOUkGmHEY7X+LuRrkR9JgZT9f
	hSbAlMa+O6v4GLJdhlb/8LI7YDgbFSh+mFcWEYlC4Mz/sXED867mIvkujxKxLhQptBzyebvoaAp
	6B37jrukwf24SgEd/q/PK3kEVKTDbbBL+IT47q0GMO5ls8vI2fmwa3Ynmje0Bj7Nfv+aVEIeVBX
	DqcOf4MTkMSaHEfDVIKX3qXTEc+7/iygeeUSyfpW0b7GSMGwKhbSKeUu7xKRIqzW+S3G7xVONCy
	0ScIKq9xCH7Zyy+LHzUhKXKgd8sRoZTsr6jPpbt8=
X-Received: by 2002:a05:690c:f8b:b0:8b0:a352:f994 with SMTP id
 00721157ae682-8b66065858dmr22444437b3.10.1796432772835; Fri, 04 Dec 2026
 17:06:12 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127025817.20090-1-prasanth.padarthi10@gmail.com>
 <20261127025817.20090-3-prasanth.padarthi10@gmail.com> <9c7e2c877422850b71221efc3c1316157e563a90.camel@codeconstruct.com.au>
 <CAMFFDGgU2rVreDZp53e8Kviy247omqNJCLTRZrVv03nfCm7-SA@mail.gmail.com> <e92989540519f4c136dae00d8d1d7cdaf1530b5d.camel@codeconstruct.com.au>
In-Reply-To: <e92989540519f4c136dae00d8d1d7cdaf1530b5d.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sat, 5 Dec 2026 06:36:01 +0530
X-Gm-Features: Aa3M54oollGDLR520BAnxs8nzSejBUTNftm3ymYh2jqscmuCdm92VikIFngqMWM
Message-ID: <CAMFFDGjAazObZQp2G1N+RZNNbnRwm3PMxW6_txhh_Mc=8UwMDA@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] nvmem: aspeed: Add read-only AST2600 OTP support
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Neal Liu <neal_liu@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

You=E2=80=99re right that this driver never writes SEC54. I retained the
per-read check because Neal clarified that the register is monotonic
and may be increased by firmware or another privileged agent until ARM
reset.

Our board had SEC54 =3D 0, and we did not induce a protected-read case,
so we do not currently have hardware evidence describing the
controller=E2=80=99s response to such a read.

Neal, can you confirm whether Linux is expected to coexist with
another agent that may increase SEC54 after probe? If not, I can
simplify the driver to rely on the fixed NVMEM keepout and remove the
live check. If such changes are supported, I propose retaining the
conservative per-read check and returning -EACCES before issuing a
command for a sampled protected range.

Regards,
Prasanth

On Fri, Dec 4, 2026 at 11:14=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> Hi Prasanth,
>
> On Fri, 2026-12-04 at 07:21 +0530, Prasanth wrote:
> > Hi Andrew,
> >
> > Thanks for the detailed review. I=E2=80=99ll address these points in th=
e next revision.
> > - fix the continuation indentation and unwrap the short bounds check.
> > - use readl_poll_timeout() for idle polling. The 1 =C2=B5s delay will
> > remain only after issuing an OTP command, as required by ASPEED=E2=80=
=99s
> > clarification.
> > - reject odd addresses in the internal pair-read helper. Public reads
> > may still begin at an odd word by selecting the containing even pair.
> > - move offset and length validation into the helper that performs the
> > arithmetic and copying, while preserving zero-length success and
> > overflow-safe bounds checks.
> > - ensure the failure latch is checked before any further controller
> > operation. Probe already stops after the first initialization failure
> > and only performs relock cleanup.
> > - consider the mutex annotations and context-analysis support for
> > state protected by the mutex.
> > - inline the single-use initialization helper if that makes the flow cl=
earer.
> > - use devm_kzalloc_obj() if there is no compatibility concern with the
> > supported kernel baseline.
> >
> > The probe-time NVMEM keepout covers the fixed CONF0 range. Neal
> > confirmed that SEC54 can increase until an ARM reset, including while
> > Linux is running,
> >
>
> Sure, but what actually increases it? Nothing I saw in the driver does
> so.
>
> >  and recommended checking it on each read.
> > https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5=
E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/
>
> I don't think we should be accounting for it changing outside of the
> driver's control.
>
> > If SEC54 grows after probe and a request falls within the newly
> > protected range, would you prefer the driver to return -EACCES before
> > issuing the read, or rely on the controller=E2=80=99s response?
>
> If we can't rely on the controller's response here I wonder how we rely
> on the controller at all? Can you describe its behaviour when you try
> accessing the secure region?
>
> Andrew
