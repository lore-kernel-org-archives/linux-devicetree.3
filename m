Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148075;
	b=pn8fwJOj/HOrwtoboItapXeee12YaDp1GzvTo6VeF1CiSUH2/GWsWyEj93ealdxmIzFH
	 P03tXbk32fJMwk6XmaNr5KtGGPMDyKJw10F9WArGAX96uYuYN3ZuWTUsiZOBfpjb7ygee
	 WzKzfc1vd3AIvHDfh2MAEJpY1Em4xGvBFhMVh0YoeQXfc2qB6BehB4ZMNSYb706NpC/gB
	 cmpsphehqHnVEINZT0Nn7nMH5wGo2QXWLGIYJ3Ed7vo3tKHFuqKUIC8RKKeUpHTYOAvyY
	 YJ7u53v/PSjaX9C7AYr2rTfdivDC+z4V1jUfraO6/gxryZz+hm1UYhg0PspLzIgj11w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k52KFSRUDFJ5sX9DP8lRpLMlEbXiUA1zhHAzU4KPKJ0=;
	b=tQIBk0JgZF3P9shWJjKNGeUxm9Lb+1gRisDxh44wciAMoP4vgC3RW5ZzkaY06VwfAjnt
	 NTbf3o0jNifik7LxnBKuHWtHxPZ+zF4ILVv6ynwLyTfVpuPrQ+gzqgK7xdvLG+2MCdguq
	 Y0F1M2AA8Obbk3FdaxhHBcNBEHeTUqCKQ5oOi05rSSrphE2pDclBHaqwSU8wLlp2EmU96
	 MnOL9UX4W3E1rMvjb5sxnSAXgATHx87sB02IBZ3vnaT5pP5siMWkPYWyZ5NndvIzM3wcm
	 ursyUTRAe6zHyy1qL7CMS9CjiyeJ2+ZaR08BtE4NyMj+Q1rm+/I1mR1riHkCs0LY4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n4R0ep1c;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A97606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 18:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A97606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n4R0ep1c
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2009949f8f.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796148073; x=1796752873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k52KFSRUDFJ5sX9DP8lRpLMlEbXiUA1zhHAzU4KPKJ0=;
        b=n4R0ep1c0ZqMO/VtbECz4bb9vwskxUD5X2bj1dT8TLvFQf4d8HNdTePH14GTyt/LWu
         KXPn8PmBXJ4PAjtnSLbKD/DVsbwKC2jTEw8IBnH4PswgPQ2wzoE3bffdNnAeDdDRfviw
         laIVw55gMcTupzXrT8LdxpqXt2BxtYl/dSb4+nvqbFWAsET/vEEWvf3zp8joHccHmxa2
         P2jeLGMdxK1jtgGIdyJknrgISsWx6CawSPE8m5hp4TmqH2kMLjn+OO2K/lwcBAvyXjvU
         dHktMXkDrmAgBPJZPt/NZ4YM+Mno2OToLi4aiRo0lPeYpuleJD2NbHKTiO3Up3uIUC3W
         V/NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148073; x=1796752873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k52KFSRUDFJ5sX9DP8lRpLMlEbXiUA1zhHAzU4KPKJ0=;
        b=H587X9lgdD8oOO23vgAxyddqdg2PdKfIeQ5Wk02HDUlLCW8AvAT/Kby4o1fOsaackI
         N9NL8Nv6aFWHrQB0b83bDl4F42RiO5IVe9h00yMFVNDU8NNTgso9vbccx8ElIyFRUyvQ
         Z3acyb5S0tTFWIYERgPoPL+iuTx1I7+IQQVIlz/ersu6W9GSJPW4EaQtlqjshYeNj5Su
         rJ3Swu0+EJ5qAexN6h9diTRvrCJD+uvxFeRzppAj5L4ChCx0fEjiGS+c1tmbjbUFeN5b
         3blqGmXCyrMFhIM+eH+JGlTWHywQdJM0VuHCQBl/plwPCxw9bvu2XkwPiOBVm5TfT3gh
         eByQ==
X-Forwarded-Encrypted: i=1; AL+hErHZuXzsbQOJiWpZl823CNRcTep+GJ6d5cCM4G1ta0g/O0v2slaOzy9BgUgv8TDY8HERAqruS2rkPelF@vger.kernel.org
X-Gm-Message-State: APuU4Z9bh9VzxLdQ6robF3BhkezBikRYbv7TDDhUtPH2TgivLJqCKlb2
	BMCcmLIs/HsrxL/2vW6E92wXzZGFV8U5DIigmYLV9/1TFmfJAZKbJ/rCP//kjzNUEeo=
X-Gm-Gg: AZFdTZfjqZnrnPaxSDvv33380Xl+weMr9RkVRSZOQnvXOolIVy43+XSIVb4g5LRG4Yu
	ueRjo/LESK5OfbOYhUyAgCkeuH8gCySHUgGum1ALpw1tewonpSqSr7HlGIYoUzOX1FWKYVmNrD9
	PcLflmNQUjhos4xNNPQ+iIPT+vo/77d15b/geI3Drj1ZzOsSI11G7m6WJxh2w1Cj+qhTbEShPiO
	lFrsSMzx/mU1SU0r1PTo5B0/QzNnbxyysQhhfoL4EYt5NSvqJYPGW6IL2CwtCf0ZUL7ehRd2y9K
	IqrxHRoQkphTdUYsS28Ie/AlIOMN4xFBnUEUT/CtM8uN+bGq8KBYL84ZjTuvIQaxqvAFJvtkm4+
	CT7UpUFdOP3dqX3/mDDOZF1mprPQXvLycrZd6o7QuTbblz4Er61YAdvsvO/R2f7iXbCPyQPbef7
	WKiY7rUJuegj8Itne5/zcP1W9tGweMFsK7oh0HGP1r1Xwk9we53SQEFMCgWRmflDrFW9rWaD5Wt
	TFcwwFi4Gy9IecHseQgl3hZzvZiZ62mCZZ80udy7bNO3ML7097ptRTjTZbVPcHJ/huZWtysn6J1
	fFYj9bLoiRkJ25ovdwjaQQUtL5Oqrt5ImwJtai0=
X-Received: by 2002:a05:6000:2288:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4abab6de737mr68906824f8f.2.1796148072963;
        Tue, 01 Dec 2026 10:01:12 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:dbbb:7544:9b05:5bdd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm60491484f8f.45.2026.12.01.10.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:01:12 -0800 (PST)
Date: Tue, 1 Dec 2026 19:00:55 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to
 mdss_mdp
Message-ID: <aw8LV05wdcpOf5St@linaro.org>
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128235912.978710-1-vlwwwwww@gmail.com>

On Sun, Nov 29, 2026 at 02:59:12AM +0300, Vladimir Bely wrote:
> MSM8916 already defines the bimc/snoc interconnect providers and the
> qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
> is missing the mdp0-mem interconnect path.
> 
> Without it, mdp5 logs "No interconnect support may cause display
> underflows!" on boot and does not vote for memory bus bandwidth, leading
> to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
> timeouts, and subsequent IOMMU context faults under memory/I/O load.
> 

Is that something you actually reproduced or just a theory based on the
harmless log message? The current setup has been used on hundreds of
devices over the past years and I have never seen any reports of actual
display underflows.

The reason why it should work fine without this property is that the
MSM8916 interconnect driver does not have .sync_state() defined, so
effectively we should run with all interconnect clocks maxed all the
time.

It would be nice to enable proper interconnect scaling on these older
SoCs, but in practice this is a "all or nothing" thing. All drivers must
vote for neccessary bandwidth or we'll run into bad performance as soon
as the display gets disabled.

I would expect that adding individual interconnect properties without
enabling sync_state() makes no or only very little difference in
practice. On the other hand, it adds yet another setup that we will need
to support for DT ABI compatibility later. The current setup is easy to
detect because there are no interconnect consumers at all, merging this
patch would make this more complex.

Investigating which drivers currently still lack interconnect support in
msm8916.dtsi and adding support for these would be much appreciated on
the other hand. :-)

Thanks,
Stephan
