Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955564;
	b=bbeRJXYaMIZzYusfEmiIvqbU8WJbcz+cJ/33YRsRvNF0PcCcGGLcHig3NJiPiUeSPm5e
	 8YP10yuFWPbSU1LSLYBjzK4Zs/r1tQ3dmZIvCekys88bDJgrLbZoMGgK6qbAlmBAi/t18
	 X6dzKVUWn+e3ZH+0EQfuLQ9vQiqgwdd8KqluK5P08GIK7p16H+Mdi9jYZl1B7YoT5u1y6
	 A9D22bfUvTlh3rnsCecAWDgGxfenU+ceDQLdW+SMNvtVUEcIQ13VIeiWfZf/2yyyPWdtN
	 cFNFNM9I5wFF8XuAsRaugpTgnHpOQ7qCb3qCmHuXJxwdp7Nl5qwnWG1/oUOuPR/LFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=yUrrEOFEmXIWA2+psy1LkkDikYo08Yt+kT5C0uh2tMk=;
	b=dBbber5jFZFaBSk92tT8L7XZmF15UvPS/hI9Lt9G8A30ub1GJVatcrddb7ay7muYHt15
	 ulBatDRQTzAm3Bl/Z1IhxzWKbAuyxcImiPvo8K1e9DpK2Y8vuMMjoCtS3ZkWGjRKLVCr7
	 tBLscRnwOnTNSwMkXC5eZ4OlqUiHCmDZygEgEVM27OqGlWdiIZNXRDVzHnAmH/QvrjTaP
	 Y6nc89z/C3wpvknbKtL2wjUj5Oy2IgbYCPiPR1vJtIZASSedckyKKut+XkO4h95f2k10s
	 4DYHDhhwacBGBf+Xy/1L4GObepqhQScYmQRXCDEuF6gI5vLjvotLL8pe+pdhjHXWVcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=DzODCLhP;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73871606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73871606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=DzODCLhP
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so1154414eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797955563; x=1798560363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yUrrEOFEmXIWA2+psy1LkkDikYo08Yt+kT5C0uh2tMk=;
        b=DzODCLhPtT/vT1ZsEyotvCIHPT3RmpmWrPHaaU1IBLEH3+07EvDlL0A8g/1Oixgp8L
         6XZiUhmN7ay3SS8sJmVRQzQfVZEapj7KdSiSe3weR69icW1ikhHIWUcX9UAKl/Zh+OXC
         IknODaZiBlDT1fz5FXx2xAoKxvhaxdcB5uZMa8XRBbdnm1g2gLvIv+nAubyPdAL4uxhD
         VKuz+nuGyOye65fW3CCyleHoI1AaSjHG4jWta231suYHtz6tK2M9ZfEqmjFjLH8s8TSV
         Wzpt4Efc/sfQCGg8xfZoTeRpy4Tz2d+3qtoa/UwxTLhWik3oZkDk+RxfOFngbLIFpdUI
         omPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955563; x=1798560363;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUrrEOFEmXIWA2+psy1LkkDikYo08Yt+kT5C0uh2tMk=;
        b=kWCpkLFjK8cBBaDBZPDrsBAXnvqiaEN5cY/OqguhxSe+O/oYqKRRI+v/rAdmXxkNMG
         HTDT71missbRkqvWaGHfwaVa8rnnrTDV5oeY+fSxaxUph7uouWxyE28SrLSdlLDi7hKh
         M4uIaWxDI+wHBd2arHn6EXxHyf/lrjRqcUVd6m8op4OPLV9InLFzjjTFX/vHq93RwVzH
         6vQHXStx722yKx48G5nq8tor0g1r03pL9+ICKeQ++B3DuKHRw7vkRQGhBos1sfp5x5B0
         YHRpUsZ6RU6117KZODj7CM5wxRz2894AIqaNRclBszw6T1qrKXaHjgn6aZf+gGEKvgv+
         +bJw==
X-Gm-Message-State: AB4q+uFZVikFzqmh8SjWw8rcWR4tW+hh35tW6Q0TtTIV6+lZVzcd41zM
	HWPJF6D3MuQ1onr/SCA8zZOJm/zyDmRYnQkAdjf/ir4MHWfVx567w/7O1Pf+uG5yfm8=
X-Gm-Gg: AZFdTZfmtUQCrhen4J52IP8bZ3FHPoxg2gXF+z1NqpJhsAS8sfpRYb+RH4ligijJ8Mc
	C/8J6lYI0TsXm1XMbcxoAZVYZQEgmxXs+I3eGTVTylWU2gXgGRTZsaDrR/FApHm5X6GxRYtAB6r
	ms/+ycnkZcdn1EY7ewZRWvp9rPm2iq8J39mXbmG6Qb06Z24J27sWsyDYm319WNNEoj5/+cEiBJK
	iU8kJ+XBDib4tUflQ5E0IOIV+kxnDhwvm/wziSsS4c6BM7vcET//wLmSmFiumRcJFKHuftYg1Ju
	Khxi9+f19oGzZzQsuoiWb/5w1o8UNygnSq3bZIjpA/aBLV/PIHzDBSJ61XoqY1FO1LvwdSs7VUF
	H07ADCd+60gwRisNPbsKW105XLjYrCBZaK8CjiLVD2RPGM1Fy0bZ6yHGtZb70+9ipH3lmsFPqAY
	C64eZOgKdBGL1Mjc+FHKGcB/aghJErXFm7i1bRxWDwfBVFIMfIOQfrcRmCDvfzk2FSe3fB86vpM
	IfMU5CczFfVTAKaa/TH0yYHTThskGiGSao11vfy7anhBP3/HKyNLZFppJB+q7Bgr1FBx4b55Gxp
	9S+iHyjTyx+V3+b4H5CUW8FCUUJCyG49F8kG+3HeIhvq39Gh/H7AV+JT3uQNTkkQP5lNIk1g0al
	cr5ymo2Rt76w=
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr2922054eec.25.1797955563494;
        Tue, 22 Dec 2026 08:06:03 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm34189744eec.16.2026.12.22.08.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:06:03 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: Mayuresh Chitale <mayuresh.chitale@oss.qualcomm.com>,
	linux-riscv@lists.infradead.org
Cc: devicetree@vger.kernel.org,
	Anup Patel <anup.patel@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v7 01/14] dt-bindings: Add RISC-V trace component bindings
Date: Tue, 22 Dec 2026 08:05:27 -0800
Message-ID: <20261222160532.2412435-1-leo.liang@sifive.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <5454076167a828931e198bd167dea1e2a64cdd0b.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
References: <cover.1795512532.git.mayuresh.chitale@oss.qualcomm.com> <5454076167a828931e198bd167dea1e2a64cdd0b.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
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

Hi Mayuresh,

>   cpus:
>     maxItems: 1
>     description:
>       phandle to the cpu to which the RISC-V trace component is bound.

Since this property is limited to a single CPU phandle (`maxItems: 1`),
does it make sense to just use `cpu` instead of `cpus`?
The CoreSight ETM binding uses `cpu` for the same association.

Best regards,
Leo
