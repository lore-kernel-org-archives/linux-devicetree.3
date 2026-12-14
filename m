Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269282;
	b=utwCFHeXgT9lsSlz4rcZN4yc84s76+IsYidkKqbO3MZ1lIfepgfdMnVE5ZqBVKktevy4
	 BFwenzCt8BXuID7gYBex7QISvk0aIcJxh0DslhC9lIJsSaI3d5f3G4LVxa6bmrAxESbcb
	 6/zj2RT8yVRE+V2cuV1e6QFhX8ov4FKbz4KqczuA3ALDhKBMMurPisA8NtdwyUGy8+AqE
	 2aqhkblcsjgNpKEfntpa2KI/5Wm3r/KRs9FCj7BP7ijt5qE7gyAIauj9BrYmrzIusH8BE
	 Pt5PFIyVtjUVWnoj7EJ3nOylXY4DkntVOs00Mo/KWEPQoKSd+qmXjFmpmgpeKDLHPGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
	b=vctYSS2vSPZ1wQPsZS+WE8gorHza4quhlhiIwtyymQ71oFUF0WpRaHS+/idJv1eVHnHE
	 Zle1s/IMFJf3D/RssxI9/E32aZGW97Bhymd6qihjcH71NjS4HHj9gVyvxqGSYe3LXwcYH
	 wKwyWi9BIjEnAkFEdwXkoqC7whVJgnAR5mlavBtPPuK7h1gD32rx3eTudSWtoazvPhvTx
	 7BWBTs+X3QyRPQ3+UJ207Nbsyv4GcInRZNePbY3viCQzicEFN6SkHBZAI0o5S9NK1iuV/
	 5FYSqRIfsMn6PO9iwdci2p8u35DuubdSecoxcp9FPF2G7+U6QBQBCM0OfTXMZTqq9SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bjgpkrZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD3A606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD3A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bjgpkrZ
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da69e7c31so3524849d50.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269281; cv=none;
        d=google.com; s=arc-20260327;
        b=fegmEJjgXgRTse4exuCu7gkVUTeTHpCsny41frQzbQaxhAN2D9PDWrM4WHDxY9WbQN
         5OTMmPoEPcAPftvRvH3OoUdEL7loiLwBRp1GEuC1FwNe33uXWZp/jcXpuq6fQCGaUTJi
         vlIa78e69xYVwEuJgV2Y2g8Zg7pF54OWWMoD8jHdbsbqiYZBlhgKniswjPmROdUdUbKg
         4ikX2WyHGpo7j1WOva6TN2xdbkWIXWEU/nSo2Rw3bN7fRHQtZ7aB1YJuPZwfaqEZee/N
         xQj/m1NoyJ4pRkDDorYesa7UBs0+J/F7clmJD/JzTsuWgnzrRb9aM/qFPADaVfIzeFDF
         qu4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
        fh=3HvI5DLhOiMCvQhpe5yiHYaMOHDA9FjIsEusk0cfRaU=;
        b=g/lSW4ds6iYNW3YnJIlKd69Q9wrX3z6cu4d5+QZ+nAEcLTCrN6SqhMwPbrAsVFfCaj
         DnEK3CuRmHXL+B7hIWmBUcusRD+Dal8x0ENW4pn/1SxLIGKglre5rQe31K0oiol0e5+H
         O0eBwxqOxkSkmV5D+n97n+GBbokxhtpt8C/pQtTZ18T1Le9vzLPqU4h0YYsBT4xDvzi5
         9HF5AEIKMAmR6TCfmCH0rIyaBFcD0d3LFn49qVYRhHyyF8E4asNG5gg10CNYHeZYSZBq
         j/+MNjWpie7REzHBJGKzKPvTjn/99OSMNpSJ+LaEHfHoZfT52h9awAPY8fD42rl41eTK
         3cBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269281; x=1797874081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
        b=0bjgpkrZpXnojy7eROSFPO5qcNilUmeXTFXHYUnxug/ZKH5hJFeH3zyNhNwvEbTfRu
         k+mnAR53xaiRtjXqQgeUaSbWnnECfBjbgjmLUc+j71qNjvdHPThtDX1IWx7Cyx/Azv+Q
         n/N3FY4IXBVTV4+OrNkUvZzeNFdbeWvQhM7D+k44ricCJBxk9zvenxbB1S/glh/jCZBw
         1MW3+IZzy0NHir4sEevPcSwagJJt3OYPWN7+Ahw1AcaEByRVC4TFmwVT+WPXw3Jp73kH
         rubwfKvPgVmOvNTISzc7a+YpbCdZccHg69wipkpAPAL7iuRA/OKshed5chjXx1RkJyt8
         Qhmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269281; x=1797874081;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+iIjqIzddxSSE1zRDiKUT07jX8gRZW1J6sXzrfLXTtE=;
        b=toCGQDxhrmMp8+aKhGWavQ0mey9sQL8JiGe8zKKk3FvfzvTzc6eHvgwRagMMuPvfFC
         It5JR2aiJpFamySteR1dkL6PqOBt9x/zuom4uaGMVQ95FICC1KqtYgpNfmFBWFSEsdud
         9GUqtIW+3mw2+r3ZoXq5sygXFOER4pJAnx1nfjx4HVklmUbxx3hE50o8Fd86NRt4D2id
         KoezUvIlvUMjXzqyiSUeukH97dLS6fNc2Qd1sAnqzEs62ERdoLhvfdpYKVWo1JPd2TNU
         vYMGX3ApmARaSxrAknCa1fwFqAPj4Opjl43DrjPNatB/jKU1OcR0FuA6+JYEw8znAUdC
         9jxg==
X-Forwarded-Encrypted: i=1; AL+hErGQedo/hBWexjKeMm+iOC647BOBpR1gyufXmvOnGu5JvsCn4KdEPiA2C9WqxTGZC7osD522VY/lcIQI@vger.kernel.org
X-Gm-Message-State: AB4q+uEoAw/mjMjfvaC1W2IDEC/kR3dLESeZD3x2DlozSW0uMv8KFpr3
	7tuJ2y4DhuhpFU9f1CGCjrf9RCm5fUVdd4SkpRvQA+MSVOU46tyxFvKNj560aeY4I0kUV6ok6Uc
	tLUuQd5B+tD5MMTza+KkyvtmNNEt/eZs=
X-Gm-Gg: AZFdTZcuVkBzj5ZB0mRADrXeMkcaXB4A0tBxK7yyl1AzsWPMpkfVSBYG47TiE0xxMeQ
	hFssdK9kiESGeEL+3M/leKyiwkGeNf7GTyXOy+MAST3/cbJFhkhBJ6iyttrAe8g9qg4R7GqOKz6
	hpBqTsUSxGHQg+EEwRiQcjGK35o8Q0SBX+JrOr8/89tPKhA/ooT7q/I5s7WYCRaGhSdT2YF4xcQ
	lK5De/ZDK8U3PeUeLTZgbKYsp1X59XMzuhS8YQECNGe2kVJcRPCjACjhmBMU0xsO77qFIjVJt2+
	xqI2tXGfSgD4LOwNI8eJ7QSrRmWK9wmjy/sunKotCVz0DL1SEvHT4OQx0HkhkFciH7NFSuNkUGk
	OiSRCh5f2UZB5JXdsBi9omfpwBA0vItMt/jATwW+lKPSnr/N8DPea0WY9ErSarKk3CiJzZ54K5x
	Ud2hdSLx+VQKSNC1Kb1wF7LZuKWwGP7ggglDy2KBVPE2Dpeoh8HSQaakxGv/9bZFqr/ljMHdxgv
	CcLZo4w+0A9nQJ8M6o9aWH0ZwC+qpjp/ccr/HipRs+e3I2lxNbYESh/jYNP0g==
X-Received: by 2002:a05:690e:439a:b0:67d:99fc:2e40 with SMTP id
 956f58d0204a3-680645e43efmr2064483d50.88.1797269281589; Mon, 14 Dec 2026
 09:28:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-2-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-2-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:27:25 +0200
X-Gm-Features: Aa3M54pRR2JrO0-8KXlA3qi7yfvJQHpnAtrRGGq-LWRVYyhyOK8jAXgpS01OpMM
Message-ID: <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and
 disable burst transfers
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> All valid registers on the FXL6408 are at odd addresses (0x01..0x13),
> while all even addresses (0x02..0x12) are marked Reserved in the
> datasheet. In addition, the FXL6408 datasheet explicitly states that I2C
> burst read and write modes are not supported.
>
> Currently rd_range and wr_range specify { FXL6408_REG_IO_DIR,
> FXL6408_REG_OUTPUT } (0x03..0x05), exposing the reserved register 0x04
> and causing REGCACHE_MAPLE to group 0x03..0x05 into a contiguous block
> that regcache_sync() attempts to restore with a multi-byte raw I2C write
> on resume. Meanwhile, the read/write OUTPUT_HIGH_Z register (0x07) was
> omitted from rd_range, and setting num_reg_defaults_raw without
> reg_defaults_raw causes regcache_hw_init() to issue raw reads across all
> addresses 0x00..0x13 (bypassing rd_table and volatile_table) and to
> snapshot pre-existing register values as hardware defaults, which skips
> restoring OUTPUT_HIGH_Z on resume if it was already 0 at probe time.

I read this, I saw in the cover letter that you have a real HW, but I
still didn't get it. Does any of this (except maybe Hi-Z case) doesn't
work or work in an unexpected way?

> List only valid odd registers in rd_range and wr_range, include
> FXL6408_REG_OUTPUT_HIGH_Z in rd_range, enable use_single_read and
> use_single_write, and drop num_reg_defaults_raw so the Maple cache is
> populated on access (priming FXL6408_REG_OUTPUT during probe) and synced
> unconditionally on resume.

Yes, yes, but no reason why. Datasheet may list reserved registers and
so on, but is it not working?

--=20
With Best Regards,
Andy Shevchenko
