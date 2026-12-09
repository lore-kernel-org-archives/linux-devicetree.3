Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804755;
	b=gE7T7dM8BgZqWYLEeTjKdlKEMwO1GYmP3tge62ZjtiuSYo8ME5N4UCqd7ZoWfwQmDISb
	 sTuenVMz+Im3Pkv7+PluiaTO6n6kze3Eqp8eXXs9L9K8uwbjZiYJUJ43wPlrxxXo/BCX8
	 wTuxUHROoM8nPb9kDyDxE1mwRlxOrbFh7+LV5ZmuH+/k8Wa8jrbrwZbQr1kwkZE0I7Wq+
	 vRQRPCtIqjp+NJHT3hP2oIM09YFh3XlPMGCDjvPorh4rv+As6hs6+WiFp8bIAlun47tFD
	 lqSRO9LGiDqm8R69iPD2QVx354DIU5jBmHAlYVyrEWLkop4UWchqSyRjI1NXRbZSkNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804755;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lH9HIrf/YNMNJYzejuoPEmfVX8WeYn8/Yid2JODteoc=;
	b=shSy/GZTsneMuS0LXQp9QcYP2UikPHKNEPi7ixXLsGpkccByGj9jDj7iFDCkhvyx5gHJ
	 /lW9DKMTlv8nw2qNwI3CQakwIPvC34mTxIFcUzW6lRBCnz13LO5QGyfBZ1FdpoN6SWpP6
	 c3l5Tgtorm1CAzb/nwI41sQHbGsV5ZUGDHVji03EbVL3G3G7MGkiTo1knEfvyWgIBQccs
	 7a4J4U1jAjBmOS2r8zvC2dCcgvxAcXNls5y81Bs0tRfNONMb8HRsIW+eYdgIHRL4739iN
	 qu+0i3t5ts7YT6dU0nZkLRklLACGHNc2Y6cn1bErhtnVf8pbpm+fzNXfV4RYYxbWXqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOr1MWxe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A741A606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOr1MWxe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 744A81F0092B;
	Wed,  9 Dec 2026 08:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804755;
	bh=lH9HIrf/YNMNJYzejuoPEmfVX8WeYn8/Yid2JODteoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EOr1MWxeikmEkg6OaVOaR9SCF4+SN4dxJ1/gPaUFTx9OiEC0N+qqH+nlGjSQ/QkzL
	 l4SrBKnfy5Zp5D7DpO4rf2rZWmahiIK/5fJDS/9Z5nl/iCQNBV8AKjqbIAUhUqNc4A
	 Z3tWPkoJze4INpP8wNTL4KkGqRkgppZh2UogjGRM7o06681mpIL2WVBICIzfebzloO
	 z+9IuK+MvV31JQEF+pp/SjQ04PFTtO52ZhYEJUdP2QGYrqBSDisb8cT61AP4SrQUTv
	 dbs15bF8gstqrZ7FD2ZR/feFtURlbgB0X3gLaG9Ma9OCECANSXEmvVT905jZQfmjvE
	 wjyNXwsbVd/LQ==
Date: Wed, 9 Dec 2026 09:25:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, maarten.lankhorst@linux.intel.com, 
	mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
	thierry.reding@gmail.com, sam@ravnborg.org, dri-devel@lists.freedesktop.org, 
	devicetree@vger.kernel.org, Wang Yang <yang.wang-wy@siemens.com>
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Goworld
Message-ID: <20261209-pastel-lorikeet-of-tenacity-2fc3ce@quoll>
References: <20261207150206.561354-1-alessandro.zini@siemens.com>
 <20261207150206.561354-2-alessandro.zini@siemens.com>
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
In-Reply-To: <20261207150206.561354-2-alessandro.zini@siemens.com>

On Mon, Dec 07, 2026 at 04:02:04PM +0100, Alessandro Zini wrote:
> Add the vendor prefix for Shantou Goworld Display Technology Co., Ltd.,
> the manufacturer of the TFM19048B LVDS panel.
> 
> Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

