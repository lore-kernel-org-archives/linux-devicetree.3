Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421420;
	b=g508RZSNPWTuBsd9FRJa6ulJU9uQ6s/73WEQU/ynqTw/dSOUWyGn9qVJymmBRRoDoORM
	 8BkEy1+KFWFjfgadREVjydz6iclzzc1ggG8rJO+JB24HpSa7ad7n+/V0Zjzal169P1+jz
	 OmFSVEP3oSR6LpvSBxteMssGt38xsIBxamXmt9d0Nt6nx/TWzw6dZFif6Vhg2W6PZKWqH
	 Ue5H7Aox88tHiPk6S/tWmjvywB1GF7l0vFxsNhd4jy8sBVpm1nyVekL2+8Fh4J+XPx+0X
	 ljplgeOPL6xPz1GK5ykloFWDFjSKrt/HIfphtkQbUnoL3Mq9oZczTeyVRfBadFd055w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=D1gEeyRZULQ1PVpeLkRue5sejd9H+la8mxd7P4b/r5k=;
	b=LZjmi3+i95fVs4pPKqXNACJPuyFNL5TJ4gvvH0dtdxkSTAEOYuXT7Qm8bzGxF7ru+lG6
	 0JtWY3kQ8Q2IZ6oDJr2fp1WjBSD6nfcYEvQuwxVAdS55GFV96VrzeUqCAMHJwMbscIq+U
	 NzYq0ckymbZJr2eaXnAOAESpRUK8/lBXu8I24mN+fTQuQMJQ9vB2Gzffyhcu8iyOvURCD
	 syq8yYvDbuvnTqzkzpe/k5OhQ/QRn/lZ+E0U3pcQUeB1FoCqn8r9ml8jhCt/0u1mjzl1U
	 QXbMdqtuh37RzLFaoAZ5t6W8yeAnEctlLgEzKBgsFyPbkAu+EF/G1/rgxjbNSEZKQBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fcGNRYxb;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0228606A32D
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0228606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fcGNRYxb
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa699ce1cso8119479eec.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 17:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798421419; x=1799026219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D1gEeyRZULQ1PVpeLkRue5sejd9H+la8mxd7P4b/r5k=;
        b=fcGNRYxbEdE2alnn06AfGb9nlSp8j8Ash3CD+JgfvVMtUD1HvsU5XL52efePTWomFZ
         RETK7boNKPyU5gsBO3Or7LIhESnVpRtcCC1f+uUK0e1kVJ9G5/XZX/oAyYu8qKhtjA+/
         iOWE37TeFOLtaySWqmEO7vBvH08h+mJroxVK+6k/fCzy6NLEh/f6J0wEyd6ZbxHw6Oub
         4z4OdJwduEu4fDDsoVmXI7zvDGOhqSAYouQZAYL4oo8/PRh10plqxck8OVRWxO3k7Eqv
         RMGKwLX0YLCysptK5kYg69NPKG9nKbJ3anCAOz+rxtgnV886Nm7ME8D4GsriQoOx61LU
         fx7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421419; x=1799026219;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1gEeyRZULQ1PVpeLkRue5sejd9H+la8mxd7P4b/r5k=;
        b=M3UX8ea+4KZfqd3LR2wq6GVAudj9m3XfgYNWmJg2ehAsBt/INDfMMUBkQthzSoBL5/
         hjyPIUrVsETY86Srble3ElrmRYukLK63J8/52hc061GX0qRL4glxTdszrT8vF+zNkIo7
         i+h11GILnwEzpMYhI9llITJdncZft13BCEQfiyI0/UK5NwSc1n3BgGAn2vALBpLwTn77
         1QBd4UExUMqLdVidA1+9fQz8D7SyauR850Xj36K2mmukyIIUtgClRAA42NspU9rznC2V
         5bgxl2X1S9Z1QrweDV3JzzU/pSgqYlTrl+6g7MEHFkfJO2t+kYujcwfC0vCFInI57i5V
         hDTg==
X-Forwarded-Encrypted: i=1; AL+hErEVxN8tDhLBrppqepAShkIPLIPaEqLaKla7Dfi2Oqt7PguqRbbxSr6PNv8lZrvA3uvAzjS+ysrdQ+hG@vger.kernel.org
X-Gm-Message-State: AB4q+uEnsKXtTzSLL5ERqPLwbjbpT2U4nbmehAJx/OMf5xvQQkywxpya
	8+zET12M7yTIz0ASeT8IE+hzyPRf++iNHMB2t88waW9ha1t2uWTAjkxRV2mIoxk1iQ==
X-Gm-Gg: AZFdTZeIGQcxl+eenr4LvLCHI9bTJTeO+nW4Mw0Opf+zyiCHyCStSAjPnZ5IsmQ4Ttz
	q5wipcrUhBIEn7MYgbCJeFghBV3Cqgn5Jg0HSHUwdziq8yL86Ux5iIFIgdyCnrb883YOM3jXuV0
	eA7YJ+FEdDKIpqvgRgmNFpuM33wOSqdv480da9fi3Fg0zcu1Nzv0pBL8Dc8wB1IGlKod9gW6rFv
	8SoNPPA/3Jl45lYdnemLwiftchdOnCw5akfme3BSa7vExELOBumE20DwF3mzOq/Q5G6iPv/ZZ2I
	GgbrVJOYyY2tKMVexDIHSuL9GJIs7625qvLiqiBMBM7vNDYbxoAlniY6goVKXjnaCBv6LJg0z6i
	Haxaw8BLeDUdFMER/8nnKPZz4SNqO0Fuob0hJ9CQu8kgpGnMTTQcW6DPqMG6OW+m10CEtxrid5b
	O93yc69bN4+5CfFVXhUBUiCrWzPtM6dnW1g5lZECH+6sPW6e2c0CSPQesZdvjtL81qeZH+skdzM
	NehGVxI21m9AwmVfj6oq18reRu9CdCxJA7b3EzU5p64TDH8RZuL5Pbt5NEKHD4uAqCjM4fRV/MN
	FZ+h9aSxNWzZEhfEgidwVddbVpqDlsUQyet62n6EiMh19MsBASYPYr0MYSRwqA7LXJPtzoXxxHc
	i3IOOoWdZgLhXyEyXwYo34/nLqRj0XqqfdR2cWQc=
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38b2783ccdfmr28533503eec.9.1798421418444;
        Sun, 27 Dec 2026 17:30:18 -0800 (PST)
Received: from cantal.lan ([58.136.73.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm37442845eec.2.2026.12.27.17.30.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:30:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Artem Martus <artemmartus2012@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Arnd Bergmann <arnd@arndb.de>,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback compatible for brcm,bcm2712
Date: Mon, 28 Dec 2026 08:30:11 +0700
Message-ID: <20261228013011.720509-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227142537.2488276-2-ukleinek@debian.org>
References: <20261227142537.2488276-2-ukleinek@debian.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026 at 03:25:37PM +0100, Uwe Kleine-König wrote:
> Instead of reverting the commit
> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
> fallback.

v7.4 with this patch boots on my Raspberry Pi 5 Rev 1.1 (D0 stepping),
with the 2025-08-27 bootloader and without os_check=0 in config.txt.

Tested-by: James Clark <jjc@jclark.com>

James
