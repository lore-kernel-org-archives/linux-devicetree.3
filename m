Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979666;
	b=BngztzQKZ4vvMsuXtpLivbUgaxnWZLtnxB6FGMqvVbTy9VVWobxep6J16R1oPIaROUEC
	 SMyGCOYSnedXKDeD54gsCDmK+yk5hz1GUkhsd4jz1iaI9O/ixMe1LDUnJduw+NW33srxD
	 Odzc+veM8z+QKS4CDsRS8oDh6R8Bu1FrMtNBlslmPD8grJCkxlQ1nnO3Ac+wcSXNOIS2Q
	 DpqFaBW7nR9CT/B5q1R8uxFtQnpQVNmr16rdJqoDriAOUuiKHvbHh76axCTzxG+wJYTnW
	 lTuYDvndBI6isFaAzazpP6EHA633EAwPo9lsUuum9AZBCV01ptYsbbp8ifX3Sg0zFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
	b=DhY2zMMA01JZ0PRAgcKCB6hzL1ZYwxmaWHdJmWt69B3El0arwNS2T9OKx+xjvxheefm9
	 VxLQOuu1kyCYgti5b9SvhD/owOBQAzlSOQby2JcTP8dj5DE1k/VuvqW6WPOJ1838k9GcQ
	 jL1eQfKz6dAsgVKt4RP/89puJiADtGaTBdJiONKt66ARe2ShUwrF3vqQejyCqNg4y3Tz4
	 K4yD8t76g5HYP4jj7nGACdq6GsFjay1/7xpE8EhJvEZydSN3PmoecrbXX2NpJ6v0i0O8R
	 jmNBdDWr75V8TXe7zmSgh/e4P0DFtl2Ol5jJs+cmhfAWZs3awXduK4SM5ns7yjDl+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2dq1DRn;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DEB606A680
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DEB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2dq1DRn
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0634667aaso2313555ad.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979662; x=1797584462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
        b=Z2dq1DRnVgwa8iPqp2YfzdcVJ1qPTaF3wHl5XyDqJIZ2+UK3ADIA9iiVpdaAr//vMd
         ZSxn4RuErYs+p/2vRBXFRUPD5356huRaqdcHv7V0Ft3BXp11WZ7+WSDvA6XqZ+YMuvTi
         H6BZJDC3mMzMPpR4gDPdXW8XC0sKpAeBvs6FkOhPGfbrj4pzzDbW3s0gou0f2cCKDTD1
         m+in5dkVD34t1IfjI6N20cx5gRKOjo6F1aufx2P4ErzPHZA2HeatSpSKOhn22E8/IF3Z
         TQOvFT64ucAPTxASVN1Q4Opjc48wZVQ5r/l8r1kVCn3l3FK0azAPerP4PWbwV5kbk7Ca
         y6xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979662; x=1797584462;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
        b=xJKK/n62xmgHtLIE7i7DD65a07PSPlraH2DX0I6kk5k4fVqJ3OCmFBiHGP1hU30TJD
         epmwWEPgL3A9PZzrOehv7iLnedaR/yDIQhFCEziSCx7d9hShRdA9CnrJAnTK3riC4r5l
         tbaC0+C+T2FqjCekwrF3ZowThHcO7BEq7H64dAuD+JiWzko1+Xe998wUxHdxOrYpKYuB
         u+CFH1qjWlEDOdJ4jIyA1XcpTlO/2fs5pPUQraNOOqqvauzpqaHij3ECXxvJKUq0Tie9
         Gv7e8fy17tLOvQDymH6tuV10IlVZ5agvxOlCrgZWXEQzZMAxjTMgnmFCO+9+BKhlIKn7
         2Jgg==
X-Forwarded-Encrypted: i=1; AL+hErGXLhhrDC18qKs4RRYXmGUswzqAKuuBtF1lvnmjwlmWOoPH5iC6ebLy3UEsGSOnLubhRPSW/8uv8tiz@vger.kernel.org
X-Gm-Message-State: AB4q+uEFmk8YAqWcK+Tr30J0qV+U9z9JY4xZ1FifEpNuSDvHWEjjCy1W
	GPQ3pw8n5v446uAzSwjUXi3hTl4miMxaN/yVbv24ZV9x2aHFCKmphOwB
X-Gm-Gg: AZFdTZe0hfG3Tl0Ibh2s3fcSjGAwCjg46KfeQbIfaJRl+SgWczoBPn1CP8g+a8vboyo
	XRgKoP/I9CpqaMbmGvS/4did1h91dZ9WG+OZf8+OYE3RZqd5jyfS+3FA17ozE8IOhYfN3HIJa5u
	ayD8+tDTLWlFtMYpW8CMQIOVFF0auBEj55qSaww/eF5EiiKoJIKyzY2QYrRwA6LIDCw4Kj5XEX8
	2iQCc02jAuG9y4qGvFs3IiN+oooexKhA4biNGyqXW+hCdAoVqBQWzvGaWALSH3M/CuyXduKFYUA
	JkiOu9wgLGqDdQQjMXe9vJuMaHyXWTru61eq9bnL30vl4mlJ78pfRuqLhxj2iH16HiLUC6Zr6ih
	ExPgjm0f1j2kD3qWFdmbyrjTabb7tBgjLY6qprSWfOsUvevt22GahrAuq7CH0lCEjURng1rskrE
	N27UavOWSslUwUp75HaD+Y87wFhCy82rAtnhmE/kQq73aF62vYVNdPH7vZlrrQvhRSP9osArUFB
	uV5pHgnoSiQE7PWIQHXVaSnUe5smFydNW1pwHSOctheDbsxkitOxzOd/oDnT9Yzclkvy8FeKffU
	VPvLphXCOGXsf6JafIBsNjI=
X-Received: by 2002:a17:903:124f:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f486bd256amr5934575ad.43.1796979662407;
        Fri, 11 Dec 2026 01:01:02 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909f2sm12205435ad.28.2026.12.11.01.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:01:02 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Dan Scally <dan.scally@ideasonboard.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Marshall <pm@petermarshall.ca>,
	George Neacsu <geocausa@gmail.com>,
	Hao Yao <hao.yao@intel.com>,
	Fernando Rimoli <fernandorimoli11@gmail.com>,
	Emfox Zhou <emfox@debian.org>,
	"D. Manresa" <dmanresa@gmail.com>,
	Jizhou Tong <fqwqf@fqwqf.xyz>,
	linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/6] media: Add the ST VD55G0 global shutter sensor
Date: Fri, 11 Dec 2026 18:00:51 +0900
Message-ID: <20261211090053.12788-1-26rote@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114095815.74012-1-lsa.uz@pm.me>
References: <20261114095815.74012-1-lsa.uz@pm.me>
Content-Type: text/plain; charset="utf-8"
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

Hi Sergey,

> 3/6 matches SMO55F0, which is also the Surface Pro 9's IR camera, and
> v4 and v5 have not run there.

I ran v5, with your fixup for 2/6, on a Surface Pro 9 on top of
next-20261210. 3/6 works as it is:

- the sensor is found and probes, with vddio and vana from INT3472,
  vcore as a dummy, and the clock at 24 MHz;
- Y10 644x604 streams at 59.14 fps, 120 frames without errors;
- led_mode turns the illuminator on and off (frame mean 65.8 off, 98.3
  on, including a black level of about 64, at exposure 600 and analogue
  gain 8);
- v4l2-compliance: 46 of 46;
- the sensor is runtime suspended after streaming.

Y8 does not work here, unlike in Fernando's test of v2: 779 of 882
buffers had errors, with "too many consecutive IRQs" and "Transfer FIFO
overflow" from the IPU6. It may be the receive FIFO problem Emfox
mentioned on the Surface Pro 8, so I do not count it against this
series.

For 2/6 to 6/6:

Tested-by: Joonhoe Kim <26rote@gmail.com> # Surface Pro 9

The kernel also had Hans' runtime PM series and Robert's ov13858 gain
patch from the list, and a local ipu-bridge change that adds the rear
camera's VCM type.

With Hans' series the privacy LED stays on after vd55g0 stops streaming.
That comes from its 1/5, and I have reported it there.

Claude Code ran the tests and helped write this mail.

Thanks,
Joonhoe
