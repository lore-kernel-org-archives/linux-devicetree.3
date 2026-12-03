Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796326627;
	b=l4HoAaPqwZVkBu40fPTyd569AQQLnGoN4kPFkdS8W7LypEbC/UPeyBncND5E26Br/rT5
	 JdrUch575VhaKx93Y45t+Jzlt5pnlUm8obZ3B4WHJ0kA9NnWP/zU9nRG8Mo+cSjYhcIjA
	 NT91v4AaMRVOQ1534Uy/h3tlUOtfJwt6Wh50qfXHV4LHLhKWwEQkcIB/FMGaEe4+yBBzD
	 i2pttZqwjKBSJnH/xyonBfidadFbEW/rkVl1TKTq/LChOznxBVybeR++hO5VQzGAAsTuf
	 RLtuGEpjBproM4PWKYyWbOqA9un1rkXF2iHVbFIeOjKUqFX8ILQ5ZAccCHfYrLRVmXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
	b=iduvxUc5l1mpnJ3SkpfTUspNpSCAPwd69ByuihVqpyabLrtCqNEHV2P6pnm/eZMe4pjm
	 W1Ds7fULbGMbtKeLzkHgDPo9XUygzsI36akb4rQJbFU9uV0czm0gHIMYTscyaKzJzwDnL
	 qNbxCcJxuaYhYlrq/gGYX59s6zYFJ38XqZ5E0FmfDAfBFpRnUVfYrDGB5c2OFjRGXA/CG
	 GjrugP4wh326k1JAI2VM1X2yUHil6hqwLRW39yB3gfd0WT7i1l/xggq7cs7bvHuba7bIC
	 PKwIcqqJ6JOk6ZOhutfPvi+Hju3ogAvIFdvd1Tqo80LjpBME1iRoutgG2tXeqJt1ohQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ1Gclym;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB4D60A261A
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 19:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB4D60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ1Gclym
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-677d35fd1d2so167278d50.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 11:37:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796326626; cv=none;
        d=google.com; s=arc-20260327;
        b=HuK5+7guupLnkez96cb2G42YRmAE0SRWiXNNMFwr21d5BbyyJoxcjrFf5WDFFcQ55B
         45PUDXC6u8c1hPt2Zi7/pzh5ZTqanwSzio8GOnFMs3+Oo8vC16xHqevA+fVRI+EaxBAo
         3pDmi+M1P4t1mBKSri1fdtITm1BzgMdwlePuLvvqUX4PHKznDVWQ9MvSHsFaPtmhAaww
         +OxlI86xtUlD0TKWfqoGbHH9Wr/p4hweGYj8UjQ3lMaJ5eb/1+WAtB1c7DSfys2Zsr6M
         9DxTgGWokMXNS7h56wIeOXsBq0h8cJejSJw/7AI3Ou34aI08hNNGmGygGiYDNtUgkhh9
         5BvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        fh=DoXbYTWaOqjaldetiwQACbPe/Go2qgC92kfbDpVbJHc=;
        b=eFKs3msBJUvKqV9XveG9TuSI1y9Z7asvS99e0UGpwSUcd1gyKH9MkYVsdlOHAuRBu7
         hwZv0vJYRYQKjSKtKl0+a0sFhN+pCQ1o+BsFxkYZD6zIDlcunG3h8hmTFFVMw9CBTg31
         kFXVh9oe2WPA7CDpMrr7+viq84XAvjK/1F8lq5ymXxnqamfkPNFrUVehAa2Za/Ab24W6
         vL2f6Shf+m8X9K1CueXFeTwqMSQgTueIibexLzioR6Y1NhouC7DLJ3Jb/XwrJZnq2hwC
         afivYi8aKEQDKDxHkhYzyTPeVMnxkOzsL+I2gM3JFPxukK/m2J1gSmhiTcRS0kNRErkk
         4LAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326626; x=1796931426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        b=dQ1Gclymu8CdC0i7evRvvave99Z5HWOl7UDW2in7PzbhhimoOg3rC7vO3RP93ySeb4
         xktBwMKEJbCqtrNxpXVUkv01K6N/Y4q4RQ7dEbhBKmtVq8MGx0AFGo1NTUWw+FnTVIZE
         CbXXeaqtpQ8wN+EfNqm5dPci2njVHQjVcSiE5bck+hl41a+342tnw0juIOE2KsiTLikz
         1vrO9w3Lr18C2SwHZc9ocwDLY9MhMC82Pa5egfH/J9JWI7VpCKCSDF4ZN80pShSfe4R6
         6sEzhrz3XwtC0h2qv5gN2L3J3LeXWaW/8XnFFACtk3v1au1newARU+aHQQF4YHTg+HBV
         3NSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326626; x=1796931426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        b=JPF+GGfmLBP9nOgYJ9f7It06Sa05V4khP/3J0h+XChWc1yvyGK1cV8l20XgE59PrRC
         BMMl1DUdA47BFVjvGljy26LqbEQKS/DwCy1LAMqJLAFzEVp1aTrNBdEL59W49it34YKq
         cy03lz3wsDGejboJUkJXlC7lQcmpCR2F8cXcT4HXZW1j5F4pJLdq6bosgQkd4kGU5ZBo
         N16CPZzs73zxP88qk9gBvaO5IdejE1Yz1hLHgdq+YEOoH0ugv1PErP97E/flkwEHloiJ
         /wixuAkyW3Rt0npyooaFVwUlEM1cek30/oab5lkfm0RXl86KvVnQZGs/Hcvk2dCa7gpG
         Sl7w==
X-Gm-Message-State: APuU4Z9cylPCQNN4O5WufwqV4qkwjBiMCuhuW7k0B17s0HYPPej/AWqy
	hqIe3RHTEZJr05Dnj/Vm5UM/mJWlbw+2dLMDN/U3GoGhfQ2qtcC5eGOlZXY6hKLhcoDKAp5L3Lx
	OKAIEBUNaN5hPgX5QxADBw2Cw9sZFobY=
X-Gm-Gg: AZFdTZepDmrDFkX7FwgB4d3CBBlLdqHw0WCfZIchq7ZIptA1G6qOl/FhuTviIrny+5/
	jujqea1QDOnhbNw3zXR5mhb3PrcbxAXa9oK9pz2OpeSeecUAB+aP2ljFW4jWbsiHLYfxNQ+1LKb
	BDrb+Lw70o2z014nvKspuJvTsdVZEfo0SdAokPjurb77EWHwiP17Xlevhd8q8dGyE0QIwTJbp1K
	PU9j4z0OV0P7SDEpsXghYx50FB51jxF2bs1Ih5NaEJS9tSSNDDjOdfRwxhaq8of/oDQBmigQVpq
	khtW179V9Rs5mzzMhyBfZC/xnwM2EM63cPDKDTKqWjgogJRjhqZFIiJy3EG/Lwz6Bk8JvqkB/ME
	Efy+8g4wQbocwd1cZIZLmzypq02Z5G+3qgRhX0hc+KaUZ0/zLh+NJtTMmrQInfEKjXM/O
X-Received: by 2002:a05:690e:1905:b0:67b:e67a:da38 with SMTP id
 956f58d0204a3-67df4423620mr19431198d50.21.1796326626475; Thu, 03 Dec 2026
 11:37:06 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
 <20261202-max17135-v1-2-beae6b70d575@gmail.com> <sashiko-outbox-246267@kernel.org>
In-Reply-To: <sashiko-outbox-246267@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Thu, 3 Dec 2026 20:36:55 +0100
X-Gm-Features: Aa3M54r-Y7QzU7faXA2Vt6gLfdoKfBNtyLjIQd_bJS5YKnTjHEd6dm5TkrnVfaw
Message-ID: <CALcvxfELVjWeUDeCL0mWQCAwb652nYf5GAwSQtsGZCXnubC_=Q@mail.gmail.com>
Subject: Re: [PATCH 2/3] regulator: Add Maxim MAX17135 driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Mark Brown <broonie@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:54=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> Can constraint clamping during devm_regulator_register() prematurely mark
> ddata->vcom_programmed true when the device tree defines a voltage range
> (min < max)?

I have a fix ready for this and will include it in v2, together with any
other feedback. The driver then reads DVR once in probe, before the VCOM
regulator is registered, and remembers whether the chip is calibrated. A
voltage that the core applies during registration no longer sets
vcom_programmed, so an uncalibrated chip keeps VCOM off until a consumer
sets a voltage.

Warm regards,

Michiel
