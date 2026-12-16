Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415002;
	b=Xtk2LRTbxsE8CFK/vnJC11hu801VLASSSPLchm5VN6yUO+x5GXbW5/G5QG1JssWYVSb5
	 UIXqbOjtROD2x5kcIt2s0Fk2MbVCb4uTS4O7Rao0XnaECMpq0wuLnC3aOH9bHtYu5UCHE
	 vbv6Wisg3VgOSe4fUcn6xAiIEMFxNd2OqpIUuEAh5UNWRvwZ0AGE0Zx7kq1ELERT1McPp
	 R4Ik/PDxeSlfnUI/T6ARSNrQtDp7hKf7Wz5yIoC9FS56YXkTi7u6uoAyb1g+eEZuoXraF
	 5ET74BUy7UeX4ku0kHHItipRam2wqf5Qq9LxAyKLl3CcueSdR2MoBxkKyDk0CPOLVEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415002;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=IbRsEtoT77xCxCWLDSflhT7XYbXF+YWFygzvC4zulGM=;
	b=W7RpluYz7HkioloZlmKVMCMS6p2QItrLxg8d4Z8UEFpWK1VzLAwR3IOIu58P5Y00wz/4
	 5PvnnSz0zQ1ldXCXluUH/P3lmQcgVLHrAOLVD/SisucI7Q7f1g2Z03CSNKgUcaKX48/t+
	 8OiGT3LIXECUBpYWzLJ7ppYIZDKyVgLFrpUDaBB7USTWfpWkurY8P7KTx08BNvd4d9HvI
	 mgkPG/eAUBCm67O+JS1H0ZozHOqdBQW8S6CrKDbfjXsPSuE7Cx0QoMqn3NwkSQv4vTFwd
	 N1hHX6LmJGdX6FRqxEX2EvcY7Y+sZgMSX5i/iRZXJn0JMbws//iQLP9v4lPovB0eK6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=of4dxK+b;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9783606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9783606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=of4dxK+b
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5F9571476
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:56:38 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id CAFA43F86F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797415001; bh=fX1cKoGiKiWZ8mVpzIhlWTMtszZxUgONZWBx2tH77Rw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=of4dxK+bbvQVFOpnIgo+SjNHIgJHN2nSuui4/P7uwKTb+dW+ZZJCrkFPIEdUY2x7l
	 QVj0B4ZZE6WoWWXYjfLXWHNIB4vw/2Gs/wZN1Rd4TJ4iNbJ2Riorq39cX3pAYwnYqp
	 +G2865ro8kOpP1wQnb4wwT4uhrA7WsyyNbsoq46k=
Date: Wed, 16 Dec 2026 09:56:12 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: venkat.yadlapati@yahoo.com
Cc: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>, dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: gpu: mali-valhall-csf: Add MT6983
Message-ID: <ayJgPCNbij_Oc1k4@e142607>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>

On Sun, Dec 13, 2026 at 02:04:38PM +0530, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the Mali-G710 of the MediaTek MT6983 (Dimensity 9000), whose power
> and frequency are managed by the GPUEB firmware like on MT8196.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> index 8eccd4338a2b..be2512873c0d 100644
> --- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> @@ -18,6 +18,7 @@ properties:
>      oneOf:
>        - items:
>            - enum:
> +              - mediatek,mt6983-mali
>                - mediatek,mt8196-mali
>                - nxp,imx95-mali            # G310
>                - rockchip,rk3588-mali
> @@ -127,7 +128,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: mediatek,mt8196-mali
> +            enum:
> +              - mediatek,mt6983-mali
> +              - mediatek,mt8196-mali
>      then:
>        properties:
>          mali-supply: false
> 
> -- 
> 2.56.1
> 
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
