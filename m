Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919153;
	b=IjRmmrAQ5OZldA8uBPf+N0Vb80b0S9FYK22bcStJG/GQdLpblRbMxPfK81thabNqvqu/
	 RXYi9LrIhl7fC2lOJGGv7r6n4ImlAuY5k2g+yVQRD6kRYjjWpGAGhrRhhyQVpwc23mgp9
	 u54m8SYuZ/x97vRnqQicoW6xPtNpjk3hAFRtNhpPTYBNQ9fXPdG5of8kUCXD2CEv9uX7O
	 sfghfG0ZfY+kV3/wdFRS9kj+Gs9ny00ANYKx+kuoUDAIKzFSoLMcwmnBdp4g0wZRYhDjh
	 5MU8kfQi8nGMHrcDzuj8YJbMXC4y4Xr9skvdp/NmmE3XLrz4mRcVkxNhDjykBWPcgiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
	b=kayovVxKfotjKWyEQKrUxF9twid+B7YIg6MKYLST4VHsgIZBrvOEysqnCd0o2y5Go8pC
	 v7jAwXmx0BunYUUGYAAhTDhC26L9LqH/88u5gd5I7wHFbKou6fbTqS1vFVBNk7e1/AJr+
	 CxSbU4QKB/n8+KfvYDWhdvPYyWqUBp4XxEPthdERXcVeyPaBrnzo6pl/l66kDKgSmMV/8
	 uHrfgtN+iEtxEh6o+r0RMUhfyD0ewakzS6EAUZn9FwoOQdLNMSu9YJeIOcG2+iy4ki32o
	 3sOMfCxyJkAICrSKTmrZrwaZlgoE+BLeE7aS57D+x/BgAUVs+pQY043LwDL9pHdPhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nv3Gt/o3";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57038606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57038606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nv3Gt/o3
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso560259f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919152; x=1797523952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
        b=nv3Gt/o3ahUbNR67BSrjwUIYmSiDcSCCuNTwikOmdgT9PoPd3jhb7D0HvV46/Qhzfk
         MkT2kA1btx9lsGLwPpPScZcDqe6wWtTMUyrncuYgOkrGyjyjt2Br2jOxorTlywB432de
         hX6do79TIIenaRDSNXWQLZnF9urzp1C4C37f3CTEB3hvMqCTJ1OGQubTPS3IIfp51OuX
         bop0cH0fysK1mn/r2yL7EnutDwhzxJwH6egY/R83JBm8zbbTOSSWHKzKw7F5I5YnyJVv
         AEn0PvX0NmsHCefSi0mboCo489IXn73/wY1WQNNUaDYqKVR9e5IJ+nVY8EkARbT7pd+3
         l6FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919152; x=1797523952;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
        b=QpNHdbxb5JiSrR8rPZYjDtbGrMmk7j/RjVDkELgnVmB7bqZIOR3L/J6vluQjDxdL37
         9BhyW6K806z1ZilDJNCK9STB2iEoxCus/c8hPQdoXnT0hGCgS23x/nGKLjSlmop1kA9z
         3PSo0Y4ilsv5BrVbRJ4ixY1xFBCw/3b7YU7WATQhEpMgeq7bQHKvJHP6KDvEM7qyLvmz
         mqvagLoFU608aFZk70Q1hvaGk53/6zniMASkYIoCpLaAYO16ZiZ18QydPnSLFWFpEPpE
         +np1TDsAyaIh3gy2AivABBjlIA8d2/vSqEjqsgSMCB36csc0ALWTEHMqO9lzNnJZ8AZI
         pJOw==
X-Forwarded-Encrypted: i=1; AL+hErE0r1AFc+IWhwaaSzClGh87IV9gL9ANM8rC9Fj8qVVkOp1RzAYk0Ujz/lfErx/2CJ2876e05hSR9xtC@vger.kernel.org
X-Gm-Message-State: AB4q+uFh0XjYKzn8h8ZwsRimJ4bbscqZkbV7koxE6iy1Qpv474nvPBBP
	Auw0u9EyTyNjEv22R2VG0226w2WLgFuzn3PEF6ijFZUQytga+lIZ5Pbi
X-Gm-Gg: AZFdTZcVFfgTQKrMaNGT1KpK6VLEig4u+k8fGXq7kmimllxeabci/MPFeKSb/Q83FMo
	tDa5Gm2bAUObkSPYMW4nxjkRgfFtenDD1s0lG5O4hxrIs0lXc0XinJSnXNfbwpxLmmUfg9hPw3D
	78U7YcMzExMnwpAeHSBqK64iFrIIjGFxiPDz5B6iAa7bi4S7yc0itcp0XtgQuadbjv3HwFt2IPZ
	E7hk5EMYZgWjWgQ2RS9Iezi+4c0xtrMgP1SgLvj/k5Onuwm/N4J239Lm0vS+Ut1TDRUs7plM0pK
	DnjOw0if8gYDb6L6n+KOvAAPVt+luRHDl4WrzeaLjistvoribQuNNlfERgs3cU9pwa2f82tfXoI
	SYPcmscYFnrUUKeDAcAEr4YrmFcWpHmyF3dSM5tqeZG+O+9IL7AZQot5rym8hqbvCTdwLc9zrOI
	2BNhp8eM+T6FGnCw+lRjRWabRLwbDpjHB0cu6xUgabbgtRtLMH6H5VrQ21m128m/tv7nq+6/nGd
	cUy13E91TvkGs0oDsvLvXU8NM4jWq3TPYKetuJpWiX3iiNaRZj8UaShOxJp1uDW7JGR+BYVpfZZ
	jYIZiwJUNXofLeODywQrH50zmbo3s1cucjA=
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e045b74f20mr9097973f8f.15.1796919151688;
        Thu, 10 Dec 2026 08:12:31 -0800 (PST)
Received: from hp-z640.fritz.box ([165.65.54.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm13019773f8f.20.2026.12.10.08.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:31 -0800 (PST)
From: OOHehir <oo.hehir@gmail.com>
To: Hal Feng <hal.feng@starfivetech.com>
Cc: Owen O'Hehir <oo.hehir@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
Date: Thu, 10 Dec 2026 16:12:28 +0000
Message-ID: <20261210161228.4067042-1-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com> <20261109154501.63762-4-oo.hehir@gmail.com> <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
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

From: Owen O'Hehir <oo.hehir@gmail.com>

On Thu, Dec 10, 2026 at 10:02:10AM +0000, Hal Feng wrote:
> Thank you for upstreaming the JH7110 RTC driver.
> Could you please also add me as a maintainer? Thanks for your great work.
>
> M:	Hal Feng <hal.feng@starfivetech.com>

Thanks, Hal. I'll add you in v4, with your Reviewed-by on 1/4 and 4/4.

Owen
