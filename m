Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416126;
	b=NDdbNj6TeZhuIBE+Ft48fwiR8V2xs5tB98n8BFClzIjQk8HJCygK17jsfFHkej11fjsN
	 UWgn/ncAVopvocn1KNCIghIKJZVUe4yL1cEJtBGf3L8EK8LgSRa/pOo5Gg59az/DKGzAC
	 w4SeMA3p6ZOpV61a8kdFmyLgdJne3jAV5vsS5kO/9Chj1+E1vDJEB7rUDxdpLYYjE3ast
	 79nfLdEUH297Nh30+niPjHTmrqbBM94xrRktHZWU2WcXlCebgwILJBn5lMtl3cb6R4VdQ
	 aTOKLTVIQ7Foc6tKkIqR1oUYqlhjmyyfC4meOJEb4qJFVEq2G460KMjJ978s8Q6llmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
	b=EPypVtE41UZTvjjv6Fi/0F2jxCnTNGuAVzMtyo4KqLyoys1a9ioyL8UUxe3aYCxLam9Z
	 /2izJwSy3nTqIVp6j/fHZ00tKvmAdHZdUO3AKzDo4HewV4oe8sitYuxLv+++jjVfjum1F
	 kFNfMZIniiiV+JWy/Na0SuN3KAAM+Ma9Ozl6wfcOHIPLDF4pYladBb/3AU+X4kYZOFNYU
	 Ek5YIZ+1whu0AK8GY8cu5Dt78YePAFReHgW667W7F8ZlZXykyhml93b9qg1ozgA9gsiOi
	 Y9hWlk5+PVLsrMIarX0VeZOOredrhYfs8ruASZQQGrbogrXKFwz0WHgLvsi8k7Vsm3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MT767+PP;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D0F606A32C
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 00:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D0F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MT767+PP
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bc0a1df570so11463115e9.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 16:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416124; x=1799020924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=MT767+PPVYDfaR5oQyRXHpovKv8BQHJTSVF7fMjxsRltloccmsaU9fsrzPnoHlfldg
         rg5X0ejuMqePDLAl4WN1IwL+x7bHanF9sC1NOwOfGeXH0PBAkXABXiP3qigmrob4VQKM
         LaLUMek1kuUZH+EFt86Sl0IZdbkMGl5MY/d48BBuKEWLJEo8mh2Y4ak/cqKJ8IO7KTeG
         JUtlunQ09ectE13l2ev3cGydmdcHc4iQY1KrzvBc6DPpjJ58t2x3lFtIXGMZJrfiIimA
         Kh7lzCtmsxrCKDpAOEBByWCCdBGjO6b3zqiMOFHwHuTYiuKmZjFxX42OLskyjnjrCtFE
         M4Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416124; x=1799020924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=SFIVmgTjgE1og8vpirdynhtJoufGIVVBr0edgaY6XRPjk+JURJ2vNT3/LP10V/La9G
         kPUgq0SVmQSEr8qc8QeADsWxMC6DHU/5gYF0WuW9nSsDTJVvIiBQBL3++SqzWV8ncYMc
         lu/zlOA4lgBeBdxlesnqaXZjd4wf/L/4qjAtaLmkFoHTsqAuTO9AUpRzVznv79BxMs6m
         asXKakAV8R0xJQeXjviQ/Pnzl7dPHNkQKCGEzuaeLVyrrPvRw7Ht5qi0zMxphwoM5OaG
         vI8h48jgnyKE9Hp/ceKXDI1hTeCz0HRo+K/l9gLFvfbuypIK2rDk7Gm88n0lEhoKbcZn
         TMsg==
X-Forwarded-Encrypted: i=1; AL+hErGs6OsRml6jcxHGgWNT3r3skuZ6HZAt/QZlwnY4E84bkZN26InCVagOI6Tx2NcObNNcGKfHuAuEgEbo@vger.kernel.org
X-Gm-Message-State: AB4q+uGjTOBkJAdWwbya76ya2VkIjTVmTAzzUuBrxgc7/NAqShxvDKd9
	z8/tN5wq5L1Snr7jIVwXY8mSuGb2ZuOCuLlP6t07akkEacIzt2SpvqO0
X-Gm-Gg: AZFdTZfY0eNb8CNWsUIIZ+3OAY5hDfa5TXR431e2xd8Nnp16IOXsnsZR6ksCJJAC7u6
	JIuABwSp6VVJQJ8hL/ar4cm6ozhhRC8HQYpJMI5CNDxpHZ+Z1N52Ndmxrs5BQgw8vstgBAmbwoa
	78xXpciMog1UwHz4er5C6iE5oniUl5yq4FhDjP6/QnBOoDQnh0MpS33H9+JvJeMunxKsh21qE0Z
	i0Cy1rRJnu/xNZLaISqnQXrEqG8hHwovTz0x5RLu5mm/gpUVSTnmelPVy1/DmuiXobqfi6XKPEr
	6M4pl6CtJ2x0eXzvQmBBOCUQgmBJ4/ox5ZFhc/U+RvUyC7s2DiGbboPeAlHicITRvBooy0J8c0f
	6OXDl4m+nUeI9rRRoIsjnF9IPh6LSM2YD2U3qnB23+Ws5yRK/lEpszD7UoH0WcDeimmFqyRnPtp
	PRHZAoUP64qxa4dbD38HRmEd38F0LmKFiU9mv4tUk/8saGTXGd/FQAgDyaSqPd8VDPC/4JTrKjI
	0eC+aEpo8DxwrRk6LQ6xhNkQSdaAMUcICO1PjmcgimS70XAZxG5JUgukCDYKIQAiblLZq95hVYu
	VmoO7nw8TgvhVE2oHIuKvZuR/DVv6zSr6uGKufLqii/Xxi20R2DyPwbj3JGuVi0jS0BVPKfYdfE
	9ktwBD3w/5QAMGUsTtwQOi5iQ/aIvqkRSKQ==
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr303168655e9.17.1798416124147;
        Sun, 27 Dec 2026 16:02:04 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm56396817f8f.44.2026.12.27.16.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:02:03 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	gregkh@linuxfoundation.org,
	stern@rowland.harvard.edu,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: vinicius.eduardo.pedrosa@gmail.com,
	paulojjj@gmail.com,
	arnd@arndb.de,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/8] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
Date: Mon, 28 Dec 2026 02:01:47 +0200
Message-ID: <20261228000147.3435458-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220223254.3478569-6-alastair@d-silva.org>
References: <20261220223254.3478569-6-alastair@d-silva.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 21 Dec 2026 09:32:51 +1100, Alastair D'Silva wrote:
> arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host

I tried this series on an Orange Pi 4 Pro (8 GB, Rev B) and USB 2.0 works.

Tested on next-20261218 with, in this order:

  - "arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support" v4
  - "phy: sun4i-usb: A733 USB PHY binding and OTG bus clock" v4
  - "Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains"
  - this series

The onboard hub (1a40:0101) comes up at 480 Mbit/s behind ehci1, and so
does a Kingston DataTraveler plugged into it. Six reads of the first
128 MiB, one every five seconds, gave 38.7 to 38.9 MB/s without errors.
The MSI-Lite domain at 4400000 was on while ehci1 was in use, and
nothing was left in devices_deferred.

What I did not test: ohci1 only probed, as I had no low or full speed
device connected. This was one warm boot, with the drivers built in and
regulator_ignore_unused on the command line, so it doesn't show whether
USB survives unused supplies being switched off. ehci0 and ohci0 are not
enabled on this board.

For patches 2 to 5:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

I saw that v5 will go back to the generic compatibles and drop patches 2
and 3. I have not tried that, but I can test v5 on this board.

The test program and this mail were written with the help of Claude Code.

Alexander
