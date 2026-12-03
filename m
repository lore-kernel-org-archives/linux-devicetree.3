Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314694;
	b=tPCvthZUgsCcLIp0C2/3uoIA9BjIXX63uguzFzj9dAPJX40B4mtk6+PAmBN8X9BJNwtj
	 cBi3dMsVht4Ncj+SdmaAZy5GY2CgT9/OaueoOapzyy3+XOk4bb9w4HHLYyJKluwainwbF
	 zy46jMO2FiHhXlZsJ9AKrYq78RJ0+kQ0ffLnHGwJqHWL1RYtt9cxBmKB1vnPMlRzUAOKA
	 RFHzSF3n27X7pDHC/L83SAeQ/jN0YnDZov9xtTJw/hibI4hAuKJUcKA0CcJmAPzwHX2Pt
	 Sw+sbbKsQmaoRmi1R2ztZfe5Q2NesSQH6OxQn9fONMSxZUE0buZO4dYyuvWvIQ3Kb6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314694;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6ykY1X1cLug9d8cfD9k2O2cxj+BaOaxG/5iy6V4y/lo=;
	b=4zCYbFeXG/V6TZC4AlE4lLb/BAOB/kMHLSlrIEfRjKrYqKHZYAEs049FX/LhQTLvtx7I
	 uMJ7Q8qAc8bQBmx5ZM3aAlKUkzaB7y2+BCb2w2ZoGwJYW8LjYpXCHVpi2lgcEjavJFD++
	 eZFvw74Ld+05oRXdEVuSrhRlQhWmxGxmkcENf5mQFKHee9n1CUq40g6SzdyAchvGVclnK
	 t6JwfZ4PF5qIZLexjG61ZumbbdGtFed6A7PWlpHZU3noUDzl9o64T2XN33hc4UutdHVFI
	 1/j5M4vVtqL12CZg5ycroHDMgHWwLXhLPw/rW/1PGmOYZd99YxS6peiPyc/o9MlijMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSWKHUMu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81FF606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSWKHUMu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 185351F000C1;
	Thu,  3 Dec 2026 16:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314694;
	bh=6ykY1X1cLug9d8cfD9k2O2cxj+BaOaxG/5iy6V4y/lo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DSWKHUMuoe4a1L08KszsjbSY/umHqEU2vBPaSm8NXjrvoo4fZ/aHjrs6CslHlOoBJ
	 wFnk7gzY58loqIfuiIOvInxFRQl6hNZjLPrJjUg/SnrqdYVshwPUjw05NQ7u9SVuLs
	 8RX/yEHMgiwmxn+uno8N8FSZY7jUyM/U3zfCCxrDtbrK1gUPqvk1DOYRcznZ0qhx+v
	 S+UMflON3vZsfC/druT4c7hTc4aemb4eRvstBiH24+I9kHxO8FQPdL8F4ysxOzoveW
	 FOqHd0rq06XPh6uJcTEftzej471vQcICYaI/KHVh0rGZj/Rjt4Ap/g7VbarFUb9h/v
	 bqVbwNQMj5r4w==
Date: Thu, 3 Dec 2026 10:18:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: luca.ceresoli@bootlin.com, neil.armstrong@linaro.org,
	tzimmermann@suse.de, mripard@kernel.org, devicetree@vger.kernel.org,
	andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
	krzk+dt@kernel.org, cix-kernel-upstream@cixtech.com,
	rfoss@kernel.org, laurent.pinchart@ideasonboard.com,
	conor+dt@kernel.org, jernej.skrabec@gmail.com, jonas@kwiboo.se,
	maarten.lankhorst@linux.intel.com, wuyi.shen@cixtech.com
Subject: Re: [PATCH v8 1/5] dt-bindings: display: add CIX Sky1 DisplayPort
 transmitter
Message-ID: <179631469125.3065677.3900629344145888438.robh@kernel.org>
References: <20261130022510.762141-1-Luo.Liu@cixtech.com>
 <20261130022510.762141-2-Luo.Liu@cixtech.com>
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
In-Reply-To: <20261130022510.762141-2-Luo.Liu@cixtech.com>


On Mon, 30 Nov 2026 10:25:06 +0800, Luo Liu wrote:
> Add a binding for the Trilinear DisplayPort transmitter integrated on
> CIX Sky1. The USB-C and the native DP/eDP transmitters use different
> RCSU video-adapter register offsets and bit layouts, so each has its own
> compatible.
> 
> The binding describes the full video link: port@0 is the input from the
> display pipeline, and port@1 is the output towards the display
> connector, a bridge in front of it, or the USB-C combo PHY that carries
> the DP lanes to the receptacle. The driver drives the link through phys
> and gets its connector from drm_bridge_connector_init(), so it does not
> parse the output port; the port documents the board wiring.
> 
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
> ---
>  .../bindings/display/cix,sky1-dp.yaml         | 133 ++++++++++++++++++
>  MAINTAINERS                                   |   8 ++
>  2 files changed, 141 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/display/cix,sky1-dp.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

