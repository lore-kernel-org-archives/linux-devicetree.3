Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531330;
	b=DVM2zRdOoxYmtO2W7iBdQFalHydE/3VZ934TYkUWtJucgU4GcDocfxsmGWMvb8IEi20F
	 CWHQ7dnDQ62f/g15touj4+yiIgj8ydqmRNFO7DHhcLld5qHPkptp6fY3f6UcLjgAI1v8I
	 E+VHPC3xMkxtoKeoGpZgMoI7gV4uihq3mh2RzYsgLEQEjLdK7cG0jzUdc/S16n/T538l3
	 CMhO8EreqqPo+1TYJj2f7nOPIT5e1GMQ91Ukej7AYqa7NoQwv1b1zZMIA5qjTNm65ROc+
	 mMdqgQ/dllEA5l1Vl0tljZxV6avvmcw/2cMBGZyhGKJ3LmP6bnpHBqkbKgAk89zZVIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531330;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sMqWojYVyjkY7OlnVdy/cSE4m8490YURTCG7KNRP684=;
	b=ll4MVCfUMq8Ie96UvDW3sgaRirII3yZCYfMjtFLEiFHbFfnfpJYNpw6Gk04YjgmdpdFt
	 29uW5cXXsLuNYDJhhWPruzcmVr7dmpAXvoi7hrc1F/u+btJPvkYpbcWkz7JfVNpfbLBsE
	 A/T08VExNcDTaQbr8Ng1yZelA0tC9uouHMvxPA6lCGHKkoi6+vYDLFSFBIm6Y9dZvsMFQ
	 ngc/G9wLX+71KGJx4cmx4uxq1ULDeRHKULaQOrPbsQf1ROBR3Sg5bZENeWF9pcw+Dgqeb
	 GvS1zfOBNgLFLLUG5rvWZbkeALvmzJiI6QYwcFGUji71sGAhRCzzKqzU1OGPTtT83bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS2V4F1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4548C606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS2V4F1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D791F000D9;
	Tue, 29 Dec 2026 08:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531329;
	bh=sMqWojYVyjkY7OlnVdy/cSE4m8490YURTCG7KNRP684=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mS2V4F1daMj8MNDMG4lXXce42UOyI+uxxf64NnVLt8GE3i/CYk8uoRQWRzJkwlM3A
	 ppnpn1UJDKwHVEmWy104tcvxZIKSZlH7h3di8l8sPx5XbGP1QpQlJurAG0MxUELNQH
	 1oXEuM0R+Rmkn3PEmyr7u5qAhPaGzrlt0FhJ4QaSCkBcNxCugauNGM0KPUe3OXwZ7v
	 ZeIgZzY59+AdtOwuYbq0pH1NULp1/kJAPRoLqGS5n4DXE6CQrjSChVPLJ4IEw2DYz3
	 t7qIcbtxXz8LUTqXjqGwb0+tka9OxikzvGYmur2cKf3v/lp9Ur16nZlV7+GASWtM6y
	 94MMTKaPl1AAw==
Date: Tue, 29 Dec 2026 09:02:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Brad Fitzpatrick <brad@danga.com>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
Message-ID: <20261229-shapeless-eagle-of-swiftness-0219ab@quoll>
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
 <20261228-bradfitz-vop2-endpoint-interface-id-v3-2-71187a4b0368@danga.com>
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
In-Reply-To: <20261228-bradfitz-vop2-endpoint-interface-id-v3-2-71187a4b0368@danga.com>

On Mon, Dec 28, 2026 at 10:25:49PM +0000, Brad Fitzpatrick wrote:
> The LTS revision of the NanoPi R3S is distinct hardware from the original
> (FriendlyELEC's comparison shows it gained an HDMI output, a speaker
> interface, and a third button), so it gets its own board compatible
> for the upcoming board dts.
> 
> Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> ---

<form letter>
This is a friendly reminder during the review process.

It looks like you received a tag and forgot to add it.

If you do not know the process, here is a short explanation:
Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here. However, there's no
need to repost patches *only* to add the tags. The upstream maintainer
will do that for tags received on the version they apply.

Please read:
https://elixir.bootlin.com/linux/v6.12-rc3/source/Documentation/process/submitting-patches.rst#L577

If a tag was not added on purpose, please state in the patch changelog
or cover letter why and what changed.
</form letter>

Best regards,
Krzysztof

