Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955801;
	b=pNZVeeQbEnanMyXVT7q3JfBxzHEuOpxZbe9EVWSYOGFxJFyKotzUn/2rZFNqMT4dxlDA
	 XEBs5z44PSWtMHTc/EbuDcwU80MBXk+us0uosc8msTIRVHSwl/4e/CQiX9wKNXHUucf0C
	 Wd9QkNO11bfBEkfoXGeGp3bwE9PDu4YP1JNwpC9KvB1ot8Sxcu79I/lKQGmOc19yTRGW9
	 LA1D+UJeBEA0rAm1/R3D8xGQr0nLZur9s8pIwGr1XgAckgpPNIcgWUePy3gN4XKM4ACBd
	 69VXbK1fGfg+XLZbrELypu5LzBUfh6T1UUD548zPM1z7X/iI6hEwKlvm1Hd9qyYnSjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
	b=sUuS5JAjwQfhYFABwRYXaNa461UNh++vTdZbkO970c6YSoIZ2dE+22STFXap37W9Tags
	 ZWoxibo+teqyTNzF7w9Uezizwn4H7K2yjSjcjbFqmBYL33DfBIch45qCeq1CvsBw9WodA
	 K057g1ySF8l8YaOWoO5tskKTM+eWsODZAGvslhKECrDfpwOnOgLH+uxt5x4EPBukXMWdR
	 RGJrgBud3Cou8qJoNjRf8Sxq1fBJIAUpyMjOi1UwKh3kLg5W8f4/8WIx7ZhtBmgVgginV
	 Jp7sEZPyeeiVIscGnydaJEyPOrep2074x9XRB9d0ofTvpLlmcXdM0i1AQT/iElmGgig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OH4u9lK/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642BA606EF37
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 642BA606EF37
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OH4u9lK/
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71bc47a6759so434388eaf.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955800; cv=none;
        d=google.com; s=arc-20260327;
        b=i9PFWCp47p6qy4RKD5ln165sLfK6SeCKFDiA7tZuyFeWCSwX7gwkGSy/EvPt8L49b/
         0/EQGk4Bt6qRB34pYRxIs5tDPSNDtyqYRTY7FoDilL/wBCKG8QYuDjyHLZi5n+RyAP6U
         MrsYp+SAIderQnSj6xLkuLp/3NFyMLrOSF9ZuDE3qeRvUrADVvQbGGMm6u6o6x8oDjsE
         CBIcap1DOnTDqlh1lgKTMcah3AUjPoRvrZPwa4CVHx5mYm/9cVFKFARqqSIZTYgAXpQF
         i3+75qzEwSq2dqNuFUYsDE8S87Dg7kWJaeD6zA8Rx34vqSamvqO6AsHMYDoTfdWgHB4w
         q5Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        fh=y1yqv/6T/vm0tKbtE/CCahvLPW2P814ruBCqSz1Vl2E=;
        b=jMy02FXdD5wEHr7XoiGTYikgRygj5AX5q3sdWYh3wbwuzszMqkvRtsVynzhHk/Q/0W
         A10HFGpA574OoO7H2Q83NSkrUIrMkAwu/sP+K3R6n9HOiefpuZMMmYphrDAyLkg+q2yg
         qI5n+SHzeAhgwHixXHIgdwUyFSIJcNSketm6RZZAIsFqHMzIKuf7Ugee/qtMyN9hqA6l
         tOOCMYrphpOeLquOIbbLnLx57CGkXl5Y+WRO1AqdrO6qOGnOpU58qcr9qIKrT83lgcDs
         oi42/A+63FejOpK2bPMspUJN91BCY79QNFAsdpIQ/yBBmgaM62SnVyni7W1r8Inh4dan
         DDBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955800; x=1798560600; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=OH4u9lK/22wdrgBv0Uoo5hjvQKM9aWPXGnsbfNeeQZvLGGA/udsI1OZz++7Q9wyf8P
         66dbbVWWC2RlEa85Y2tG9WKxvkuHW17jKuXC3HZrZjce6QPt2tGJFW3Nr3qfhED9oTdY
         QHEPcjop9dJpXtjAP3qhy932yWQZaJHwV1rNW6N7LDejwnC5ivsUWmx174z2I9T5QhES
         1M4y0wYmmHDLmymRxapbkJootX7Uw/cterDZ1bXG+wrx/HRB/zfKJbI+VhB+BElk9xso
         D3QqHLdNT5BWiKyyGk2LC4DTP78dZDqRf2Rulg0vf3BFy9VKG4QbQaaIWuQmPjRhp6Gq
         nf/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955800; x=1798560600;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=CDzEJm12nBEstFRq/051EFXeSLqLoSqem8k4HJLxDQjDWKjyK7ZGAAGOwZpNKLDAUz
         09ty/C4HEA3leSP6qeAegVFFJqJgim8EDGS6UbFnQ0wCJ7fwMREjizq80LHfgsb6nWD3
         oxxde0CfrcjZUCGrYcvaVnLqsSorrnh61vuOym99mgW6QLEbwbZjia5nbiSlIjoTZN3W
         in72POuXZpfoaCGclBRHe0JyMPD5z7x38TO536iIfU0ey/Fj4fBl65SLdUS1ALAso26n
         BBTjUqudIl+vYV9Bk+S4KM40CPisIT2ocycZ/YuLaNEoQdQtgaEeJ+45RLdfbmJXifA4
         9GRw==
X-Forwarded-Encrypted: i=1; AL+hErEUHO96Jx3bUIPqhEMZpI1ZY3aZW/8HKcqINNsjFNzpITzhldQuMWfvqNxIu6m8xsJ8UcJVZuNcE2YQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFixPDcFHfMPIYR2pvCIeL6qD2dMvhFjKkNYQNUNt6CRHPfHL/6
	WaJf9h27wQgk/aq/RA8VLs4CmkuC+K33hCT0G0RfzCDPj+6sWL1zftfy/fQYIbN5mTThKnw8iUA
	rx3+WHu55hTX4hEjmPBn7SeHWReEywWk=
X-Gm-Gg: AZFdTZc5KCS2BVM33Y9HNj9RoQVUgm3rK1n7grHUtIsKHLss54kSmiReVBuWsJ6Nn9T
	t07zgbIJ1rjk9CvcS93LiKCNgxFrP7kwgaJ1LA872GBu/w5p/8fOlcihTle1wZAhTFeqT0d7XHQ
	run08x7Y6+/bLyg5MmtUyzQBViMDoUtqLsBYzXyltqPJ3Ig1TvjaV+F4D09FRTncty82dkEbJ0S
	DFhbSnhFSyQ1b6f1ojKpJIZYiJE14zRMX0n6SY4Fk2DIKmNojJrUfY+oqa8SVrhfvdZq5FOOzfY
	SOXLtI0OL7A0WnlRqI21aA26Dmc9+PuIfX1hx1NdfQBCC4uWAhRfN+BatRFJ2VbizwcLE3QD15E
	DFREArV20V0xq49D6svoCikgP2TZj10rk63MtXsq4MfrmIgcJ0Q+SvutXUQ==
X-Received: by 2002:a05:6820:c0cc:10b0:733:37b6:8d01 with SMTP id
 006d021491bc7-73ac68683c1mr1402492eaf.66.1797955800408; Tue, 22 Dec 2026
 08:10:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:00 -0800
In-Reply-To: <20261221-educational-stirring-meerkat-a06aea@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com> <20261221-educational-stirring-meerkat-a06aea@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:00 -0800
X-Gm-Features: Aa3M54qVRkNcrMZ2_BqEtiU9VVUPSJ9pdHu7cbdOPTAl6Iv7RquY-EqL4WGoxmM
Message-ID: <CANiBRxcXOGJFZf8=NEG+PE0jk+2OKfND=h=0ogYN5iw9-coPHg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> Does it? Where?

I meant the downstream exynos7420.dtsi [1]. The EHCI, OHCI and USB2
PHY nodes all list gates 5020 through 5028. I should have cited the
file directly in reply to your question.

> Drop "(12 MHz on Exynos7420)"

I removed that parenthesis in v4.

> I have doubts these clocks really are inputs to this device.

I can't establish that from the downstream list. I also overstated
what the power sequence does. HOSTEHCICTRL is at offset 0x30 in the
PHY register window. Accessing it doesn't show that the PHY needs
the host controller's AHB, AHB-to-AXI or AXI upsizer clocks.

The upstream EHCI and OHCI drivers enable usbhost before powering
on the PHY and power off the PHY before gating usbhost on suspend.
That ordering is relevant to the 48 MHz host clock too. In my held
local draft I fixed the misleading <&host_aclk> example phandle to
<&phy_aclk>, and I'm holding the binding while checking actual
hardware clock-gating dependencies on the board (there is no public
Exynos7420 TRM). Once I have that evidence, would moving ahb,
ahb2axi, axius and usbhost onto the EHCI/OHCI bindings and drivers
be the direction you prefer before freezing any PHY ABI?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L1127-L1155

Best regards,
Jiang Tianyou
