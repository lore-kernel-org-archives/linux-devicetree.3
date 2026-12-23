Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034905;
	b=xyBzMfYbXNdhBl5vDKbVs1QimeikOpN6VTdmOxWQkit7IMYFnmXvfWv2/LhBxcBvxXVb
	 C7Vm4UGrXgoS9CwHH+UVP+xeTVs17N7xskcaHcusqAasAc2xf632UsMAJC+tO4JEq8hlC
	 xyNnk9Rh/iQ4RMV3dLXfAj0tKepU3kiEk59CNUjqhA9z7XoHmWMn1uE+znEwoyn2N77yf
	 dmza1sYcOfM5jvI0uiw/n5MI7j0mXdyYFzN37LnLLNJIiEIqm8Sf8yTcsVwZVr5ArTINA
	 r4eNb5WjVaW04XqAGYMa/hxUl35kkj3MlawOMsxqJsb/u1Qe5MpwGT0E5OAOtyG0Ykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
	b=0qszdcyiiRrGclE8YCXbSqKhBhpeKcVbw2oVY8Yw3XLLF8ycoaGzm/Vgsf68Cgawc12y
	 6phTp2Gk/FbhQ7DqT7a9DiTt5DpgSVIKdG85d+OWNbPueWeQHOwGOMti/i2mp9jJgfR1B
	 fIXmXq3kHhor6TaxtmAEonVlDS0KZlKYHzipyW1UiSdoNLowVkHhec+khMBg+QbWNOpf1
	 ViSoKO4m3VpnyLJmmXjFtFJDI7jjKSxhOH6+b0TVEBEk71YL7DC8IT7jQoZyRpvuUumMm
	 gg4nEXGnIQgUfLCH0Z814clAtVO1cE0KFy1iaX0Zuz41ed4AXDIt2lDghnkyH1f6hVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MSuRMBTO;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E936606A31F
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E936606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MSuRMBTO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13335065e9.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 06:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798034903; x=1798639703; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=MSuRMBTO4BL7k74OeRTc/yLHkHnYaOvbY8hFPSh/wHcnJLZBtA7FihWG3DolGw5Fdq
         xHvu0+nt2r2pDYL9cbj/0RYn2REmJItiDoEmqDWkijyV0B6BkyGwwFt1WR/2Lv/smvAw
         58o86PGz8ve2Bur+JDRUIrUr55oz4BBTCjLPqPNGsnQI6pXuoLetlBAudL9ffDY4kxpd
         YNp+qO6AodrmFOPDZfD2JY4QJW1C1va6lomLg0i2AFG42YkaDye+E4muaCOv4FENoWxw
         zY0+MBmLZxzvTnN20Bgx2VvFE675uddHZI0ROMzN7Z08tqEauw+FkWEVwCiDT0eoaRwi
         8YgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034903; x=1798639703;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=oDNBQOQiqksHUTpALNQrtXg/Sk2qrELnROLzR7Ijy3lH366y/yDcKeIssNr8OAPHJS
         kkUl4XwZ5TysnKjXO5PRVHvG1WlhabPLGhX81fbTuFu+AQKCKiblNJ/mjc1k687Q9qNi
         A+9lMXQTar0gyUU0mjFWz+nsws8/JXXaEK/mY2I7MzM3+NbhQo35NCyIPFZSA3QDvOG+
         EqqRjz1s8JFX7tdGO+DVec7gm01iePqmGE8AjfGIwDDFibdRQuoD5jc4QSKWtglulkQz
         4xi1/w/gOD2x87x71SFer4lyAPhJDI6JJBpWgUdUP/MxIgdcRuPMA82pw7Dr0/Gwf4uV
         bNzg==
X-Forwarded-Encrypted: i=1; AL+hErGtOoJ9/tAOZnfSg3zvdQCxQyv6XdT430hY+Kt9vCoQ/MDhGpUuLw+Tbed63VlDBZiH6YkCOcAHjZGE@vger.kernel.org
X-Gm-Message-State: AB4q+uGp55btug4edfTVpvd9FUH2gX5j5Qm1Vi71GWU6bEdMbFUKl5h/
	qAvyIA98LiNBGuqFj4/RDuGc3/exfj8hLNJcAo1nbTTX7LfpaIfmvEDylF2HvP5Cl8M=
X-Gm-Gg: AZFdTZdjU1WAXeHO/4ngd5tdTjBEuMfDBAyKWNn5yA+Lv4Qxj8OLOw87ZicW/aW0Mrr
	yaMt8fkwgGkWJ+P5vI192gLv21R5aojhopAocQ9LT9Zg4qJNVKBJT5YPviS4fQSy9jank9B1ruB
	z0pxWBgjioLK7pQ4V125JXh3ub8E1OhRO5JaNeuXf4RjI1MgtvKRrYkCq8L9svSSiJZCO1x0TCD
	WjWTAN4aVofF53D7Uuc0Z+si8FT4TuU28HibyxptWE56nc6xqzi1/IGO8m83DL72d7jWBe6hZYk
	Ic7GsWbZ8Fr/S6aLWWGIIXji1az28Fr8Nfc3dBibOyS2z9Duppm/bW18wNulSu9tZadqxxDS2rA
	Kl8/dnB9tyL+2aQyI/OgTB2AWxVom+e+nJTJXtO3xLutwmZ+E8BvD7Js1fCDF2SJ8iN8vlQQtXy
	2avCBRJbwArPQK2K2f2V9KVTIKUWibJz1Kpj9xoabpJ5xy6LCRPQqoQGOW7PHiGk7SGtf9uSMOB
	2qf21TJDC4me2qbIF4Mr3J9CFaziplQQv2VUXgSA4VDUuhOEIFQTTDnMZxxPALN4V/yHxxJy89o
	VzUFB09x8+oVCJTNonF7lSO3MDqLSuIAWTWmBF3JtjhFwAziC3WUkIdl
X-Received: by 2002:a05:600c:6016:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdcf8b9317mr74964775e9.28.1798034903492;
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm21902571f8f.6.2026.12.23.06.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Message-ID: <4f47f7c134e9184df8bc10056172a8804e83bed7.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Wed, 23 Dec 2026 14:09:10 +0000
In-Reply-To: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
			 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
		 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
		 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
	 <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
	 <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-23 at 05:12 -0800, Jiang Tianyou wrote:
> One small detail: since INT1 is clear-on-read in Samsung's vendor
> driver (so ack_base is omitted), would you prefer setting
> .init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
> performs one initial read of INT1 to clear any bootloader-latched
> status, or keeping it omitted to match s2mpg10/s2mpg11?

Yes, setting .init_ack_masked =3D true makes sense - it avoids
a potential spurious IRQ_NONE during probe.

Cheers,
A.
