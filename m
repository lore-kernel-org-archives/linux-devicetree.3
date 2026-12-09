Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809165;
	b=NWHuyRZahjkz4YJgPwtaW77AfXta7gETRkrlbLjHimP9fJnXJJQFOH8B4hsG1fyjfld3
	 tcuEksXPrYQJwAg5eCj+8Hb128iX20v5eVWbA7xVYbzsOyDIhuBwuSotJPJTegD5Th9NI
	 HAcmycWPNggvKJVe07jmZfBc1ziKWxiw5FSR8TKQDFXV9WxXSHHA52GHafjRuogNRLncz
	 BdK0HVFaCsOXWzM2LJutRPChlQr7QAuX7JiwKmyD/NQnN9b5z2xORJmEsyIyNidvalZ++
	 DqmyCDWUwRd3CQWnNctJZbsn/l7LDBVsEy7Eq/WvlElwIQS0mlUoTRA7H1UvG+S1+Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809165;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ioLf6vtk5AKS+krGhK0ebb4GmtLh8KK4RFmjn8mW+tc=;
	b=H9qNhkv9bJu9C1cTrnrUyBNCgRqkx/HRGYkALKLAO8xMpUAeR22pk+Ha6PPgtBOB+wO2
	 W+AG+lhYySecVtqMAHXNDbS+10jef66dX0aGV/IMGXoAGzTzyDaZky7mfrv2hCrnx2r/3
	 AVi/8WHG4rtt+wYRBuAs0+/1hQQlBi58P/SLAPt/c+PCILld3/tEWUbNSyntVzebbcxUV
	 UwLinT9Wkd/LOaTH0MQ2xhUZgfDX/CkWxeO2i52BfZXk38L+2AMxgXqBS3wc60La0WEB3
	 OQ+XtBo+EYvByNYvTfYeuqgGmv2h5iFnpxTDs7ZCEgU7jpDjjHcXlZO70JUa/ddNo3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhrKdlrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA6A606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhrKdlrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703031F00A04;
	Wed,  9 Dec 2026 09:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809165;
	bh=ioLf6vtk5AKS+krGhK0ebb4GmtLh8KK4RFmjn8mW+tc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XhrKdlrgtbkH0tcxUKWWeEUrvWZdVgXO7jLWeXufcYddWTdcalMXFtF1o0XJOcp5+
	 Jb10UfSYMimHw1uPdgHQrKDk22bS3LtgCrEREzjOGEc3g1KMHwBpp0Et6JuYNbNWzP
	 MBiWMxIzRgusMmoS3t1CUUmQp0i7h/jRVxwn4ZwObcA+DH6ppVZzyPjKwtKz2Njkum
	 voskNPF98v3rKOcv7JlH81XIM1DiKGqhNZej3PxLAY1dupI9hmW77S+6DQKLQxHHP+
	 oMttLLaPIOyUu7vnzD1AtwEih093R++mtCeJzHF3nhmjO8YsRQbp0EHK869TTT6Xsd
	 4+3XkUUPHl5UQ==
Date: Wed, 9 Dec 2026 10:39:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Cc: Sandy Huang <hjc@rock-chips.com>, 
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Yuanpai Zhang <ssp97@sakurapi.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: display: rockchip-vop: Add RK3308
 support
Message-ID: <20261209-dark-nippy-ara-3f867c@quoll>
References: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
 <20261208-b4-rk3308-vop-v2-1-7697e1ae05c0@sakurapi.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208-b4-rk3308-vop-v2-1-7697e1ae05c0@sakurapi.org>

On Tue, Dec 08, 2026 at 11:55:32AM +0800, Chiyuki Akatsuki wrote:
> Add the compatible string for the Rockchip RK3308 Video Output
> Processor (VOP).
> 
> Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

