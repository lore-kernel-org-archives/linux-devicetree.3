Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516524;
	b=ctmA3MQNKoJbIQphoRiaNVHDNiz53vPO38U/9yCFHM4871ZBjDZMv/dLpDOgDUOIZyjX
	 ZmACdBa43HJIDB+iGuQENJHbVTXKXqVBwA4H7Ly8pSNnPyC0UEyoIBarFrMbeGfon72bH
	 o2+FRarvnefXa95TjfLQQmxThIDOuyNPPrnNTHsP8G5yfPPUczPfNYUDr4/0+vs8HB6/l
	 g8ZjFS4B0CHmMMT5pMLFWfYEo0IThNDEvNuAp7MDX7DBrb9r+vlQvHD1Ak6Hyt5MPXlsN
	 ISPApeA4f+wJ9iOEzzHUOgvW1BGZff86e6/N9zUM6SpcHBAXgbFpPyeHw4EYFaxP0Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
	b=M7HDxGErDZE+Dx9rWFUCPOS9HGXzEk8K22OcIBgwC3pESceGUcvrzIuFV2yS++b5Pum6
	 MDTuQ7XCJvwCGyyHQXdF+/911Zyvf4wbOyTqmfEMsKHBjT02UQYfLrgM3b6wGq3KIpPUG
	 IrDRMNvQCRVh6wR+mY1XJGLg8cfeRR6+HRsAhiwFjRfnlXdObnUbqHOQMG+0RPlQxLbhX
	 xAiCL3saQFf8MJ+xb0dXN3UXL/vfHlsrZ3irUH5biKTBG3CzI8ktSwO3uqm9Pt0/C5zAs
	 x1Nlsz2tA8gZ2xMO98ShnZqL9q1ez+htXnc94ymseWiTQ62ZSzVQOAOLfsQ3K+YCtSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bHTaenu2;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF021606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF021606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bHTaenu2
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so2349785a12.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798516523; x=1799121323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=bHTaenu2XXm0ZhxLURygM5erAQZQSzPKvWpHG/eO19owcCGblDK/m58b0HnCPn/3E0
         UQlQ+nLH/Dt/PtqTEcVmxkcrZsr3oLuNWl0jGYMJ04eSNbooBNaqEAP6Pbgszd43k967
         cm3WVUScSu0SNWIs6tr7d2ynZ7fDv7yLBlzarsdNNXGBn8GPbL5HJmnBmfWCB2VrS8gP
         GvgodcNRdKB813AA6Rjf7nq+CHVX7N5tBcOG06orOj35xePtq3Ls8OzNBCZ/SzbEJKcD
         an9tEI3TeE63Yv+wUfwd3kwhk6ExDQMUMEF1kw8eEajcXIvSphaAybC87ees2T2nc0Go
         n3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516523; x=1799121323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=EU94Tl6TjstdJK2eccc7fxxenjyM8WrIgskXO9ycFzPH3uZPLAH9sA9xeUAs6qSsdS
         j5Dp3y4wotmilZAoUvd8tZaklvOEWeaRfdC3qSWcvP0UhPcvNXegZ6l9xRiFIIcfSPYl
         0Kt2rcYAeu28eM07QllthmXhxz1dqPGIJPaoQ/6uF8FfGvrUC2Jw0Offvr4xcWM9V8yZ
         UuRTItV1E3Rg3btx+3w8i79cEl1ojy7Q4A1GjF+qR/rkQi5JyKncBBQPZf+Qy1JJn+wl
         JDK/gUXW8bTrqo/EDIqK1eHJ9tzSuZ7ttbJbnEnko8eUria33w+jqhRofvwuGsur9De1
         jH0w==
X-Forwarded-Encrypted: i=1; AL+hErFhfdR0xXF+K77UdwicuMg7Q6qhqiz4Yj9jBFCddlJ70vu+lcblxVwVDWqZkYU5jHaaZQ5w3kq0ZLaO@vger.kernel.org
X-Gm-Message-State: AB4q+uEVks6g1a8V8sDHfZdrCLJSzOleIu1DXjWFngScKPYQuj8ZfcxN
	UiyknaTHFT/q1o1ngANiH+tLgNruec3c+qE5cv+6vjlopH/d+SMHkOqGXYaHwMwdY1w=
X-Gm-Gg: AZFdTZe200t61E50rSueKJb+xO44pEyvTknpywo3/v3QBNsOERv/zXQHT/Fl7nyP3Le
	LcR65lDRQkd65KRMeaAMJK308F82ob9AV1sOuA2Z9TUSyufmfVqTH/X6bFAPT1dzagMFbRx4vul
	LAGcOahvqGr34K4GY6TGnGOl5l+7KYkh/YMPvl9URJFHFhZwR4ybJD7/b1Gr+ODEhQxSvhp+rHw
	A6C/OSo/Ul1d4KfVuuRhRoeQ4ue3Lr/5L//RkS6MgEBC5+0B1OuDhVtj9loWL7Hh7Pk0ddMYWXO
	h/a3O5fgCdEdHERhcQ4vVoVFNu0Gbfm93hw903XphBVt0v2pcUrmdowtz267keYSIerJRIdh8v7
	+aR4zPYEDFTN3q61qmlYyl2dyNbPLIAV24n2iGWRUih5blgrlqahT1jK3WneYCiLkeUoLMnwqc4
	6p7yThIWEf3YYYxOhkLa0XOLbZ12rCAC39hKxl0mt/3kegO9SMKqNSP6vIgOZrd+5fOiC30fh6q
	IbY+9sXBcO6hnD0+N2tkaTPAWSUY6s6ji7UB8Wmuzr7zBeiryeaHoO5r18NlP3kwq2WI3bzUibK
	COV2rJ1JKDU6P2C7P13SS9e7JS0XtQ4f9fggV36V1iA17TIiy9JJkzN4mabuzVEeVbF5k1Hos+/
	9tgNd0lpPoMWwSiSBU/XSNngNCPosoAAWVDM=
X-Received: by 2002:a05:6a21:8b0a:b0:3e9:27a0:e9bf with SMTP id adf61e73a8af0-430dd0373c7mr20583825637.23.1798516522931;
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm5626792a12.13.2026.12.28.19.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Date: Tue, 29 Dec 2026 03:55:21 +0000
Message-ID: <20261229035521.2429642-1-william@wkennington.com>
In-Reply-To: <20261224-memorable-numbat-of-drama-f90683@quoll>
References: <20261222205600.1-1-william@wkennington.com> <20261224-memorable-numbat-of-drama-f90683@quoll>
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

On Thu, Dec 24, 2026 at 10:42:36AM +0000, Krzysztof Kozlowski wrote:
> > Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
>
> These are not bit numbers but ABI. You need to fix your drivers.

To be clear, because we used the same bits for the DT ABI as we did with
hardware, we now need to do the remapping in the driver because we got
them wrong initially?

Sending this remapping in the clk driver in v2.

This will unfortunately be confusing as the Aspeed SDK kernel [1] uses
the remapped IDs already for these device tree bits.

[1] https://github.com/AspeedTech-BMC/linux/commit/77459a9770ffa45af9106b257bb1938700d6e7f4

> > +#define ASPEED_RESET_PCIE_DEV_OE	21
>
> And where do you update any users of this? If there are no users, that's
> not even a binding.

I believe all of the users are from non-upstreamed SDK code. I know we
use many of those drivers in our downstream tree which is why it's an
issue for me.

Thanks,
William
