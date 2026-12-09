Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851686;
	b=11xMNS1iSUy+u/C5+bK2JSol4fG84qpG/gom519xCXuwc37yuPjYGWeKPhFx6qHpNwWw
	 zBSDCjcNp5gt1UjFebBCqwaXpcG1ZYarlttfKCFn3TRw+c8XX39CEPtQpCqnk40ZQUlnk
	 5wUKntr0JcU/eA3erXRcMevBpEEes//wg0+WA5wMHOPpmribUdK87ud87KdKDOpaNaZ6n
	 bZkMzxGJ3GxmAy1k4w5golayvCVBpPZkZb6xcYJ9SgzhC2aT7Aa4Khtj8wnWa+CgMsVeg
	 8vhwdQvf8pAnux4lViXPSCdlOHOszSysdZKfWjbJQcEIizKQvouHQEAyE7BqcZEloCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LXUKEpeDJqnlavHcoQhoTMln4bvt8mS0bLKe5mXX0rI=;
	b=pn/4C7cKxf7///UnvhSLMlMFOh7HKfEwazmzQhVlbK0XrnBI74iWR967IMxRmdzlywFr
	 H2SwfdK5QnctEZPB0gDMTuA71i7Y2fwdz1UB/UwJ/zu9vKSs82bQQvLY5QBLrKpH9JTJr
	 vk30yq31GNTcmfMI92MptysCGe6pSdknEb0Xce7WjYqR1g7JNA//LARk/83btz12qMqOs
	 O66pvbiiXeeGn/m5ONQcZt53vsW/tc75D8i/jVRHceZ0rcasGgJnzlXUmusTvVFI1nlof
	 8Jm85gCTNPVTUnXVdKLThF0/qYh+JBOACXRfzTJ7T2FS6/6RtKBff48y/mIguGXLahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTb7gc5v;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FDD606A338
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52FDD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTb7gc5v
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5552e47aa3so204572666b.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851685; x=1797456485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LXUKEpeDJqnlavHcoQhoTMln4bvt8mS0bLKe5mXX0rI=;
        b=bTb7gc5vdiS70L0cv6PpxZ9bm8qhIE2hQZieWmH8WT93gf/DIG8Ruc5RDKCe8sbDC4
         TehFk4rKBExUc+sebSTlIJof/0dWRwsExuM7aDmIvKnhI3a0Or5QAmdykGbgbtxe0TGb
         Ll3+0qwntZaNvtvOAohzVr+ObQDH/GTxa6Xh/sS92ZD7TkD0Xv6yZ1eaT04hrWWG2EdZ
         D23hANdU2loKxGo2dNtSsk3KS1puz/LyZwOCZf08HjtKy0fJDb330ode82mC9E2JoPQL
         r9CUHkrxT0HsgAQGx7Kpi8OyUh9c8kZRKmD6Hfm2JK/P9BInBAcSAgnh71PVLsFqTNpp
         fjtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851685; x=1797456485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LXUKEpeDJqnlavHcoQhoTMln4bvt8mS0bLKe5mXX0rI=;
        b=Wp9namZH88bQIcbHuNoOZzAOsNuO/7ZhfwjM0MVFWbuWU/afg0b9xEp7IFgo1YuIoc
         10bYgnmlsB5SRuwkZvIbuMq5Fxsp1jBdt0WeYn5j6l+gaC28ma9BlIm8GzU4RuDDlHmW
         tMJlyHHZl0oIVEcCHtSETRFTdJ6xP4B3T24MbIIZFAqIZdvZYhUHQEj1DXydqOIPXqZ7
         M9bfvgt4jeoF+tpy8M3yTxEl2NDORpPqD/29T0dSOedPQzpS8NcoKQ/FQTgvDbYjqww0
         4HGek64QkxOT/28z0jzzI8t6yoedN0EQRCIV0VknYi8FVk7J+VYBLv7K1f/3fAA3t4N6
         SviA==
X-Gm-Message-State: AB4q+uHikLQF7jHEdK8Q40+NRgNhe6nnupmfDkMVQDAEFq+2hy3Z6cZI
	Z2Aen3oQl7Pcj7lcdI2FmAeEqxe9vW9B58uvIMph260Aa7o5BLn2LVxHDh5lcflA
X-Gm-Gg: AZFdTZczC59IU/33GIIQu35Js++yoCLpOTSReldKzQRsZAjU/Y4pfMlFGY1z/I14mEN
	9UC4ah0SfYoN2XxB0lCxjD8L+S3eDyKMKS1lpDIXxSs4qNNG7QzJ9vA5yxV9McvsIeflblF2D1U
	F5q8AKMPX0cMpf93ZtPvLDi/HGZyuUO1nV7jMIKphbmvBG6OqHCLVnWnvO1jjt6LgX4mHZMumMw
	9VuNHmtidgZMWpZGHzMBp+hjM1aQCN0/fAjByBVlFrIOTCuaXFI5jrzheizzYh2SHaGsjYN/tIa
	yDxmvvbeCKSLOml1ejRxBN+TdHp193ig4b3S2lTEKKcKuIepq7p2fKrifqb/3jxicyZpIcXco2n
	jQpGedBebWHLWpHbC82Sg5QOFM5r28woj+0B7sa7yINrkGqCPwcT4mEUFKMT/ii/G2zgiUxmVL+
	7Xft7Em2Z+B1RJCCSvB5sHRmurtH7Sshaw+5Nv5aQQONbLgL1fgbVAqFYrSlBEofiQcrYmFQOwo
	oZXydGlawd+1DY9YBAc5C20u68Xt6XSu35M/4h8cky6vbFHnlOOgajbZxMnlW9bMu3kRp0f/9dP
	q/FdJRcmSJY8RFpnbbE4Pfisww==
X-Received: by 2002:a17:907:6092:b0:c52:5bab:7470 with SMTP id a640c23a62f3a-c5596438669mr301444966b.30.1796851684488;
        Wed, 09 Dec 2026 13:28:04 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c109b8sm114988166b.48.2026.12.09.13.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:28:04 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed,  9 Dec 2026 22:27:57 +0100
Message-ID: <20261209212801.407168-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-257612@kernel.org>
References: <20261207221352.64396-5-wafgo01@gmail.com> <sashiko-outbox-257612@kernel.org>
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

> Could this reuse the existing SerDes definitions in b53_serdes.h and replace
> the magic register addresses and values (0x8000, 0x8300, 0x8308, 0x834a)
> with named macros?

Yes. In v2 the BCM53134 setup is part of b53_serdes.c and uses the
b53_serdes helpers and defines. The new registers got names in
b53_serdes.h.

> b53_adjust_53134_serdes() also overwrites B53_53134_SGMII_CTRL and the
> SerDes control registers instead of doing read-modify-write updates

DETECT2P5_CTRL and the PLL sequencer start bit are read-modify-write in
v2. The fiber mode and 2.5G registers are still written with full
values, because the vendor sequence sets them like this and I don't
know the reset values of all other bits.

Thanks,
Wadim
