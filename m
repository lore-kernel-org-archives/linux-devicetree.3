Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720924;
	b=a/RiGR2MSa7Kt3aNAeoZpi3IBEatUjaPg5ZDUOsfC3faGB2uBYAcoJwCWdcl+rkjez4e
	 JYTkJGptkIxwrFamHZiUQgx2IR5Bw1RWm4zWjCfo2Fmway5f8QkDLvaBTKB6Eq1t2nRH3
	 aFBRomNGx21ClVt45t9WvKKuadHUPf7vPbKBpgw8Fc3COFtuwHAcAJlcxAjuYZ3zRi52n
	 //DYbLL7jt9DiN8/p8KA+AmKvNdVC32oEeQkRq4W/LnClyMYEX2q0J8QImtOvmg/9/AVB
	 50M1vMg5cX2srPBlGD3gdokqUX4+nh8i3O3h69w62S0E0SreF2q5Qi7fZCOlb8/rXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720924;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=Vgt+s9YySMKTMhH9BlC1XRqznAY3yT2TN/7AxucTXxE=;
	b=cyYQc2JasF5VKDs9jD6zGrTVwc+00btiZvHYNxg1NzgitfYrmxiB1MZ93WwikVGWIWqv
	 koEhbTInnlikDqWtmWiLtsdFPrhKlino/eEH94vGw2n4Pdj+gPcJwyp+aryDRbQ+pGf6E
	 AOkwGRldIWUw+SQ4PybTNCcq99lPizpzhJTvSqCMxAO2RVSngGVItOy+hnSk+Vc1Sj2/2
	 KA3b1vh2zByy+jGf48DiEcdRKJYPKUIzm9wJPy74S1sCWhYMqD/KK1lj9jsbplErFD9u4
	 BOr5CYb5ZHh/W2I5ROnNz1kMXaw4zJl3oQm8apQhl6tQFGzUA9GxsgAJrqpHSpywfww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=91.218.175.240
Received: from out-240.mta0.migadu.com (out-240.mta0.migadu.com [91.218.175.240])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C473606A68A
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C473606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Vgt+s9YySMKTMhH9BlC1XRqznAY3yT2TN/7AxucTXxE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798720916; v=1; x=1799325716;
 b=s2WD7q3wSb674a2/BZB7GAi5SE4M6XnyvrfLcpJnvyi2GMbpw7+nwFh/0QkJnq3clgGA2MC9
 53elfx0Cr1d6qu+hoCkIzSVU03QkbpiUARH6iQXQEEgX0UJ1RKSbnV3o28k1mowKZNIwU6PpKiN
 P6oFqzq6UZJzyp/bnu6OW3xI=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8a2613e8fbb03caf;
	Thu, 31 Dec 2026 12:41:56 +0000
X-Mizu-Trace-ID: 8a2613e8fbb03caf
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNYXCLFVFOVK.2KFC5WYTV6FPS@alps1.migadu.com>
References: <sashiko-outbox-293918@kernel.org>
In-Reply-To: <sashiko-outbox-293918@kernel.org>
Subject: Re: [PATCH v2 3/4] spmi: Add a GPIO bus controller
Cc: <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "David Collins"
 <david.collins@oss.qualcomm.com>, <linux-kernel@vger.kernel.org>,
 <trijalsaha2012@gmail.com>
To: <sashiko-reviews@lists.linux.dev>
From: "Luka Gejak" <luka.gejak@linux.dev>
Date: Thu, 31 Dec 2026 12:41:56 +0000

On 12/31/2026 01:21 PM, sashiko-bot@kernel.org wrote:
> Does spmi_gpio_bus_park() release SDATA too early?

Google's SPMI driver [1] also releases SDATA just before pulling SCLK
low. I couldn't verify whether the specification requires SDATA to
remain driven low through the falling edge, so I'd prefer to leave
that as is unless there is a reason to change it.

[ ... ]

> Is the 16-bit address byte order reversed here for extended long commands=
?

I think the address order is correct. Google's driver sends the upper
byte first for both reads and writes. For example, the S5910 driver [2]
reads register 0x020e to check the low power mode. Swapping the bytes
would give 0x0e02, outside the range the driver allows.

[1] https://android.googlesource.com/kernel/google-modules/soc/gs/+/refs/ta=
gs/android-16.0.0_r0.3/drivers/spmi/spmi_bit_bang.c
[2] https://android.googlesource.com/kernel/google-modules/soc/gs/+/refs/ta=
gs/android-16.0.0_r0.3/drivers/misc/s5910/s5910.c

Best regards,
Luka Gejak
